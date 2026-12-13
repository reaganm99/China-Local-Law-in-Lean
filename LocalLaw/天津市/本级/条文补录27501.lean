import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十一条（节选）　由区气象主管机构组织建设
原句承办机关与指定办理环节
-/
def check_f6cb13ad1e55_11 : Rule :=
  ⟨"", false, .agency, "区气象主管机构", .operation, "组织建设"⟩
theorem rule_f6cb13ad1e55_11 (e : Evidence) :
    review check_f6cb13ad1e55_11 e = .matched ↔ confirmed check_f6cb13ad1e55_11 e :=
  matched_iff check_f6cb13ad1e55_11 e
example : tests check_f6cb13ad1e55_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十九条（节选）　由驻地区人民代表大会常务委员会决定
原句承办机关与指定办理环节
-/
def check_6c08b68ed8d9_19 : Rule :=
  ⟨"", false, .standing, "驻地区人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_6c08b68ed8d9_19 (e : Evidence) :
    review check_6c08b68ed8d9_19 e = .matched ↔ confirmed check_6c08b68ed8d9_19 e :=
  matched_iff check_6c08b68ed8d9_19 e
example : tests check_6c08b68ed8d9_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十一条（节选）　由市农业、林业主管部门发布公告
原句承办机关与指定办理环节
-/
def check_cde4d7109e23_21 : Rule :=
  ⟨"", false, .department, "市农业、林业主管部门", .publication, "发布公告"⟩
theorem rule_cde4d7109e23_21 (e : Evidence) :
    review check_cde4d7109e23_21 e = .matched ↔ confirmed check_cde4d7109e23_21 e :=
  matched_iff check_cde4d7109e23_21 e
example : tests check_cde4d7109e23_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
