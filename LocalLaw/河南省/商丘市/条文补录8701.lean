import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第四十九条（节选）　市容环境卫生行政主管部门及其执法人员应当严格执法、公正执法、文明执法、廉洁执法，有下列情形之一的，由所在单位或者上级主管部门、政府法制机构、监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_a6c9aa1e22f1_49 : Rule :=
  ⟨"市容环境卫生行政主管部门及其执法人员应当严格执法、公正执法、文明执法、廉洁执法，有下列情形之一的，由所在单位或者上级主管部门、政府法制机构、监察机关责令改正，", none, "依法给予行政处分"⟩
theorem rule_a6c9aa1e22f1_49 (e : Evidence) :
    (review check_a6c9aa1e22f1_49 e = .supervisorBranch ∨ review check_a6c9aa1e22f1_49 e = .otherBranch) ↔
      identified check_a6c9aa1e22f1_49 e :=
  identified_iff check_a6c9aa1e22f1_49 e
example : tests check_a6c9aa1e22f1_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
