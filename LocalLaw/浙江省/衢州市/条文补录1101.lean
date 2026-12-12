import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第十七条（节选）　柯城区、衢江区人民政府和市人民政府有关部门应当制定汇入信安湖的江、河、溪、沟、渠、涵管等保洁方案，明确责任。
并列两项任务
-/
def check_13b9d075f0b8_17 : Rule := ⟨"柯城区、衢江区人民政府和市人民政府有关部门", "制定汇入信安湖的江、河、溪、沟、渠、涵管等保洁方案", "明确责任", []⟩
theorem rule_13b9d075f0b8_17 (x : Record) :
    review check_13b9d075f0b8_17 x = .missing ↔ gap check_13b9d075f0b8_17 x :=
  missing_iff check_13b9d075f0b8_17 x
example : tests check_13b9d075f0b8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三十五条（节选）　市、县（市、区）人民政府及其有关部门应当优化南孔文化产业布局，完善产业体系，规范产业运行，推动现代科学技术在南孔文化产业中的应用，促进南孔文化与旅游、教育、数字等产业的融合发展。
并列五项任务
-/
def check_a7216d840af1_35 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "优化南孔文化产业布局", "完善产业体系", ["规范产业运行", "推动现代科学技术在南孔文化产业中的应用", "促进南孔文化与旅游、教育、数字等产业的融合发展"]⟩
theorem rule_a7216d840af1_35 (x : Record) :
    review check_a7216d840af1_35 x = .missing ↔ gap check_a7216d840af1_35 x :=
  missing_iff check_a7216d840af1_35 x
example : tests check_a7216d840af1_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三十六条（节选）　市、县（市、区）人民政府及其有关部门应当整合辖区内南孔文化资源，推动产业集群发展，支持衢州儒学文化产业园等文化产业平台建设，构建南孔文化产业链，培育优质南孔文化产业生态。
并列五项任务
-/
def check_a7216d840af1_36 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "整合辖区内南孔文化资源", "推动产业集群发展", ["支持衢州儒学文化产业园等文化产业平台建设", "构建南孔文化产业链", "培育优质南孔文化产业生态"]⟩
theorem rule_a7216d840af1_36 (x : Record) :
    review check_a7216d840af1_36 x = .missing ↔ gap check_a7216d840af1_36 x :=
  missing_iff check_a7216d840af1_36 x
example : tests check_a7216d840af1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当组织开展与其他地区之间的烂柯围棋文化交流活动，扩大烂柯围棋文化影响力。
并列两项任务
-/
def check_1c458dddcc82_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "组织开展与其他地区之间的烂柯围棋文化交流活动", "扩大烂柯围棋文化影响力", []⟩
theorem rule_1c458dddcc82_21 (x : Record) :
    review check_1c458dddcc82_21 x = .missing ↔ gap check_1c458dddcc82_21 x :=
  missing_iff check_1c458dddcc82_21 x
example : tests check_1c458dddcc82_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当编制围棋人才发展规划，建立健全人才引进、培养和扶持体系，推动围棋人才队伍高质量发展。
并列三项任务
-/
def check_1c458dddcc82_23 : Rule := ⟨"市、县（市、区）人民政府", "编制围棋人才发展规划", "建立健全人才引进、培养和扶持体系", ["推动围棋人才队伍高质量发展"]⟩
theorem rule_1c458dddcc82_23 (x : Record) :
    review check_1c458dddcc82_23 x = .missing ↔ gap check_1c458dddcc82_23 x :=
  missing_iff check_1c458dddcc82_23 x
example : tests check_1c458dddcc82_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其有关部门应当推进围棋与教育、文化、旅游、体育以及互联网等相关产业的融合发展，整合围棋运动资源，优化围棋产业布局，完善围棋产业体系，培育围棋产业特色品牌。
并列五项任务
-/
def check_1c458dddcc82_32 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推进围棋与教育、文化、旅游、体育以及互联网等相关产业的融合发展", "整合围棋运动资源", ["优化围棋产业布局", "完善围棋产业体系", "培育围棋产业特色品牌"]⟩
theorem rule_1c458dddcc82_32 (x : Record) :
    review check_1c458dddcc82_32 x = .missing ↔ gap check_1c458dddcc82_32 x :=
  missing_iff check_1c458dddcc82_32 x
example : tests check_1c458dddcc82_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其有关部门应当加强围棋服务质量监测，引导围棋服务行业提高服务质量。
并列两项任务
-/
def check_1c458dddcc82_37 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强围棋服务质量监测", "引导围棋服务行业提高服务质量", []⟩
theorem rule_1c458dddcc82_37 (x : Record) :
    review check_1c458dddcc82_37 x = .missing ↔ gap check_1c458dddcc82_37 x :=
  missing_iff check_1c458dddcc82_37 x
example : tests check_1c458dddcc82_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第九条（节选）　住房和城乡建设部门应当加强和完善园林绿化工作机制，推广应用园林绿化先进技术，倡导生态节约型、智慧型园林绿化建设。
并列三项任务
-/
def check_6479b605db2b_9 : Rule := ⟨"住房和城乡建设部门", "加强和完善园林绿化工作机制", "推广应用园林绿化先进技术", ["倡导生态节约型、智慧型园林绿化建设"]⟩
theorem rule_6479b605db2b_9 (x : Record) :
    review check_6479b605db2b_9 x = .missing ↔ gap check_6479b605db2b_9 x :=
  missing_iff check_6479b605db2b_9 x
example : tests check_6479b605db2b_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当推动碳账户建设和管理，完善碳账户数据安全使用和管理制度，探索构建碳账户智能监测和动态核算体系，促进碳账户系统与企业信息化管理平台有效衔接。
并列四项任务
-/
def check_6479b605db2b_21 : Rule := ⟨"市、县（市、区）人民政府", "推动碳账户建设和管理", "完善碳账户数据安全使用和管理制度", ["探索构建碳账户智能监测和动态核算体系", "促进碳账户系统与企业信息化管理平台有效衔接"]⟩
theorem rule_6479b605db2b_21 (x : Record) :
    review check_6479b605db2b_21 x = .missing ↔ gap check_6479b605db2b_21 x :=
  missing_iff check_6479b605db2b_21 x
example : tests check_6479b605db2b_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当保护、传承和发展南孔文化、烂柯围棋文化、浙西革命斗争精神、乌引精神等衢州优秀传统文化和革命文化，加强政策支持、项目安排、资金投入、人才培养、宣传推广等工作。
并列两项任务
-/
def check_6479b605db2b_24 : Rule := ⟨"市、县（市、区）人民政府", "保护、传承和发展南孔文化、烂柯围棋文化、浙西革命斗争精神、乌引精神等衢州优秀传统文化和革命文化", "加强政策支持、项目安排、资金投入、人才培养、宣传推广等工作", []⟩
theorem rule_6479b605db2b_24 (x : Record) :
    review check_6479b605db2b_24 x = .missing ↔ gap check_6479b605db2b_24 x :=
  missing_iff check_6479b605db2b_24 x
example : tests check_6479b605db2b_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强对江郎山世界自然遗产、姜席堰世界灌溉工程遗产等文化遗产的保护、管理和利用工作，编制相应的保护专项规划，明确保护措施和控制要求。
并列三项任务
-/
def check_6479b605db2b_26 : Rule := ⟨"市、县（市、区）人民政府", "加强对江郎山世界自然遗产、姜席堰世界灌溉工程遗产等文化遗产的保护、管理和利用工作", "编制相应的保护专项规划", ["明确保护措施和控制要求"]⟩
theorem rule_6479b605db2b_26 (x : Record) :
    review check_6479b605db2b_26 x = .missing ↔ gap check_6479b605db2b_26 x :=
  missing_iff check_6479b605db2b_26 x
example : tests check_6479b605db2b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当加强非物质文化遗产保存、保护工作，做好九华立春祭、南孔祭典、西安高腔、杨继洲针灸等非物质文化遗产代表性项目的传承和传播。
并列两项任务
-/
def check_6479b605db2b_27 : Rule := ⟨"市、县（市、区）人民政府", "加强非物质文化遗产保存、保护工作", "做好九华立春祭、南孔祭典、西安高腔、杨继洲针灸等非物质文化遗产代表性项目的传承和传播", []⟩
theorem rule_6479b605db2b_27 (x : Record) :
    review check_6479b605db2b_27 x = .missing ↔ gap check_6479b605db2b_27 x :=
  missing_iff check_6479b605db2b_27 x
example : tests check_6479b605db2b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立基本公共服务清单管理和动态调整机制，整合教育、医疗、文旅、体育、养老等资源，加强公益性、基础性服务供给，构建现代化公共服务体系。
并列四项任务
-/
def check_6479b605db2b_35 : Rule := ⟨"市、县（市、区）人民政府", "建立基本公共服务清单管理和动态调整机制", "整合教育、医疗、文旅、体育、养老等资源", ["加强公益性、基础性服务供给", "构建现代化公共服务体系"]⟩
theorem rule_6479b605db2b_35 (x : Record) :
    review check_6479b605db2b_35 x = .missing ↔ gap check_6479b605db2b_35 x :=
  missing_iff check_6479b605db2b_35 x
example : tests check_6479b605db2b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当完善公共交通体系和慢行交通系统，优化公共交通资源配置，推进不同公共交通方式之间有效衔接。
并列三项任务
-/
def check_6479b605db2b_42 : Rule := ⟨"市、县（市、区）人民政府", "完善公共交通体系和慢行交通系统", "优化公共交通资源配置", ["推进不同公共交通方式之间有效衔接"]⟩
theorem rule_6479b605db2b_42 (x : Record) :
    review check_6479b605db2b_42 x = .missing ↔ gap check_6479b605db2b_42 x :=
  missing_iff check_6479b605db2b_42 x
example : tests check_6479b605db2b_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十九条（节选）　市、县（市、区）精神文明建设委员会应当健全文明建设目标责任制，建立文明行为褒扬激励制度，支持和推动各种形式的精神文明创建活动。
并列三项任务
-/
def check_96feec3a0e45_29 : Rule := ⟨"市、县（市、区）精神文明建设委员会", "健全文明建设目标责任制", "建立文明行为褒扬激励制度", ["支持和推动各种形式的精神文明创建活动"]⟩
theorem rule_96feec3a0e45_29 (x : Record) :
    review check_96feec3a0e45_29 x = .missing ↔ gap check_96feec3a0e45_29 x :=
  missing_iff check_96feec3a0e45_29 x
example : tests check_96feec3a0e45_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强海绵城市宣传工作，普及海绵城市理念。
并列两项任务
-/
def check_bf81089d071e_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强海绵城市宣传工作", "普及海绵城市理念", []⟩
theorem rule_bf81089d071e_6 (x : Record) :
    review check_bf81089d071e_6 x = .missing ↔ gap check_bf81089d071e_6 x :=
  missing_iff check_bf81089d071e_6 x
example : tests check_bf81089d071e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立海绵城市多元化资金投入和保障机制，引导社会资本参与海绵城市建设管理。
并列两项任务
-/
def check_bf81089d071e_24 : Rule := ⟨"市、县（市、区）人民政府", "建立海绵城市多元化资金投入和保障机制", "引导社会资本参与海绵城市建设管理", []⟩
theorem rule_bf81089d071e_24 (x : Record) :
    review check_bf81089d071e_24 x = .missing ↔ gap check_bf81089d071e_24 x :=
  missing_iff check_bf81089d071e_24 x
example : tests check_bf81089d071e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当完善产业扶持政策，发展海绵城市建设相关产业。
并列两项任务
-/
def check_bf81089d071e_27 : Rule := ⟨"市、县（市、区）人民政府", "完善产业扶持政策", "发展海绵城市建设相关产业", []⟩
theorem rule_bf81089d071e_27 (x : Record) :
    review check_bf81089d071e_27 x = .missing ↔ gap check_bf81089d071e_27 x :=
  missing_iff check_bf81089d071e_27 x
example : tests check_bf81089d071e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第二十四条（节选）　特种设备安全监督管理部门应当推进电梯应急救援机制和能力建设，加强救援信息共享和专业技能培训，推动电梯行业协会等组织提高社会互助救援能力。
并列三项任务
-/
def check_3bfcc3faa787_24 : Rule := ⟨"特种设备安全监督管理部门", "推进电梯应急救援机制和能力建设", "加强救援信息共享和专业技能培训", ["推动电梯行业协会等组织提高社会互助救援能力"]⟩
theorem rule_3bfcc3faa787_24 (x : Record) :
    review check_3bfcc3faa787_24 x = .missing ↔ gap check_3bfcc3faa787_24 x :=
  missing_iff check_3bfcc3faa787_24 x
example : tests check_3bfcc3faa787_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第七条（节选）　人民检察院应当依法履行法律监督职责，建立健全检调对接、检察听证等制度，完善相关矛盾纠纷预防和多元化解工作机制。
并列三项任务
-/
def check_f84fb5fab109_7 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "建立健全检调对接、检察听证等制度", ["完善相关矛盾纠纷预防和多元化解工作机制"]⟩
theorem rule_f84fb5fab109_7 (x : Record) :
    review check_f84fb5fab109_7 x = .missing ↔ gap check_f84fb5fab109_7 x :=
  missing_iff check_f84fb5fab109_7 x
example : tests check_f84fb5fab109_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第三十二条（节选）　各级人民政府及有关部门、人民法院、人民检察院等单位应当建立健全信息共享、业务协同、数据安全工作机制，提供在线咨询、在线解纷等便捷服务。
并列两项任务
-/
def check_f84fb5fab109_32 : Rule := ⟨"各级人民政府及有关部门、人民法院、人民检察院等单位", "建立健全信息共享、业务协同、数据安全工作机制", "提供在线咨询、在线解纷等便捷服务", []⟩
theorem rule_f84fb5fab109_32 (x : Record) :
    review check_f84fb5fab109_32 x = .missing ↔ gap check_f84fb5fab109_32 x :=
  missing_iff check_f84fb5fab109_32 x
example : tests check_f84fb5fab109_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强绿色低碳相关法律、法规、规章和政策的宣传，开展碳账户建设和应用相关指导和培训，推广碳账户有关应用，倡导绿色低碳生活理念和消费方式。
并列四项任务
-/
def check_4d16a80d1738_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强绿色低碳相关法律、法规、规章和政策的宣传", "开展碳账户建设和应用相关指导和培训", ["推广碳账户有关应用", "倡导绿色低碳生活理念和消费方式"]⟩
theorem rule_4d16a80d1738_8 (x : Record) :
    review check_4d16a80d1738_8 x = .missing ↔ gap check_4d16a80d1738_8 x :=
  missing_iff check_4d16a80d1738_8 x
example : tests check_4d16a80d1738_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第十九条（节选）　市、县（市、区）人民政府应当制定激励政策，支持企业、公共建筑运行主体依托单位碳账户开展节能减碳技术改造和设备更新，鼓励节能服务公司为企业和公共建筑运行主体提供综合能源服务。
并列三项任务
-/
def check_4d16a80d1738_19 : Rule := ⟨"市、县（市、区）人民政府", "制定激励政策", "支持企业、公共建筑运行主体依托单位碳账户开展节能减碳技术改造和设备更新", ["鼓励节能服务公司为企业和公共建筑运行主体提供综合能源服务"]⟩
theorem rule_4d16a80d1738_19 (x : Record) :
    review check_4d16a80d1738_19 x = .missing ↔ gap check_4d16a80d1738_19 x :=
  missing_iff check_4d16a80d1738_19 x
example : tests check_4d16a80d1738_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第三十二条（节选）　地方金融工作部门、中国人民银行驻衢机构、国家金融监督管理总局驻衢机构应当引导、支持银行业金融机构建立健全绿色金融业务激励约束机制，鼓励银行业金融机构提高碳账户贷款中的不良贷款容忍度。
并列两项任务
-/
def check_4d16a80d1738_32 : Rule := ⟨"地方金融工作部门、中国人民银行驻衢机构、国家金融监督管理总局驻衢机构", "引导、支持银行业金融机构建立健全绿色金融业务激励约束机制", "鼓励银行业金融机构提高碳账户贷款中的不良贷款容忍度", []⟩
theorem rule_4d16a80d1738_32 (x : Record) :
    review check_4d16a80d1738_32 x = .missing ↔ gap check_4d16a80d1738_32 x :=
  missing_iff check_4d16a80d1738_32 x
example : tests check_4d16a80d1738_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当支持科创平台参与众创空间、孵化器、加速器等创新创业载体建设，引导科创平台孵化科技企业，吸引创新创业团队入驻。
并列三项任务
-/
def check_0cd8da420cc0_22 : Rule := ⟨"市、县（市、区）人民政府", "支持科创平台参与众创空间、孵化器、加速器等创新创业载体建设", "引导科创平台孵化科技企业", ["吸引创新创业团队入驻"]⟩
theorem rule_0cd8da420cc0_22 (x : Record) :
    review check_0cd8da420cc0_22 x = .missing ↔ gap check_0cd8da420cc0_22 x :=
  missing_iff check_0cd8da420cc0_22 x
example : tests check_0cd8da420cc0_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第十六条（节选）　市、县（市、区）人民政府应当制定人才奖励政策，支持校企合作联合培养高技术、高技能人才。
并列两项任务
-/
def check_0bf9c85e0836_16 : Rule := ⟨"市、县（市、区）人民政府", "制定人才奖励政策", "支持校企合作联合培养高技术、高技能人才", []⟩
theorem rule_0bf9c85e0836_16 (x : Record) :
    review check_0bf9c85e0836_16 x = .missing ↔ gap check_0bf9c85e0836_16 x :=
  missing_iff check_0bf9c85e0836_16 x
example : tests check_0bf9c85e0836_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
