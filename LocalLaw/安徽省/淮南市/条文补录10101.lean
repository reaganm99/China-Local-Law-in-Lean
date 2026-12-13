import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十二条（节选）　中小学校教学区内不得新建与教学无关的建筑物、构筑物和其他设施，不得扩建、翻建教职工住宅，已建的教职工住宅应逐步迁出。
并列禁止记录核对
-/
def check_e1c557807f48_12 : Rule :=
  ⟨"中小学校教学区内", ["不得新建与教学无关的建筑物、构筑物和其他设施", "不得扩建、翻建教职工住宅，已建的教职工住宅应逐步迁出"]⟩
theorem rule_e1c557807f48_12 (e : Evidence) :
    (review check_e1c557807f48_12 e = .noneOccurred ↔
      check_e1c557807f48_12.prohibitions ≠ [] ∧ e.scope check_e1c557807f48_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e1c557807f48_12.prohibitions, e.occurred s = .no) ∧
    (review check_e1c557807f48_12 e = .prohibitedSeen ↔
      check_e1c557807f48_12.prohibitions ≠ [] ∧ e.scope check_e1c557807f48_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e1c557807f48_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_e1c557807f48_12 e
example : tests check_e1c557807f48_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
