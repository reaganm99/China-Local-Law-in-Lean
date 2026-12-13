import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四十条（节选）　有下列行为之一的，依法由行政主管部门和监察部门对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_008e04bcb31b_40 : Rule :=
  ⟨"有下列行为之一的，依法由行政主管部门和监察部门", none, "依法给予处分"⟩
theorem rule_008e04bcb31b_40 (e : Evidence) :
    (review check_008e04bcb31b_40 e = .supervisorBranch ∨ review check_008e04bcb31b_40 e = .otherBranch) ↔
      identified check_008e04bcb31b_40 e :=
  identified_iff check_008e04bcb31b_40 e
example : tests check_008e04bcb31b_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
