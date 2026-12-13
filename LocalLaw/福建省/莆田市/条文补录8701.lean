import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第三十条（节选）　违反本条例规定，国家机关及其工作人员有下列行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_d4e72af1d765_30 : Rule :=
  ⟨"违反本条例规定，国家机关及其工作人员有下列行为的，", none, "依法给予处分"⟩
theorem rule_d4e72af1d765_30 (e : Evidence) :
    (review check_d4e72af1d765_30 e = .supervisorBranch ∨ review check_d4e72af1d765_30 e = .otherBranch) ↔
      identified check_d4e72af1d765_30 e :=
  identified_iff check_d4e72af1d765_30 e
example : tests check_d4e72af1d765_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
