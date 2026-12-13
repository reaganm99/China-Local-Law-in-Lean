import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第六十二条（节选）　违反本条例规定，养老服务相关管理部门及其工作人员未依法履行监督管理职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由上级主管部门或者其所在单位责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9f28d338bd12_62 : Rule :=
  ⟨"违反本条例规定，养老服务相关管理部门及其工作人员未依法履行监督管理职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由上级主管部门或者其所在单位责令改正，", none, "依法给予处分"⟩
theorem rule_9f28d338bd12_62 (e : Evidence) :
    (review check_9f28d338bd12_62 e = .supervisorBranch ∨ review check_9f28d338bd12_62 e = .otherBranch) ↔
      identified check_9f28d338bd12_62 e :=
  identified_iff check_9f28d338bd12_62 e
example : tests check_9f28d338bd12_62 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
