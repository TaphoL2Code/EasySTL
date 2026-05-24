# 使用AI+脚本生成项目结构，非常方便
# 项目根目录名
$Root = "EasySTL"

# 创建目录
$Dirs = @(
    "include\mystl",
    "tests",
    "examples"
)
foreach ($d in $Dirs) {
    New-Item -Path "$Root\$d" -ItemType Directory -Force | Out-Null
}

# 头文件列表
$Headers = @(
    "vector", "list", "deque", "hashtable", "rb_tree",
    "set", "unordered_set", "multiset", "map", "unordered_map",
    "multimap", "stack", "queue", "priority_queue",
    "algorithm", "utility", "iterator", "functional", "allocator"
)
foreach ($h in $Headers) {
    New-Item -Path "$Root\include\mystl\$h.hpp" -ItemType File -Force | Out-Null
}

# 测试文件列表
$Tests = @(
    "test_vector", "test_list", "test_deque", "test_hashtable",
    "test_rb_tree", "test_set", "test_unordered_set", "test_multiset",
    "test_map", "test_unordered_map", "test_multimap",
    "test_stack", "test_queue", "test_priority_queue"
)
foreach ($t in $Tests) {
    New-Item -Path "$Root\tests\$t.cpp" -ItemType File -Force | Out-Null
}

# 示例文件和 README
New-Item -Path "$Root\examples\demo_all.cpp" -ItemType File -Force | Out-Null
New-Item -Path "$Root\README.md" -ItemType File -Force | Out-Null

Write-Host "项目结构已生成在 .\$Root"