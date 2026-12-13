import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第四十六条（节选）　市、县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会和有关工作人员，在农村人居环境治理工作中未按照有关法律、法规和本条例规定履行相关职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2d4b794c1475_46 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会和有关工作人员，在农村人居环境治理工作中未按照有关法律、法规和本条例规定履行相关职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_2d4b794c1475_46 (e : Evidence) :
    (review check_2d4b794c1475_46 e = .supervisorBranch ∨ review check_2d4b794c1475_46 e = .otherBranch) ↔
      identified check_2d4b794c1475_46 e :=
  identified_iff check_2d4b794c1475_46 e
example : tests check_2d4b794c1475_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第二十六条（节选）　国家机关及其工作人员在名城保护工作中不履行或者不正确履行职责的，依照法律、法规追究责任；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_6b0a80e7f27c_26 : Rule :=
  ⟨"国家机关及其工作人员在名城保护工作中不履行或者不正确履行职责的，依照法律、法规追究责任；", none, "依法给予处分"⟩
theorem rule_6b0a80e7f27c_26 (e : Evidence) :
    (review check_6b0a80e7f27c_26 e = .supervisorBranch ∨ review check_6b0a80e7f27c_26 e = .otherBranch) ↔
      identified check_6b0a80e7f27c_26 e :=
  identified_iff check_6b0a80e7f27c_26 e
example : tests check_6b0a80e7f27c_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
