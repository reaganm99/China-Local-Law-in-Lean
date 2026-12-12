import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第三十条（节选）　宠物在城市道路和公共场所产生粪便的，饲养人应当及时清除。
履行时间限定核对
-/
def check_ce749d8b58c7_30 : Rule :=
  ⟨"宠物在城市道路和公共场所产生粪便的，饲养人应当", "清除", .timely, none⟩
theorem rule_ce749d8b58c7_30 (e : Evidence) :
    review check_ce749d8b58c7_30 e = .met ↔ fulfilled check_ce749d8b58c7_30 e :=
  met_iff check_ce749d8b58c7_30 e
example : tests check_ce749d8b58c7_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
