# MySTL —— 手把手实现 STL 容器与算法

**MySTL** 是一个用于学习 C++ 模板、数据结构和算法的教学项目。  
本项目手动实现了 C++ 标准库中的常用容器、适配器和算法，所有组件均位于命名空间 `mystl` 下，采用头文件模板实现，无需单独编译链接。

---

## ✨ 已实现组件（按课程顺序）

### 底层数据结构
- `vector` – 动态数组，支持随机访问与自动扩容  
- `list` – 双向链表，支持 O(1) 插入/删除  
- `deque` – 双端队列，分段连续空间，支持首尾快速插入/删除  
- `hashtable` – 哈希表（拉链法），作为无序容器底层  
- `rb_tree` – 红黑树，作为有序容器底层  

### 有序容器（基于红黑树）
- `set` – 有序集合，唯一键  
- `multiset` – 有序多重集合，允许重复键  
- `map` – 有序映射，唯一键值对  
- `multimap` – 有序多重映射，允许重复键值对  

### 无序容器（基于哈希表）
- `unordered_set` – 无序集合，唯一键  
- `unordered_map` – 无序映射，唯一键值对  

### 容器适配器
- `stack` – 栈，LIFO  
- `queue` – 队列，FIFO  
- `priority_queue` – 优先队列（堆实现）  

### 支撑工具
- `utility` – `pair`、`move`、`forward` 等基础工具  
- `iterator` – 迭代器标签与 traits  
- `functional` – 函数对象（`less`、`greater`、`hash` 等）  
- `algorithm` – 通用算法（`swap`、`copy`、堆操作等）  
- `allocator` – 空间配置器（可选）  