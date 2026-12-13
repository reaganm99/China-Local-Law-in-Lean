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

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第三十七条（节选）　本条例自2022年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_fdcc39418e9d_37 := reached 20220601
theorem rule_fdcc39418e9d_37 (d : Nat) (h : check_fdcc39418e9d_37 d) (later : Nat) (le : d ≤ later) :
    check_fdcc39418e9d_37 later := reached_later h le
example : ¬ check_fdcc39418e9d_37 20220531 ∧ check_fdcc39418e9d_37 20220601 := by
  unfold check_fdcc39418e9d_37 reached
  decide

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第四十六条（节选）　本条例自2018年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ee089d6b8452_46 := reached 20180501
theorem rule_ee089d6b8452_46 (d : Nat) (h : check_ee089d6b8452_46 d) (later : Nat) (le : d ≤ later) :
    check_ee089d6b8452_46 later := reached_later h le
example : ¬ check_ee089d6b8452_46 20180430 ∧ check_ee089d6b8452_46 20180501 := by
  unfold check_ee089d6b8452_46 reached
  decide

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第十七条（节选）　本规定自2023年1月1日起实施。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_c07b507d3d43_17 := reached 20230101
theorem rule_c07b507d3d43_17 (d : Nat) (h : check_c07b507d3d43_17 d) (later : Nat) (le : d ≤ later) :
    check_c07b507d3d43_17 later := reached_later h le
example : ¬ check_c07b507d3d43_17 20221231 ∧ check_c07b507d3d43_17 20230101 := by
  unfold check_c07b507d3d43_17 reached
  decide

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第七十五条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_625dff11d637_75 (published day : Nat) := reached published day
theorem rule_625dff11d637_75 (published d later : Nat) (h : check_625dff11d637_75 published d) (le : d ≤ later) :
    check_625dff11d637_75 published later := reached_later h le
example : ¬ check_625dff11d637_75 20240229 20240228 := by
  unfold check_625dff11d637_75 reached
  decide
example : check_625dff11d637_75 20240229 20240229 ∧ check_625dff11d637_75 20240229 20240301 := by
  unfold check_625dff11d637_75 reached
  decide

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第三十九条（节选）　本条例自2017年8月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_eea38aadb2d2_39 := reached 20170801
theorem rule_eea38aadb2d2_39 (d : Nat) (h : check_eea38aadb2d2_39 d) (later : Nat) (le : d ≤ later) :
    check_eea38aadb2d2_39 later := reached_later h le
example : ¬ check_eea38aadb2d2_39 20170731 ∧ check_eea38aadb2d2_39 20170801 := by
  unfold check_eea38aadb2d2_39 reached
  decide

end LocalLaw.Supplement
