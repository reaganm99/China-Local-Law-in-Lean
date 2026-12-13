import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第五十条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行本条例规定相关职责的，由其上级主管部门或者监察机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_da58e444018b_50 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行本条例规定相关职责的，由其上级主管部门或者监察机关责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_da58e444018b_50 (e : Evidence) :
    (review check_da58e444018b_50 e = .supervisorBranch ∨ review check_da58e444018b_50 e = .otherBranch) ↔
      identified check_da58e444018b_50 e :=
  identified_iff check_da58e444018b_50 e
example : tests check_da58e444018b_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
