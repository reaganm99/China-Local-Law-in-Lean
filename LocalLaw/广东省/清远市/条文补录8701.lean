import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第四十八条（节选）　工作人员有下列情形之一的，由所在单位或者上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_e48ce5b602c7_48 : Rule :=
  ⟨"工作人员有下列情形之一的，由所在单位或者上级主管部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_e48ce5b602c7_48 (e : Evidence) :
    (review check_e48ce5b602c7_48 e = .supervisorBranch ∨ review check_e48ce5b602c7_48 e = .otherBranch) ↔
      identified check_e48ce5b602c7_48 e :=
  identified_iff check_e48ce5b602c7_48 e
example : tests check_e48ce5b602c7_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关主管部门、乡镇人民政府（街道办事处）等违反本条例规定，在耕地利用促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_c8a1bde6f8be_23 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关主管部门、乡镇人民政府（街道办事处）等违反本条例规定，在耕地利用促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，依法", none, "给予处分"⟩
theorem rule_c8a1bde6f8be_23 (e : Evidence) :
    (review check_c8a1bde6f8be_23 e = .supervisorBranch ∨ review check_c8a1bde6f8be_23 e = .otherBranch) ↔
      identified check_c8a1bde6f8be_23 e :=
  identified_iff check_c8a1bde6f8be_23 e
example : tests check_c8a1bde6f8be_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
