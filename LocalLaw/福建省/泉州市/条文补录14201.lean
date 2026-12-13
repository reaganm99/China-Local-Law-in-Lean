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

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第六十六条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_b81f696610d8_66 (published day : Nat) := reached published day
theorem rule_b81f696610d8_66 (published d later : Nat) (h : check_b81f696610d8_66 published d) (le : d ≤ later) :
    check_b81f696610d8_66 published later := reached_later h le
example : ¬ check_b81f696610d8_66 20240229 20240228 := by
  unfold check_b81f696610d8_66 reached
  decide
example : check_b81f696610d8_66 20240229 20240229 ∧ check_b81f696610d8_66 20240229 20240301 := by
  unfold check_b81f696610d8_66 reached
  decide

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第三十七条（节选）　本条例自2018年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e0bd56d29013_37 := reached 20180101
theorem rule_e0bd56d29013_37 (d : Nat) (h : check_e0bd56d29013_37 d) (later : Nat) (le : d ≤ later) :
    check_e0bd56d29013_37 later := reached_later h le
example : ¬ check_e0bd56d29013_37 20171231 ∧ check_e0bd56d29013_37 20180101 := by
  unfold check_e0bd56d29013_37 reached
  decide

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第三十五条（节选）　本条例自2017年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_65606d3832da_35 := reached 20170101
theorem rule_65606d3832da_35 (d : Nat) (h : check_65606d3832da_35 d) (later : Nat) (le : d ≤ later) :
    check_65606d3832da_35 later := reached_later h le
example : ¬ check_65606d3832da_35 20161231 ∧ check_65606d3832da_35 20170101 := by
  unfold check_65606d3832da_35 reached
  decide

end LocalLaw.Supplement
