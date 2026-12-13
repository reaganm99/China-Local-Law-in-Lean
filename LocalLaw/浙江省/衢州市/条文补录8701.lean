import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第三十四条（节选）　各级人民政府和有关部门及其工作人员违反本规定，未依法履行职责或者侵犯经营主体合法权益的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_99ca78556179_34 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员违反本规定，未依法履行职责或者侵犯经营主体合法权益的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_99ca78556179_34 (e : Evidence) :
    (review check_99ca78556179_34 e = .supervisorBranch ∨ review check_99ca78556179_34 e = .otherBranch) ↔
      identified check_99ca78556179_34 e :=
  identified_iff check_99ca78556179_34 e
example : tests check_99ca78556179_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第五十三条（节选）　在国际花园城市促进工作中负有管理职责的政府、部门、单位及其工作人员未依法履行职责的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_6479b605db2b_53 : Rule :=
  ⟨"在国际花园城市促进工作中负有管理职责的政府、部门、单位及其工作人员未依法履行职责的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_6479b605db2b_53 (e : Evidence) :
    (review check_6479b605db2b_53 e = .supervisorBranch ∨ review check_6479b605db2b_53 e = .otherBranch) ↔
      identified check_6479b605db2b_53 e :=
  identified_iff check_6479b605db2b_53 e
example : tests check_6479b605db2b_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
