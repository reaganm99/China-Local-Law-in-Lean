import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第二十三条（节选）　对养老机构负有管理和监督职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_20d0fb88607a_23 : Rule :=
  ⟨"对养老机构负有管理和监督职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，", none, "依法给予处分"⟩
theorem rule_20d0fb88607a_23 (e : Evidence) :
    (review check_20d0fb88607a_23 e = .supervisorBranch ∨ review check_20d0fb88607a_23 e = .otherBranch) ↔
      identified check_20d0fb88607a_23 e :=
  identified_iff check_20d0fb88607a_23 e
example : tests check_20d0fb88607a_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
