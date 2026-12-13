import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十九条（节选）　市、旗县人民政府城乡规划行政主管部门或者有关部门有下列行为之一的，由本级人民政府、上级人民政府城乡规划行政主管部门或者有关部门、监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_4e29d5ce8ad7_49 : Rule :=
  ⟨"市、旗县人民政府城乡规划行政主管部门或者有关部门有下列行为之一的，由本级人民政府、上级人民政府城乡规划行政主管部门或者有关部门、监察机关依据职权责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_4e29d5ce8ad7_49 (e : Evidence) :
    (review check_4e29d5ce8ad7_49 e = .supervisorBranch ∨ review check_4e29d5ce8ad7_49 e = .otherBranch) ↔
      identified check_4e29d5ce8ad7_49 e :=
  identified_iff check_4e29d5ce8ad7_49 e
example : tests check_4e29d5ce8ad7_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
