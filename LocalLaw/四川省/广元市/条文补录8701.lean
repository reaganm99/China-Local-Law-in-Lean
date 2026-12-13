import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第三十九条（节选）　市、县（区）人民政府住房城乡建设主管部门或者其他有关部门、机构，不履行或者不正确履行本条例规定的职责，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_861956b7227f_39 : Rule :=
  ⟨"市、县（区）人民政府住房城乡建设主管部门或者其他有关部门、机构，不履行或者不正确履行本条例规定的职责，", none, "依法给予处分"⟩
theorem rule_861956b7227f_39 (e : Evidence) :
    (review check_861956b7227f_39 e = .supervisorBranch ∨ review check_861956b7227f_39 e = .otherBranch) ↔
      identified check_861956b7227f_39 e :=
  identified_iff check_861956b7227f_39 e
example : tests check_861956b7227f_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
