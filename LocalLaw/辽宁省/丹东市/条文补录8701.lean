import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第四十条（节选）　承担文明行为促进工作职责的有关部门及其工作人员在文明行为促进工作中不履行职责的，按照管理权限由其工作人员所在单位、上级主管部门、监察机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2de90f02b8fc_40 : Rule :=
  ⟨"承担文明行为促进工作职责的有关部门及其工作人员在文明行为促进工作中不履行职责的，按照管理权限由其工作人员所在单位、上级主管部门、监察机关责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_2de90f02b8fc_40 (e : Evidence) :
    (review check_2de90f02b8fc_40 e = .supervisorBranch ∨ review check_2de90f02b8fc_40 e = .otherBranch) ↔
      identified check_2de90f02b8fc_40 e :=
  identified_iff check_2de90f02b8fc_40 e
example : tests check_2de90f02b8fc_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
