import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十条（节选）　违反本条例第十六条第二款、第十七条规定，侵害女学生接受教育权利的，由教育行政部门责令限期改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a0e9d924ed5c_50 : Rule :=
  ⟨"违反本条例第十六条第二款、第十七条规定，侵害女学生接受教育权利的，由教育行政部门责令限期改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_a0e9d924ed5c_50 (e : Evidence) :
    (review check_a0e9d924ed5c_50 e = .supervisorBranch ∨ review check_a0e9d924ed5c_50 e = .otherBranch) ↔
      identified check_a0e9d924ed5c_50 e :=
  identified_iff check_a0e9d924ed5c_50 e
example : tests check_a0e9d924ed5c_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第二十六条（节选）　违反本办法规定，国家机关及其工作人员在文明行为促进工作中未依法实施监督管理、妨害文明行为促进工作的，由其上级主管部门、监察机关或者所在单位责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c2caa68dc84c_26 : Rule :=
  ⟨"违反本办法规定，国家机关及其工作人员在文明行为促进工作中未依法实施监督管理、妨害文明行为促进工作的，由其上级主管部门、监察机关或者所在单位责令改正、通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_c2caa68dc84c_26 (e : Evidence) :
    (review check_c2caa68dc84c_26 e = .supervisorBranch ∨ review check_c2caa68dc84c_26 e = .otherBranch) ↔
      identified check_c2caa68dc84c_26 e :=
  identified_iff check_c2caa68dc84c_26 e
example : tests check_c2caa68dc84c_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十一条（节选）　违反本条例第十七条、第十八条、第十九条第一款、第三款、第二十条、第二十一条规定，侵害未成年人合法权益的，由教育行政部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_99d6c6655cee_51 : Rule :=
  ⟨"违反本条例第十七条、第十八条、第十九条第一款、第三款、第二十条、第二十一条规定，侵害未成年人合法权益的，由教育行政部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_99d6c6655cee_51 (e : Evidence) :
    (review check_99d6c6655cee_51 e = .supervisorBranch ∨ review check_99d6c6655cee_51 e = .otherBranch) ↔
      identified check_99d6c6655cee_51 e :=
  identified_iff check_99d6c6655cee_51 e
example : tests check_99d6c6655cee_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
