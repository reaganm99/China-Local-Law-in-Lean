import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十四条（节选）　州、县（市）人民政府水行政主管部门监测发现水功能区重点污染物排放总量超标、水质不达标，或者出现区域地下水水位明显下降等问题，应当及时报告本级人民政府，
履行时间限定核对
-/
def check_77c69c4c8cf1_44 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门监测发现水功能区重点污染物排放总量超标、水质不达标，或者出现区域地下水水位明显下降等问题，应当", "报告本级人民政府", .timely, none⟩
theorem rule_77c69c4c8cf1_44 (e : Evidence) :
    review check_77c69c4c8cf1_44 e = .met ↔ fulfilled check_77c69c4c8cf1_44 e :=
  met_iff check_77c69c4c8cf1_44 e
example : tests check_77c69c4c8cf1_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
