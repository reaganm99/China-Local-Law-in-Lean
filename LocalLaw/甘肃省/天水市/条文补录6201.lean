import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十五条（节选）　对危害伏羲文化文物保护单位安全、破坏伏羲文化文物保护单位历史风貌的建筑物、构筑物，市、县（区）人民政府应当及时调查处理，
履行时间限定核对
-/
def check_ca3df2e419b8_15 : Rule :=
  ⟨"对危害伏羲文化文物保护单位安全、破坏伏羲文化文物保护单位历史风貌的建筑物、构筑物，市、县（区）人民政府应当", "调查处理", .timely, none⟩
theorem rule_ca3df2e419b8_15 (e : Evidence) :
    review check_ca3df2e419b8_15 e = .met ↔ fulfilled check_ca3df2e419b8_15 e :=
  met_iff check_ca3df2e419b8_15 e
example : tests check_ca3df2e419b8_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
