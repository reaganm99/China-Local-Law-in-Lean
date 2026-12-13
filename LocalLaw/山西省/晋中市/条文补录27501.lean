import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第十条（节选）　由市人民政府文物行政主管部门报送省人民政府文物行政主管部门
原句承办机关与指定办理环节
-/
def check_833689853cc3_10 : Rule :=
  ⟨"", false, .department, "市人民政府文物行政主管部门", .submission, "报送省人民政府文物行政主管部门"⟩
theorem rule_833689853cc3_10 (e : Evidence) :
    review check_833689853cc3_10 e = .matched ↔ confirmed check_833689853cc3_10 e :=
  matched_iff check_833689853cc3_10 e
example : tests check_833689853cc3_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
