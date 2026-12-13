import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第五十四条（节选）　公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c2c209d22cd7_54 : Rule :=
  ⟨"公共人力资源服务机构违反本条例规定的，由上级主管机关责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_c2c209d22cd7_54 (e : Evidence) :
    (review check_c2c209d22cd7_54 e = .supervisorBranch ∨ review check_c2c209d22cd7_54 e = .otherBranch) ↔
      identified check_c2c209d22cd7_54 e :=
  identified_iff check_c2c209d22cd7_54 e
example : tests check_c2c209d22cd7_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十九条（节选）　违反本条例第二十四条规定的，由上级自然资源主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ec49ceb88006_49 : Rule :=
  ⟨"违反本条例第二十四条规定的，由上级自然资源主管部门或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_ec49ceb88006_49 (e : Evidence) :
    (review check_ec49ceb88006_49 e = .supervisorBranch ∨ review check_ec49ceb88006_49 e = .otherBranch) ↔
      identified check_ec49ceb88006_49 e :=
  identified_iff check_ec49ceb88006_49 e
example : tests check_ec49ceb88006_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第五十二条（节选）　因保护不力导致已批准公布的传统村落被列入濒危名单的，由上级人民政府通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ec49ceb88006_52 : Rule :=
  ⟨"因保护不力导致已批准公布的传统村落被列入濒危名单的，由上级人民政府通报批评；", none, "依法给予处分"⟩
theorem rule_ec49ceb88006_52 (e : Evidence) :
    (review check_ec49ceb88006_52 e = .supervisorBranch ∨ review check_ec49ceb88006_52 e = .otherBranch) ↔
      identified check_ec49ceb88006_52 e :=
  identified_iff check_ec49ceb88006_52 e
example : tests check_ec49ceb88006_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第五十五条（节选）　公共文化设施管理单位违反本条例第二十二条规定，未按照规定向社会公布公共文化服务开展情况的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4043d8a9983f_55 : Rule :=
  ⟨"公共文化设施管理单位违反本条例第二十二条规定，未按照规定向社会公布公共文化服务开展情况的，由其主管部门责令限期改正；造成严重后果的，", none, "依法给予处分"⟩
theorem rule_4043d8a9983f_55 (e : Evidence) :
    (review check_4043d8a9983f_55 e = .supervisorBranch ∨ review check_4043d8a9983f_55 e = .otherBranch) ↔
      identified check_4043d8a9983f_55 e :=
  identified_iff check_4043d8a9983f_55 e
example : tests check_4043d8a9983f_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二十一条（节选）　违反本条例规定，批准不符合城市总体规划的市场建设项目的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_7380a93e5b7d_21 : Rule :=
  ⟨"违反本条例规定，批准不符合城市总体规划的市场建设项目的，", none, "依法给予行政处分"⟩
theorem rule_7380a93e5b7d_21 (e : Evidence) :
    (review check_7380a93e5b7d_21 e = .supervisorBranch ∨ review check_7380a93e5b7d_21 e = .otherBranch) ↔
      identified check_7380a93e5b7d_21 e :=
  identified_iff check_7380a93e5b7d_21 e
example : tests check_7380a93e5b7d_21 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第六十九条（节选）　县级以上人民政府城乡规划主管部门或者乡、镇人民政府有下列情形之一的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_e1b3cf9d3cad_69 : Rule :=
  ⟨"县级以上人民政府城乡规划主管部门或者乡、镇人民政府有下列情形之一的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_e1b3cf9d3cad_69 (e : Evidence) :
    (review check_e1b3cf9d3cad_69 e = .supervisorBranch ∨ review check_e1b3cf9d3cad_69 e = .otherBranch) ↔
      identified check_e1b3cf9d3cad_69 e :=
  identified_iff check_e1b3cf9d3cad_69 e
example : tests check_e1b3cf9d3cad_69 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第七十条（节选）　县级以上人民政府有关部门有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_e1b3cf9d3cad_70 : Rule :=
  ⟨"县级以上人民政府有关部门有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_e1b3cf9d3cad_70 (e : Evidence) :
    (review check_e1b3cf9d3cad_70 e = .supervisorBranch ∨ review check_e1b3cf9d3cad_70 e = .otherBranch) ↔
      identified check_e1b3cf9d3cad_70 e :=
  identified_iff check_e1b3cf9d3cad_70 e
example : tests check_e1b3cf9d3cad_70 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第四十条（节选）　违反本办法第十三条规定，负责审批政府投资项目的机关对不符合强制性节能标准的项目予以批准建设的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c18e0e5a40f5_40 : Rule :=
  ⟨"违反本办法第十三条规定，负责审批政府投资项目的机关对不符合强制性节能标准的项目予以批准建设的，", none, "依法给予处分"⟩
theorem rule_c18e0e5a40f5_40 (e : Evidence) :
    (review check_c18e0e5a40f5_40 e = .supervisorBranch ∨ review check_c18e0e5a40f5_40 e = .otherBranch) ↔
      identified check_c18e0e5a40f5_40 e :=
  identified_iff check_c18e0e5a40f5_40 e
example : tests check_c18e0e5a40f5_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第四十二条（节选）　县级以上人民政府有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常行使管理职权，影响工作的，由上级行政机关或者有关部门责令改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_6acfc96cd556_42 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常行使管理职权，影响工作的，由上级行政机关或者有关部门责令改正、通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_6acfc96cd556_42 (e : Evidence) :
    (review check_6acfc96cd556_42 e = .supervisorBranch ∨ review check_6acfc96cd556_42 e = .otherBranch) ↔
      identified check_6acfc96cd556_42 e :=
  identified_iff check_6acfc96cd556_42 e
example : tests check_6acfc96cd556_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十九条（节选）　县级以上人民政府民政主管部门和其他有关部门及其工作人员有下列情形之一的，依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_d543a621503f_49 : Rule :=
  ⟨"县级以上人民政府民政主管部门和其他有关部门及其工作人员有下列情形之一的，依法责令改正，", none, "依法给予处分"⟩
theorem rule_d543a621503f_49 (e : Evidence) :
    (review check_d543a621503f_49 e = .supervisorBranch ∨ review check_d543a621503f_49 e = .otherBranch) ↔
      identified check_d543a621503f_49 e :=
  identified_iff check_d543a621503f_49 e
example : tests check_d543a621503f_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第八十一条（节选）　国家机关及其工作人员不依法履行保护未成年人合法权益的职责，或者侵犯未成年人合法权益，或者对提起申诉、检举、控告的人进行打击报复的，由其所在单位或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_83579ad42747_81 : Rule :=
  ⟨"国家机关及其工作人员不依法履行保护未成年人合法权益的职责，或者侵犯未成年人合法权益，或者对提起申诉、检举、控告的人进行打击报复的，由其所在单位或者上级机关责令改正，", none, "依法给予处分"⟩
theorem rule_83579ad42747_81 (e : Evidence) :
    (review check_83579ad42747_81 e = .supervisorBranch ∨ review check_83579ad42747_81 e = .otherBranch) ↔
      identified check_83579ad42747_81 e :=
  identified_iff check_83579ad42747_81 e
example : tests check_83579ad42747_81 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第四十一条（节选）　违反本条例规定，气象灾害防御重点单位未做好气象灾害防御准备工作的，由县级以上气象主管机构责令限期改正；逾期未改正的，对直接负责的主管人员及其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_161f3c56700e_41 : Rule :=
  ⟨"违反本条例规定，气象灾害防御重点单位未做好气象灾害防御准备工作的，由县级以上气象主管机构责令限期改正；逾期未改正的，", none, "依法给予处分"⟩
theorem rule_161f3c56700e_41 (e : Evidence) :
    (review check_161f3c56700e_41 e = .supervisorBranch ∨ review check_161f3c56700e_41 e = .otherBranch) ↔
      identified check_161f3c56700e_41 e :=
  identified_iff check_161f3c56700e_41 e
example : tests check_161f3c56700e_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四十三条（节选）　县级以上人民政府、有关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9fd83f97aa05_43 : Rule :=
  ⟨"县级以上人民政府、有关主管部门及其工作人员违反本条例规定，有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_9fd83f97aa05_43 (e : Evidence) :
    (review check_9fd83f97aa05_43 e = .supervisorBranch ∨ review check_9fd83f97aa05_43 e = .otherBranch) ↔
      identified check_9fd83f97aa05_43 e :=
  identified_iff check_9fd83f97aa05_43 e
example : tests check_9fd83f97aa05_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第六十二条（节选）　违反本条例第五十三条规定，列入目录的科技资源管理单位不依法提供开放共享服务的，由省人民政府科学技术主管部门责令改正，拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c0971a342a03_62 : Rule :=
  ⟨"违反本条例第五十三条规定，列入目录的科技资源管理单位不依法提供开放共享服务的，由省人民政府科学技术主管部门责令改正，拒不改正的，", none, "依法给予处分"⟩
theorem rule_c0971a342a03_62 (e : Evidence) :
    (review check_c0971a342a03_62 e = .supervisorBranch ∨ review check_c0971a342a03_62 e = .otherBranch) ↔
      identified check_c0971a342a03_62 e :=
  identified_iff check_c0971a342a03_62 e
example : tests check_c0971a342a03_62 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第三十三条（节选）　违反本条例规定，参与遗体捐献工作的单位和人员泄露捐献人、接受人的个人信息和资料或者挪作他用的，由有关部门责令停止违法行为，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_81daaf1c6ef2_33 : Rule :=
  ⟨"违反本条例规定，参与遗体捐献工作的单位和人员泄露捐献人、接受人的个人信息和资料或者挪作他用的，由有关部门责令停止违法行为，", none, "依法给予处分"⟩
theorem rule_81daaf1c6ef2_33 (e : Evidence) :
    (review check_81daaf1c6ef2_33 e = .supervisorBranch ∨ review check_81daaf1c6ef2_33 e = .otherBranch) ↔
      identified check_81daaf1c6ef2_33 e :=
  identified_iff check_81daaf1c6ef2_33 e
example : tests check_81daaf1c6ef2_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
