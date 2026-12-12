import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十条（节选）　广播、电视、报纸、互联网、移动通信等媒体应当及时、准确地向社会发布气象主管机构所属气象台站提供的适时灾害性天气预报和气象灾害预警信号。
履行双限定核对
-/
def check_a57559c58517_10 : Rule :=
  ⟨"广播、电视、报纸、互联网、移动通信等媒体应当", "地向社会发布气象主管机构所属气象台站提供的适时灾害性天气预报和气象灾害预警信号", .timely, (some .accurate)⟩
theorem rule_a57559c58517_10 (e : Evidence) :
    review check_a57559c58517_10 e = .met ↔ fulfilled check_a57559c58517_10 e :=
  met_iff check_a57559c58517_10 e
example : tests check_a57559c58517_10 =
    [.met, .wrongPrimary, .pending, .wrongAdditional, .pending, .bothWrong, .wrongAdditional,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
