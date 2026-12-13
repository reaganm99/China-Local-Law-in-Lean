import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第五十二条（节选）　司法机关对涉及行政机关和司法机关工作人员损害投资者和企业合法权益的职务犯罪案件，应当及时查处。
履行时间限定核对
-/
def check_f9422a839238_52 : Rule :=
  ⟨"司法机关对涉及行政机关和司法机关工作人员损害投资者和企业合法权益的职务犯罪案件，应当", "查处", .timely, none⟩
theorem rule_f9422a839238_52 (e : Evidence) :
    review check_f9422a839238_52 e = .met ↔ fulfilled check_f9422a839238_52 e :=
  met_iff check_f9422a839238_52 e
example : tests check_f9422a839238_52 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
