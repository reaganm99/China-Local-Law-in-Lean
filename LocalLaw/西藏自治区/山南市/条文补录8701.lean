import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第十二条（节选）　林业草原主管部门或者相关部门未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3a5d26d120e7_12 : Rule :=
  ⟨"林业草原主管部门或者相关部门未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_3a5d26d120e7_12 (e : Evidence) :
    (review check_3a5d26d120e7_12 e = .supervisorBranch ∨ review check_3a5d26d120e7_12 e = .otherBranch) ↔
      identified check_3a5d26d120e7_12 e :=
  identified_iff check_3a5d26d120e7_12 e
example : tests check_3a5d26d120e7_12 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
