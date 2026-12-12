import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会制定的法规，有下列情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会，可以向市人民代表大会常务委员会书面提出立法解释要求：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用依据的。
列举情形择一核对
-/
def check_ff67299ea24b_47 : Rule := ⟨"市人民代表大会及其常务委员会制定的法规，有", "下列情形之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会，可以向市人民代表大会常务委员会书面提出立法解释要求",
    "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用依据的", [], none⟩
theorem rule_ff67299ea24b_47 (e : Evidence) :
    review check_ff67299ea24b_47 e = .triggered ↔ hit check_ff67299ea24b_47 e :=
  hit_iff check_ff67299ea24b_47 e
example : tests check_ff67299ea24b_47 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十四条（节选）　规章有下列情形之一的，市人民政府应当修改或者废止；对不予修改或者废止的，市人民代表大会常务委员会有权予以撤销：（一）超越权限的；（二）违反上位法规定的；（三）违反法定程序的。
列举情形择一核对
-/
def check_ff67299ea24b_54 : Rule := ⟨"规章有", "下列情形之一的，市人民政府应当修改或者废止；对不予修改或者废止的，市人民代表大会常务委员会有权予以撤销",
    "超越权限的", "违反上位法规定的", ["违反法定程序的"], none⟩
theorem rule_ff67299ea24b_54 (e : Evidence) :
    review check_ff67299ea24b_54 e = .triggered ↔ hit check_ff67299ea24b_54 e :=
  hit_iff check_ff67299ea24b_54 e
example : tests check_ff67299ea24b_54 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
