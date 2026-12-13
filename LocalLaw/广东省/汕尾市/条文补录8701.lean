import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第三十一条（节选）　国家机关以及法律法规授权的具有管理公共事务职能的组织及其工作人员违反本条例规定，不履行企业信用促进工作相关职责，玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_80f3ed62bca2_31 : Rule :=
  ⟨"国家机关以及法律法规授权的具有管理公共事务职能的组织及其工作人员违反本条例规定，不履行企业信用促进工作相关职责，玩忽职守、滥用职权、徇私舞弊的，由有权机关", none, "依法给予处分"⟩
theorem rule_80f3ed62bca2_31 (e : Evidence) :
    (review check_80f3ed62bca2_31 e = .supervisorBranch ∨ review check_80f3ed62bca2_31 e = .otherBranch) ↔
      identified check_80f3ed62bca2_31 e :=
  identified_iff check_80f3ed62bca2_31 e
example : tests check_80f3ed62bca2_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
