import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第六条（节选）　自治区人民政府、地（市）行署（人民政府）应当根据经济社会发展状况，建立司法鉴定管理、司法鉴定援助、司法鉴定行业重大专项经费保障机制，
根据实际情况办理
-/
def check_81acc089d611_6 : Rule := ⟨"自治区人民政府、地（市）行署（人民政府）", .circumstance, "根据经济社会发展状况", "建立司法鉴定管理、司法鉴定援助、司法鉴定行业重大专项经费保障机制"⟩
theorem rule_81acc089d611_6 (e : Evidence) :
    review check_81acc089d611_6 e = .missing ↔ gap check_81acc089d611_6 e :=
  gap_iff check_81acc089d611_6 e
example : tests check_81acc089d611_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第十六条（节选）　发展改革、经济和信息化、生态环境、科技、自然资源、市场监管等部门应当按照职责分工，协同推进退役风电、光伏设备循环利用。
依明示要求办理
-/
def check_8ec04bb8721f_16 : Rule := ⟨"发展改革、经济和信息化、生态环境、科技、自然资源、市场监管等部门", .instruction, "按照职责分工", "协同推进退役风电、光伏设备循环利用"⟩
theorem rule_8ec04bb8721f_16 (e : Evidence) :
    review check_8ec04bb8721f_16 e = .missing ↔ gap check_8ec04bb8721f_16 e :=
  gap_iff check_8ec04bb8721f_16 e
example : tests check_8ec04bb8721f_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十二条（节选）　生产经营单位应当根据本单位生产经营活动的特点，建立健全安全风险分级管控制度，
根据实际情况办理
-/
def check_c565314c7ae0_22 : Rule := ⟨"生产经营单位", .circumstance, "根据本单位生产经营活动的特点", "建立健全安全风险分级管控制度"⟩
theorem rule_c565314c7ae0_22 (e : Evidence) :
    review check_c565314c7ae0_22 e = .missing ↔ gap check_c565314c7ae0_22 e :=
  gap_iff check_c565314c7ae0_22 e
example : tests check_c565314c7ae0_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十八条（节选）　农业农村、宗教事务、生态环境、林业草原、水行政等部门应当根据各自职责，规范引导信教公民依法放生、科学放生、合理放生，
依明示要求办理
-/
def check_72b689561d53_68 : Rule := ⟨"农业农村、宗教事务、生态环境、林业草原、水行政等部门", .instruction, "根据各自职责", "规范引导信教公民依法放生、科学放生、合理放生"⟩
theorem rule_72b689561d53_68 (e : Evidence) :
    review check_72b689561d53_68 e = .missing ↔ gap check_72b689561d53_68 e :=
  gap_iff check_72b689561d53_68 e
example : tests check_72b689561d53_68 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十一条（节选）　有关部门和单位应当根据调查评估、风险预警的情况，及时采取应对措施，
根据实际情况办理
-/
def check_c64de994d8bc_31 : Rule := ⟨"有关部门和单位", .circumstance, "根据调查评估、风险预警的情况", "及时采取应对措施"⟩
theorem rule_c64de994d8bc_31 (e : Evidence) :
    review check_c64de994d8bc_31 e = .missing ↔ gap check_c64de994d8bc_31 e :=
  gap_iff check_c64de994d8bc_31 e
example : tests check_c64de994d8bc_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第十四条（节选）　市(地)级以上国防教育工作机构应当根据国防教育工作需要，加强国防教育网络平台建设，
根据实际情况办理
-/
def check_0d8d622ac03a_14 : Rule := ⟨"市(地)级以上国防教育工作机构", .circumstance, "根据国防教育工作需要", "加强国防教育网络平台建设"⟩
theorem rule_0d8d622ac03a_14 (e : Evidence) :
    review check_0d8d622ac03a_14 e = .missing ↔ gap check_0d8d622ac03a_14 e :=
  gap_iff check_0d8d622ac03a_14 e
example : tests check_0d8d622ac03a_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第四十九条（节选）　县级以上人民政府自然资源、农业农村主管部门和乡镇人民政府应当按照各自职责，建立土地巡查、违法信息共享、违法案件查处和投诉举报等制度，
依明示要求办理
-/
def check_b0e19c782bc7_49 : Rule := ⟨"县级以上人民政府自然资源、农业农村主管部门和乡镇人民政府", .instruction, "按照各自职责", "建立土地巡查、违法信息共享、违法案件查处和投诉举报等制度"⟩
theorem rule_b0e19c782bc7_49 (e : Evidence) :
    review check_b0e19c782bc7_49 e = .missing ↔ gap check_b0e19c782bc7_49 e :=
  gap_iff check_b0e19c782bc7_49 e
example : tests check_b0e19c782bc7_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第二条（节选）　自治区行政区域内的国家机关、社会团体、企业事业单位、城乡基层群众性自治组织和其他组织应当依照有关法律和本办法的规定，保障妇女的合法权益。
依明示要求办理
-/
def check_c06d4353a3e2_2 : Rule := ⟨"自治区行政区域内的国家机关、社会团体、企业事业单位、城乡基层群众性自治组织和其他组织", .instruction, "依照有关法律和本办法的规定", "保障妇女的合法权益"⟩
theorem rule_c06d4353a3e2_2 (e : Evidence) :
    review check_c06d4353a3e2_2 e = .missing ↔ gap check_c06d4353a3e2_2 e :=
  gap_iff check_c06d4353a3e2_2 e
example : tests check_c06d4353a3e2_2 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十八条（节选）　县级以上人民政府设立的就业专项资金，应当根据就业状况和就业工作目标，积极调整财政支出结构，
根据实际情况办理
-/
def check_c2c340bb3ca0_18 : Rule := ⟨"县级以上人民政府设立的就业专项资金，", .circumstance, "根据就业状况和就业工作目标", "积极调整财政支出结构"⟩
theorem rule_c2c340bb3ca0_18 (e : Evidence) :
    review check_c2c340bb3ca0_18 e = .missing ↔ gap check_c2c340bb3ca0_18 e :=
  gap_iff check_c2c340bb3ca0_18 e
example : tests check_c2c340bb3ca0_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第二十九条（节选）　学校、幼儿园应当根据需要，制定应对自然灾害、事故灾难、公共卫生事件、校车安全等突发事件和意外伤害的预案，
根据实际情况办理
-/
def check_4bf38e4a815f_29 : Rule := ⟨"学校、幼儿园", .circumstance, "根据需要", "制定应对自然灾害、事故灾难、公共卫生事件、校车安全等突发事件和意外伤害的预案"⟩
theorem rule_4bf38e4a815f_29 (e : Evidence) :
    review check_4bf38e4a815f_29 e = .missing ↔ gap check_4bf38e4a815f_29 e :=
  gap_iff check_4bf38e4a815f_29 e
example : tests check_4bf38e4a815f_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第五十七条（节选）　公共交通工具应当根据无障碍设施要求，配备字幕报站和语音报站系统，
依明示要求办理
-/
def check_1dfd55235607_57 : Rule := ⟨"公共交通工具", .instruction, "根据无障碍设施要求", "配备字幕报站和语音报站系统"⟩
theorem rule_1dfd55235607_57 (e : Evidence) :
    review check_1dfd55235607_57 e = .missing ↔ gap check_1dfd55235607_57 e :=
  gap_iff check_1dfd55235607_57 e
example : tests check_1dfd55235607_57 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十六条（节选）　医疗、保健机构应当按照国家和自治区卫生健康行政部门的规定，负责其职责范围内的母婴保健工作，
依明示要求办理
-/
def check_2d3f842df26e_16 : Rule := ⟨"医疗、保健机构", .instruction, "按照国家和自治区卫生健康行政部门的规定", "负责其职责范围内的母婴保健工作"⟩
theorem rule_2d3f842df26e_16 (e : Evidence) :
    review check_2d3f842df26e_16 e = .missing ↔ gap check_2d3f842df26e_16 e :=
  gap_iff check_2d3f842df26e_16 e
example : tests check_2d3f842df26e_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第二十四条（节选）　生产建设项目投产使用前，生产建设单位应当按照国家规定的标准和要求，开展水土保持设施自主验收，
依明示要求办理
-/
def check_e236ca883642_24 : Rule := ⟨"生产建设项目投产使用前，生产建设单位", .instruction, "按照国家规定的标准和要求", "开展水土保持设施自主验收"⟩
theorem rule_e236ca883642_24 (e : Evidence) :
    review check_e236ca883642_24 e = .missing ↔ gap check_e236ca883642_24 e :=
  gap_iff check_e236ca883642_24 e
example : tests check_e236ca883642_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第十八条（节选）　工会、共产主义青年团、妇女联合会等社会团体应当结合各自工作对象的特点，组织开展科普活动。
结合特定情况办理
-/
def check_e2d48b415f45_18 : Rule := ⟨"工会、共产主义青年团、妇女联合会等社会团体", .consider, "结合各自工作对象的特点", "组织开展科普活动"⟩
theorem rule_e2d48b415f45_18 (e : Evidence) :
    review check_e2d48b415f45_18 e = .missing ↔ gap check_e2d48b415f45_18 e :=
  gap_iff check_e2d48b415f45_18 e
example : tests check_e2d48b415f45_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第七条（节选）　国家机关、人民团体、企业事业单位以及其他社会组织应当根据工作职责，确定工作目标，
依明示要求办理
-/
def check_80f33d97f99c_7 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他社会组织", .instruction, "根据工作职责", "确定工作目标"⟩
theorem rule_80f33d97f99c_7 (e : Evidence) :
    review check_80f33d97f99c_7 e = .missing ↔ gap check_80f33d97f99c_7 e :=
  gap_iff check_80f33d97f99c_7 e
example : tests check_80f33d97f99c_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十三条（节选）　自然资源、水利、农业农村、林业草原、生态环境等主管部门必须按照各自职责，配合有关部门依法做好土地、森林、草原、湿地、河湖和矿产、林下、冬虫夏草等资源权属和生态环境争议纠纷的调解处理工作。
依明示要求办理
-/
def check_80f33d97f99c_23 : Rule := ⟨"自然资源、水利、农业农村、林业草原、生态环境等主管部门", .instruction, "按照各自职责", "配合有关部门依法做好土地、森林、草原、湿地、河湖和矿产、林下、冬虫夏草等资源权属和生态环境争议纠纷的调解处理工作"⟩
theorem rule_80f33d97f99c_23 (e : Evidence) :
    review check_80f33d97f99c_23 e = .missing ↔ gap check_80f33d97f99c_23 e :=
  gap_iff check_80f33d97f99c_23 e
example : tests check_80f33d97f99c_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十八条（节选）　对考古发掘中发现的具有重要价值的遗迹，自治区人民政府文物行政部门应当根据文物保护的要求，确定原址保护、迁移异地保护等保护措施。
依明示要求办理
-/
def check_51bd77633b37_28 : Rule := ⟨"对考古发掘中发现的具有重要价值的遗迹，自治区人民政府文物行政部门", .instruction, "根据文物保护的要求", "确定原址保护、迁移异地保护等保护措施"⟩
theorem rule_51bd77633b37_28 (e : Evidence) :
    review check_51bd77633b37_28 e = .missing ↔ gap check_51bd77633b37_28 e :=
  gap_iff check_51bd77633b37_28 e
example : tests check_51bd77633b37_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四十五条（节选）　旅游经营者应当按照有关规定，建立安全管理责任制，
依明示要求办理
-/
def check_88912db05c36_45 : Rule := ⟨"旅游经营者", .instruction, "按照有关规定", "建立安全管理责任制"⟩
theorem rule_88912db05c36_45 (e : Evidence) :
    review check_88912db05c36_45 e = .missing ↔ gap check_88912db05c36_45 e :=
  gap_iff check_88912db05c36_45 e
example : tests check_88912db05c36_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十四条（节选）　牧区气象台站应当根据牲畜越冬、转场、接羔育幼等牧业生产需要，做好气象服务工作。
根据实际情况办理
-/
def check_dab0a617fa17_14 : Rule := ⟨"牧区气象台站", .circumstance, "根据牲畜越冬、转场、接羔育幼等牧业生产需要", "做好气象服务工作"⟩
theorem rule_dab0a617fa17_14 (e : Evidence) :
    review check_dab0a617fa17_14 e = .missing ↔ gap check_dab0a617fa17_14 e :=
  gap_iff check_dab0a617fa17_14 e
example : tests check_dab0a617fa17_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第九条（节选）　地、市级以上人民政府应当结合流动人口服务管理工作需要，建立完善流动人口综合信息系统，
结合特定情况办理
-/
def check_485bb695aa8b_9 : Rule := ⟨"地、市级以上人民政府", .consider, "结合流动人口服务管理工作需要", "建立完善流动人口综合信息系统"⟩
theorem rule_485bb695aa8b_9 (e : Evidence) :
    review check_485bb695aa8b_9 e = .missing ↔ gap check_485bb695aa8b_9 e :=
  gap_iff check_485bb695aa8b_9 e
example : tests check_485bb695aa8b_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第十一条（节选）　县级以上人民政府应当根据湿地保护的需要和湿地资源的变化情况，及时调整、补充湿地名录，
根据实际情况办理
-/
def check_78fb7a790ec8_11 : Rule := ⟨"县级以上人民政府", .circumstance, "根据湿地保护的需要和湿地资源的变化情况", "及时调整、补充湿地名录"⟩
theorem rule_78fb7a790ec8_11 (e : Evidence) :
    review check_78fb7a790ec8_11 e = .missing ↔ gap check_78fb7a790ec8_11 e :=
  gap_iff check_78fb7a790ec8_11 e
example : tests check_78fb7a790ec8_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第十一条（节选）　县级以上人民政府和各部门、各单位应当依照法律、法规规定的内容、程序、方式、期限，公开预算、决算信息，
依明示要求办理
-/
def check_fff913ea8e78_11 : Rule := ⟨"县级以上人民政府和各部门、各单位", .instruction, "依照法律、法规规定的内容、程序、方式、期限", "公开预算、决算信息"⟩
theorem rule_fff913ea8e78_11 (e : Evidence) :
    review check_fff913ea8e78_11 e = .missing ↔ gap check_fff913ea8e78_11 e :=
  gap_iff check_fff913ea8e78_11 e
example : tests check_fff913ea8e78_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
