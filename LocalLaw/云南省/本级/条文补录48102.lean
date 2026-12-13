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

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
归档原文节选
第二十条　罚敖全部缴同级地方财政。
归档中的“罚敖”按体育主管部门所载文本第二十条对照为罚款。仅在本条罚款成立且金额已知时，检查全部缴同级地方财政的两个条件。
对照材料 https://www.sport.gov.cn/gdnps/files/c25525205/25525217.pdf#page=4
-/
def check_700b1c6fe47b_20 (fine paid : Nat) (sameLevelLocalTreasury : Bool) : Prop :=
  paid = fine ∧ sameLevelLocalTreasury = true

theorem rule_700b1c6fe47b_20 (fine paid : Nat) (sameLevelLocalTreasury : Bool) :
    check_700b1c6fe47b_20 fine paid sameLevelLocalTreasury →
    (paid < fine ∨ sameLevelLocalTreasury = false) → False := by
  rintro ⟨amount, recipient⟩ (short | wrong)
  · exact (Nat.ne_of_lt short) amount
  · simp [recipient] at wrong

example : check_700b1c6fe47b_20 100 100 true := by unfold check_700b1c6fe47b_20; decide
example : ¬ check_700b1c6fe47b_20 100 99 true := by unfold check_700b1c6fe47b_20; decide
example : ¬ check_700b1c6fe47b_20 100 100 false := by unfold check_700b1c6fe47b_20; decide

end LocalLaw.Supplement
