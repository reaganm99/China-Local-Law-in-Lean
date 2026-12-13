import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文节选
第四十六条（节选）　旅游主管部门或者其他有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；
处分对象与直接责任核对
-/
def check_e01f23aefe45_46 : Rule :=
  ⟨"旅游主管部门或者其他有关部门及其工作人员有下列情形之一的，", none, "给予行政处分"⟩
theorem rule_e01f23aefe45_46 (e : Evidence) :
    (review check_e01f23aefe45_46 e = .supervisorBranch ∨ review check_e01f23aefe45_46 e = .otherBranch) ↔
      identified check_e01f23aefe45_46 e :=
  identified_iff check_e01f23aefe45_46 e
example : tests check_e01f23aefe45_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第四十三条（节选）　利用财政性资金和国有资本购置大型科学仪器、设备等形成科学技术资源的单位，不履行科学技术资源共享使用义务的，由市、县（市、区）科学技术行政部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9bd25fc7e989_43 : Rule :=
  ⟨"利用财政性资金和国有资本购置大型科学仪器、设备等形成科学技术资源的单位，不履行科学技术资源共享使用义务的，由市、县（市、区）科学技术行政部门责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_9bd25fc7e989_43 (e : Evidence) :
    (review check_9bd25fc7e989_43 e = .supervisorBranch ∨ review check_9bd25fc7e989_43 e = .otherBranch) ↔
      identified check_9bd25fc7e989_43 e :=
  identified_iff check_9bd25fc7e989_43 e
example : tests check_9bd25fc7e989_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
