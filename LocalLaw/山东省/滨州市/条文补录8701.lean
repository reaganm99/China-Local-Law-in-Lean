import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第二十三条（节选）　相关部门及其工作人员不履行本规定有关职责，有下列情形之一的，由有权机关责令改正；情节严重的，对其直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_69cd73b828e4_23 : Rule :=
  ⟨"相关部门及其工作人员不履行本规定有关职责，有下列情形之一的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_69cd73b828e4_23 (e : Evidence) :
    (review check_69cd73b828e4_23 e = .supervisorBranch ∨ review check_69cd73b828e4_23 e = .otherBranch) ↔
      identified check_69cd73b828e4_23 e :=
  identified_iff check_69cd73b828e4_23 e
example : tests check_69cd73b828e4_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
