import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第五十九条（节选）　违反本条例规定，市、县人民政府有关部门有下列情形之一的，由本级人民政府或者上一级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_f83da281729f_59 : Rule :=
  ⟨"违反本条例规定，市、县人民政府有关部门有下列情形之一的，由本级人民政府或者上一级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_f83da281729f_59 (e : Evidence) :
    (review check_f83da281729f_59 e = .supervisorBranch ∨ review check_f83da281729f_59 e = .otherBranch) ↔
      identified check_f83da281729f_59 e :=
  identified_iff check_f83da281729f_59 e
example : tests check_f83da281729f_59 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
