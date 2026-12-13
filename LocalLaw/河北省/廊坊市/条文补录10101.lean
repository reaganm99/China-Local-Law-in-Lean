import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十二条（节选）　本市行政区域内鼓励秸秆肥料化、饲料化、能源化、基料化、原料化利用，全面禁止露天焚烧秸秆、落叶、枯草、垃圾等产生烟尘污染的物质，逐步建立秸秆收集储运体系。
单项禁止记录核对
-/
def check_e3cf3aa6b199_12 : Rule :=
  ⟨"本市行政区域内鼓励秸秆肥料化、饲料化、能源化、基料化、原料化利用，全面", ["禁止露天焚烧秸秆、落叶、枯草、垃圾等产生烟尘污染的物质，逐步建立秸秆收集储运体系"]⟩
theorem rule_e3cf3aa6b199_12 (e : Evidence) :
    (review check_e3cf3aa6b199_12 e = .noneOccurred ↔
      check_e3cf3aa6b199_12.prohibitions ≠ [] ∧ e.scope check_e3cf3aa6b199_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e3cf3aa6b199_12.prohibitions, e.occurred s = .no) ∧
    (review check_e3cf3aa6b199_12 e = .prohibitedSeen ↔
      check_e3cf3aa6b199_12.prohibitions ≠ [] ∧ e.scope check_e3cf3aa6b199_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e3cf3aa6b199_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_e3cf3aa6b199_12 e
example : tests check_e3cf3aa6b199_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
