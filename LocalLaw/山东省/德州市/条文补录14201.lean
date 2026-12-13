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

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第七十三条（节选）　本条例自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_36473c9b213a_73 (published day : Nat) := reached published day
theorem rule_36473c9b213a_73 (published d later : Nat) (h : check_36473c9b213a_73 published d) (le : d ≤ later) :
    check_36473c9b213a_73 published later := reached_later h le
example : ¬ check_36473c9b213a_73 20240229 20240228 := by
  unfold check_36473c9b213a_73 reached
  decide
example : check_36473c9b213a_73 20240229 20240229 ∧ check_36473c9b213a_73 20240229 20240301 := by
  unfold check_36473c9b213a_73 reached
  decide

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第二十六条（节选）　本条例自2022年5月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_5258097beab7_26 := reached 20220501
theorem rule_5258097beab7_26 (d : Nat) (h : check_5258097beab7_26 d) (later : Nat) (le : d ≤ later) :
    check_5258097beab7_26 later := reached_later h le
example : ¬ check_5258097beab7_26 20220430 ∧ check_5258097beab7_26 20220501 := by
  unfold check_5258097beab7_26 reached
  decide

end LocalLaw.Supplement
