import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第二十三条（节选）　城市道路路内停车泊位实行收费使用的，实行收支两条线管理，专项用于发展公共交通、消除交通安全隐患、交通科技创新等工作，其收取和使用情况应当每年向社会公布。
履行时间限定核对
-/
def check_e15bc0ea569d_23 : Rule :=
  ⟨"城市道路路内停车泊位实行收费使用的，实行收支两条线管理，专项用于发展公共交通、消除交通安全隐患、交通科技创新等工作，其收取和使用情况应当", "向社会公布", .annual, none⟩
theorem rule_e15bc0ea569d_23 (e : Evidence) :
    review check_e15bc0ea569d_23 e = .met ↔ fulfilled check_e15bc0ea569d_23 e :=
  met_iff check_e15bc0ea569d_23 e
example : tests check_e15bc0ea569d_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
