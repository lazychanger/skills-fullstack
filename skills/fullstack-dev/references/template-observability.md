# Observability Standards Template

**Frontmatter**: follow `yaml-frontmatter-standard.md`, with `phase: "project-init"` and `title: "Observability Standards"`

## Body Structure

```markdown
# Observability Standards

## Log Levels

| Level | Scenario | Enable in Prod | Sampling |
|------|------|---------|------|
| FATAL | process cannot continue | yes | full |
| ERROR | operation failed, requires manual intervention | yes | full |
| WARN | abnormal but auto-recoverable (retry success, degradation, etc.) | yes | full |
| INFO | critical business nodes (request entry, state change, external calls) | yes | full |
| DEBUG | development debug details | no | - |
| TRACE | extremely fine-grained tracing | no | - |

### Structured Log Fields

| Field | Required | Description |
|------|------|------|
| timestamp | yes | RFC3339 format |
| level | yes | level from the table above |
| service | yes | service name |
| trace_id | yes | OTel trace ID, links the trace |
| span_id | yes | OTel span ID |
| message | yes | log message |
| error | no | error details (required for ERROR/FATAL) |
| module | no | business module ID |
| feature | no | associated feature-id |

## Tracing（OpenTelemetry）

### Span Naming

Format: `{service}.{module}.{operation}` (e.g. `order-svc.payment.create`)

### Required Spans

| Scenario | Span name pattern | Description |
|------|-------------|------|
| HTTP Handler | `{method} {route}` | automatic instrumentation |
| RPC/gRPC calls | `{service}/{method}` | one each for client and server |
| DB query | `{db_type}.query` | include db.statement (sanitized) |
| External HTTP call | `HTTP {method} {host}` | third-party API call |
| Message queue | `{queue} send/receive` | producer and consumer |

### Attribute Conventions (subset of Semantic Conventions)

| Attribute | Applicable scenario |
|-----------|---------|
| `http.method`, `http.route`, `http.status_code` | HTTP |
| `db.system`, `db.statement`, `db.operation` | database |
| `rpc.system`, `rpc.service`, `rpc.method` | RPC |
| `messaging.system`, `messaging.destination` | message queue |

### Sampling Strategy

| Environment | Strategy | Sampling rate |
|------|------|--------|
| Development | AlwaysOn | 100% |
| Testing | ParentBased | 50% |
| Production | ParentBased + RateLimiting | adjust by QPS |

## Metrics (Prometheus)

### Naming Convention

Format: `{service}_{module}_{metric}_{unit}` (e.g., `order_svc_payment_duration_seconds`)

### Core Metrics (RED + USE)

| Metric | Type | Description |
|------|------|------|
| `{svc}_request_total` | Counter | total requests (labels: method, route, status) |
| `{svc}_request_duration_seconds` | Histogram | request latency |
| `{svc}_error_total` | Counter | error count (labels: method, route, error_type) |
| `{svc}_cpu_usage_ratio` | Gauge | CPU usage ratio |
| `{svc}_memory_bytes` | Gauge | memory usage |
| `{svc}_goroutines` / `{svc}_threads` | Gauge | concurrency count |
| `{svc}_db_pool_active` | Gauge | active DB pool connections |

### Histogram Bucket Suggestions

| Scenario | Buckets (seconds) |
|------|-------------|
| API responses | 0.005, 0.01, 0.025, 0.05, 0.1, 0.25, 0.5, 1, 2.5, 5, 10 |
| DB queries | 0.001, 0.005, 0.01, 0.025, 0.05, 0.1, 0.25, 0.5, 1 |

## Alerting Rules

| Metric Condition | Level | Notification Channel | SOP |
|---------|------|---------|-----|
| error_rate > 5% for 5m | P0 | phone + IM | {sop_link} |
| p99_latency > {threshold} for 10m | P1 | IM | {sop_link} |
| cpu_usage > 80% for 15m | P2 | IM | {sop_link} |
| db_pool_active > 80% for 5m | P1 | IM | {sop_link} |

## Change Log

| Date | Feature | Changes |
|------|------|---------|
| {date} | {feature-id} | {change} |
```
