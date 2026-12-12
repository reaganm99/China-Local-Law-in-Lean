import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第五十四条（节选）　常务委员会通过的决议、决定和经省人民代表大会常务委员会批准的地方性法规及其说明、修改情况的汇报、审议结果报告，人事任免事项，发布的公告等，应当及时在常务委员会公报和黑河日报上刊载，
履行时间限定核对
-/
def check_b1cd00625b3f_54 : Rule :=
  ⟨"常务委员会通过的决议、决定和经省人民代表大会常务委员会批准的地方性法规及其说明、修改情况的汇报、审议结果报告，人事任免事项，发布的公告等，应当", "在常务委员会公报和黑河日报上刊载", .timely, none⟩
theorem rule_b1cd00625b3f_54 (e : Evidence) :
    review check_b1cd00625b3f_54 e = .met ↔ fulfilled check_b1cd00625b3f_54 e :=
  met_iff check_b1cd00625b3f_54 e
example : tests check_b1cd00625b3f_54 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
