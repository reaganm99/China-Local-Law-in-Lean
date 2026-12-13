import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第三十条（节选）　河道管理范围内，不得新规划城镇建设用地、设立新的村庄或者居住点，不得新划定永久基本农田、林地，不得新开垦荒地、新建生产堤。
并列禁止记录核对
-/
def check_ade3587b5d82_30 : Rule :=
  ⟨"河道管理范围内，", ["不得新规划城镇建设用地、设立新的村庄或者居住点", "不得新划定永久基本农田、林地", "不得新开垦荒地、新建生产堤"]⟩
theorem rule_ade3587b5d82_30 (e : Evidence) :
    (review check_ade3587b5d82_30 e = .noneOccurred ↔
      check_ade3587b5d82_30.prohibitions ≠ [] ∧ e.scope check_ade3587b5d82_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ade3587b5d82_30.prohibitions, e.occurred s = .no) ∧
    (review check_ade3587b5d82_30 e = .prohibitedSeen ↔
      check_ade3587b5d82_30.prohibitions ≠ [] ∧ e.scope check_ade3587b5d82_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ade3587b5d82_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_ade3587b5d82_30 e
example : tests check_ade3587b5d82_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十五条（节选）　在雨水、污水分流区域，任何单位和个人不得将污水排入雨水管网，不得将雨水管网、污水管网相互混接。
并列禁止记录核对
-/
def check_64efa20cae60_25 : Rule :=
  ⟨"在雨水、污水分流区域，任何单位和个人", ["不得将污水排入雨水管网", "不得将雨水管网、污水管网相互混接"]⟩
theorem rule_64efa20cae60_25 (e : Evidence) :
    (review check_64efa20cae60_25 e = .noneOccurred ↔
      check_64efa20cae60_25.prohibitions ≠ [] ∧ e.scope check_64efa20cae60_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_64efa20cae60_25.prohibitions, e.occurred s = .no) ∧
    (review check_64efa20cae60_25 e = .prohibitedSeen ↔
      check_64efa20cae60_25.prohibitions ≠ [] ∧ e.scope check_64efa20cae60_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_64efa20cae60_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_64efa20cae60_25 e
example : tests check_64efa20cae60_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
