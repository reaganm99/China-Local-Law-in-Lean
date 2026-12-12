import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第二十条（节选）　相关行为人和责任人应当如实回答询问，
履行方式限定核对
-/
def check_3158c292a873_20 : Rule :=
  ⟨"相关行为人和责任人应当", "回答询问", .truthful, none⟩
theorem rule_3158c292a873_20 (e : Evidence) :
    review check_3158c292a873_20 e = .met ↔ fulfilled check_3158c292a873_20 e :=
  met_iff check_3158c292a873_20 e
example : tests check_3158c292a873_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
