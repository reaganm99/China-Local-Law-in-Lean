import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第七十一条（节选）　各级人民政府及有关部门在数字经济促进工作中不依法履行职责的，依照法律、法规追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d52d99da2583_71 : Rule :=
  ⟨"各级人民政府及有关部门在数字经济促进工作中不依法履行职责的，依照法律、法规追究责任，", none, "依法给予处分"⟩
theorem rule_d52d99da2583_71 (e : Evidence) :
    (review check_d52d99da2583_71 e = .supervisorBranch ∨ review check_d52d99da2583_71 e = .otherBranch) ↔
      identified check_d52d99da2583_71 e :=
  identified_iff check_d52d99da2583_71 e
example : tests check_d52d99da2583_71 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
