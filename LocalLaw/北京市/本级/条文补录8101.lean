import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第三十四条（节选）　乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，可以向本级人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_e99c62bae113_34 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，", true, .toward, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_e99c62bae113_34 (e : Evidence) :
    review check_e99c62bae113_34 e = .matched ↔ confirmed check_e99c62bae113_34 e :=
  matched_iff check_e99c62bae113_34 e
example : tests check_e99c62bae113_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十九条（节选）　乡、民族乡、镇人民代表大会代表应当与原选区选民和人民群众保持密切联系，
与字限定与同案行为核对
-/
def check_e99c62bae113_49 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", false, .withParty, "原选区选民和人民群众", "保持", "密切联系"⟩
theorem rule_e99c62bae113_49 (e : Evidence) :
    review check_e99c62bae113_49 e = .matched ↔ confirmed check_e99c62bae113_49 e :=
  matched_iff check_e99c62bae113_49 e
example : tests check_e99c62bae113_49 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第五十三条（节选）　常务委员会通过的国家工作人员任职、免职或者撤职名单，应当向社会公布。
向字限定与同案行为核对
-/
def check_69b9fa6a7fff_53 : Rule :=
  ⟨"常务委员会通过的国家工作人员任职、免职或者撤职名单，", false, .toward, "社会", "公布", ""⟩
theorem rule_69b9fa6a7fff_53 (e : Evidence) :
    review check_69b9fa6a7fff_53 e = .matched ↔ confirmed check_69b9fa6a7fff_53 e :=
  matched_iff check_69b9fa6a7fff_53 e
example : tests check_69b9fa6a7fff_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第二十三条（节选）　新闻记者经大会秘书处安排，可以对会议进行采访报道。
对字限定与同案行为核对
-/
def check_0c0e9e376f6f_23 : Rule :=
  ⟨"新闻记者经大会秘书处安排，", true, .regarding, "会议", "进行", "采访报道"⟩
theorem rule_0c0e9e376f6f_23 (e : Evidence) :
    review check_0c0e9e376f6f_23 e = .matched ↔ confirmed check_0c0e9e376f6f_23 e :=
  matched_iff check_0c0e9e376f6f_23 e
example : tests check_0c0e9e376f6f_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第五十二条（节选）　代表团审议议案和有关报告、审查计划和预算的时候，代表可以向有关国家机关提出询问，
向字限定与同案行为核对
-/
def check_0c0e9e376f6f_52 : Rule :=
  ⟨"代表团审议议案和有关报告、审查计划和预算的时候，代表", true, .toward, "有关国家机关", "提出", "询问"⟩
theorem rule_0c0e9e376f6f_52 (e : Evidence) :
    review check_0c0e9e376f6f_52 e = .matched ↔ confirmed check_0c0e9e376f6f_52 e :=
  matched_iff check_0c0e9e376f6f_52 e
example : tests check_0c0e9e376f6f_52 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第四十条（节选）　公园可以为婴幼儿、老年人、残疾人提供儿童车、轮椅车等游览代步工具。
为字限定与同案行为核对
-/
def check_ddf273c16e37_40 : Rule :=
  ⟨"公园", true, .forParty, "婴幼儿、老年人、残疾人", "提供", "儿童车、轮椅车等游览代步工具"⟩
theorem rule_ddf273c16e37_40 (e : Evidence) :
    review check_ddf273c16e37_40 e = .matched ↔ confirmed check_ddf273c16e37_40 e :=
  matched_iff check_ddf273c16e37_40 e
example : tests check_ddf273c16e37_40 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第二十七条（节选）　行业协会应当为成员提供农业机械化的相关信息咨询、技术指导、市场营销、宣传培训等服务，
为字限定与同案行为核对
-/
def check_7a1870422274_27 : Rule :=
  ⟨"行业协会", false, .forParty, "成员", "提供", "农业机械化的相关信息咨询、技术指导、市场营销、宣传培训等服务"⟩
theorem rule_7a1870422274_27 (e : Evidence) :
    review check_7a1870422274_27 e = .matched ↔ confirmed check_7a1870422274_27 e :=
  matched_iff check_7a1870422274_27 e
example : tests check_7a1870422274_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十七条（节选）　仲裁机构的仲裁决定发生法律效力后，一方当事人不履行，他方当事人可以向人民法院申请执行。
向字限定与同案行为核对
-/
def check_e89f1cef2b5d_37 : Rule :=
  ⟨"仲裁机构的仲裁决定发生法律效力后，一方当事人不履行，他方当事人", true, .toward, "人民法院", "申请", "执行"⟩
theorem rule_e89f1cef2b5d_37 (e : Evidence) :
    review check_e89f1cef2b5d_37 e = .matched ↔ confirmed check_e89f1cef2b5d_37 e :=
  matched_iff check_e89f1cef2b5d_37 e
example : tests check_e89f1cef2b5d_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第九条（节选）　消费者协会应当向消费者提供消费信息和咨询服务，
向字限定与同案行为核对
-/
def check_490acade2619_9 : Rule :=
  ⟨"消费者协会", false, .toward, "消费者", "提供", "消费信息和咨询服务"⟩
theorem rule_490acade2619_9 (e : Evidence) :
    review check_490acade2619_9 e = .matched ↔ confirmed check_490acade2619_9 e :=
  matched_iff check_490acade2619_9 e
example : tests check_490acade2619_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十八条（节选）　受主任会议委托，有关专门委员会可以对人民政府、监察委员会、人民法院、人民检察院的专项工作及相关报告提出意见和建议，
对字限定与同案行为核对
-/
def check_40a96db71e92_18 : Rule :=
  ⟨"受主任会议委托，有关专门委员会", true, .regarding, "人民政府、监察委员会、人民法院、人民检察院的专项工作及相关报告", "提出", "意见和建议"⟩
theorem rule_40a96db71e92_18 (e : Evidence) :
    review check_40a96db71e92_18 e = .matched ↔ confirmed check_40a96db71e92_18 e :=
  matched_iff check_40a96db71e92_18 e
example : tests check_40a96db71e92_18 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十九条（节选）　人民政府、监察委员会、人民法院、人民检察院，可以向本级人民代表大会常务委员会提出对本条例第八十八条所列国家机关工作人员的撤职案。
向字限定与同案行为核对
-/
def check_40a96db71e92_89 : Rule :=
  ⟨"人民政府、监察委员会、人民法院、人民检察院，", true, .toward, "本级人民代表大会常务委员会", "提出", "对本条例第八十八条所列国家机关工作人员的撤职案"⟩
theorem rule_40a96db71e92_89 (e : Evidence) :
    review check_40a96db71e92_89 e = .matched ↔ confirmed check_40a96db71e92_89 e :=
  matched_iff check_40a96db71e92_89 e
example : tests check_40a96db71e92_89 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第三十四条（节选）　市地方金融监督管理部门可以向有关职能部门提出协助请求，
向字限定与同案行为核对
-/
def check_29dd9e4fd8af_34 : Rule :=
  ⟨"市地方金融监督管理部门", true, .toward, "有关职能部门", "提出", "协助请求"⟩
theorem rule_29dd9e4fd8af_34 (e : Evidence) :
    review check_29dd9e4fd8af_34 e = .matched ↔ confirmed check_29dd9e4fd8af_34 e :=
  matched_iff check_29dd9e4fd8af_34 e
example : tests check_29dd9e4fd8af_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十一条（节选）　远郊区燃煤供热设施应当在规定期限内实施清洁能源改造。
在字限定与同案行为核对
-/
def check_070b03337fb1_51 : Rule :=
  ⟨"远郊区燃煤供热设施", false, .setting, "规定期限内", "实施", "清洁能源改造"⟩
theorem rule_070b03337fb1_51 (e : Evidence) :
    review check_070b03337fb1_51 e = .matched ↔ confirmed check_070b03337fb1_51 e :=
  matched_iff check_070b03337fb1_51 e
example : tests check_070b03337fb1_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十八条（节选）　环境保护行政主管部门和认证认可监督管理部门应当对机动车排放检验机构的排放检验情况进行监督检查。
对字限定与同案行为核对
-/
def check_070b03337fb1_68 : Rule :=
  ⟨"环境保护行政主管部门和认证认可监督管理部门", false, .regarding, "机动车排放检验机构的排放检验情况", "进行", "监督检查"⟩
theorem rule_070b03337fb1_68 (e : Evidence) :
    review check_070b03337fb1_68 e = .matched ↔ confirmed check_070b03337fb1_68 e :=
  matched_iff check_070b03337fb1_68 e
example : tests check_070b03337fb1_68 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第二十八条（节选）　农村集体经济组织及其所属农业生产经营单位，应当对农民技术员给予适当经济补贴。
对字限定与同案行为核对
-/
def check_d0c79d6bb059_28 : Rule :=
  ⟨"农村集体经济组织及其所属农业生产经营单位，", false, .regarding, "农民技术员", "给予", "适当经济补贴"⟩
theorem rule_d0c79d6bb059_28 (e : Evidence) :
    review check_d0c79d6bb059_28 e = .matched ↔ confirmed check_d0c79d6bb059_28 e :=
  matched_iff check_d0c79d6bb059_28 e
example : tests check_d0c79d6bb059_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第十二条（节选）　农民专业合作社应当为每位成员设立成员账户。
为字限定与同案行为核对
-/
def check_964a54902e2e_12 : Rule :=
  ⟨"农民专业合作社", false, .forParty, "每位成员", "设立", "成员账户"⟩
theorem rule_964a54902e2e_12 (e : Evidence) :
    review check_964a54902e2e_12 e = .matched ↔ confirmed check_964a54902e2e_12 e :=
  matched_iff check_964a54902e2e_12 e
example : tests check_964a54902e2e_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三十五条（节选）　有关部门应当对承担政府支持发展农业和农村经济建设项目的农民专业合作社加强指导和服务。
对字限定与同案行为核对
-/
def check_964a54902e2e_35 : Rule :=
  ⟨"有关部门", false, .regarding, "承担政府支持发展农业和农村经济建设项目的农民专业合作社", "加强", "指导和服务"⟩
theorem rule_964a54902e2e_35 (e : Evidence) :
    review check_964a54902e2e_35 e = .matched ↔ confirmed check_964a54902e2e_35 e :=
  matched_iff check_964a54902e2e_35 e
example : tests check_964a54902e2e_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二十六条（节选）　综合档案馆、专门档案馆和单位档案机构，应当为档案的利用创造条件，
为字限定与同案行为核对
-/
def check_0a6927abf77a_26 : Rule :=
  ⟨"综合档案馆、专门档案馆和单位档案机构，", false, .forParty, "档案的利用", "创造", "条件"⟩
theorem rule_0a6927abf77a_26 (e : Evidence) :
    review check_0a6927abf77a_26 e = .matched ↔ confirmed check_0a6927abf77a_26 e :=
  matched_iff check_0a6927abf77a_26 e
example : tests check_0a6927abf77a_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第十七条（节选）　公益性康复机构、社区卫生服务机构等康复机构应当对实施家庭康复的残疾人及其家属、志愿者给予技术指导、培训和支持。
对字限定与同案行为核对
-/
def check_d4c0b22ca88a_17 : Rule :=
  ⟨"公益性康复机构、社区卫生服务机构等康复机构", false, .regarding, "实施家庭康复的残疾人及其家属、志愿者", "给予", "技术指导、培训和支持"⟩
theorem rule_d4c0b22ca88a_17 (e : Evidence) :
    review check_d4c0b22ca88a_17 e = .matched ↔ confirmed check_d4c0b22ca88a_17 e :=
  matched_iff check_d4c0b22ca88a_17 e
example : tests check_d4c0b22ca88a_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第二十三条（节选）　资格预审文件或者招标文件发出的同时，建设单位、施工单位应当向有关行政主管部门备案。
向字限定与同案行为核对
-/
def check_635dcb8af2d1_23 : Rule :=
  ⟨"资格预审文件或者招标文件发出的同时，建设单位、施工单位", false, .toward, "有关行政主管部门", "备案", ""⟩
theorem rule_635dcb8af2d1_23 (e : Evidence) :
    review check_635dcb8af2d1_23 e = .matched ↔ confirmed check_635dcb8af2d1_23 e :=
  matched_iff check_635dcb8af2d1_23 e
example : tests check_635dcb8af2d1_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十五条（节选）　区、县人民政府征兵办公室应当对体格检查、政治审查合格的应征公民进行全面衡量，
对字限定与同案行为核对
-/
def check_c8e0383d6045_25 : Rule :=
  ⟨"区、县人民政府征兵办公室", false, .regarding, "体格检查、政治审查合格的应征公民", "进行", "全面衡量"⟩
theorem rule_c8e0383d6045_25 (e : Evidence) :
    review check_c8e0383d6045_25 e = .matched ↔ confirmed check_c8e0383d6045_25 e :=
  matched_iff check_c8e0383d6045_25 e
example : tests check_c8e0383d6045_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十七条（节选）　区、县人民政府征兵办公室应当在规定时间、地点办理新兵交接手续。
在字限定与同案行为核对
-/
def check_c8e0383d6045_27 : Rule :=
  ⟨"区、县人民政府征兵办公室", false, .setting, "规定时间、地点", "办理", "新兵交接手续"⟩
theorem rule_c8e0383d6045_27 (e : Evidence) :
    review check_c8e0383d6045_27 e = .matched ↔ confirmed check_c8e0383d6045_27 e :=
  matched_iff check_c8e0383d6045_27 e
example : tests check_c8e0383d6045_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二十六条（节选）　导游在本市执业，应当与本市旅行社订立劳动合同，
与字限定与同案行为核对
-/
def check_4c578a87a59e_26 : Rule :=
  ⟨"导游在本市执业，", false, .withParty, "本市旅行社", "订立", "劳动合同"⟩
theorem rule_4c578a87a59e_26 (e : Evidence) :
    review check_4c578a87a59e_26 e = .matched ↔ confirmed check_4c578a87a59e_26 e :=
  matched_iff check_4c578a87a59e_26 e
example : tests check_4c578a87a59e_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三条（节选）　政府、家庭、学校、社会应当对未成年人进行理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育，
对字限定与同案行为核对
-/
def check_1885527c062b_3 : Rule :=
  ⟨"政府、家庭、学校、社会", false, .regarding, "未成年人", "进行", "理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育"⟩
theorem rule_1885527c062b_3 (e : Evidence) :
    review check_1885527c062b_3 e = .matched ↔ confirmed check_1885527c062b_3 e :=
  matched_iff check_1885527c062b_3 e
example : tests check_1885527c062b_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第四十七条（节选）　市、区农业农村部门应当对畜禽养殖、水产养殖及种植业水污染防治进行监督管理，
对字限定与同案行为核对
-/
def check_c07088b7d566_47 : Rule :=
  ⟨"市、区农业农村部门", false, .regarding, "畜禽养殖、水产养殖及种植业水污染防治", "进行", "监督管理"⟩
theorem rule_c07088b7d566_47 (e : Evidence) :
    review check_c07088b7d566_47 e = .matched ↔ confirmed check_c07088b7d566_47 e :=
  matched_iff check_c07088b7d566_47 e
example : tests check_c07088b7d566_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十三条（节选）　建设、使用垃圾填埋场或者贮存液体化学原料、油类等地下工程设施的单位，应当对地下工程采取防止渗漏的有效措施，
对字限定与同案行为核对
-/
def check_c07088b7d566_63 : Rule :=
  ⟨"建设、使用垃圾填埋场或者贮存液体化学原料、油类等地下工程设施的单位，", false, .regarding, "地下工程", "采取", "防止渗漏的有效措施"⟩
theorem rule_c07088b7d566_63 (e : Evidence) :
    review check_c07088b7d566_63 e = .matched ↔ confirmed check_c07088b7d566_63 e :=
  matched_iff check_c07088b7d566_63 e
example : tests check_c07088b7d566_63 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第六十一条（节选）　养老院、福利院、救助站等单位，应当对服务对象开展经常性的用火用电和火场自救逃生安全教育。
对字限定与同案行为核对
-/
def check_e9ae54ac125c_61 : Rule :=
  ⟨"养老院、福利院、救助站等单位，", false, .regarding, "服务对象", "开展", "经常性的用火用电和火场自救逃生安全教育"⟩
theorem rule_e9ae54ac125c_61 (e : Evidence) :
    review check_e9ae54ac125c_61 e = .matched ↔ confirmed check_e9ae54ac125c_61 e :=
  matched_iff check_e9ae54ac125c_61 e
example : tests check_e9ae54ac125c_61 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第三十条（节选）　一个物业管理区域内，已交付业主的专有部分达到建筑物总面积百分之五十以上的，百分之五以上的业主、专有部分占建筑物总面积百分之五以上的业主或者建设单位均可以向街道办事处、乡镇人民政府提出成立业主大会的申请，
向字限定与同案行为核对
-/
def check_f6387d871123_30 : Rule :=
  ⟨"一个物业管理区域内，已交付业主的专有部分达到建筑物总面积百分之五十以上的，百分之五以上的业主、专有部分占建筑物总面积百分之五以上的业主或者建设单位均", true, .toward, "街道办事处、乡镇人民政府", "提出", "成立业主大会的申请"⟩
theorem rule_f6387d871123_30 (e : Evidence) :
    review check_f6387d871123_30 e = .matched ↔ confirmed check_f6387d871123_30 e :=
  matched_iff check_f6387d871123_30 e
example : tests check_f6387d871123_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十八条（节选）　市、区地质矿产行政主管部门应当对开办独立选（洗）矿厂进行监督管理。
对字限定与同案行为核对
-/
def check_d3a0e77d33e0_28 : Rule :=
  ⟨"市、区地质矿产行政主管部门", false, .regarding, "开办独立选（洗）矿厂", "进行", "监督管理"⟩
theorem rule_d3a0e77d33e0_28 (e : Evidence) :
    review check_d3a0e77d33e0_28 e = .matched ↔ confirmed check_d3a0e77d33e0_28 e :=
  matched_iff check_d3a0e77d33e0_28 e
example : tests check_d3a0e77d33e0_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四十条（节选）　市农业农村、园林绿化部门应当与天津市、河北省等周边地区建立健全种业创新、植物新品种权保护、人才技术交流、信息共享、执法等协作机制，
与字限定与同案行为核对
-/
def check_ea7d5f1b9db0_40 : Rule :=
  ⟨"市农业农村、园林绿化部门", false, .withParty, "天津市、河北省等周边地区", "建立", "健全种业创新、植物新品种权保护、人才技术交流、信息共享、执法等协作机制"⟩
theorem rule_ea7d5f1b9db0_40 (e : Evidence) :
    review check_ea7d5f1b9db0_40 e = .matched ↔ confirmed check_ea7d5f1b9db0_40 e :=
  matched_iff check_ea7d5f1b9db0_40 e
example : tests check_ea7d5f1b9db0_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第七条（节选）　青少年组织、学校和幼儿园应当对青少年和儿童进行孝敬父母、敬老养老的道德教育和法制教育。
对字限定与同案行为核对
-/
def check_e5aafec255f5_7 : Rule :=
  ⟨"青少年组织、学校和幼儿园", false, .regarding, "青少年和儿童", "进行", "孝敬父母、敬老养老的道德教育和法制教育"⟩
theorem rule_e5aafec255f5_7 (e : Evidence) :
    review check_e5aafec255f5_7 e = .matched ↔ confirmed check_e5aafec255f5_7 e :=
  matched_iff check_e5aafec255f5_7 e
example : tests check_e5aafec255f5_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十五条（节选）　铁路、交通、民航等运输部门应当为老年人乘车、乘船、乘机提供方便。
为字限定与同案行为核对
-/
def check_e5aafec255f5_35 : Rule :=
  ⟨"铁路、交通、民航等运输部门", false, .forParty, "老年人乘车、乘船、乘机", "提供", "方便"⟩
theorem rule_e5aafec255f5_35 (e : Evidence) :
    review check_e5aafec255f5_35 e = .matched ↔ confirmed check_e5aafec255f5_35 e :=
  matched_iff check_e5aafec255f5_35 e
example : tests check_e5aafec255f5_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十九条（节选）　老年人的合法权益受到侵害，被侵害人或者其代理人可以向本市各级老龄工作机构投诉，
向字限定与同案行为核对
-/
def check_e5aafec255f5_39 : Rule :=
  ⟨"老年人的合法权益受到侵害，被侵害人或者其代理人", true, .toward, "本市各级老龄工作机构", "投诉", ""⟩
theorem rule_e5aafec255f5_39 (e : Evidence) :
    review check_e5aafec255f5_39 e = .matched ↔ confirmed check_e5aafec255f5_39 e :=
  matched_iff check_e5aafec255f5_39 e
example : tests check_e5aafec255f5_39 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十二条（节选）　市、区其他有关部门可以对其工作领域内的非物质文化遗产进行调查，
对字限定与同案行为核对
-/
def check_b5d83e6244aa_12 : Rule :=
  ⟨"市、区其他有关部门", true, .regarding, "其工作领域内的非物质文化遗产", "进行", "调查"⟩
theorem rule_b5d83e6244aa_12 (e : Evidence) :
    review check_b5d83e6244aa_12 e = .matched ↔ confirmed check_b5d83e6244aa_12 e :=
  matched_iff check_b5d83e6244aa_12 e
example : tests check_b5d83e6244aa_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
