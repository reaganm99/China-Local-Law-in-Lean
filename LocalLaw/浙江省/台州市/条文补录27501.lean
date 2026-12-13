import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第十三条（节选）　由县（市、区）人民政府农业农村部门确定并公布
原句承办机关与指定办理环节
-/
def check_de02767fde9a_13 : Rule :=
  ⟨"", false, .department, "县（市、区）人民政府农业农村部门", .decision, "确定并公布"⟩
theorem rule_de02767fde9a_13 (e : Evidence) :
    review check_de02767fde9a_13 e = .matched ↔ confirmed check_de02767fde9a_13 e :=
  matched_iff check_de02767fde9a_13 e
example : tests check_de02767fde9a_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
