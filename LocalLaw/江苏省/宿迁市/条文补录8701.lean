import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第四十七条（节选）　违反本条例规定，市、县自然资源和规划主管部门未依法组织编制管线综合规划或者管线行业主管部门未依法组织编制管线专项规划的，由本级人民政府或者其上一级行政机关责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2321b96cf4fd_47 : Rule :=
  ⟨"违反本条例规定，市、县自然资源和规划主管部门未依法组织编制管线综合规划或者管线行业主管部门未依法组织编制管线专项规划的，由本级人民政府或者其上一级行政机关责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_2321b96cf4fd_47 (e : Evidence) :
    (review check_2321b96cf4fd_47 e = .supervisorBranch ∨ review check_2321b96cf4fd_47 e = .otherBranch) ↔
      identified check_2321b96cf4fd_47 e :=
  identified_iff check_2321b96cf4fd_47 e
example : tests check_2321b96cf4fd_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
