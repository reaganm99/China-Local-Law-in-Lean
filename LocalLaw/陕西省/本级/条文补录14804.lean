import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十五条（节选）　质询案由大会主席团决定在主席团会议、大会全体会议、有关专门委员会会议或者代表团会议上，
明示承办与办理环节
-/
def check_b2b4f1052571_15 : Rule :=
  ⟨"质询案", false, .presidium, "大会主席团", .decision, "决定在主席团会议、大会全体会议、有关专门委员会会议或者代表团会议上"⟩
theorem rule_b2b4f1052571_15 (e : Evidence) :
    review check_b2b4f1052571_15 e = .matched ↔ confirmed check_b2b4f1052571_15 e :=
  matched_iff check_b2b4f1052571_15 e
example : tests check_b2b4f1052571_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第二十条（节选）　各级人民政府统计机构和业务主管部门的统计人员，参与伪造、篡改统计资料的，由县级以上人民政府统计机构予以通报批评，
明示承办与办理环节
-/
def check_6130e969ab9d_20 : Rule :=
  ⟨"各级人民政府统计机构和业务主管部门的统计人员，参与伪造、篡改统计资料的，", false, .agency, "县级以上人民政府统计机构", .publication, "予以通报批评"⟩
theorem rule_6130e969ab9d_20 (e : Evidence) :
    review check_6130e969ab9d_20 e = .matched ↔ confirmed check_6130e969ab9d_20 e :=
  matched_iff check_6130e969ab9d_20 e
example : tests check_6130e969ab9d_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
