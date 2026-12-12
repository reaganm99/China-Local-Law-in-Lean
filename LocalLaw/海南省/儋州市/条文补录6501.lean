import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第二十二条（节选）　违反本规定，采矿权人、非法开采行为人、历史遗留矿山生态修复项目承担单位不履行管护责任的，由自然资源主管部门责令限期改正；
明示承办与办理环节
-/
def check_8287cffa24ff_22 : Rule :=
  ⟨"违反本规定，采矿权人、非法开采行为人、历史遗留矿山生态修复项目承担单位不履行管护责任的，", false, .department, "自然资源主管部门", .order, "责令限期改正"⟩
theorem rule_8287cffa24ff_22 (e : Evidence) :
    review check_8287cffa24ff_22 e = .matched ↔ confirmed check_8287cffa24ff_22 e :=
  matched_iff check_8287cffa24ff_22 e
example : tests check_8287cffa24ff_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
