import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第三十五条（节选）　国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5e3af66f11c0_35 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_5e3af66f11c0_35 (e : Evidence) :
    (review check_5e3af66f11c0_35 e = .supervisorBranch ∨ review check_5e3af66f11c0_35 e = .otherBranch) ↔
      identified check_5e3af66f11c0_35 e :=
  identified_iff check_5e3af66f11c0_35 e
example : tests check_5e3af66f11c0_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
