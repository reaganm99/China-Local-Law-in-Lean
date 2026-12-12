import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第二十四条（节选）　道路停车泊位实行收费使用的，收入纳入政府非税管理，实行收支两条线，专项用于发展公共交通、消除交通安全隐患、治理交通拥堵、交通科技创新等工作，其收取和使用情况应当每年向社会公开。
履行时间限定核对
-/
def check_daadd49ada24_24 : Rule :=
  ⟨"道路停车泊位实行收费使用的，收入纳入政府非税管理，实行收支两条线，专项用于发展公共交通、消除交通安全隐患、治理交通拥堵、交通科技创新等工作，其收取和使用情况应当", "向社会公开", .annual, none⟩
theorem rule_daadd49ada24_24 (e : Evidence) :
    review check_daadd49ada24_24 e = .met ↔ fulfilled check_daadd49ada24_24 e :=
  met_iff check_daadd49ada24_24 e
example : tests check_daadd49ada24_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
