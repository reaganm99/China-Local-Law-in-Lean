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

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第三十三条（节选）　本办法自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_4f44749c8740_33 (published day : Nat) := reached published day
theorem rule_4f44749c8740_33 (published d later : Nat) (h : check_4f44749c8740_33 published d) (le : d ≤ later) :
    check_4f44749c8740_33 published later := reached_later h le
example : ¬ check_4f44749c8740_33 20240229 20240228 := by
  unfold check_4f44749c8740_33 reached
  decide
example : check_4f44749c8740_33 20240229 20240229 ∧ check_4f44749c8740_33 20240229 20240301 := by
  unfold check_4f44749c8740_33 reached
  decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第三十三条（节选）　本条例自2011年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_a3551adf0959_33 := reached 20110501
theorem rule_a3551adf0959_33 (d : Nat) (h : check_a3551adf0959_33 d) (later : Nat) (le : d ≤ later) :
    check_a3551adf0959_33 later := reached_later h le
example : ¬ check_a3551adf0959_33 20110430 ∧ check_a3551adf0959_33 20110501 := by
  unfold check_a3551adf0959_33 reached
  decide

end LocalLaw.Supplement
