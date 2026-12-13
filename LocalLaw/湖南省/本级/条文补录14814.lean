import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第二十二条（节选）　学校及其教职员工违反本条例，不履行学生心理健康促进工作职责，由县级以上人民政府教育部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f33475c3527e_22 : Rule :=
  ⟨"学校及其教职员工违反本条例，不履行学生心理健康促进工作职责，由县级以上人民政府教育部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_f33475c3527e_22 (e : Evidence) :
    (review check_f33475c3527e_22 e = .supervisorBranch ∨ review check_f33475c3527e_22 e = .otherBranch) ↔
      identified check_f33475c3527e_22 e :=
  identified_iff check_f33475c3527e_22 e
example : tests check_f33475c3527e_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
