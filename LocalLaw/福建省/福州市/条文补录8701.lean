import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第四十一条（节选）　违反本条例第二十八条第二款规定，未按照程序审批的，依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_25f57fdafde8_41 : Rule :=
  ⟨"违反本条例第二十八条第二款规定，未按照程序审批的，依法", none, "给予处分"⟩
theorem rule_25f57fdafde8_41 (e : Evidence) :
    (review check_25f57fdafde8_41 e = .supervisorBranch ∨ review check_25f57fdafde8_41 e = .otherBranch) ↔
      identified check_25f57fdafde8_41 e :=
  identified_iff check_25f57fdafde8_41 e
example : tests check_25f57fdafde8_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
