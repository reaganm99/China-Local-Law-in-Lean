import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十三条（节选）　经营者不得伪造、涂改、转让、出租、出借营业执照或者许可证，不得擅自改变经营范围或者经营方式。
并列禁止记录核对
-/
def check_301cf70e3713_23 : Rule :=
  ⟨"经营者", ["不得伪造、涂改、转让、出租、出借营业执照或者许可证", "不得擅自改变经营范围或者经营方式"]⟩
theorem rule_301cf70e3713_23 (e : Evidence) :
    (review check_301cf70e3713_23 e = .noneOccurred ↔
      check_301cf70e3713_23.prohibitions ≠ [] ∧ e.scope check_301cf70e3713_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_301cf70e3713_23.prohibitions, e.occurred s = .no) ∧
    (review check_301cf70e3713_23 e = .prohibitedSeen ↔
      check_301cf70e3713_23.prohibitions ≠ [] ∧ e.scope check_301cf70e3713_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_301cf70e3713_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_301cf70e3713_23 e
example : tests check_301cf70e3713_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第十九条（节选）　征收和管理政府非税收入所发生的成本和费用，纳入部门预算或者财政专户核定管理，不得直接在非税收入中按比例计提。
单项禁止记录核对
-/
def check_020f70037f84_19 : Rule :=
  ⟨"征收和管理政府非税收入所发生的成本和费用，纳入部门预算或者财政专户核定管理，", ["不得直接在非税收入中按比例计提"]⟩
theorem rule_020f70037f84_19 (e : Evidence) :
    (review check_020f70037f84_19 e = .noneOccurred ↔
      check_020f70037f84_19.prohibitions ≠ [] ∧ e.scope check_020f70037f84_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_020f70037f84_19.prohibitions, e.occurred s = .no) ∧
    (review check_020f70037f84_19 e = .prohibitedSeen ↔
      check_020f70037f84_19.prohibitions ≠ [] ∧ e.scope check_020f70037f84_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_020f70037f84_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_020f70037f84_19 e
example : tests check_020f70037f84_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
