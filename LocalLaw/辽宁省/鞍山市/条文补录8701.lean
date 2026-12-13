import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第四十三条（节选）　违反本条例的规定，市管理中心向他人提供担保的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_ed219cc9e0fa_43 : Rule :=
  ⟨"违反本条例的规定，市管理中心向他人提供担保的，", none, "依法给予行政处分"⟩
theorem rule_ed219cc9e0fa_43 (e : Evidence) :
    (review check_ed219cc9e0fa_43 e = .supervisorBranch ∨ review check_ed219cc9e0fa_43 e = .otherBranch) ↔
      identified check_ed219cc9e0fa_43 e :=
  identified_iff check_ed219cc9e0fa_43 e
example : tests check_ed219cc9e0fa_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
