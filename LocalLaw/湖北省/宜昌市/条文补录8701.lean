import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第三十四条（节选）　水工程管理单位违反本条例第十五条第三款、第十七条第三款规定，不严格执行流域水量分配方案，或者不实施清理和疏浚工作的，由市人民政府水行政主管部门责令履行、通报批评；对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象与直接责任核对
-/
def check_97c124674c42_34 : Rule :=
  ⟨"水工程管理单位违反本条例第十五条第三款、第十七条第三款规定，不严格执行流域水量分配方案，或者不实施清理和疏浚工作的，由市人民政府水行政主管部门责令履行、通报批评；", none, "依法给予处分"⟩
theorem rule_97c124674c42_34 (e : Evidence) :
    (review check_97c124674c42_34 e = .supervisorBranch ∨ review check_97c124674c42_34 e = .otherBranch) ↔
      identified check_97c124674c42_34 e :=
  identified_iff check_97c124674c42_34 e
example : tests check_97c124674c42_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
