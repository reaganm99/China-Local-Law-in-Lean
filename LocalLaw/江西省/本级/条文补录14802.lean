import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第六十二条（节选）　确需采取财产性强制措施的，相对人依法提供财产反担保的，司法机关应当及时予以解除。
履行时间限定核对
-/
def check_abfeea60a4d5_62 : Rule :=
  ⟨"确需采取财产性强制措施的，相对人依法提供财产反担保的，司法机关应当", "予以解除", .timely, none⟩
theorem rule_abfeea60a4d5_62 (e : Evidence) :
    review check_abfeea60a4d5_62 e = .met ↔ fulfilled check_abfeea60a4d5_62 e :=
  met_iff check_abfeea60a4d5_62 e
example : tests check_abfeea60a4d5_62 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
