import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第五十七条（节选）　海事、港口、海洋与渔业等有关部门及其工作人员不依照有关法律、法规的规定履行职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_476dde04e2fc_57 : Rule :=
  ⟨"海事、港口、海洋与渔业等有关部门及其工作人员不依照有关法律、法规的规定履行职责的，", none, "依法给予处分"⟩
theorem rule_476dde04e2fc_57 (e : Evidence) :
    (review check_476dde04e2fc_57 e = .supervisorBranch ∨ review check_476dde04e2fc_57 e = .otherBranch) ↔
      identified check_476dde04e2fc_57 e :=
  identified_iff check_476dde04e2fc_57 e
example : tests check_476dde04e2fc_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
