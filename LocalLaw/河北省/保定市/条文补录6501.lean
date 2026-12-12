import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三十八条（节选）　违反本条例规定，工业遗产保护责任人不依法履行日常维护管理等保护责任的，由文物行政主管部门责令其限期改正。
明示承办与办理环节
-/
def check_0f896e9abd33_38 : Rule :=
  ⟨"违反本条例规定，工业遗产保护责任人不依法履行日常维护管理等保护责任的，", false, .department, "文物行政主管部门", .order, "责令其限期改正"⟩
theorem rule_0f896e9abd33_38 (e : Evidence) :
    review check_0f896e9abd33_38 e = .matched ↔ confirmed check_0f896e9abd33_38 e :=
  matched_iff check_0f896e9abd33_38 e
example : tests check_0f896e9abd33_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第十条（节选）　白石山景区建设项目的设计，应当由具备相应资质的设计单位承担。
明示承办与办理环节
-/
def check_0fd1376cb0b7_10 : Rule :=
  ⟨"白石山景区建设项目的设计，应当", false, .unit, "具备相应资质的设计单位", .operation, "承担"⟩
theorem rule_0fd1376cb0b7_10 (e : Evidence) :
    review check_0fd1376cb0b7_10 e = .matched ↔ confirmed check_0fd1376cb0b7_10 e :=
  matched_iff check_0fd1376cb0b7_10 e
example : tests check_0fd1376cb0b7_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第十一条（节选）　白石山景区建设项目的施工，应当由具备相应资质的施工单位承担。
明示承办与办理环节
-/
def check_0fd1376cb0b7_11 : Rule :=
  ⟨"白石山景区建设项目的施工，应当", false, .unit, "具备相应资质的施工单位", .operation, "承担"⟩
theorem rule_0fd1376cb0b7_11 (e : Evidence) :
    review check_0fd1376cb0b7_11 e = .matched ↔ confirmed check_0fd1376cb0b7_11 e :=
  matched_iff check_0fd1376cb0b7_11 e
example : tests check_0fd1376cb0b7_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第三十条（节选）　职业学校和企业骗取、套取政府职业教育产教融合奖励补助或者财政、金融、税收、用地等优惠的，由有关主管部门依法予以处理，
明示承办与办理环节
-/
def check_47a37fefe171_30 : Rule :=
  ⟨"职业学校和企业骗取、套取政府职业教育产教融合奖励补助或者财政、金融、税收、用地等优惠的，", false, .department, "有关主管部门", .response, "依法予以处理"⟩
theorem rule_47a37fefe171_30 (e : Evidence) :
    review check_47a37fefe171_30 e = .matched ↔ confirmed check_47a37fefe171_30 e :=
  matched_iff check_47a37fefe171_30 e
example : tests check_47a37fefe171_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
