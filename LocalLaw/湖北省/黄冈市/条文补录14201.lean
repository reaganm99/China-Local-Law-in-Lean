import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_8d26e9c8970b_66 (published day : Nat) := reached published day
theorem rule_8d26e9c8970b_66 (published d later : Nat) (h : check_8d26e9c8970b_66 published d) (le : d ≤ later) :
    check_8d26e9c8970b_66 published later := reached_later h le
example : ¬ check_8d26e9c8970b_66 20240229 20240228 := by
  unfold check_8d26e9c8970b_66 reached
  decide
example : check_8d26e9c8970b_66 20240229 20240229 ∧ check_8d26e9c8970b_66 20240229 20240301 := by
  unfold check_8d26e9c8970b_66 reached
  decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第六十四条（节选）　本条例自2021年11月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_2fd93f15a258_64 := reached 20211101
theorem rule_2fd93f15a258_64 (d : Nat) (h : check_2fd93f15a258_64 d) (later : Nat) (le : d ≤ later) :
    check_2fd93f15a258_64 later := reached_later h le
example : ¬ check_2fd93f15a258_64 20211031 ∧ check_2fd93f15a258_64 20211101 := by
  unfold check_2fd93f15a258_64 reached
  decide

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第三十六条（节选）　本条例自2023年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_6d3924ce6023_36 := reached 20230101
theorem rule_6d3924ce6023_36 (d : Nat) (h : check_6d3924ce6023_36 d) (later : Nat) (le : d ≤ later) :
    check_6d3924ce6023_36 later := reached_later h le
example : ¬ check_6d3924ce6023_36 20221231 ∧ check_6d3924ce6023_36 20230101 := by
  unfold check_6d3924ce6023_36 reached
  decide

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第三十六条（节选）　本条例自2019年10月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4d5783b3d225_36 := reached 20191001
theorem rule_4d5783b3d225_36 (d : Nat) (h : check_4d5783b3d225_36 d) (later : Nat) (le : d ≤ later) :
    check_4d5783b3d225_36 later := reached_later h le
example : ¬ check_4d5783b3d225_36 20190930 ∧ check_4d5783b3d225_36 20191001 := by
  unfold check_4d5783b3d225_36 reached
  decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第二十九条（节选）　本条例自2018年2月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4b8fcd4debff_29 := reached 20180201
theorem rule_4b8fcd4debff_29 (d : Nat) (h : check_4b8fcd4debff_29 d) (later : Nat) (le : d ≤ later) :
    check_4b8fcd4debff_29 later := reached_later h le
example : ¬ check_4b8fcd4debff_29 20180131 ∧ check_4b8fcd4debff_29 20180201 := by
  unfold check_4b8fcd4debff_29 reached
  decide

end LocalLaw.Supplement
