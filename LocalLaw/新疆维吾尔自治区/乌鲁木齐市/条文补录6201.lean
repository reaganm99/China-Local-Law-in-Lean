import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二十一条（节选）　市人民代表大会和市人大常委会举行会议时，人大代表或者常务委员会组成人员，依照法律规定程序就五年规划、计划和预决算中的有关问题提出询问或者质询，受询问或者受质询的有关的政府部门必须及时给予答复。
履行时间限定核对
-/
def check_55f0e797b17b_21 : Rule :=
  ⟨"市人民代表大会和市人大常委会举行会议时，人大代表或者常务委员会组成人员，依照法律规定程序就五年规划、计划和预决算中的有关问题提出询问或者质询，受询问或者受质询的有关的政府部门必须", "给予答复", .timely, none⟩
theorem rule_55f0e797b17b_21 (e : Evidence) :
    review check_55f0e797b17b_21 e = .met ↔ fulfilled check_55f0e797b17b_21 e :=
  met_iff check_55f0e797b17b_21 e
example : tests check_55f0e797b17b_21 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十九条（节选）　司法机关对损害投资者和企业合法权益的职务犯罪案件，应当及时查处。
履行时间限定核对
-/
def check_55bb1cc815a9_49 : Rule :=
  ⟨"司法机关对损害投资者和企业合法权益的职务犯罪案件，应当", "查处", .timely, none⟩
theorem rule_55bb1cc815a9_49 (e : Evidence) :
    review check_55bb1cc815a9_49 e = .met ↔ fulfilled check_55bb1cc815a9_49 e :=
  met_iff check_55bb1cc815a9_49 e
example : tests check_55bb1cc815a9_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
