import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十九条（节选）　违反本条例规定，市、县（市、区）人民政府相关部门未按照保护规划的要求或者未按照法定程序履行本条例规定的审批职责的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_32044757cabb_29 : Rule :=
  ⟨"违反本条例规定，市、县（市、区）人民政府相关部门未按照保护规划的要求或者未按照法定程序履行本条例规定的审批职责的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_32044757cabb_29 (e : Evidence) :
    (review check_32044757cabb_29 e = .supervisorBranch ∨ review check_32044757cabb_29 e = .otherBranch) ↔
      identified check_32044757cabb_29 e :=
  identified_iff check_32044757cabb_29 e
example : tests check_32044757cabb_29 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
