import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第五十二条（节选）　县级以上人民政府及其有关部门在各自职责范围内依法监督查处下列行为，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_1d5c2d7c2c8b_52 : Rule :=
  ⟨"县级以上人民政府及其有关部门在各自职责范围内依法监督查处下列行为，", none, "依法给予处分"⟩
theorem rule_1d5c2d7c2c8b_52 (e : Evidence) :
    (review check_1d5c2d7c2c8b_52 e = .supervisorBranch ∨ review check_1d5c2d7c2c8b_52 e = .otherBranch) ↔
      identified check_1d5c2d7c2c8b_52 e :=
  identified_iff check_1d5c2d7c2c8b_52 e
example : tests check_1d5c2d7c2c8b_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十七条（节选）　各级人民政府及其有关主管部门有下列行为之一的，由其上级行政机关或者监察机关责令限期改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_0506156c8070_57 : Rule :=
  ⟨"各级人民政府及其有关主管部门有下列行为之一的，由其上级行政机关或者监察机关责令限期改正、通报批评，", none, "依法给予处分"⟩
theorem rule_0506156c8070_57 (e : Evidence) :
    (review check_0506156c8070_57 e = .supervisorBranch ∨ review check_0506156c8070_57 e = .otherBranch) ↔
      identified check_0506156c8070_57 e :=
  identified_iff check_0506156c8070_57 e
example : tests check_0506156c8070_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第五十四条（节选）　人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_9384ca51bc0b_54 : Rule :=
  ⟨"人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_9384ca51bc0b_54 (e : Evidence) :
    (review check_9384ca51bc0b_54 e = .supervisorBranch ∨ review check_9384ca51bc0b_54 e = .otherBranch) ↔
      identified check_9384ca51bc0b_54 e :=
  identified_iff check_9384ca51bc0b_54 e
example : tests check_9384ca51bc0b_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第三十二条（节选）　县级以上人民政府散装水泥主管部门、散装水泥管理机构和其他有关行政主管部门及其工作人员违反本条例规定，有下列行为之一的，由有关部门按照管理权限责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_bb61ac1fccbc_32 : Rule :=
  ⟨"县级以上人民政府散装水泥主管部门、散装水泥管理机构和其他有关行政主管部门及其工作人员违反本条例规定，有下列行为之一的，由有关部门按照管理权限责令改正，", none, "依法给予处分"⟩
theorem rule_bb61ac1fccbc_32 (e : Evidence) :
    (review check_bb61ac1fccbc_32 e = .supervisorBranch ∨ review check_bb61ac1fccbc_32 e = .otherBranch) ↔
      identified check_bb61ac1fccbc_32 e :=
  identified_iff check_bb61ac1fccbc_32 e
example : tests check_bb61ac1fccbc_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十六条（节选）　各级人民政府、民政等有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_9d2660b36a4d_76 : Rule :=
  ⟨"各级人民政府、民政等有关部门及其工作人员违反本条例规定，有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_9d2660b36a4d_76 (e : Evidence) :
    (review check_9d2660b36a4d_76 e = .supervisorBranch ∨ review check_9d2660b36a4d_76 e = .otherBranch) ↔
      identified check_9d2660b36a4d_76 e :=
  identified_iff check_9d2660b36a4d_76 e
example : tests check_9d2660b36a4d_76 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第四十二条（节选）　古树名木主管部门和相关主管部门及其工作人员违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_84cb87b14cc1_42 : Rule :=
  ⟨"古树名木主管部门和相关主管部门及其工作人员违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门", none, "依法给予处分"⟩
theorem rule_84cb87b14cc1_42 (e : Evidence) :
    (review check_84cb87b14cc1_42 e = .supervisorBranch ∨ review check_84cb87b14cc1_42 e = .otherBranch) ↔
      identified check_84cb87b14cc1_42 e :=
  identified_iff check_84cb87b14cc1_42 e
example : tests check_84cb87b14cc1_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十九条（节选）　有关行政主管部门违反本条例规定，有下列行为之一，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_edea94233596_39 : Rule :=
  ⟨"有关行政主管部门违反本条例规定，有下列行为之一，造成严重后果的，", none, "依法给予处分"⟩
theorem rule_edea94233596_39 (e : Evidence) :
    (review check_edea94233596_39 e = .supervisorBranch ∨ review check_edea94233596_39 e = .otherBranch) ↔
      identified check_edea94233596_39 e :=
  identified_iff check_edea94233596_39 e
example : tests check_edea94233596_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第六十四条（节选）　各级人民政府、生态环境主管部门和其他负有土壤污染防治监督管理职责的部门及其工作人员有下列行为之一的，按照管理权限，由其主管机关或者监察机关依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_47c7ed41ecfb_64 : Rule :=
  ⟨"各级人民政府、生态环境主管部门和其他负有土壤污染防治监督管理职责的部门及其工作人员有下列行为之一的，按照管理权限，由其主管机关或者监察机关依法责令改正，", none, "依法给予处分"⟩
theorem rule_47c7ed41ecfb_64 (e : Evidence) :
    (review check_47c7ed41ecfb_64 e = .supervisorBranch ∨ review check_47c7ed41ecfb_64 e = .otherBranch) ↔
      identified check_47c7ed41ecfb_64 e :=
  identified_iff check_47c7ed41ecfb_64 e
example : tests check_47c7ed41ecfb_64 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第四十五条（节选）　违反本条例规定，县级以上人民政府、地方金融监督管理部门以及其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_5d3eb1b531dd_45 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府、地方金融监督管理部门以及其他有关部门有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_5d3eb1b531dd_45 (e : Evidence) :
    (review check_5d3eb1b531dd_45 e = .supervisorBranch ∨ review check_5d3eb1b531dd_45 e = .otherBranch) ↔
      identified check_5d3eb1b531dd_45 e :=
  identified_iff check_5d3eb1b531dd_45 e
example : tests check_5d3eb1b531dd_45 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十四条（节选）　城市管理综合执法部门及其执法人员有下列行为之一的，由上级行政主管部门、有关机关或者所在单位责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_168518b7c9d2_44 : Rule :=
  ⟨"城市管理综合执法部门及其执法人员有下列行为之一的，由上级行政主管部门、有关机关或者所在单位责令改正，", none, "依法给予处分"⟩
theorem rule_168518b7c9d2_44 (e : Evidence) :
    (review check_168518b7c9d2_44 e = .supervisorBranch ∨ review check_168518b7c9d2_44 e = .otherBranch) ↔
      identified check_168518b7c9d2_44 e :=
  identified_iff check_168518b7c9d2_44 e
example : tests check_168518b7c9d2_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十六条（节选）　政务部门、公共服务组织违反本条例规定，有下列情形之一的，由有关主管部门按照法定职责责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_78b8edc354ce_76 : Rule :=
  ⟨"政务部门、公共服务组织违反本条例规定，有下列情形之一的，由有关主管部门按照法定职责责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_78b8edc354ce_76 (e : Evidence) :
    (review check_78b8edc354ce_76 e = .supervisorBranch ∨ review check_78b8edc354ce_76 e = .otherBranch) ↔
      identified check_78b8edc354ce_76 e :=
  identified_iff check_78b8edc354ce_76 e
example : tests check_78b8edc354ce_76 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第三十三条（节选）　各级人民政府和政府有关部门有以下情形之一的，由上级人民政府和政府有关部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
处分对象与直接责任核对
-/
def check_ef1d1c65a24d_33 : Rule :=
  ⟨"各级人民政府和政府有关部门有以下情形之一的，由上级人民政府和政府有关部门责令限期改正；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_ef1d1c65a24d_33 (e : Evidence) :
    (review check_ef1d1c65a24d_33 e = .supervisorBranch ∨ review check_ef1d1c65a24d_33 e = .otherBranch) ↔
      identified check_ef1d1c65a24d_33 e :=
  identified_iff check_ef1d1c65a24d_33 e
example : tests check_ef1d1c65a24d_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十一条（节选）　违反本办法第十一条第五款、第十二条规定，违法批准建设项目的，其批准文件无效，给当事人造成损失的，由批准机关依法承担赔偿责任，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_88f858509487_31 : Rule :=
  ⟨"违反本办法第十一条第五款、第十二条规定，违法批准建设项目的，其批准文件无效，给当事人造成损失的，由批准机关依法承担赔偿责任，并", none, "依法给予处分"⟩
theorem rule_88f858509487_31 (e : Evidence) :
    (review check_88f858509487_31 e = .supervisorBranch ∨ review check_88f858509487_31 e = .otherBranch) ↔
      identified check_88f858509487_31 e :=
  identified_iff check_88f858509487_31 e
example : tests check_88f858509487_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十七条（节选）　各级人民政府和城乡规划主管部门以及其他相关行政主管部门有下列行为之一的，由上级行政机关或者监察机关依法责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_eb01f3285929_57 : Rule :=
  ⟨"各级人民政府和城乡规划主管部门以及其他相关行政主管部门有下列行为之一的，由上级行政机关或者监察机关依法责令改正、通报批评，", none, "依法给予处分"⟩
theorem rule_eb01f3285929_57 (e : Evidence) :
    (review check_eb01f3285929_57 e = .supervisorBranch ∨ review check_eb01f3285929_57 e = .otherBranch) ↔
      identified check_eb01f3285929_57 e :=
  identified_iff check_eb01f3285929_57 e
example : tests check_eb01f3285929_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十九条（节选）　违反本办法第二十一条第三款规定，用人单位以残疾为由辞退、开除残疾职工，或者违反规定安排残疾职工、残疾人配偶下岗的，由县级以上人民政府有关行政部门责令用人单位限期改正；属于国家机关、国有企业、事业单位的，根据情节轻重，对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象与直接责任核对
-/
def check_aabcd80cb4c1_39 : Rule :=
  ⟨"违反本办法第二十一条第三款规定，用人单位以残疾为由辞退、开除残疾职工，或者违反规定安排残疾职工、残疾人配偶下岗的，由县级以上人民政府有关行政部门责令用人单位限期改正；属于国家机关、国有企业、事业单位的，根据情节轻重，", none, "给予行政处分"⟩
theorem rule_aabcd80cb4c1_39 (e : Evidence) :
    (review check_aabcd80cb4c1_39 e = .supervisorBranch ∨ review check_aabcd80cb4c1_39 e = .otherBranch) ↔
      identified check_aabcd80cb4c1_39 e :=
  identified_iff check_aabcd80cb4c1_39 e
example : tests check_aabcd80cb4c1_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第四十一条（节选）　各级残疾人联合会及其工作人员有下列行为之一的，由监察机关责令改正；情节严重的，依法对直接负责的主管人员和其他直接责任人员给予处分:
处分对象与直接责任核对
-/
def check_aabcd80cb4c1_41 : Rule :=
  ⟨"各级残疾人联合会及其工作人员有下列行为之一的，由监察机关责令改正；情节严重的，依法", none, "给予处分"⟩
theorem rule_aabcd80cb4c1_41 (e : Evidence) :
    (review check_aabcd80cb4c1_41 e = .supervisorBranch ∨ review check_aabcd80cb4c1_41 e = .otherBranch) ↔
      identified check_aabcd80cb4c1_41 e :=
  identified_iff check_aabcd80cb4c1_41 e
example : tests check_aabcd80cb4c1_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
原文节选
第三十五条（节选）　节能监督管理部门或者有关部门和机构及其工作人员违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，由有关机关按照管理权限给予处分:
处分对象及实施权限核对
-/
def check_42a2ead5104d_35 : Rule :=
  ⟨"节能监督管理部门或者有关部门和机构及其工作人员违反本办法规定，有下列情形之一的，", some "由有关机关按照管理权限", "给予处分"⟩
theorem rule_42a2ead5104d_35 (e : Evidence) :
    (review check_42a2ead5104d_35 e = .supervisorBranch ∨ review check_42a2ead5104d_35 e = .otherBranch) ↔
      identified check_42a2ead5104d_35 e :=
  identified_iff check_42a2ead5104d_35 e
example : tests check_42a2ead5104d_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十九条（节选）　县级以上人民政府民政部门和其他有关部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_36cb7aec25a5_49 : Rule :=
  ⟨"县级以上人民政府民政部门和其他有关部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正；", none, "依法给予处分"⟩
theorem rule_36cb7aec25a5_49 (e : Evidence) :
    (review check_36cb7aec25a5_49 e = .supervisorBranch ∨ review check_36cb7aec25a5_49 e = .otherBranch) ↔
      identified check_36cb7aec25a5_49 e :=
  identified_iff check_36cb7aec25a5_49 e
example : tests check_36cb7aec25a5_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第七十三条（节选）　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门或者监察机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_641e3d33b94c_73 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门或者监察机关责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_641e3d33b94c_73 (e : Evidence) :
    (review check_641e3d33b94c_73 e = .supervisorBranch ∨ review check_641e3d33b94c_73 e = .otherBranch) ↔
      identified check_641e3d33b94c_73 e :=
  identified_iff check_641e3d33b94c_73 e
example : tests check_641e3d33b94c_73 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第六十一条（节选）　县级以上人民政府及其有关部门违反本条例规定，有下列行为之一，由上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_568236a136d9_61 : Rule :=
  ⟨"县级以上人民政府及其有关部门违反本条例规定，有下列行为之一，由上级主管部门或者监察机关", none, "依法给予行政处分"⟩
theorem rule_568236a136d9_61 (e : Evidence) :
    (review check_568236a136d9_61 e = .supervisorBranch ∨ review check_568236a136d9_61 e = .otherBranch) ↔
      identified check_568236a136d9_61 e :=
  identified_iff check_568236a136d9_61 e
example : tests check_568236a136d9_61 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十七条（节选）　违反本办法规定，乡、民族乡、镇人民政府、街道办事处，或者县级人民政府有关部门及其工作人员有下列行为之一的，由其上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_94fa0fd9c1e6_37 : Rule :=
  ⟨"违反本办法规定，乡、民族乡、镇人民政府、街道办事处，或者县级人民政府有关部门及其工作人员有下列行为之一的，由其上级主管部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_94fa0fd9c1e6_37 (e : Evidence) :
    (review check_94fa0fd9c1e6_37 e = .supervisorBranch ∨ review check_94fa0fd9c1e6_37 e = .otherBranch) ↔
      identified check_94fa0fd9c1e6_37 e :=
  identified_iff check_94fa0fd9c1e6_37 e
example : tests check_94fa0fd9c1e6_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十七条（节选）　县级以上人民政府林业等有关主管部门和种苗机构及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_a1748d8fa2ae_47 : Rule :=
  ⟨"县级以上人民政府林业等有关主管部门和种苗机构及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门责令改正，", none, "依法给予处分"⟩
theorem rule_a1748d8fa2ae_47 (e : Evidence) :
    (review check_a1748d8fa2ae_47 e = .supervisorBranch ∨ review check_a1748d8fa2ae_47 e = .otherBranch) ↔
      identified check_a1748d8fa2ae_47 e :=
  identified_iff check_a1748d8fa2ae_47 e
example : tests check_a1748d8fa2ae_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第三十条（节选）　县级以上人民政府水行政主管部门或者其他有关部门及其工作人员，在水能资源开发利用管理工作中有下列行为之一的，由其上级行政主管部门或者本级行政主管部门、监察部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_dcc5af0d7460_30 : Rule :=
  ⟨"县级以上人民政府水行政主管部门或者其他有关部门及其工作人员，在水能资源开发利用管理工作中有下列行为之一的，由其上级行政主管部门或者本级行政主管部门、监察部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_dcc5af0d7460_30 (e : Evidence) :
    (review check_dcc5af0d7460_30 e = .supervisorBranch ∨ review check_dcc5af0d7460_30 e = .otherBranch) ↔
      identified check_dcc5af0d7460_30 e :=
  identified_iff check_dcc5af0d7460_30 e
example : tests check_dcc5af0d7460_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第四十三条（节选）　海洋环境监督管理有关部门及其工作人员有下列行为之一的，由上级主管部门或者监察部门对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_14f0bb271a82_43 : Rule :=
  ⟨"海洋环境监督管理有关部门及其工作人员有下列行为之一的，由上级主管部门或者监察部门", none, "依法给予行政处分"⟩
theorem rule_14f0bb271a82_43 (e : Evidence) :
    (review check_14f0bb271a82_43 e = .supervisorBranch ∨ review check_14f0bb271a82_43 e = .otherBranch) ↔
      identified check_14f0bb271a82_43 e :=
  identified_iff check_14f0bb271a82_43 e
example : tests check_14f0bb271a82_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十三条（节选）　违反本条例规定，燃气管理部门和其他有关部门的工作人员有下列行为之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_b298f7706940_53 : Rule :=
  ⟨"违反本条例规定，燃气管理部门和其他有关部门的工作人员有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_b298f7706940_53 (e : Evidence) :
    (review check_b298f7706940_53 e = .supervisorBranch ∨ review check_b298f7706940_53 e = .otherBranch) ↔
      identified check_b298f7706940_53 e :=
  identified_iff check_b298f7706940_53 e
example : tests check_b298f7706940_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第七十一条（节选）　违反本条例规定，自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构、公共信用信息提供单位及其工作人员有下列行为之一的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_c7b050c547da_71 : Rule :=
  ⟨"违反本条例规定，自治区、设区的市人民政府发展改革部门确定的公共信用信息工作机构、公共信用信息提供单位及其工作人员有下列行为之一的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_c7b050c547da_71 (e : Evidence) :
    (review check_c7b050c547da_71 e = .supervisorBranch ∨ review check_c7b050c547da_71 e = .otherBranch) ↔
      identified check_c7b050c547da_71 e :=
  identified_iff check_c7b050c547da_71 e
example : tests check_c7b050c547da_71 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十八条（节选）　县级以上人民政府及其有关部门有下列情形之一的，由上级人民政府或者有关部门责令改正；拒不改正的，予以通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_54b7a84fb807_88 : Rule :=
  ⟨"县级以上人民政府及其有关部门有下列情形之一的，由上级人民政府或者有关部门责令改正；拒不改正的，予以通报批评，并", none, "依法给予处分"⟩
theorem rule_54b7a84fb807_88 (e : Evidence) :
    (review check_54b7a84fb807_88 e = .supervisorBranch ∨ review check_54b7a84fb807_88 e = .otherBranch) ↔
      identified check_54b7a84fb807_88 e :=
  identified_iff check_54b7a84fb807_88 e
example : tests check_54b7a84fb807_88 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十九条（节选）　县级以上人民政府科学技术行政部门和其他有关部门、科学技术项目承担单位及其工作人员违反本条例规定，有下列情形之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_54b7a84fb807_89 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门和其他有关部门、科学技术项目承担单位及其工作人员违反本条例规定，有下列情形之一的，由有关机关", none, "依法给予处分"⟩
theorem rule_54b7a84fb807_89 (e : Evidence) :
    (review check_54b7a84fb807_89 e = .supervisorBranch ∨ review check_54b7a84fb807_89 e = .otherBranch) ↔
      identified check_54b7a84fb807_89 e :=
  identified_iff check_54b7a84fb807_89 e
example : tests check_54b7a84fb807_89 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十七条（节选）　违反本条例规定，有关部门未按要求提供涉税信息或者不履行税收协助义务的，由税务机关书面通知其改正；逾期不改正的，报告本级人民政府或者其上级主管部门，由本级人民政府或者其上级主管部门责令改正；造成税收流失的，由本级人民政府或者其上级主管部门根据情节轻重和流失程度，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7fee84fa050b_37 : Rule :=
  ⟨"违反本条例规定，有关部门未按要求提供涉税信息或者不履行税收协助义务的，由税务机关书面通知其改正；逾期不改正的，报告本级人民政府或者其上级主管部门，由本级人民政府或者其上级主管部门责令改正；造成税收流失的，由本级人民政府或者其上级主管部门根据情节轻重和流失程度，", none, "依法给予处分"⟩
theorem rule_7fee84fa050b_37 (e : Evidence) :
    (review check_7fee84fa050b_37 e = .supervisorBranch ∨ review check_7fee84fa050b_37 e = .otherBranch) ↔
      identified check_7fee84fa050b_37 e :=
  identified_iff check_7fee84fa050b_37 e
example : tests check_7fee84fa050b_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十九条（节选）　税务机关及其工作人员有下列行为之一的，由本级人民政府或者其上级主管部门根据情节轻重，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_7fee84fa050b_39 : Rule :=
  ⟨"税务机关及其工作人员有下列行为之一的，由本级人民政府或者其上级主管部门根据情节轻重，", none, "依法给予处分"⟩
theorem rule_7fee84fa050b_39 (e : Evidence) :
    (review check_7fee84fa050b_39 e = .supervisorBranch ∨ review check_7fee84fa050b_39 e = .otherBranch) ↔
      identified check_7fee84fa050b_39 e :=
  identified_iff check_7fee84fa050b_39 e
example : tests check_7fee84fa050b_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十六条（节选）　自治区人民政府、红树林资源所在地各级人民政府以及有关主管部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_22f85990662f_26 : Rule :=
  ⟨"自治区人民政府、红树林资源所在地各级人民政府以及有关主管部门有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_22f85990662f_26 (e : Evidence) :
    (review check_22f85990662f_26 e = .supervisorBranch ∨ review check_22f85990662f_26 e = .otherBranch) ↔
      identified check_22f85990662f_26 e :=
  identified_iff check_22f85990662f_26 e
example : tests check_22f85990662f_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第三十五条（节选）　交通运输主管部门和其他有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级主管部门依法给予处分；
处分对象及实施权限核对
-/
def check_d04208e346a6_35 : Rule :=
  ⟨"交通运输主管部门和其他有关部门及其工作人员，有下列行为之一的，", some "由其所在单位或者上级主管部门", "依法给予处分"⟩
theorem rule_d04208e346a6_35 (e : Evidence) :
    (review check_d04208e346a6_35 e = .supervisorBranch ∨ review check_d04208e346a6_35 e = .otherBranch) ↔
      identified check_d04208e346a6_35 e :=
  identified_iff check_d04208e346a6_35 e
example : tests check_d04208e346a6_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第四十条（节选）　邮政管理部门工作人员有下列行为之一的，由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_395b168e7eb3_40 : Rule :=
  ⟨"邮政管理部门工作人员有下列行为之一的，由其所在单位或者有关主管部门", none, "依法给予处分"⟩
theorem rule_395b168e7eb3_40 (e : Evidence) :
    (review check_395b168e7eb3_40 e = .supervisorBranch ∨ review check_395b168e7eb3_40 e = .otherBranch) ↔
      identified check_395b168e7eb3_40 e :=
  identified_iff check_395b168e7eb3_40 e
example : tests check_395b168e7eb3_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第五十五条（节选）　县级以上人民政府地震工作主管部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
处分对象与直接责任核对
-/
def check_1bc0869c33b6_55 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门以及其他依照本条例规定行使监督管理职权的部门，有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_1bc0869c33b6_55 (e : Evidence) :
    (review check_1bc0869c33b6_55 e = .supervisorBranch ∨ review check_1bc0869c33b6_55 e = .otherBranch) ↔
      identified check_1bc0869c33b6_55 e :=
  identified_iff check_1bc0869c33b6_55 e
example : tests check_1bc0869c33b6_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十九条（节选）　县级以上人民政府文化主管部门和其他有关部门、非物质文化遗产保护工作机构及其工作人员在非物质文化遗产保护、保存工作中有下列情形之一，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_f7666d3403b1_49 : Rule :=
  ⟨"县级以上人民政府文化主管部门和其他有关部门、非物质文化遗产保护工作机构及其工作人员在非物质文化遗产保护、保存工作中有下列情形之一，", none, "依法给予处分"⟩
theorem rule_f7666d3403b1_49 (e : Evidence) :
    (review check_f7666d3403b1_49 e = .supervisorBranch ∨ review check_f7666d3403b1_49 e = .otherBranch) ↔
      identified check_f7666d3403b1_49 e :=
  identified_iff check_f7666d3403b1_49 e
example : tests check_f7666d3403b1_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十四条（节选）　市场监督管理等有关部门及其工作人员有下列情形之一的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_a5651f64cedf_44 : Rule :=
  ⟨"市场监督管理等有关部门及其工作人员有下列情形之一的，由其上级主管部门或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_a5651f64cedf_44 (e : Evidence) :
    (review check_a5651f64cedf_44 e = .supervisorBranch ∨ review check_a5651f64cedf_44 e = .otherBranch) ↔
      identified check_a5651f64cedf_44 e :=
  identified_iff check_a5651f64cedf_44 e
example : tests check_a5651f64cedf_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
