import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第十一条（节选）　报刊、广播、电视、网络等媒体以及通信运行企业应当及时、准确播发当地气象台站提供的适时灾害性天气预报和气象灾害预警信号，
履行双限定核对
-/
def check_b17968234f49_11 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体以及通信运行企业应当", "播发当地气象台站提供的适时灾害性天气预报和气象灾害预警信号", .timely, (some .accurate)⟩
theorem rule_b17968234f49_11 (e : Evidence) :
    review check_b17968234f49_11 e = .met ↔ fulfilled check_b17968234f49_11 e :=
  met_iff check_b17968234f49_11 e
example : tests check_b17968234f49_11 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
