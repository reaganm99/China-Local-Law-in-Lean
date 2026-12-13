import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第六十四条（节选）　违反规定，有下列情形之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
处分对象与直接责任核对
-/
def check_48202f8019e7_64 : Rule :=
  ⟨"违反规定，有下列情形之一的，由所在单位或者上级主管部门、监察机关责令改正；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_48202f8019e7_64 (e : Evidence) :
    (review check_48202f8019e7_64 e = .supervisorBranch ∨ review check_48202f8019e7_64 e = .otherBranch) ↔
      identified check_48202f8019e7_64 e :=
  identified_iff check_48202f8019e7_64 e
example : tests check_48202f8019e7_64 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第四十三条（节选）　相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由其所在单位或者上级机关、监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ee2f43aacf4d_43 : Rule :=
  ⟨"相关部门及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守或者有其他不履行、不正确履行职责行为的，由其所在单位或者上级机关、监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_ee2f43aacf4d_43 (e : Evidence) :
    (review check_ee2f43aacf4d_43 e = .supervisorBranch ∨ review check_ee2f43aacf4d_43 e = .otherBranch) ↔
      identified check_ee2f43aacf4d_43 e :=
  identified_iff check_ee2f43aacf4d_43 e
example : tests check_ee2f43aacf4d_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第三十二条（节选）　在灌区管理活动中有下列情形之一的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依照有关规定给予处分；
处分对象与直接责任核对
-/
def check_0ce4f9a2b610_32 : Rule :=
  ⟨"在灌区管理活动中有下列情形之一的，由所在单位或者上级主管部门、监察机关", none, "依照有关规定给予处分"⟩
theorem rule_0ce4f9a2b610_32 (e : Evidence) :
    (review check_0ce4f9a2b610_32 e = .supervisorBranch ∨ review check_0ce4f9a2b610_32 e = .otherBranch) ↔
      identified check_0ce4f9a2b610_32 e :=
  identified_iff check_0ce4f9a2b610_32 e
example : tests check_0ce4f9a2b610_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
