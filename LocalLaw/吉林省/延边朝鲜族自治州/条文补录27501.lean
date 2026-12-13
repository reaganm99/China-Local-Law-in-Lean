import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二十八条（节选）　由县（市）农业农村主管部门责令改正
原句承办机关与指定办理环节
-/
def check_bac08cd5f46c_28 : Rule :=
  ⟨"", false, .department, "县（市）农业农村主管部门", .order, "责令改正"⟩
theorem rule_bac08cd5f46c_28 (e : Evidence) :
    review check_bac08cd5f46c_28 e = .matched ↔ confirmed check_bac08cd5f46c_28 e :=
  matched_iff check_bac08cd5f46c_28 e
example : tests check_bac08cd5f46c_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
