#!/usr/bin/env bash
set -euo pipefail

# fullstack-dev 产出物校验脚本
# 用法: lint-skill.sh <skill-directory>
# 示例: lint-skill.sh skills/my-project

SKILL_DIR="${1:?用法: lint-skill.sh <skill-directory>}"
ERRORS=0
WARNINGS=0

log_error() { echo "  [ERROR] $1"; ((ERRORS++)); }
log_warn()  { echo "  [WARN]  $1"; ((WARNINGS++)); }
log_ok()    { echo "  [OK]    $1"; }

echo "========================================="
echo "  fullstack-dev Skill Lint"
echo "  目标: ${SKILL_DIR}"
echo "========================================="

# --- 1. 基本结构校验 ---
echo ""
echo ">> 1. 结构校验"

[ -f "${SKILL_DIR}/SKILL.md" ] && log_ok "SKILL.md 存在" || log_error "缺少 SKILL.md"
[ -f "${SKILL_DIR}/openapi.yaml" ] && log_ok "openapi.yaml 存在" || log_warn "缺少 openapi.yaml（若项目无 API 可忽略）"

REQUIRED_DIRS=("references" "references/common" "references/knowledge" "references/modules" "references/features")
for dir in "${REQUIRED_DIRS[@]}"; do
    [ -d "${SKILL_DIR}/${dir}" ] && log_ok "目录 ${dir}/ 存在" || log_error "缺少目录 ${dir}/"
done

# --- 2. 必需文件校验 ---
echo ""
echo ">> 2. 必需文件校验"

REQUIRED_FILES=(
    "references/tech-stack.md"
    "references/code-standards.md"
    "references/project-structure.md"
    "references/data-model.md"
    "references/dependency-graph.md"
    "references/db-migrations.md"
    "references/common/conventions.md"
    "references/knowledge/troubleshooting.md"
    "references/knowledge/architecture-decisions.md"
    "references/knowledge/tech-debt.md"
    "references/knowledge/external-integrations.md"
    "references/knowledge/glossary.md"
    "references/knowledge/environments.md"
)

for file in "${REQUIRED_FILES[@]}"; do
    [ -f "${SKILL_DIR}/${file}" ] && log_ok "${file}" || log_error "缺少 ${file}"
done

# --- 3. YAML Frontmatter 校验 ---
echo ""
echo ">> 3. YAML Frontmatter 校验"

REQUIRED_FIELDS=("title" "feature" "version" "created" "updated" "author" "status" "phase")

SKILL_FIELDS=("name" "description")

check_frontmatter() {
    local file="$1"
    local rel_path="${file#${SKILL_DIR}/}"
    local basename
    basename=$(basename "$file")

    if ! head -1 "$file" | grep -q "^---$"; then
        log_error "${rel_path}: 缺少 YAML frontmatter（文件不以 --- 开头）"
        return
    fi

    local frontmatter
    frontmatter=$(sed -n '2,/^---$/{/^---$/d; p;}' "$file")

    if [ -z "$frontmatter" ]; then
        log_error "${rel_path}: YAML frontmatter 为空"
        return
    fi

    if [ "$basename" = "SKILL.md" ]; then
        for field in "${SKILL_FIELDS[@]}"; do
            if ! echo "$frontmatter" | grep -q "^${field}:"; then
                log_error "${rel_path}: Skill frontmatter 缺少字段 '${field}'"
            fi
        done
    else
        for field in "${REQUIRED_FIELDS[@]}"; do
            if ! echo "$frontmatter" | grep -q "^${field}:"; then
                log_error "${rel_path}: frontmatter 缺少字段 '${field}'"
            fi
        done
    fi
}

while IFS= read -r -d '' mdfile; do
    check_frontmatter "$mdfile"
done < <(find "${SKILL_DIR}" -name "*.md" -print0)

# --- 4. OpenAPI $ref 校验 ---
echo ""
echo ">> 4. OpenAPI $ref 校验"

if [ -f "${SKILL_DIR}/openapi.yaml" ]; then
    while IFS= read -r ref_line; do
        ref_path=$(echo "$ref_line" | grep -oP "\\\$ref:\s*['\"]?\K[^'\"#]+" || true)
        if [ -n "$ref_path" ] && [ ! -f "${SKILL_DIR}/${ref_path}" ]; then
            log_error "openapi.yaml $ref 路径无效: ${ref_path}"
        fi
    done < <(grep '\$ref' "${SKILL_DIR}/openapi.yaml" || true)
    log_ok "OpenAPI $ref 检查完成"
fi

# --- 5. 模块索引一致性 ---
echo ""
echo ">> 5. 模块索引一致性"

if [ -d "${SKILL_DIR}/references/modules" ]; then
    module_files=$(find "${SKILL_DIR}/references/modules" -name "*.md" -printf "%f\n" 2>/dev/null | sort)
    if [ -n "$module_files" ]; then
        while IFS= read -r mf; do
            module_name="${mf%.md}"
            if ! grep -q "$module_name" "${SKILL_DIR}/SKILL.md" 2>/dev/null; then
                log_warn "模块 ${module_name} 存在文档但未在 SKILL.md 索引中"
            fi
        done <<< "$module_files"
    fi
    log_ok "模块索引检查完成"
fi

# --- 6. 年度文件校验 ---
echo ""
echo ">> 6. 年度文件校验"

CURRENT_YEAR=$(date +%Y)
[ -f "${SKILL_DIR}/references/${CURRENT_YEAR}-changelog.md" ] && log_ok "${CURRENT_YEAR}-changelog.md 存在" || log_warn "缺少 ${CURRENT_YEAR}-changelog.md"
[ -f "${SKILL_DIR}/references/${CURRENT_YEAR}-plan-history.md" ] && log_ok "${CURRENT_YEAR}-plan-history.md 存在" || log_warn "缺少 ${CURRENT_YEAR}-plan-history.md"

# --- 结果汇总 ---
echo ""
echo "========================================="
echo "  校验完成"
echo "  错误: ${ERRORS}"
echo "  警告: ${WARNINGS}"
echo "========================================="

if [ "$ERRORS" -gt 0 ]; then
    echo "校验未通过，请修复以上错误。"
    exit 1
else
    echo "校验通过！"
    exit 0
fi
