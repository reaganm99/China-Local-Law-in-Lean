import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四十七条（节选）　机动车维修经营者不得承修已报废的机动车，不得擅自改装机动车，不得利用配件拼装机动车。
并列禁止记录核对
-/
def check_36842c2a0965_47 : Rule :=
  ⟨"机动车维修经营者", ["不得承修已报废的机动车", "不得擅自改装机动车", "不得利用配件拼装机动车"]⟩
theorem rule_36842c2a0965_47 (e : Evidence) :
    (review check_36842c2a0965_47 e = .noneOccurred ↔
      check_36842c2a0965_47.prohibitions ≠ [] ∧ e.scope check_36842c2a0965_47.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_36842c2a0965_47.prohibitions, e.occurred s = .no) ∧
    (review check_36842c2a0965_47 e = .prohibitedSeen ↔
      check_36842c2a0965_47.prohibitions ≠ [] ∧ e.scope check_36842c2a0965_47.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_36842c2a0965_47.prohibitions, e.occurred s = .yes) :=
  outcomes check_36842c2a0965_47 e
example : tests check_36842c2a0965_47 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
