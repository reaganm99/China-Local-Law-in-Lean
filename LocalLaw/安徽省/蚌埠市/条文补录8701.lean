import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二十九条（节选）　城市管理行政执法部门和有关行政管理部门指派或者不制止不具备法定行政执法资格的人员实施行政处罚的，由同级人民政府或者上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_4f39c0c07268_29 : Rule :=
  ⟨"城市管理行政执法部门和有关行政管理部门指派或者不制止不具备法定行政执法资格的人员实施行政处罚的，由同级人民政府或者上级主管部门责令改正；情节严重的，", none, "给予处分"⟩
theorem rule_4f39c0c07268_29 (e : Evidence) :
    (review check_4f39c0c07268_29 e = .supervisorBranch ∨ review check_4f39c0c07268_29 e = .otherBranch) ↔
      identified check_4f39c0c07268_29 e :=
  identified_iff check_4f39c0c07268_29 e
example : tests check_4f39c0c07268_29 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
