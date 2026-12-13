import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三十八条（节选）　国家工作人员在流域生态环境保护工作中违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_573fad5025a7_38 : Rule :=
  ⟨"国家工作人员在流域生态环境保护工作中违反本条例规定，有下列情形之一的，", none, "依法给予行政处分"⟩
theorem rule_573fad5025a7_38 (e : Evidence) :
    (review check_573fad5025a7_38 e = .supervisorBranch ∨ review check_573fad5025a7_38 e = .otherBranch) ↔
      identified check_573fad5025a7_38 e :=
  identified_iff check_573fad5025a7_38 e
example : tests check_573fad5025a7_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
