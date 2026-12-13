import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第四十九条（节选）　县级以上人民政府有关部门在各自职责范围内，对下列行为进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_4c7f832d92d2_49 : Rule :=
  ⟨"县级以上人民政府有关部门在各自职责范围内，对下列行为进行查处，并", none, "依法给予处分"⟩
theorem rule_4c7f832d92d2_49 (e : Evidence) :
    (review check_4c7f832d92d2_49 e = .supervisorBranch ∨ review check_4c7f832d92d2_49 e = .otherBranch) ↔
      identified check_4c7f832d92d2_49 e :=
  identified_iff check_4c7f832d92d2_49 e
example : tests check_4c7f832d92d2_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第五十六条（节选）　各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c42008274b45_56 : Rule :=
  ⟨"各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律、法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_c42008274b45_56 (e : Evidence) :
    (review check_c42008274b45_56 e = .supervisorBranch ∨ review check_c42008274b45_56 e = .otherBranch) ↔
      identified check_c42008274b45_56 e :=
  identified_iff check_c42008274b45_56 e
example : tests check_c42008274b45_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第三十七条（节选）　违反本条例第八条第二款规定，擅自调整信息化发展规划的，由上级机关责令改正；情节严重的，由上级机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e153af2ce67c_37 : Rule :=
  ⟨"违反本条例第八条第二款规定，擅自调整信息化发展规划的，由上级机关责令改正；情节严重的，由上级机关或者监察机关", none, "依法给予处分"⟩
theorem rule_e153af2ce67c_37 (e : Evidence) :
    (review check_e153af2ce67c_37 e = .supervisorBranch ∨ review check_e153af2ce67c_37 e = .otherBranch) ↔
      identified check_e153af2ce67c_37 e :=
  identified_iff check_e153af2ce67c_37 e
example : tests check_e153af2ce67c_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第四十一条（节选）　违反本条例第二十七条规定，不及时向本级政务信息平台提供有关信息，或者不依法公开政务信息的，由上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e153af2ce67c_41 : Rule :=
  ⟨"违反本条例第二十七条规定，不及时向本级政务信息平台提供有关信息，或者不依法公开政务信息的，由上级机关或者监察机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_e153af2ce67c_41 (e : Evidence) :
    (review check_e153af2ce67c_41 e = .supervisorBranch ∨ review check_e153af2ce67c_41 e = .otherBranch) ↔
      identified check_e153af2ce67c_41 e :=
  identified_iff check_e153af2ce67c_41 e
example : tests check_e153af2ce67c_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第四十八条（节选）　各级人民政府和有关部门违反本条例规定的，由其上级机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e2cb45fe740c_48 : Rule :=
  ⟨"各级人民政府和有关部门违反本条例规定的，由其上级机关或者监察机关责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_e2cb45fe740c_48 (e : Evidence) :
    (review check_e2cb45fe740c_48 e = .supervisorBranch ∨ review check_e2cb45fe740c_48 e = .otherBranch) ↔
      identified check_e2cb45fe740c_48 e :=
  identified_iff check_e2cb45fe740c_48 e
example : tests check_e2cb45fe740c_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第四十九条（节选）　公共文化设施管理单位违反本条例规定，未按照规定对公众开放的，或者未公示其服务项目、开放时间等事项的，或者未建立安全管理制度的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e2cb45fe740c_49 : Rule :=
  ⟨"公共文化设施管理单位违反本条例规定，未按照规定对公众开放的，或者未公示其服务项目、开放时间等事项的，或者未建立安全管理制度的，由其主管部门责令限期改正；造成严重后果的，", none, "依法给予处分"⟩
theorem rule_e2cb45fe740c_49 (e : Evidence) :
    (review check_e2cb45fe740c_49 e = .supervisorBranch ∨ review check_e2cb45fe740c_49 e = .otherBranch) ↔
      identified check_e2cb45fe740c_49 e :=
  identified_iff check_e2cb45fe740c_49 e
example : tests check_e2cb45fe740c_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第三十七条（节选）　各级人民政府及有关部门违反本条例，不履行法定职责的，由上一级人民政府或者主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_60583ffdd8c4_37 : Rule :=
  ⟨"各级人民政府及有关部门违反本条例，不履行法定职责的，由上一级人民政府或者主管部门责令限期改正，", none, "给予处分"⟩
theorem rule_60583ffdd8c4_37 (e : Evidence) :
    (review check_60583ffdd8c4_37 e = .supervisorBranch ∨ review check_60583ffdd8c4_37 e = .otherBranch) ↔
      identified check_60583ffdd8c4_37 e :=
  identified_iff check_60583ffdd8c4_37 e
example : tests check_60583ffdd8c4_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第三十二条（节选）　超越权限审批或者未经批准变更农村扶贫开发项目和资金用途的，由主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ec6f9c60497f_32 : Rule :=
  ⟨"超越权限审批或者未经批准变更农村扶贫开发项目和资金用途的，由主管部门责令改正，", none, "依法给予处分"⟩
theorem rule_ec6f9c60497f_32 (e : Evidence) :
    (review check_ec6f9c60497f_32 e = .supervisorBranch ∨ review check_ec6f9c60497f_32 e = .otherBranch) ↔
      identified check_ec6f9c60497f_32 e :=
  identified_iff check_ec6f9c60497f_32 e
example : tests check_ec6f9c60497f_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第三十六条（节选）　违反本条例第十三条规定，因保护不力导致已公布的历史文化名城、名镇、名村、名街被列入濒危名单或者被撤销称号的，由上级人民政府通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_de6d0d43c97f_36 : Rule :=
  ⟨"违反本条例第十三条规定，因保护不力导致已公布的历史文化名城、名镇、名村、名街被列入濒危名单或者被撤销称号的，由上级人民政府通报批评；", none, "依法给予处分"⟩
theorem rule_de6d0d43c97f_36 (e : Evidence) :
    (review check_de6d0d43c97f_36 e = .supervisorBranch ∨ review check_de6d0d43c97f_36 e = .otherBranch) ↔
      identified check_de6d0d43c97f_36 e :=
  identified_iff check_de6d0d43c97f_36 e
example : tests check_de6d0d43c97f_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第三十条（节选）　应当制定发展规划而未制定，或者违反法定权限和程序制定发展规划，以及擅自修改发展规划的，由上级机关责令改正，并通报批评；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d41f376829e3_30 : Rule :=
  ⟨"应当制定发展规划而未制定，或者违反法定权限和程序制定发展规划，以及擅自修改发展规划的，由上级机关责令改正，并通报批评；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_d41f376829e3_30 (e : Evidence) :
    (review check_d41f376829e3_30 e = .supervisorBranch ∨ review check_d41f376829e3_30 e = .otherBranch) ↔
      identified check_d41f376829e3_30 e :=
  identified_iff check_d41f376829e3_30 e
example : tests check_d41f376829e3_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第三十一条（节选）　拒不执行发展规划或者违反发展规划强制性规定的，由发展规划批准机关责令改正，并通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d41f376829e3_31 : Rule :=
  ⟨"拒不执行发展规划或者违反发展规划强制性规定的，由发展规划批准机关责令改正，并通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_d41f376829e3_31 (e : Evidence) :
    (review check_d41f376829e3_31 e = .supervisorBranch ∨ review check_d41f376829e3_31 e = .otherBranch) ↔
      identified check_d41f376829e3_31 e :=
  identified_iff check_d41f376829e3_31 e
example : tests check_d41f376829e3_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第三十二条（节选）　发展规划编制机关委托无资格资质或者不具备相应资格资质的机构编制发展规划的，由本级人民政府责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d41f376829e3_32 : Rule :=
  ⟨"发展规划编制机关委托无资格资质或者不具备相应资格资质的机构编制发展规划的，由本级人民政府责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_d41f376829e3_32 (e : Evidence) :
    (review check_d41f376829e3_32 e = .supervisorBranch ∨ review check_d41f376829e3_32 e = .otherBranch) ↔
      identified check_d41f376829e3_32 e :=
  identified_iff check_d41f376829e3_32 e
example : tests check_d41f376829e3_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第七十八条（节选）　生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门未依照本条例规定履行职责的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_88f520676101_78 : Rule :=
  ⟨"生态环境主管部门或者其他负有固体废物污染环境防治监督管理职责的部门未依照本条例规定履行职责的，由本级人民政府或者上级人民政府有关部门责令改正，", none, "依法给予处分"⟩
theorem rule_88f520676101_78 (e : Evidence) :
    (review check_88f520676101_78 e = .supervisorBranch ∨ review check_88f520676101_78 e = .otherBranch) ↔
      identified check_88f520676101_78 e :=
  identified_iff check_88f520676101_78 e
example : tests check_88f520676101_78 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第五十五条（节选）　各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ab2f3d2a2ddd_55 : Rule :=
  ⟨"各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_ab2f3d2a2ddd_55 (e : Evidence) :
    (review check_ab2f3d2a2ddd_55 e = .supervisorBranch ∨ review check_ab2f3d2a2ddd_55 e = .otherBranch) ↔
      identified check_ab2f3d2a2ddd_55 e :=
  identified_iff check_ab2f3d2a2ddd_55 e
example : tests check_ab2f3d2a2ddd_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第二十六条（节选）　违反本条例第十四条规定，未按照编纂规划方案的要求完成地方志的编撰、供稿等工作的，由本级人民政府负责地方志工作的机构责令限期改正；逾期不改正的，由本级人民政府对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d100e2576239_26 : Rule :=
  ⟨"违反本条例第十四条规定，未按照编纂规划方案的要求完成地方志的编撰、供稿等工作的，由本级人民政府负责地方志工作的机构责令限期改正；逾期不改正的，由本级人民政府", none, "依法给予处分"⟩
theorem rule_d100e2576239_26 (e : Evidence) :
    (review check_d100e2576239_26 e = .supervisorBranch ∨ review check_d100e2576239_26 e = .otherBranch) ↔
      identified check_d100e2576239_26 e :=
  identified_iff check_d100e2576239_26 e
example : tests check_d100e2576239_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十六条（节选）　县级以上人民政府工商、税务、质量技术监督等行政执法部门，对外来投资企业提出的有关执法和服务方面的问题，没有在规定时限内办理的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_29ddc9b31494_46 : Rule :=
  ⟨"县级以上人民政府工商、税务、质量技术监督等行政执法部门，对外来投资企业提出的有关执法和服务方面的问题，没有在规定时限内办理的，", none, "依法给予行政处分"⟩
theorem rule_29ddc9b31494_46 (e : Evidence) :
    (review check_29ddc9b31494_46 e = .supervisorBranch ∨ review check_29ddc9b31494_46 e = .otherBranch) ↔
      identified check_29ddc9b31494_46 e :=
  identified_iff check_29ddc9b31494_46 e
example : tests check_29ddc9b31494_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五十三条（节选）　学校违反本条例规定，未依法履行学校安全教育、管理职责的，由学校主管部门或者其他有关部门责令限期改正；拒不改正或者情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_97b28c9ae061_53 : Rule :=
  ⟨"学校违反本条例规定，未依法履行学校安全教育、管理职责的，由学校主管部门或者其他有关部门责令限期改正；拒不改正或者情节严重的，", none, "依法给予处分"⟩
theorem rule_97b28c9ae061_53 (e : Evidence) :
    (review check_97b28c9ae061_53 e = .supervisorBranch ∨ review check_97b28c9ae061_53 e = .otherBranch) ↔
      identified check_97b28c9ae061_53 e :=
  identified_iff check_97b28c9ae061_53 e
example : tests check_97b28c9ae061_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第四十条（节选）　学校违反本办法第十六条第一款规定，由教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_e8176409a317_40 : Rule :=
  ⟨"学校违反本办法第十六条第一款规定，由教育行政部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_e8176409a317_40 (e : Evidence) :
    (review check_e8176409a317_40 e = .supervisorBranch ∨ review check_e8176409a317_40 e = .otherBranch) ↔
      identified check_e8176409a317_40 e :=
  identified_iff check_e8176409a317_40 e
example : tests check_e8176409a317_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第四十一条（节选）　学校违反本办法第三十七条规定的，由教育行政部门责令限期改正，对违法收取的费用责令退还；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e8176409a317_41 : Rule :=
  ⟨"学校违反本办法第三十七条规定的，由教育行政部门责令限期改正，对违法收取的费用责令退还；情节严重的，", none, "依法给予处分"⟩
theorem rule_e8176409a317_41 (e : Evidence) :
    (review check_e8176409a317_41 e = .supervisorBranch ∨ review check_e8176409a317_41 e = .otherBranch) ↔
      identified check_e8176409a317_41 e :=
  identified_iff check_e8176409a317_41 e
example : tests check_e8176409a317_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第五十九条（节选）　各级人民政府和有关部门不履行或者不按照规定履行禁毒工作职责的，由上级机关、主管部门责令限期改正；逾期不改正的，予以通报批评；情节严重的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_0b7bf317dc4a_59 : Rule :=
  ⟨"各级人民政府和有关部门不履行或者不按照规定履行禁毒工作职责的，由上级机关、主管部门责令限期改正；逾期不改正的，予以通报批评；情节严重的，由有权机关", none, "依法给予处分"⟩
theorem rule_0b7bf317dc4a_59 (e : Evidence) :
    (review check_0b7bf317dc4a_59 e = .supervisorBranch ∨ review check_0b7bf317dc4a_59 e = .otherBranch) ↔
      identified check_0b7bf317dc4a_59 e :=
  identified_iff check_0b7bf317dc4a_59 e
example : tests check_0b7bf317dc4a_59 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第二十九条（节选）　有违法建筑行为的国家机关、人民团体、事业单位、国有企业在限期拆除的期限内未自行拆除或者申请拆除、阻碍依法强制拆除的，违法建筑处置部门或者乡（镇）人民政府应当提请有权机关对其直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4ed51133e6c5_29 : Rule :=
  ⟨"有违法建筑行为的国家机关、人民团体、事业单位、国有企业在限期拆除的期限内未自行拆除或者申请拆除、阻碍依法强制拆除的，违法建筑处置部门或者乡（镇）人民政府应当提请有权机关", none, "依法给予处分"⟩
theorem rule_4ed51133e6c5_29 (e : Evidence) :
    (review check_4ed51133e6c5_29 e = .supervisorBranch ∨ review check_4ed51133e6c5_29 e = .otherBranch) ↔
      identified check_4ed51133e6c5_29 e :=
  identified_iff check_4ed51133e6c5_29 e
example : tests check_4ed51133e6c5_29 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
