import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第十七条（节选）　发现破损、移位、丢失或者其他安全隐患的，所有权人或者管理人应当立即按照规定设置警示标识，
履行时间限定核对
-/
def check_e4c724de63d9_17 : Rule :=
  ⟨"发现破损、移位、丢失或者其他安全隐患的，所有权人或者管理人应当", "按照规定设置警示标识", .immediate, none⟩
theorem rule_e4c724de63d9_17 (e : Evidence) :
    review check_e4c724de63d9_17 e = .met ↔ fulfilled check_e4c724de63d9_17 e :=
  met_iff check_e4c724de63d9_17 e
example : tests check_e4c724de63d9_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
