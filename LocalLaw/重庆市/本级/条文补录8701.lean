import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四十八条（节选）　违反本条例第九条第一款规定，擅自变更电网专项规划，由市和区县（自治县）人民政府责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9b38fdc929af_48 : Rule :=
  ⟨"违反本条例第九条第一款规定，擅自变更电网专项规划，由市和区县（自治县）人民政府责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_9b38fdc929af_48 (e : Evidence) :
    (review check_9b38fdc929af_48 e = .supervisorBranch ∨ review check_9b38fdc929af_48 e = .otherBranch) ↔
      identified check_9b38fdc929af_48 e :=
  identified_iff check_9b38fdc929af_48 e
example : tests check_9b38fdc929af_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第五十六条（节选）　国家机关和本条例规定具有处理信访事项责任的其他组织及其人员，因下列情形之一并且造成严重后果的，对直接负责的主管人员和其他直接责任人员，依照有关规定给予处分；
处分对象与直接责任核对
-/
def check_1c2cf33144fc_56 : Rule :=
  ⟨"国家机关和本条例规定具有处理信访事项责任的其他组织及其人员，因下列情形之一并且造成严重后果的，", none, "依照有关规定给予处分"⟩
theorem rule_1c2cf33144fc_56 (e : Evidence) :
    (review check_1c2cf33144fc_56 e = .supervisorBranch ∨ review check_1c2cf33144fc_56 e = .otherBranch) ↔
      identified check_1c2cf33144fc_56 e :=
  identified_iff check_1c2cf33144fc_56 e
example : tests check_1c2cf33144fc_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第四十一条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织违反本条例第二十六条的规定，制定涉及市场主体经济活动的公共政策措施未进行公平竞争审查或者违反审查标准出台公共政策措施的，由上级机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1e0c451093a7_41 : Rule :=
  ⟨"行政机关和法律、法规授权的具有管理公共事务职能的组织违反本条例第二十六条的规定，制定涉及市场主体经济活动的公共政策措施未进行公平竞争审查或者违反审查标准出台公共政策措施的，由上级机关责令改正；", none, "依法给予处分"⟩
theorem rule_1e0c451093a7_41 (e : Evidence) :
    (review check_1e0c451093a7_41 e = .supervisorBranch ∨ review check_1e0c451093a7_41 e = .otherBranch) ↔
      identified check_1e0c451093a7_41 e :=
  identified_iff check_1e0c451093a7_41 e
example : tests check_1e0c451093a7_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十九条（节选）　公共文化设施管理单位违反本办法第二十条第二款规定，未按照规定向社会公布公共文化服务开展情况的，由其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_e5e70d0fa486_49 : Rule :=
  ⟨"公共文化设施管理单位违反本办法第二十条第二款规定，未按照规定向社会公布公共文化服务开展情况的，由其主管部门责令限期改正；造成严重后果的，", none, "依法给予处分"⟩
theorem rule_e5e70d0fa486_49 (e : Evidence) :
    (review check_e5e70d0fa486_49 e = .supervisorBranch ∨ review check_e5e70d0fa486_49 e = .otherBranch) ↔
      identified check_e5e70d0fa486_49 e :=
  identified_iff check_e5e70d0fa486_49 e
example : tests check_e5e70d0fa486_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第四十二条（节选）　水行政主管部门或者其他依照本办法规定行使监督管理权的部门，未依照本办法规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_8216a44c56b8_42 : Rule :=
  ⟨"水行政主管部门或者其他依照本办法规定行使监督管理权的部门，未依照本办法规定履行职责的，", none, "依法给予行政处分"⟩
theorem rule_8216a44c56b8_42 (e : Evidence) :
    (review check_8216a44c56b8_42 e = .supervisorBranch ∨ review check_8216a44c56b8_42 e = .otherBranch) ↔
      identified check_8216a44c56b8_42 e :=
  identified_iff check_8216a44c56b8_42 e
example : tests check_8216a44c56b8_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第二十三条（节选）　市、区县（自治县）人民政府及其有关部门在工业设计促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_0603ba94536e_23 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门在工业设计促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，由有权机关", none, "依法给予处分"⟩
theorem rule_0603ba94536e_23 (e : Evidence) :
    (review check_0603ba94536e_23 e = .supervisorBranch ∨ review check_0603ba94536e_23 e = .otherBranch) ↔
      identified check_0603ba94536e_23 e :=
  identified_iff check_0603ba94536e_23 e
example : tests check_0603ba94536e_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第五十三条（节选）　市、区县（自治县）有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常履行职责的，由上级行政机关或者有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_319d75fe0530_53 : Rule :=
  ⟨"市、区县（自治县）有关部门及其工作人员对开发区管理机构上报的事项未及时办理，或者干扰开发区管理机构正常履行职责的，由上级行政机关或者有关机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_319d75fe0530_53 (e : Evidence) :
    (review check_319d75fe0530_53 e = .supervisorBranch ∨ review check_319d75fe0530_53 e = .otherBranch) ↔
      identified check_319d75fe0530_53 e :=
  identified_iff check_319d75fe0530_53 e
example : tests check_319d75fe0530_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第六十四条（节选）　有关行政主管部门、司法机关、文化行政执法机构以及未成年人保护机构的工作人员有以下情形的，相关部门应当实施行政问责，由其所在单位或者上级机关责令改正；情节严重的，由其主管部门或者监察部门对直接负责的主管人员和其他直接责任人员给予行政处分；
处分对象与直接责任核对
-/
def check_3319b6f498f7_64 : Rule :=
  ⟨"有关行政主管部门、司法机关、文化行政执法机构以及未成年人保护机构的工作人员有以下情形的，相关部门应当实施行政问责，由其所在单位或者上级机关责令改正；情节严重的，由其主管部门或者监察部门", none, "给予行政处分"⟩
theorem rule_3319b6f498f7_64 (e : Evidence) :
    (review check_3319b6f498f7_64 e = .supervisorBranch ∨ review check_3319b6f498f7_64 e = .otherBranch) ↔
      identified check_3319b6f498f7_64 e :=
  identified_iff check_3319b6f498f7_64 e
example : tests check_3319b6f498f7_64 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第五十四条（节选）　公共信用服务机构及其工作人员在公共信用信息平台的运行和维护，开展公共信用信息的归集、查询、开放和应用等过程中违反本条例规定的，由发展改革部门责令限期改正；逾期未改正或者情节严重的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_380fb232551f_54 : Rule :=
  ⟨"公共信用服务机构及其工作人员在公共信用信息平台的运行和维护，开展公共信用信息的归集、查询、开放和应用等过程中违反本条例规定的，由发展改革部门责令限期改正；逾期未改正或者情节严重的，由有权机关", none, "依法给予处分"⟩
theorem rule_380fb232551f_54 (e : Evidence) :
    (review check_380fb232551f_54 e = .supervisorBranch ∨ review check_380fb232551f_54 e = .otherBranch) ↔
      identified check_380fb232551f_54 e :=
  identified_iff check_380fb232551f_54 e
example : tests check_380fb232551f_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十六条（节选）　滥用职权，限制、压制科学技术研究开发活动的，由有关部门和单位责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5d8cb914bc4c_66 : Rule :=
  ⟨"滥用职权，限制、压制科学技术研究开发活动的，由有关部门和单位责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_5d8cb914bc4c_66 (e : Evidence) :
    (review check_5d8cb914bc4c_66 e = .supervisorBranch ∨ review check_5d8cb914bc4c_66 e = .otherBranch) ↔
      identified check_5d8cb914bc4c_66 e :=
  identified_iff check_5d8cb914bc4c_66 e
example : tests check_5d8cb914bc4c_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四十五条（节选）　统计机构、统计人员和有关部门及其工作人员违反本条例第二十一条第一款规定，或者明知统计数据不实不进行调查核实造成不良后果的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分。
处分对象及实施权限核对
-/
def check_842985b7e795_45 : Rule :=
  ⟨"统计机构、统计人员和有关部门及其工作人员违反本条例第二十一条第一款规定，或者明知统计数据不实不进行调查核实造成不良后果的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；", some "由任免机关或者监察机关", "依法给予处分"⟩
theorem rule_842985b7e795_45 (e : Evidence) :
    (review check_842985b7e795_45 e = .supervisorBranch ∨ review check_842985b7e795_45 e = .otherBranch) ↔
      identified check_842985b7e795_45 e :=
  identified_iff check_842985b7e795_45 e
example : tests check_842985b7e795_45 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第三十七条（节选）　价格主管部门、财政部门依照本条例第三十五条、第三十六条规定实施行政处罚时，有下列情形的，应提请有关主管部门或者监察部门对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_c7cd60342733_37 : Rule :=
  ⟨"价格主管部门、财政部门依照本条例第三十五条、第三十六条规定实施行政处罚时，有下列情形的，应提请有关主管部门或者监察部门", none, "依法给予处分"⟩
theorem rule_c7cd60342733_37 (e : Evidence) :
    (review check_c7cd60342733_37 e = .supervisorBranch ∨ review check_c7cd60342733_37 e = .otherBranch) ↔
      identified check_c7cd60342733_37 e :=
  identified_iff check_c7cd60342733_37 e
example : tests check_c7cd60342733_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十五条（节选）　违反本条例规定，学校及其教职员工不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的，由教育行政等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_da9d7d22325c_55 : Rule :=
  ⟨"违反本条例规定，学校及其教职员工不履行预防未成年人犯罪工作职责，或者虐待、歧视相关未成年人的，由教育行政等部门责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_da9d7d22325c_55 (e : Evidence) :
    (review check_da9d7d22325c_55 e = .supervisorBranch ∨ review check_da9d7d22325c_55 e = .otherBranch) ↔
      identified check_da9d7d22325c_55 e :=
  identified_iff check_da9d7d22325c_55 e
example : tests check_da9d7d22325c_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
