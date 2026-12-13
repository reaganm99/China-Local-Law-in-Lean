import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十七条（节选）　体育、教育、规划、建设等部门及其工作人员未依照本条例规定履行职责的，由其主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_bb68b8c52b37_37 : Rule :=
  ⟨"体育、教育、规划、建设等部门及其工作人员未依照本条例规定履行职责的，由其主管机关或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_bb68b8c52b37_37 (e : Evidence) :
    (review check_bb68b8c52b37_37 e = .supervisorBranch ∨ review check_bb68b8c52b37_37 e = .otherBranch) ↔
      identified check_bb68b8c52b37_37 e :=
  identified_iff check_bb68b8c52b37_37 e
example : tests check_bb68b8c52b37_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第四十三条（节选）　对无正当理由拒不查处的，其主管机关应当责令其限期改正，拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_088f7da97324_43 : Rule :=
  ⟨"对无正当理由拒不查处的，其主管机关应当责令其限期改正，拒不改正的，", none, "依法给予处分"⟩
theorem rule_088f7da97324_43 (e : Evidence) :
    (review check_088f7da97324_43 e = .supervisorBranch ∨ review check_088f7da97324_43 e = .otherBranch) ↔
      identified check_088f7da97324_43 e :=
  identified_iff check_088f7da97324_43 e
example : tests check_088f7da97324_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十五条（节选）　学校、幼儿园违反本条例第十二条、第十四条、第二十条、第二十三条、第二十四条规定的，由教育部门或者其他有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_486b456528a5_65 : Rule :=
  ⟨"学校、幼儿园违反本条例第十二条、第十四条、第二十条、第二十三条、第二十四条规定的，由教育部门或者其他有关部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_486b456528a5_65 (e : Evidence) :
    (review check_486b456528a5_65 e = .supervisorBranch ∨ review check_486b456528a5_65 e = .otherBranch) ↔
      identified check_486b456528a5_65 e :=
  identified_iff check_486b456528a5_65 e
example : tests check_486b456528a5_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第五十条（节选）　利用财政性资金和国有资本购置大型科学仪器、设备等形成科学技术资源的单位，不履行科学技术资源共享使用义务或者违规收费的，由有关主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7255433f243b_50 : Rule :=
  ⟨"利用财政性资金和国有资本购置大型科学仪器、设备等形成科学技术资源的单位，不履行科学技术资源共享使用义务或者违规收费的，由有关主管部门责令限期改正，", none, "依法给予处分"⟩
theorem rule_7255433f243b_50 (e : Evidence) :
    (review check_7255433f243b_50 e = .supervisorBranch ∨ review check_7255433f243b_50 e = .otherBranch) ↔
      identified check_7255433f243b_50 e :=
  identified_iff check_7255433f243b_50 e
example : tests check_7255433f243b_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
