import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第二十六条（节选）　在居住出租房屋安全管理中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_b2492acd9a8e_26 : Rule :=
  ⟨"在居住出租房屋安全管理中滥用职权、玩忽职守、徇私舞弊的，", none, "依法给予处分"⟩
theorem rule_b2492acd9a8e_26 (e : Evidence) :
    (review check_b2492acd9a8e_26 e = .supervisorBranch ∨ review check_b2492acd9a8e_26 e = .otherBranch) ↔
      identified check_b2492acd9a8e_26 e :=
  identified_iff check_b2492acd9a8e_26 e
example : tests check_b2492acd9a8e_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
