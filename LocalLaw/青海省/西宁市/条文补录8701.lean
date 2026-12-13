import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
原文节选
第十六条（节选）　单位不履行植树义务的，由所在县（区）人民政府通报批评，并责令限期完成;逾期未完成的，对直接负责的主管人员和其他直接责任人员，由相关部门依法给予处分。
处分对象及实施权限核对
-/
def check_57a001b8b52d_16 : Rule :=
  ⟨"单位不履行植树义务的，由所在县（区）人民政府通报批评，并责令限期完成;逾期未完成的，", some "由相关部门", "依法给予处分"⟩
theorem rule_57a001b8b52d_16 (e : Evidence) :
    (review check_57a001b8b52d_16 e = .supervisorBranch ∨ review check_57a001b8b52d_16 e = .otherBranch) ↔
      identified check_57a001b8b52d_16 e :=
  identified_iff check_57a001b8b52d_16 e
example : tests check_57a001b8b52d_16 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

end LocalLaw.Supplement
