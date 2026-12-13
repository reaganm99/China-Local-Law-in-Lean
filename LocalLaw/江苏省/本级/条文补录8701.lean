import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第七十三条（节选）　地方各级人民政府和有关部门有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_9d2013bf8d66_73 : Rule :=
  ⟨"地方各级人民政府和有关部门有下列行为之一的，由有权机关", none, "依法给予处分"⟩
theorem rule_9d2013bf8d66_73 (e : Evidence) :
    (review check_9d2013bf8d66_73 e = .supervisorBranch ∨ review check_9d2013bf8d66_73 e = .otherBranch) ↔
      identified check_9d2013bf8d66_73 e :=
  identified_iff check_9d2013bf8d66_73 e
example : tests check_9d2013bf8d66_73 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第六十七条（节选）　国家机关因下列情形之一，导致信访事项发生，造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_b6b5b679d27a_67 : Rule :=
  ⟨"国家机关因下列情形之一，导致信访事项发生，造成严重后果的，", none, "依法给予处分"⟩
theorem rule_b6b5b679d27a_67 (e : Evidence) :
    (review check_b6b5b679d27a_67 e = .supervisorBranch ∨ review check_b6b5b679d27a_67 e = .otherBranch) ↔
      identified check_b6b5b679d27a_67 e :=
  identified_iff check_b6b5b679d27a_67 e
example : tests check_b6b5b679d27a_67 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第四十七条（节选）　地方各级人民政府、有关部门和组织有下列情形之一，造成损失的，依法承担赔偿责任；对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_fdf7ffda665f_47 : Rule :=
  ⟨"地方各级人民政府、有关部门和组织有下列情形之一，造成损失的，依法承担赔偿责任；", none, "依法给予处分"⟩
theorem rule_fdf7ffda665f_47 (e : Evidence) :
    (review check_fdf7ffda665f_47 e = .supervisorBranch ∨ review check_fdf7ffda665f_47 e = .otherBranch) ↔
      identified check_fdf7ffda665f_47 e :=
  identified_iff check_fdf7ffda665f_47 e
example : tests check_fdf7ffda665f_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第八十条（节选）　生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门及其工作人员在履行固体废物污染环境防治监督管理职责中滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b3896a6eb331_80 : Rule :=
  ⟨"生态环境主管部门和其他负有固体废物污染环境防治监督管理职责的部门及其工作人员在履行固体废物污染环境防治监督管理职责中滥用职权、玩忽职守、徇私舞弊的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_b3896a6eb331_80 (e : Evidence) :
    (review check_b3896a6eb331_80 e = .supervisorBranch ∨ review check_b3896a6eb331_80 e = .otherBranch) ↔
      identified check_b3896a6eb331_80 e :=
  identified_iff check_b3896a6eb331_80 e
example : tests check_b3896a6eb331_80 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第二十七条（节选）　违反本条例第十条第一款规定，未按照编纂方案的要求完成编纂、供稿等工作的，由地方志工作机构责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d1b8ff1eb0d5_27 : Rule :=
  ⟨"违反本条例第十条第一款规定，未按照编纂方案的要求完成编纂、供稿等工作的，由地方志工作机构责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_d1b8ff1eb0d5_27 (e : Evidence) :
    (review check_d1b8ff1eb0d5_27 e = .supervisorBranch ∨ review check_d1b8ff1eb0d5_27 e = .otherBranch) ↔
      identified check_d1b8ff1eb0d5_27 e :=
  identified_iff check_d1b8ff1eb0d5_27 e
example : tests check_d1b8ff1eb0d5_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第六十三条（节选）　用人单位、学校违反本条例规定，未采取必要措施预防和制止性侵害、性骚扰，造成妇女权益受到侵害或者社会影响恶劣的，由上级机关或者主管部门责令改正；拒不改正或者情节严重的，依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_d09616cdb5f5_63 : Rule :=
  ⟨"用人单位、学校违反本条例规定，未采取必要措施预防和制止性侵害、性骚扰，造成妇女权益受到侵害或者社会影响恶劣的，由上级机关或者主管部门责令改正；拒不改正或者情节严重的，依法", none, "给予处分"⟩
theorem rule_d09616cdb5f5_63 (e : Evidence) :
    (review check_d09616cdb5f5_63 e = .supervisorBranch ∨ review check_d09616cdb5f5_63 e = .otherBranch) ↔
      identified check_d09616cdb5f5_63 e :=
  identified_iff check_d09616cdb5f5_63 e
example : tests check_d09616cdb5f5_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三十七条（节选）　地方各级国家农业技术推广机构及其工作人员未依照本办法规定履行职责的，由主管机关责令限期改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ca67efd60384_37 : Rule :=
  ⟨"地方各级国家农业技术推广机构及其工作人员未依照本办法规定履行职责的，由主管机关责令限期改正，通报批评；", none, "依法给予处分"⟩
theorem rule_ca67efd60384_37 (e : Evidence) :
    (review check_ca67efd60384_37 e = .supervisorBranch ∨ review check_ca67efd60384_37 e = .otherBranch) ↔
      identified check_ca67efd60384_37 e :=
  identified_iff check_ca67efd60384_37 e
example : tests check_ca67efd60384_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第四十六条（节选）　县级以上地方人民政府及其相关部门违反本办法规定，不履行法定职责的，由其上级行政机关责令改正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_74545fd0383b_46 : Rule :=
  ⟨"县级以上地方人民政府及其相关部门违反本办法规定，不履行法定职责的，由其上级行政机关责令改正，并", none, "依法给予处分"⟩
theorem rule_74545fd0383b_46 (e : Evidence) :
    (review check_74545fd0383b_46 e = .supervisorBranch ∨ review check_74545fd0383b_46 e = .otherBranch) ↔
      identified check_74545fd0383b_46 e :=
  identified_iff check_74545fd0383b_46 e
example : tests check_74545fd0383b_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第八十六条（节选）　公共就业和人才服务机构未按照规定提供就业服务的，由人力资源社会保障部门责令限期改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_496d2491ef89_86 : Rule :=
  ⟨"公共就业和人才服务机构未按照规定提供就业服务的，由人力资源社会保障部门责令限期改正；", none, "依法给予处分"⟩
theorem rule_496d2491ef89_86 (e : Evidence) :
    (review check_496d2491ef89_86 e = .supervisorBranch ∨ review check_496d2491ef89_86 e = .otherBranch) ↔
      identified check_496d2491ef89_86 e :=
  identified_iff check_496d2491ef89_86 e
example : tests check_496d2491ef89_86 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第五十条（节选）　学校违反本条例规定，不履行预防未成年人犯罪工作职责的，由教育等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e484e80ff537_50 : Rule :=
  ⟨"学校违反本条例规定，不履行预防未成年人犯罪工作职责的，由教育等部门责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_e484e80ff537_50 (e : Evidence) :
    (review check_e484e80ff537_50 e = .supervisorBranch ∨ review check_e484e80ff537_50 e = .otherBranch) ↔
      identified check_e484e80ff537_50 e :=
  identified_iff check_e484e80ff537_50 e
example : tests check_e484e80ff537_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
