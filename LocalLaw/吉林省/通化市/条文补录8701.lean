import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第四十二条（节选）　城乡规划主管部门违反本条例的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_b6e1b55a61ba_42 : Rule :=
  ⟨"城乡规划主管部门违反本条例的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；", none, "依法给予行政处分"⟩
theorem rule_b6e1b55a61ba_42 (e : Evidence) :
    (review check_b6e1b55a61ba_42 e = .supervisorBranch ∨ review check_b6e1b55a61ba_42 e = .otherBranch) ↔
      identified check_b6e1b55a61ba_42 e :=
  identified_iff check_b6e1b55a61ba_42 e
example : tests check_b6e1b55a61ba_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
