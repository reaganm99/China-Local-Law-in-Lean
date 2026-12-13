import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第三十二条（节选）　由省级人民政府卫生健康主管部门组织实施
原句承办机关与指定办理环节
-/
def check_f605177db084_32 : Rule :=
  ⟨"", false, .department, "省级人民政府卫生健康主管部门", .operation, "组织实施"⟩
theorem rule_f605177db084_32 (e : Evidence) :
    review check_f605177db084_32 e = .matched ↔ confirmed check_f605177db084_32 e :=
  matched_iff check_f605177db084_32 e
example : tests check_f605177db084_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
