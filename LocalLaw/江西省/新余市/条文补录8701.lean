import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第二十五条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_67b52c40a270_25 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_67b52c40a270_25 (e : Evidence) :
    (review check_67b52c40a270_25 e = .supervisorBranch ∨ review check_67b52c40a270_25 e = .otherBranch) ↔
      identified check_67b52c40a270_25 e :=
  identified_iff check_67b52c40a270_25 e
example : tests check_67b52c40a270_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第十八条（节选）　县（区）人民政府（管委会）、乡镇人民政府和街道办事处、环境保护、农业主管部门以及其他有关部门未按照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_bbfb52fcf1b7_18 : Rule :=
  ⟨"县（区）人民政府（管委会）、乡镇人民政府和街道办事处、环境保护、农业主管部门以及其他有关部门未按照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_bbfb52fcf1b7_18 (e : Evidence) :
    (review check_bbfb52fcf1b7_18 e = .supervisorBranch ∨ review check_bbfb52fcf1b7_18 e = .otherBranch) ↔
      identified check_bbfb52fcf1b7_18 e :=
  identified_iff check_bbfb52fcf1b7_18 e
example : tests check_bbfb52fcf1b7_18 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
