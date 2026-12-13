import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十六条（节选）　中小学、幼儿园应当对所使用的场地校舍进行妥善管理和维护。
对字限定与同案行为核对
-/
def check_2bcc2f292a39_16 : Rule :=
  ⟨"中小学、幼儿园", false, .regarding, "所使用的场地校舍", "进行", "妥善管理和维护"⟩
theorem rule_2bcc2f292a39_16 (e : Evidence) :
    review check_2bcc2f292a39_16 e = .matched ↔ confirmed check_2bcc2f292a39_16 e :=
  matched_iff check_2bcc2f292a39_16 e
example : tests check_2bcc2f292a39_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十条（节选）　市、县（市、区）人民政府及其教育行政管理部门应当将学生体质健康促进工作作为评价学校教育质量的重要依据。
将字限定与同案行为核对
-/
def check_72f7661f52a4_30 : Rule :=
  ⟨"市、县（市、区）人民政府及其教育行政管理部门", false, .object, "学生体质健康促进工作", "作为", "评价学校教育质量的重要依据"⟩
theorem rule_72f7661f52a4_30 (e : Evidence) :
    review check_72f7661f52a4_30 e = .matched ↔ confirmed check_72f7661f52a4_30 e :=
  matched_iff check_72f7661f52a4_30 e
example : tests check_72f7661f52a4_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十九条（节选）　主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议，
对字限定与同案行为核对
-/
def check_2a43a59234a9_19 : Rule :=
  ⟨"主席团常务主席", true, .regarding, "属于主席团职权范围内的事项向主席团", "提出", "建议"⟩
theorem rule_2a43a59234a9_19 (e : Evidence) :
    review check_2a43a59234a9_19 e = .matched ↔ confirmed check_2a43a59234a9_19 e :=
  matched_iff check_2a43a59234a9_19 e
example : tests check_2a43a59234a9_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昆明市区（市）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d93f2cd3aa4
原文节选
第十四条（节选）　人大街道工委应当与街道办事处和区（市）国家机关派驻街道的工作机构建立工作联系制度，
与字限定与同案行为核对
-/
def check_40cac6144dfc_14 : Rule :=
  ⟨"人大街道工委", false, .withParty, "街道办事处和区（市）国家机关派驻街道的工作机构", "建立", "工作联系制度"⟩
theorem rule_40cac6144dfc_14 (e : Evidence) :
    review check_40cac6144dfc_14 e = .matched ↔ confirmed check_40cac6144dfc_14 e :=
  matched_iff check_40cac6144dfc_14 e
example : tests check_40cac6144dfc_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第二十九条（节选）　价格行政管理部门应当对票价的执行情况进行监督检查。
对字限定与同案行为核对
-/
def check_9fe057337e06_29 : Rule :=
  ⟨"价格行政管理部门", false, .regarding, "票价的执行情况", "进行", "监督检查"⟩
theorem rule_9fe057337e06_29 (e : Evidence) :
    review check_9fe057337e06_29 e = .matched ↔ confirmed check_9fe057337e06_29 e :=
  matched_iff check_9fe057337e06_29 e
example : tests check_9fe057337e06_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十二条（节选）　市、县（市、区）人民政府除应当为民营经济组织提供水、电、气等基础要素保障外，
为字限定与同案行为核对
-/
def check_f4e1f81339bd_12 : Rule :=
  ⟨"市、县（市、区）人民政府除", false, .forParty, "民营经济组织", "提供", "水、电、气等基础要素保障外"⟩
theorem rule_f4e1f81339bd_12 (e : Evidence) :
    review check_f4e1f81339bd_12 e = .matched ↔ confirmed check_f4e1f81339bd_12 e :=
  matched_iff check_f4e1f81339bd_12 e
example : tests check_f4e1f81339bd_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第二十九条（节选）　建设工程施工可能影响燃气设施安全的，建设单位或者施工单位应当与燃气经营者签订燃气设施保护协议，
与字限定与同案行为核对
-/
def check_e1db376a4822_29 : Rule :=
  ⟨"建设工程施工可能影响燃气设施安全的，建设单位或者施工单位", false, .withParty, "燃气经营者", "签订", "燃气设施保护协议"⟩
theorem rule_e1db376a4822_29 (e : Evidence) :
    review check_e1db376a4822_29 e = .matched ↔ confirmed check_e1db376a4822_29 e :=
  matched_iff check_e1db376a4822_29 e
example : tests check_e1db376a4822_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第三十八条（节选）　住房城乡建设、自然资源、市场监管、交通运输等部门应当为居住建筑适老化改造、加装电梯、建设社区步行路网、清除小区步行道路障碍物等提供便利，
为字限定与同案行为核对
-/
def check_5e3c948f57b0_38 : Rule :=
  ⟨"住房城乡建设、自然资源、市场监管、交通运输等部门", false, .forParty, "居住建筑适老化改造、加装电梯、建设社区步行路网、清除小区步行道路障碍物等", "提供", "便利"⟩
theorem rule_5e3c948f57b0_38 (e : Evidence) :
    review check_5e3c948f57b0_38 e = .matched ↔ confirmed check_5e3c948f57b0_38 e :=
  matched_iff check_5e3c948f57b0_38 e
example : tests check_5e3c948f57b0_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二十三条（节选）　电力、钢铁、有色金属、建材、石油加工、化工、煤炭等主要耗能行业应当对耗能设施设备实行节能改造。
对字限定与同案行为核对
-/
def check_961704906fb9_23 : Rule :=
  ⟨"电力、钢铁、有色金属、建材、石油加工、化工、煤炭等主要耗能行业", false, .regarding, "耗能设施设备", "实行", "节能改造"⟩
theorem rule_961704906fb9_23 (e : Evidence) :
    review check_961704906fb9_23 e = .matched ↔ confirmed check_961704906fb9_23 e :=
  matched_iff check_961704906fb9_23 e
example : tests check_961704906fb9_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第十七条（节选）　电动自行车销售商应当在销售场所显著位置张贴电动自行车产品目录。
在字限定与同案行为核对
-/
def check_fbea430a187b_17 : Rule :=
  ⟨"电动自行车销售商", false, .setting, "销售场所显著位置", "张贴", "电动自行车产品目录"⟩
theorem rule_fbea430a187b_17 (e : Evidence) :
    review check_fbea430a187b_17 e = .matched ↔ confirmed check_fbea430a187b_17 e :=
  matched_iff check_fbea430a187b_17 e
example : tests check_fbea430a187b_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第十一条（节选）　管委会应当为企业及科技人员提供创业条件和服务，
为字限定与同案行为核对
-/
def check_6603e1f86389_11 : Rule :=
  ⟨"管委会", false, .forParty, "企业及科技人员", "提供", "创业条件和服务"⟩
theorem rule_6603e1f86389_11 (e : Evidence) :
    review check_6603e1f86389_11 e = .matched ↔ confirmed check_6603e1f86389_11 e :=
  matched_iff check_6603e1f86389_11 e
example : tests check_6603e1f86389_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
