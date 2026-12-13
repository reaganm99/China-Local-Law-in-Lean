import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十六条（节选）　在供热期内供热设施发生故障，需要停热八小时以上的，供热企业应当及时通知热用户，
履行时间限定核对
-/
def check_787e04958ef7_26 : Rule :=
  ⟨"在供热期内供热设施发生故障，需要停热八小时以上的，供热企业应当", "通知热用户", .timely, none⟩
theorem rule_787e04958ef7_26 (e : Evidence) :
    review check_787e04958ef7_26 e = .met ↔ fulfilled check_787e04958ef7_26 e :=
  met_iff check_787e04958ef7_26 e
example : tests check_787e04958ef7_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
