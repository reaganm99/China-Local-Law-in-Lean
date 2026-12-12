import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第十五条（节选）　乡土树种草种具体名录，由市人民政府组织自然资源、城镇绿化建设管理、林业部门编制、公布并适时更新。
明示承办与办理环节
-/
def check_861b96fa9ff0_15 : Rule :=
  ⟨"乡土树种草种具体名录，", false, .government, "市人民政府", .operation, "组织自然资源、城镇绿化建设管理、林业部门编制、公布并适时更新"⟩
theorem rule_861b96fa9ff0_15 (e : Evidence) :
    review check_861b96fa9ff0_15 e = .matched ↔ confirmed check_861b96fa9ff0_15 e :=
  matched_iff check_861b96fa9ff0_15 e
example : tests check_861b96fa9ff0_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
