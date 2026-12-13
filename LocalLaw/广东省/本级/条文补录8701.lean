import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第四十八条（节选）　违反本条例第三十四条规定，行政机关要求供电企业停止供电的，由上级行政机关或者有关部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ee428110763c_48 : Rule :=
  ⟨"违反本条例第三十四条规定，行政机关要求供电企业停止供电的，由上级行政机关或者有关部门责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_ee428110763c_48 (e : Evidence) :
    (review check_ee428110763c_48 e = .supervisorBranch ∨ review check_ee428110763c_48 e = .otherBranch) ↔
      identified check_ee428110763c_48 e :=
  identified_iff check_ee428110763c_48 e
example : tests check_ee428110763c_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第三十八条（节选）　各级人民政府及其有关部门未依法履行本条例所规定职责的，由有关机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ef7378746420_38 : Rule :=
  ⟨"各级人民政府及其有关部门未依法履行本条例所规定职责的，由有关机关责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_ef7378746420_38 (e : Evidence) :
    (review check_ef7378746420_38 e = .supervisorBranch ∨ review check_ef7378746420_38 e = .otherBranch) ↔
      identified check_ef7378746420_38 e :=
  identified_iff check_ef7378746420_38 e
example : tests check_ef7378746420_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第四十六条（节选）　违反本条例规定，地级以上市、县级人民政府因保护不力，导致已批准公布的历史文化名城、名镇、名村以及历史文化街区、历史地段被列入濒危名单的，由上级人民政府通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_4d2c208bd80d_46 : Rule :=
  ⟨"违反本条例规定，地级以上市、县级人民政府因保护不力，导致已批准公布的历史文化名城、名镇、名村以及历史文化街区、历史地段被列入濒危名单的，由上级人民政府通报批评；", none, "依法给予处分"⟩
theorem rule_4d2c208bd80d_46 (e : Evidence) :
    (review check_4d2c208bd80d_46 e = .supervisorBranch ∨ review check_4d2c208bd80d_46 e = .otherBranch) ↔
      identified check_4d2c208bd80d_46 e :=
  identified_iff check_4d2c208bd80d_46 e
example : tests check_4d2c208bd80d_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第二十九条（节选）　地方志工作机构、承担地方志工作任务的单位及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_86e00acbdc40_29 : Rule :=
  ⟨"地方志工作机构、承担地方志工作任务的单位及其工作人员有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_86e00acbdc40_29 (e : Evidence) :
    (review check_86e00acbdc40_29 e = .supervisorBranch ∨ review check_86e00acbdc40_29 e = .otherBranch) ↔
      identified check_86e00acbdc40_29 e :=
  identified_iff check_86e00acbdc40_29 e
example : tests check_86e00acbdc40_29 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第四十条（节选）　社会保险费征收机构擅自更改失业保险费缴费基数、费率，导致少收或者多收失业保险费的，由有关行政部门责令其追缴少收的失业保险费或者退还多收的失业保险费；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9a248f14b8e5_40 : Rule :=
  ⟨"社会保险费征收机构擅自更改失业保险费缴费基数、费率，导致少收或者多收失业保险费的，由有关行政部门责令其追缴少收的失业保险费或者退还多收的失业保险费；", none, "依法给予处分"⟩
theorem rule_9a248f14b8e5_40 (e : Evidence) :
    (review check_9a248f14b8e5_40 e = .supervisorBranch ∨ review check_9a248f14b8e5_40 e = .otherBranch) ↔
      identified check_9a248f14b8e5_40 e :=
  identified_iff check_9a248f14b8e5_40 e
example : tests check_9a248f14b8e5_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十七条（节选）　县级以上人民政府教育、人力资源社会保障等学校主管部门和其他有关部门不履行本条例规定职责的，由本级人民政府或者上级人民政府教育、人力资源社会保障等学校主管部门和其他有关部门责令限期改正；逾期不改正的，予以通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1f6be3fb7d81_67 : Rule :=
  ⟨"县级以上人民政府教育、人力资源社会保障等学校主管部门和其他有关部门不履行本条例规定职责的，由本级人民政府或者上级人民政府教育、人力资源社会保障等学校主管部门和其他有关部门责令限期改正；逾期不改正的，予以通报批评，", none, "依法给予处分"⟩
theorem rule_1f6be3fb7d81_67 (e : Evidence) :
    (review check_1f6be3fb7d81_67 e = .supervisorBranch ∨ review check_1f6be3fb7d81_67 e = .otherBranch) ↔
      identified check_1f6be3fb7d81_67 e :=
  identified_iff check_1f6be3fb7d81_67 e
example : tests check_1f6be3fb7d81_67 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十八条（节选）　学校不履行本条例规定的安全教育和安全管理职责的，由县级以上人民政府教育、人力资源社会保障等学校主管部门按照职责责令限期改正；逾期不改正的，予以通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1f6be3fb7d81_68 : Rule :=
  ⟨"学校不履行本条例规定的安全教育和安全管理职责的，由县级以上人民政府教育、人力资源社会保障等学校主管部门按照职责责令限期改正；逾期不改正的，予以通报批评，", none, "依法给予处分"⟩
theorem rule_1f6be3fb7d81_68 (e : Evidence) :
    (review check_1f6be3fb7d81_68 e = .supervisorBranch ∨ review check_1f6be3fb7d81_68 e = .otherBranch) ↔
      identified check_1f6be3fb7d81_68 e :=
  identified_iff check_1f6be3fb7d81_68 e
example : tests check_1f6be3fb7d81_68 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十七条（节选）　县级以上人民政府司法行政部门、乡镇人民政府、街道办事处、基层司法所及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为的，由上级人民政府或者有关部门责令改正，并予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7bba3c8420ee_57 : Rule :=
  ⟨"县级以上人民政府司法行政部门、乡镇人民政府、街道办事处、基层司法所及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为的，由上级人民政府或者有关部门责令改正，并予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_7bba3c8420ee_57 (e : Evidence) :
    (review check_7bba3c8420ee_57 e = .supervisorBranch ∨ review check_7bba3c8420ee_57 e = .otherBranch) ↔
      identified check_7bba3c8420ee_57 e :=
  identified_iff check_7bba3c8420ee_57 e
example : tests check_7bba3c8420ee_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第六十五条（节选）　国家机关及其工作人员违反本办法规定，侵犯律师执业权利的，根据国家机关的管理权限，由所在的管理机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3f7309f9e04f_65 : Rule :=
  ⟨"国家机关及其工作人员违反本办法规定，侵犯律师执业权利的，根据国家机关的管理权限，由所在的管理机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_3f7309f9e04f_65 (e : Evidence) :
    (review check_3f7309f9e04f_65 e = .supervisorBranch ∨ review check_3f7309f9e04f_65 e = .otherBranch) ↔
      identified check_3f7309f9e04f_65 e :=
  identified_iff check_3f7309f9e04f_65 e
example : tests check_3f7309f9e04f_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第六十三条（节选）　违反本条例第五十四条规定，县级以上人民政府有关部门发现违法行为或者收到检举和控告，不依法处理的，由本级人民政府或者上一级人民政府主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9a527fc6e3f4_63 : Rule :=
  ⟨"违反本条例第五十四条规定，县级以上人民政府有关部门发现违法行为或者收到检举和控告，不依法处理的，由本级人民政府或者上一级人民政府主管部门责令改正，", none, "依法给予处分"⟩
theorem rule_9a527fc6e3f4_63 (e : Evidence) :
    (review check_9a527fc6e3f4_63 e = .supervisorBranch ∨ review check_9a527fc6e3f4_63 e = .otherBranch) ↔
      identified check_9a527fc6e3f4_63 e :=
  identified_iff check_9a527fc6e3f4_63 e
example : tests check_9a527fc6e3f4_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第四十七条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_74e9b18dd9da_47 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_74e9b18dd9da_47 (e : Evidence) :
    (review check_74e9b18dd9da_47 e = .supervisorBranch ∨ review check_74e9b18dd9da_47 e = .otherBranch) ↔
      identified check_74e9b18dd9da_47 e :=
  identified_iff check_74e9b18dd9da_47 e
example : tests check_74e9b18dd9da_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十六条（节选）　国家机关及其工作人员违反本条例规定，不履行保护未成年人合法权益的职责，或者侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复的，由其所在单位或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a2efe1393b67_56 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不履行保护未成年人合法权益的职责，或者侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复的，由其所在单位或者上级机关责令改正，", none, "依法给予处分"⟩
theorem rule_a2efe1393b67_56 (e : Evidence) :
    (review check_a2efe1393b67_56 e = .supervisorBranch ∨ review check_a2efe1393b67_56 e = .otherBranch) ↔
      identified check_a2efe1393b67_56 e :=
  identified_iff check_a2efe1393b67_56 e
example : tests check_a2efe1393b67_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十八条（节选）　学校、幼儿园、托儿所等单位及其工作人员违反本条例第三章的规定，不履行保护未成年人合法权益的义务或者侵害未成年人合法权益的，由其所在单位或者教育行政管理部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a2efe1393b67_58 : Rule :=
  ⟨"学校、幼儿园、托儿所等单位及其工作人员违反本条例第三章的规定，不履行保护未成年人合法权益的义务或者侵害未成年人合法权益的，由其所在单位或者教育行政管理部门责令改正，", none, "依法给予处分"⟩
theorem rule_a2efe1393b67_58 (e : Evidence) :
    (review check_a2efe1393b67_58 e = .supervisorBranch ∨ review check_a2efe1393b67_58 e = .otherBranch) ↔
      identified check_a2efe1393b67_58 e :=
  identified_iff check_a2efe1393b67_58 e
example : tests check_a2efe1393b67_58 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第六十条（节选）　法律援助机构未按照办理法律援助事项补贴标准向法律援助人员支付补贴的，由司法行政部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_722b769ff7dd_60 : Rule :=
  ⟨"法律援助机构未按照办理法律援助事项补贴标准向法律援助人员支付补贴的，由司法行政部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_722b769ff7dd_60 (e : Evidence) :
    (review check_722b769ff7dd_60 e = .supervisorBranch ∨ review check_722b769ff7dd_60 e = .otherBranch) ↔
      identified check_722b769ff7dd_60 e :=
  identified_iff check_722b769ff7dd_60 e
example : tests check_722b769ff7dd_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第四十一条（节选）　违反本条例第三十六条第二款规定，引航机构无故拒绝或者拖延引航的，由地级以上市人民政府港口行政管理部门责令引航机构改正；拒不改正的，对直接负责的主管人员以及其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_5cb5fa1f73a2_41 : Rule :=
  ⟨"违反本条例第三十六条第二款规定，引航机构无故拒绝或者拖延引航的，由地级以上市人民政府港口行政管理部门责令引航机构改正；拒不改正的，", none, "给予处分"⟩
theorem rule_5cb5fa1f73a2_41 (e : Evidence) :
    (review check_5cb5fa1f73a2_41 e = .supervisorBranch ∨ review check_5cb5fa1f73a2_41 e = .otherBranch) ↔
      identified check_5cb5fa1f73a2_41 e :=
  identified_iff check_5cb5fa1f73a2_41 e
example : tests check_5cb5fa1f73a2_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第四十四条（节选）　行政机关违法干预港口经营人的经营自主权的，由其上级行政机关或者监察机关责令改正；向港口经营人摊派财物或者违法收取费用的，责令退回；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5cb5fa1f73a2_44 : Rule :=
  ⟨"行政机关违法干预港口经营人的经营自主权的，由其上级行政机关或者监察机关责令改正；向港口经营人摊派财物或者违法收取费用的，责令退回；情节严重的，", none, "依法给予处分"⟩
theorem rule_5cb5fa1f73a2_44 (e : Evidence) :
    (review check_5cb5fa1f73a2_44 e = .supervisorBranch ∨ review check_5cb5fa1f73a2_44 e = .otherBranch) ↔
      identified check_5cb5fa1f73a2_44 e :=
  identified_iff check_5cb5fa1f73a2_44 e
example : tests check_5cb5fa1f73a2_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第六十五条（节选）　造成社会保险基金重大损失的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1f31acfacfe0_65 : Rule :=
  ⟨"造成社会保险基金重大损失的，", none, "依法给予处分"⟩
theorem rule_1f31acfacfe0_65 (e : Evidence) :
    (review check_1f31acfacfe0_65 e = .supervisorBranch ∨ review check_1f31acfacfe0_65 e = .otherBranch) ↔
      identified check_1f31acfacfe0_65 e :=
  identified_iff check_1f31acfacfe0_65 e
example : tests check_1f31acfacfe0_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第六十六条（节选）　有本条第一款、第二款规定违法行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_1f31acfacfe0_66 : Rule :=
  ⟨"有本条第一款、第二款规定违法行为的，", none, "依法给予处分"⟩
theorem rule_1f31acfacfe0_66 (e : Evidence) :
    (review check_1f31acfacfe0_66 e = .supervisorBranch ∨ review check_1f31acfacfe0_66 e = .otherBranch) ↔
      identified check_1f31acfacfe0_66 e :=
  identified_iff check_1f31acfacfe0_66 e
example : tests check_1f31acfacfe0_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十七条（节选）　违反本条例规定，社会救助管理部门、社会救助经办机构及其工作人员有下列情形之一的，由有关机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_8df9b92c80c1_87 : Rule :=
  ⟨"违反本条例规定，社会救助管理部门、社会救助经办机构及其工作人员有下列情形之一的，由有关机关责令改正；", none, "依法给予处分"⟩
theorem rule_8df9b92c80c1_87 (e : Evidence) :
    (review check_8df9b92c80c1_87 e = .supervisorBranch ∨ review check_8df9b92c80c1_87 e = .otherBranch) ↔
      identified check_8df9b92c80c1_87 e :=
  identified_iff check_8df9b92c80c1_87 e
example : tests check_8df9b92c80c1_87 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十八条（节选）　救助管理机构违反本条例第六十七条规定实行托养的，由有关机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8df9b92c80c1_88 : Rule :=
  ⟨"救助管理机构违反本条例第六十七条规定实行托养的，由有关机关责令改正；", none, "依法给予处分"⟩
theorem rule_8df9b92c80c1_88 (e : Evidence) :
    (review check_8df9b92c80c1_88 e = .supervisorBranch ∨ review check_8df9b92c80c1_88 e = .otherBranch) ↔
      identified check_8df9b92c80c1_88 e :=
  identified_iff check_8df9b92c80c1_88 e
example : tests check_8df9b92c80c1_88 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第九十二条（节选）　有关单位或者机构违反本条例第八十一条第一款规定，不配合县级以上人民政府民政部门和其他社会救助管理部门根据申请人请求、委托，代为查询、核对申请人社会救助有关信息的，由上级主管部门责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8df9b92c80c1_92 : Rule :=
  ⟨"有关单位或者机构违反本条例第八十一条第一款规定，不配合县级以上人民政府民政部门和其他社会救助管理部门根据申请人请求、委托，代为查询、核对申请人社会救助有关信息的，由上级主管部门责令改正；", none, "依法给予处分"⟩
theorem rule_8df9b92c80c1_92 (e : Evidence) :
    (review check_8df9b92c80c1_92 e = .supervisorBranch ∨ review check_8df9b92c80c1_92 e = .otherBranch) ↔
      identified check_8df9b92c80c1_92 e :=
  identified_iff check_8df9b92c80c1_92 e
example : tests check_8df9b92c80c1_92 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十八条（节选）　铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的，由铁路监督管理机构责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e0da50bc38ba_48 : Rule :=
  ⟨"铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的，由铁路监督管理机构责令改正；", none, "依法给予处分"⟩
theorem rule_e0da50bc38ba_48 (e : Evidence) :
    (review check_e0da50bc38ba_48 e = .supervisorBranch ∨ review check_e0da50bc38ba_48 e = .otherBranch) ↔
      identified check_e0da50bc38ba_48 e :=
  identified_iff check_e0da50bc38ba_48 e
example : tests check_e0da50bc38ba_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第四十九条（节选）　铁路沿线各级人民政府、有关行政管理部门及其工作人员未按照本条例规定履行铁路安全管理职责，或者在铁路安全管理工作中玩忽职守、滥用职权、徇私舞弊的，由其上级机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e0da50bc38ba_49 : Rule :=
  ⟨"铁路沿线各级人民政府、有关行政管理部门及其工作人员未按照本条例规定履行铁路安全管理职责，或者在铁路安全管理工作中玩忽职守、滥用职权、徇私舞弊的，由其上级机关责令改正；", none, "依法给予处分"⟩
theorem rule_e0da50bc38ba_49 (e : Evidence) :
    (review check_e0da50bc38ba_49 e = .supervisorBranch ∨ review check_e0da50bc38ba_49 e = .otherBranch) ↔
      identified check_e0da50bc38ba_49 e :=
  identified_iff check_e0da50bc38ba_49 e
example : tests check_e0da50bc38ba_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第四十四条（节选）　违反本条例规定，未按照国家规定设置应急避难场所，保持疏散通道完好与畅通和设置明显标志的，或者未制定地震应急预案、不开展相应地震应急疏散演练的，由县级以上人民政府地震工作主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_eb38f7e91d65_44 : Rule :=
  ⟨"违反本条例规定，未按照国家规定设置应急避难场所，保持疏散通道完好与畅通和设置明显标志的，或者未制定地震应急预案、不开展相应地震应急疏散演练的，由县级以上人民政府地震工作主管部门责令限期改正；逾期未改正的，", none, "依法给予处分"⟩
theorem rule_eb38f7e91d65_44 (e : Evidence) :
    (review check_eb38f7e91d65_44 e = .supervisorBranch ∨ review check_eb38f7e91d65_44 e = .otherBranch) ↔
      identified check_eb38f7e91d65_44 e :=
  identified_iff check_eb38f7e91d65_44 e
example : tests check_eb38f7e91d65_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第六十四条（节选）　违反本条例规定，学校不依法履行职责造成不良后果的，由教育行政部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_f20e1015ece9_64 : Rule :=
  ⟨"违反本条例规定，学校不依法履行职责造成不良后果的，由教育行政部门责令改正，通报批评；情节严重的，", none, "给予处分"⟩
theorem rule_f20e1015ece9_64 (e : Evidence) :
    (review check_f20e1015ece9_64 e = .supervisorBranch ∨ review check_f20e1015ece9_64 e = .otherBranch) ↔
      identified check_f20e1015ece9_64 e :=
  identified_iff check_f20e1015ece9_64 e
example : tests check_f20e1015ece9_64 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
