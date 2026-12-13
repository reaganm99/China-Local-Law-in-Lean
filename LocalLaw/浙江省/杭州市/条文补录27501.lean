import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第二十六条（节选）　由市人民政府另行规定
原句承办机关与指定办理环节
-/
def check_b9024af08017_26 : Rule :=
  ⟨"", false, .government, "市人民政府", .decision, "另行规定"⟩
theorem rule_b9024af08017_26 (e : Evidence) :
    review check_b9024af08017_26 e = .matched ↔ confirmed check_b9024af08017_26 e :=
  matched_iff check_b9024af08017_26 e
example : tests check_b9024af08017_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第八条（节选）　由市人民政府制定
原句承办机关与指定办理环节
-/
def check_75bf4d77c42c_8 : Rule :=
  ⟨"", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_75bf4d77c42c_8 (e : Evidence) :
    review check_75bf4d77c42c_8 e = .matched ↔ confirmed check_75bf4d77c42c_8 e :=
  matched_iff check_75bf4d77c42c_8 e
example : tests check_75bf4d77c42c_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
