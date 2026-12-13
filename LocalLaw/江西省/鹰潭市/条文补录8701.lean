import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十八条（节选）　违反本条例规定，无法定事由拒不将业务信息系统向智慧城市云数据中心迁移、或者拒不接入公共信息交换平台的，由有关部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员，由有关部门按照管理权限依法给予处分。
处分对象及实施权限核对
-/
def check_bc6261e59dc5_48 : Rule :=
  ⟨"违反本条例规定，无法定事由拒不将业务信息系统向智慧城市云数据中心迁移、或者拒不接入公共信息交换平台的，由有关部门责令改正；拒不改正的，", some "由有关部门", "按照管理权限依法给予处分"⟩
theorem rule_bc6261e59dc5_48 (e : Evidence) :
    (review check_bc6261e59dc5_48 e = .supervisorBranch ∨ review check_bc6261e59dc5_48 e = .otherBranch) ↔
      identified check_bc6261e59dc5_48 e :=
  identified_iff check_bc6261e59dc5_48 e
example : tests check_bc6261e59dc5_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

end LocalLaw.Supplement
