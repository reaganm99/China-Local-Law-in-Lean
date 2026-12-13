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

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第三十二条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a497df2b440f_32 (published day : Nat) := reached published day
theorem rule_a497df2b440f_32 (published d later : Nat) (h : check_a497df2b440f_32 published d) (le : d ≤ later) :
    check_a497df2b440f_32 published later := reached_later h le
example : ¬ check_a497df2b440f_32 20240229 20240228 := by
  unfold check_a497df2b440f_32 reached
  decide
example : check_a497df2b440f_32 20240229 20240229 ∧ check_a497df2b440f_32 20240229 20240301 := by
  unfold check_a497df2b440f_32 reached
  decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第六十二条（节选）　本规则自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_64f67de40245_62 (published day : Nat) := reached published day
theorem rule_64f67de40245_62 (published d later : Nat) (h : check_64f67de40245_62 published d) (le : d ≤ later) :
    check_64f67de40245_62 published later := reached_later h le
example : ¬ check_64f67de40245_62 20240229 20240228 := by
  unfold check_64f67de40245_62 reached
  decide
example : check_64f67de40245_62 20240229 20240229 ∧ check_64f67de40245_62 20240229 20240301 := by
  unfold check_64f67de40245_62 reached
  decide

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第六十三条（节选）　本条例自2025年6月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_1dd3474418d0_63 := reached 20250601
theorem rule_1dd3474418d0_63 (d : Nat) (h : check_1dd3474418d0_63 d) (later : Nat) (le : d ≤ later) :
    check_1dd3474418d0_63 later := reached_later h le
example : ¬ check_1dd3474418d0_63 20250531 ∧ check_1dd3474418d0_63 20250601 := by
  unfold check_1dd3474418d0_63 reached
  decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第三十七条（节选）　本条例自2019年1月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_ce05725505c1_37 := reached 20190101
theorem rule_ce05725505c1_37 (d : Nat) (h : check_ce05725505c1_37 d) (later : Nat) (le : d ≤ later) :
    check_ce05725505c1_37 later := reached_later h le
example : ¬ check_ce05725505c1_37 20181231 ∧ check_ce05725505c1_37 20190101 := by
  unfold check_ce05725505c1_37 reached
  decide

end LocalLaw.Supplement
