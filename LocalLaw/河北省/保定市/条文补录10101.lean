import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第三十七条（节选）　保护护城河、府河的河流走向，禁止河道填埋和污水排放，整治河道自然环境以及沿岸景观风貌。
单项禁止记录核对
-/
def check_58cdca8ade8f_37 : Rule :=
  ⟨"保护护城河、府河的河流走向，", ["禁止河道填埋和污水排放，整治河道自然环境以及沿岸景观风貌"]⟩
theorem rule_58cdca8ade8f_37 (e : Evidence) :
    (review check_58cdca8ade8f_37 e = .noneOccurred ↔
      check_58cdca8ade8f_37.prohibitions ≠ [] ∧ e.scope check_58cdca8ade8f_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_58cdca8ade8f_37.prohibitions, e.occurred s = .no) ∧
    (review check_58cdca8ade8f_37 e = .prohibitedSeen ↔
      check_58cdca8ade8f_37.prohibitions ≠ [] ∧ e.scope check_58cdca8ade8f_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_58cdca8ade8f_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_58cdca8ade8f_37 e
example : tests check_58cdca8ade8f_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第三十一条（节选）　经营快递业务的企业开展实名收寄、收寄验视工作时，寄件人拒绝提供身份信息、提供身份信息不实或者拒绝验视的，经营快递业务的企业不得收寄。
单项禁止记录核对
-/
def check_21a3c99fbc5d_31 : Rule :=
  ⟨"经营快递业务的企业开展实名收寄、收寄验视工作时，寄件人拒绝提供身份信息、提供身份信息不实或者拒绝验视的，经营快递业务的企业", ["不得收寄"]⟩
theorem rule_21a3c99fbc5d_31 (e : Evidence) :
    (review check_21a3c99fbc5d_31 e = .noneOccurred ↔
      check_21a3c99fbc5d_31.prohibitions ≠ [] ∧ e.scope check_21a3c99fbc5d_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_21a3c99fbc5d_31.prohibitions, e.occurred s = .no) ∧
    (review check_21a3c99fbc5d_31 e = .prohibitedSeen ↔
      check_21a3c99fbc5d_31.prohibitions ≠ [] ∧ e.scope check_21a3c99fbc5d_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_21a3c99fbc5d_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_21a3c99fbc5d_31 e
example : tests check_21a3c99fbc5d_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
