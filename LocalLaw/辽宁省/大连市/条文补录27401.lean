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

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十九条（节选）　本条例自2018年12月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e2dbbb55ca39_49 := reached 20181201
theorem rule_e2dbbb55ca39_49 (d : Nat) (h : check_e2dbbb55ca39_49 d) (later : Nat) (le : d ≤ later) :
    check_e2dbbb55ca39_49 later := reached_later h le
example : ¬ check_e2dbbb55ca39_49 20181130 ∧ check_e2dbbb55ca39_49 20181201 := by
  unfold check_e2dbbb55ca39_49 reached
  decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第六十二条（节选）　本条例自2021年7月1日起施行
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_d15e3820234d_62 := reached 20210701
theorem rule_d15e3820234d_62 (d : Nat) (h : check_d15e3820234d_62 d) (later : Nat) (le : d ≤ later) :
    check_d15e3820234d_62 later := reached_later h le
example : ¬ check_d15e3820234d_62 20210630 ∧ check_d15e3820234d_62 20210701 := by
  unfold check_d15e3820234d_62 reached
  decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第四十六条（节选）　本条例自2015年1月1日施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_282d85aeb833_46 := reached 20150101
theorem rule_282d85aeb833_46 (d : Nat) (h : check_282d85aeb833_46 d) (later : Nat) (le : d ≤ later) :
    check_282d85aeb833_46 later := reached_later h le
example : ¬ check_282d85aeb833_46 20141231 ∧ check_282d85aeb833_46 20150101 := by
  unfold check_282d85aeb833_46 reached
  decide

end LocalLaw.Supplement
