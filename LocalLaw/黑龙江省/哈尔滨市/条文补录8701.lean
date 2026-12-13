import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四十九条（节选）　城市供水、水务、生态环境、卫生等有关主管部门、管理机构及其工作人员，应当认真履行职责；未依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5631913bfe46_49 : Rule :=
  ⟨"城市供水、水务、生态环境、卫生等有关主管部门、管理机构及其工作人员，应当认真履行职责；未依法履行职责的，", none, "依法给予处分"⟩
theorem rule_5631913bfe46_49 (e : Evidence) :
    (review check_5631913bfe46_49 e = .supervisorBranch ∨ review check_5631913bfe46_49 e = .otherBranch) ↔
      identified check_5631913bfe46_49 e :=
  identified_iff check_5631913bfe46_49 e
example : tests check_5631913bfe46_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
