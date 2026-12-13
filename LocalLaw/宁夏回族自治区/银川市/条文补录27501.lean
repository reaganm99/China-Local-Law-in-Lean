import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第四十一条（节选）　由市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门或者规划主管部门组织强制拆除
原句承办机关与指定办理环节
-/
def check_eb1a1ed4a351_41 : Rule :=
  ⟨"", false, .government, "市城市管理部门、县（市）人民政府", .operation, "负责户外广告设施设置管理的部门或者规划主管部门组织强制拆除"⟩
theorem rule_eb1a1ed4a351_41 (e : Evidence) :
    review check_eb1a1ed4a351_41 e = .matched ↔ confirmed check_eb1a1ed4a351_41 e :=
  matched_iff check_eb1a1ed4a351_41 e
example : tests check_eb1a1ed4a351_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
