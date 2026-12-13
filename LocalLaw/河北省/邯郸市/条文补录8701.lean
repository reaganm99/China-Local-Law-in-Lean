import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第四十六条（节选）　有关部门及其工作人员在城市更新工作中不履行或者不正确履行本条例规定的职责，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_6e7ba13f4f1d_46 : Rule :=
  ⟨"有关部门及其工作人员在城市更新工作中不履行或者不正确履行本条例规定的职责，", none, "依法给予处分"⟩
theorem rule_6e7ba13f4f1d_46 (e : Evidence) :
    (review check_6e7ba13f4f1d_46 e = .supervisorBranch ∨ review check_6e7ba13f4f1d_46 e = .otherBranch) ↔
      identified check_6e7ba13f4f1d_46 e :=
  identified_iff check_6e7ba13f4f1d_46 e
example : tests check_6e7ba13f4f1d_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第六十一条（节选）　负责电梯安全管理职责的部门及其工作人员存在滥用职权、玩忽职守、徇私舞弊行为的，由上级机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_27b225a0a9f6_61 : Rule :=
  ⟨"负责电梯安全管理职责的部门及其工作人员存在滥用职权、玩忽职守、徇私舞弊行为的，由上级机关责令改正；", none, "依法给予处分"⟩
theorem rule_27b225a0a9f6_61 (e : Evidence) :
    (review check_27b225a0a9f6_61 e = .supervisorBranch ∨ review check_27b225a0a9f6_61 e = .otherBranch) ↔
      identified check_27b225a0a9f6_61 e :=
  identified_iff check_27b225a0a9f6_61 e
example : tests check_27b225a0a9f6_61 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
