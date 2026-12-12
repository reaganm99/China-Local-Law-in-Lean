import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第二条（节选）　在本省行政区域内的义务植树及相关活动，应当遵守本条例。
遵守执行核对
-/
def check_2893ef6bba5b_2 : Rule := ⟨"在本省行政区域内的义务植树及相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2893ef6bba5b_2 (e : Evidence) :
    review check_2893ef6bba5b_2 e = .unmet ↔ gap check_2893ef6bba5b_2 e :=
  gap_iff check_2893ef6bba5b_2 e
example : tests check_2893ef6bba5b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第二条（节选）　在乌江流域开展生态环境保护和修复以及乌江流域各类生产生活、开发建设活动，应当遵守本条例。
遵守执行核对
-/
def check_560d0390d2af_2 : Rule := ⟨"在乌江流域开展生态环境保护和修复以及乌江流域各类生产生活、开发建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_560d0390d2af_2 (e : Evidence) :
    review check_560d0390d2af_2 e = .unmet ↔ gap check_560d0390d2af_2 e :=
  gap_iff check_560d0390d2af_2 e
example : tests check_560d0390d2af_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第四条（节选）　人力资源市场活动应当遵循公开、平等、自愿、诚信的原则。
原则适用核对
-/
def check_2b19ec6605ac_4 : Rule := ⟨"人力资源市场活动", none, .principle, "公开、平等、自愿、诚信的原则",
    "公开、平等、自愿、诚信的原则", [], none⟩
theorem rule_2b19ec6605ac_4 (e : Evidence) :
    review check_2b19ec6605ac_4 e = .unmet ↔ gap check_2b19ec6605ac_4 e :=
  gap_iff check_2b19ec6605ac_4 e
example : tests check_2b19ec6605ac_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第二条（节选）　在本省行政区域内从事人工影响天气活动，应当遵守本条例。
遵守执行核对
-/
def check_ee558237ce8d_2 : Rule := ⟨"在本省行政区域内从事人工影响天气活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ee558237ce8d_2 (e : Evidence) :
    review check_ee558237ce8d_2 e = .unmet ↔ gap check_ee558237ce8d_2 e :=
  gap_iff check_ee558237ce8d_2 e
example : tests check_ee558237ce8d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十九条（节选）　报告机关应当根据代表的审议意见对工作报告进行修改。
办理依据核对
-/
def check_98c09cfc92aa_39 : Rule := ⟨"报告机关", none, .basedOn, "代表的审议意见",
    "代表的审议意见", [], some "对工作报告进行修改"⟩
theorem rule_98c09cfc92aa_39 (e : Evidence) :
    review check_98c09cfc92aa_39 e = .unmet ↔ gap check_98c09cfc92aa_39 e :=
  gap_iff check_98c09cfc92aa_39 e
example : tests check_98c09cfc92aa_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第二条（节选）　本省行政区域内的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_73200ebca73d_2 : Rule := ⟨"本省行政区域内的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_73200ebca73d_2 (e : Evidence) :
    review check_73200ebca73d_2 e = .unmet ↔ gap check_73200ebca73d_2 e :=
  gap_iff check_73200ebca73d_2 e
example : tests check_73200ebca73d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第二条（节选）　本省行政区域内的供销合作社及其他有关单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8cb4a4378733_2 : Rule := ⟨"本省行政区域内的供销合作社及其他有关单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8cb4a4378733_2 (e : Evidence) :
    review check_8cb4a4378733_2 e = .unmet ↔ gap check_8cb4a4378733_2 e :=
  gap_iff check_8cb4a4378733_2 e
example : tests check_8cb4a4378733_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第二十条（节选）　政府投资的信息化工程项目建设，应当符合政府采购等有关法律、法规的规定。
符合要求核对
-/
def check_ad01ba2e01b0_20 : Rule := ⟨"政府投资的信息化工程项目建设，", none, .matchRule, "政府采购等有关法律、法规的规定",
    "政府采购等有关法律、法规的规定", [], none⟩
theorem rule_ad01ba2e01b0_20 (e : Evidence) :
    review check_ad01ba2e01b0_20 e = .unmet ↔ gap check_ad01ba2e01b0_20 e :=
  gap_iff check_ad01ba2e01b0_20 e
example : tests check_ad01ba2e01b0_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第三十六条（节选）　车站、机场、码头、游客中心、宾馆、银行、医院、公园等公共服务机构和场所的经营者或者管理者应当根据实际情况，规划建设阅报栏（屏）、阅览室等全民阅读设施。
办理依据核对
-/
def check_7fc973665ef2_36 : Rule := ⟨"车站、机场、码头、游客中心、宾馆、银行、医院、公园等公共服务机构和场所的经营者或者管理者", none, .basedOn, "实际情况",
    "实际情况", [], some "规划建设阅报栏（屏）、阅览室等全民阅读设施"⟩
theorem rule_7fc973665ef2_36 (e : Evidence) :
    review check_7fc973665ef2_36 e = .unmet ↔ gap check_7fc973665ef2_36 e :=
  gap_iff check_7fc973665ef2_36 e
example : tests check_7fc973665ef2_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第十七条（节选）　新建、改建、扩建居民住宅区、移民搬迁安置点，应当按照国家有关规定配套建设或者改建、扩建公共文化设施。
依规办理核对
-/
def check_9e8339ab0789_17 : Rule := ⟨"新建、改建、扩建居民住宅区、移民搬迁安置点，", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "配套建设或者改建、扩建公共文化设施"⟩
theorem rule_9e8339ab0789_17 (e : Evidence) :
    review check_9e8339ab0789_17 e = .unmet ↔ gap check_9e8339ab0789_17 e :=
  gap_iff check_9e8339ab0789_17 e
example : tests check_9e8339ab0789_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三条（节选）　公路事业发展应当遵循科学规划、合理布局、功能完善、适度超前、确保质量、保障畅通、保护生态、建设改造与养护管理并重的原则。
原则适用核对
-/
def check_fe13ece2359a_3 : Rule := ⟨"公路事业发展", none, .principle, "科学规划、合理布局、功能完善、适度超前、确保质量、保障畅通、保护生态、建设改造与养护管理并重的原则",
    "科学规划、合理布局、功能完善、适度超前、确保质量、保障畅通、保护生态、建设改造与养护管理并重的原则", [], none⟩
theorem rule_fe13ece2359a_3 (e : Evidence) :
    review check_fe13ece2359a_3 e = .unmet ↔ gap check_fe13ece2359a_3 e :=
  gap_iff check_fe13ece2359a_3 e
example : tests check_fe13ece2359a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第三条（节选）　在本省行政区域内从事农业机械生产、管理、科研、推广、销售、维修、使用的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_ab3ae86e2ad9_3 : Rule := ⟨"在本省行政区域内从事农业机械生产、管理、科研、推广、销售、维修、使用的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ab3ae86e2ad9_3 (e : Evidence) :
    review check_ab3ae86e2ad9_3 e = .unmet ↔ gap check_ab3ae86e2ad9_3 e :=
  gap_iff check_ab3ae86e2ad9_3 e
example : tests check_ab3ae86e2ad9_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第三条（节选）　华侨权益保护应当遵循平等保护的原则。
原则适用核对
-/
def check_4e438a91b81e_3 : Rule := ⟨"华侨权益保护", none, .principle, "平等保护的原则",
    "平等保护的原则", [], none⟩
theorem rule_4e438a91b81e_3 (e : Evidence) :
    review check_4e438a91b81e_3 e = .unmet ↔ gap check_4e438a91b81e_3 e :=
  gap_iff check_4e438a91b81e_3 e
example : tests check_4e438a91b81e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第二十二条（节选）　以合资、合作、租赁、承包等方式共同开发利用古茶树，应当遵循公平自愿原则。
原则适用核对
-/
def check_6ef9cc845d8f_22 : Rule := ⟨"以合资、合作、租赁、承包等方式共同开发利用古茶树，", none, .principle, "公平自愿原则",
    "公平自愿原则", [], none⟩
theorem rule_6ef9cc845d8f_22 (e : Evidence) :
    review check_6ef9cc845d8f_22 e = .unmet ↔ gap check_6ef9cc845d8f_22 e :=
  gap_iff check_6ef9cc845d8f_22 e
example : tests check_6ef9cc845d8f_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十二条（节选）　机动车的消声器和喇叭应当符合国家规定。
符合要求核对
-/
def check_b581e6e7ef0b_32 : Rule := ⟨"机动车的消声器和喇叭", none, .matchRule, "国家规定",
    "国家规定", [], none⟩
theorem rule_b581e6e7ef0b_32 (e : Evidence) :
    review check_b581e6e7ef0b_32 e = .unmet ↔ gap check_b581e6e7ef0b_32 e :=
  gap_iff check_b581e6e7ef0b_32 e
example : tests check_b581e6e7ef0b_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十六条（节选）　向周围环境排放建筑施工噪声，应当符合国家或者省建筑施工场界噪声排放标准。
符合要求核对
-/
def check_b581e6e7ef0b_36 : Rule := ⟨"向周围环境排放建筑施工噪声，", none, .matchRule, "国家或者省建筑施工场界噪声排放标准",
    "国家或者省建筑施工场界噪声排放标准", [], none⟩
theorem rule_b581e6e7ef0b_36 (e : Evidence) :
    review check_b581e6e7ef0b_36 e = .unmet ↔ gap check_b581e6e7ef0b_36 e :=
  gap_iff check_b581e6e7ef0b_36 e
example : tests check_b581e6e7ef0b_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十一条（节选）　畜禽养殖场、动物屠宰加工场所、动物和动物产品无害化处理场所，应当按照国家规定收集、贮存、利用或者处置养殖、屠宰和无害化处理过程中产生的畜禽粪便、动物内脏、尸体等废弃物。
依规办理核对
-/
def check_8be41f09ca4b_41 : Rule := ⟨"畜禽养殖场、动物屠宰加工场所、动物和动物产品无害化处理场所，", none, .applyRule, "国家规定",
    "国家规定", [], some "收集、贮存、利用或者处置养殖、屠宰和无害化处理过程中产生的畜禽粪便、动物内脏、尸体等废弃物"⟩
theorem rule_8be41f09ca4b_41 (e : Evidence) :
    review check_8be41f09ca4b_41 e = .unmet ↔ gap check_8be41f09ca4b_41 e :=
  gap_iff check_8be41f09ca4b_41 e
example : tests check_8be41f09ca4b_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二条（节选）　在本省行政区域内从事土地整治及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_02ae5f3ccc9d_2 : Rule := ⟨"在本省行政区域内从事土地整治及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_02ae5f3ccc9d_2 (e : Evidence) :
    review check_02ae5f3ccc9d_2 e = .unmet ↔ gap check_02ae5f3ccc9d_2 e :=
  gap_iff check_02ae5f3ccc9d_2 e
example : tests check_02ae5f3ccc9d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第四条（节选）　地质环境管理应当坚持积极保护与合理开发利用的原则。
原则适用核对
-/
def check_fcf593e694bf_4 : Rule := ⟨"地质环境管理", none, .principle, "积极保护与合理开发利用的原则",
    "积极保护与合理开发利用的原则", [], none⟩
theorem rule_fcf593e694bf_4 (e : Evidence) :
    review check_fcf593e694bf_4 e = .unmet ↔ gap check_fcf593e694bf_4 e :=
  gap_iff check_fcf593e694bf_4 e
example : tests check_fcf593e694bf_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二条（节选）　本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_92bb440979f4_2 : Rule := ⟨"本省行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_92bb440979f4_2 (e : Evidence) :
    review check_92bb440979f4_2 e = .unmet ↔ gap check_92bb440979f4_2 e :=
  gap_iff check_92bb440979f4_2 e
example : tests check_92bb440979f4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第二条（节选）　在本省城镇规划区范围内国有土地上进行房地产开发经营及其监督管理，应当遵守本条例。
遵守执行核对
-/
def check_ccc6e08697fc_2 : Rule := ⟨"在本省城镇规划区范围内国有土地上进行房地产开发经营及其监督管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ccc6e08697fc_2 (e : Evidence) :
    review check_ccc6e08697fc_2 e = .unmet ↔ gap check_ccc6e08697fc_2 e :=
  gap_iff check_ccc6e08697fc_2 e
example : tests check_ccc6e08697fc_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第十七条（节选）　房地产开发企业的资质等级与承担的房地产开发项目规模应当符合国家规定。
符合要求核对
-/
def check_ccc6e08697fc_17 : Rule := ⟨"房地产开发企业的资质等级与承担的房地产开发项目规模", none, .matchRule, "国家规定",
    "国家规定", [], none⟩
theorem rule_ccc6e08697fc_17 (e : Evidence) :
    review check_ccc6e08697fc_17 e = .unmet ↔ gap check_ccc6e08697fc_17 e :=
  gap_iff check_ccc6e08697fc_17 e
example : tests check_ccc6e08697fc_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第二条（节选）　在夜郎湖汇水面积内的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_af61c35e1ea6_2 : Rule := ⟨"在夜郎湖汇水面积内的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_af61c35e1ea6_2 (e : Evidence) :
    review check_af61c35e1ea6_2 e = .unmet ↔ gap check_af61c35e1ea6_2 e :=
  gap_iff check_af61c35e1ea6_2 e
example : tests check_af61c35e1ea6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第二条（节选）　本省行政区域内大数据发展应用促进及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_825fbb2010b8_2 : Rule := ⟨"本省行政区域内大数据发展应用促进及其相关活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_825fbb2010b8_2 (e : Evidence) :
    review check_825fbb2010b8_2 e = .unmet ↔ gap check_825fbb2010b8_2 e :=
  gap_iff check_825fbb2010b8_2 e
example : tests check_825fbb2010b8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十三条（节选）　申请或者被推荐为安顺屯堡非物质文化遗产代表性项目的代表性传承人应当符合有关法律法规规定的条件。
符合要求核对
-/
def check_f0a9db752601_23 : Rule := ⟨"申请或者被推荐为安顺屯堡非物质文化遗产代表性项目的代表性传承人", none, .matchRule, "有关法律法规规定的条件",
    "有关法律法规规定的条件", [], none⟩
theorem rule_f0a9db752601_23 (e : Evidence) :
    review check_f0a9db752601_23 e = .unmet ↔ gap check_f0a9db752601_23 e :=
  gap_iff check_f0a9db752601_23 e
example : tests check_f0a9db752601_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二条（节选）　本省行政区域内从事烟叶种植和收购、烟草专卖品的生产、销售、运输等活动及其监督管理，应当遵守本办法。
遵守执行核对
-/
def check_ed63417f03ac_2 : Rule := ⟨"本省行政区域内从事烟叶种植和收购、烟草专卖品的生产、销售、运输等活动及其监督管理，", some "本省行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_ed63417f03ac_2 (e : Evidence) :
    review check_ed63417f03ac_2 e = .unmet ↔ gap check_ed63417f03ac_2 e :=
  gap_iff check_ed63417f03ac_2 e
example : tests check_ed63417f03ac_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二条（节选）　在本省行政区域内从事建设工程新建、扩建、改建、拆除等建筑活动及对建筑市场实施监督管理，应当遵守本条例。
遵守执行核对
-/
def check_314e16b7b217_2 : Rule := ⟨"在本省行政区域内从事建设工程新建、扩建、改建、拆除等建筑活动及对建筑市场实施监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_314e16b7b217_2 (e : Evidence) :
    review check_314e16b7b217_2 e = .unmet ↔ gap check_314e16b7b217_2 e :=
  gap_iff check_314e16b7b217_2 e
example : tests check_314e16b7b217_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第九条（节选）　设立或者认定慈善组织应当符合法律、行政法规规定的条件和程序。
符合要求核对
-/
def check_d6c709412b76_9 : Rule := ⟨"设立或者认定慈善组织", none, .matchRule, "法律、行政法规规定的条件和程序",
    "法律、行政法规规定的条件和程序", [], none⟩
theorem rule_d6c709412b76_9 (e : Evidence) :
    review check_d6c709412b76_9 e = .unmet ↔ gap check_d6c709412b76_9 e :=
  gap_iff check_d6c709412b76_9 e
example : tests check_d6c709412b76_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位及公民，应当遵守本条例。
遵守执行核对
-/
def check_94309a0da2f0_2 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位及公民，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_94309a0da2f0_2 (e : Evidence) :
    review check_94309a0da2f0_2 e = .unmet ↔ gap check_94309a0da2f0_2 e :=
  gap_iff check_94309a0da2f0_2 e
example : tests check_94309a0da2f0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第四条（节选）　发展新型墙体材料应当遵循促进循环经济发展、技术创新、保护土地、安全环保、节约资源和能源的原则。
原则适用核对
-/
def check_4a6f1fae5f98_4 : Rule := ⟨"发展新型墙体材料", none, .principle, "促进循环经济发展、技术创新、保护土地、安全环保、节约资源和能源的原则",
    "促进循环经济发展、技术创新、保护土地、安全环保、节约资源和能源的原则", [], none⟩
theorem rule_4a6f1fae5f98_4 (e : Evidence) :
    review check_4a6f1fae5f98_4 e = .unmet ↔ gap check_4a6f1fae5f98_4 e :=
  gap_iff check_4a6f1fae5f98_4 e
example : tests check_4a6f1fae5f98_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第三条（节选）　乡村清洁应当遵循政府主导、村民自主、社会参与、多元投入、注重实效、因地制宜的原则。
原则适用核对
-/
def check_11dd5901e280_3 : Rule := ⟨"乡村清洁", none, .principle, "政府主导、村民自主、社会参与、多元投入、注重实效、因地制宜的原则",
    "政府主导、村民自主、社会参与、多元投入、注重实效、因地制宜的原则", [], none⟩
theorem rule_11dd5901e280_3 (e : Evidence) :
    review check_11dd5901e280_3 e = .unmet ↔ gap check_11dd5901e280_3 e :=
  gap_iff check_11dd5901e280_3 e
example : tests check_11dd5901e280_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第二条（节选）　本省行政区域内林地的保护、管理和利用，应当遵守本条例。
遵守执行核对
-/
def check_8c6fef6b2cdb_2 : Rule := ⟨"本省行政区域内林地的保护、管理和利用，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8c6fef6b2cdb_2 (e : Evidence) :
    review check_8c6fef6b2cdb_2 e = .unmet ↔ gap check_8c6fef6b2cdb_2 e :=
  gap_iff check_8c6fef6b2cdb_2 e
example : tests check_8c6fef6b2cdb_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第三条（节选）　本省行政区域内森林公园的建设、管理和在森林公园内游览、休闲以及进行科研教育、文化体育等活动，应当遵守本条例。
遵守执行核对
-/
def check_3449659e2555_3 : Rule := ⟨"本省行政区域内森林公园的建设、管理和在森林公园内游览、休闲以及进行科研教育、文化体育等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3449659e2555_3 (e : Evidence) :
    review check_3449659e2555_3 e = .unmet ↔ gap check_3449659e2555_3 e :=
  gap_iff check_3449659e2555_3 e
example : tests check_3449659e2555_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二条（节选）　本省行政区域内的民用建筑节能及其相关监督管理活动，应当遵守本条例。
遵守执行核对
-/
def check_0149c14be79d_2 : Rule := ⟨"本省行政区域内的民用建筑节能及其相关监督管理活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0149c14be79d_2 (e : Evidence) :
    review check_0149c14be79d_2 e = .unmet ↔ gap check_0149c14be79d_2 e :=
  gap_iff check_0149c14be79d_2 e
example : tests check_0149c14be79d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十二条（节选）　实施既有建筑节能改造，应当按照法律法规规定的建设程序进行。
依规办理核对
-/
def check_0149c14be79d_22 : Rule := ⟨"实施既有建筑节能改造，", none, .applyRule, "法律法规",
    "法律法规", [], some "规定的建设程序进行"⟩
theorem rule_0149c14be79d_22 (e : Evidence) :
    review check_0149c14be79d_22 e = .unmet ↔ gap check_0149c14be79d_22 e :=
  gap_iff check_0149c14be79d_22 e
example : tests check_0149c14be79d_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十七条（节选）　国家机关既有办公建筑和大型公共建筑应当按照省建筑节能专项规划，逐步安装分户、分类、分项用电计量装置。
依规办理核对
-/
def check_0149c14be79d_27 : Rule := ⟨"国家机关既有办公建筑和大型公共建筑", none, .applyRule, "省建筑节能专项规划",
    "省建筑节能专项规划", [], some "逐步安装分户、分类、分项用电计量装置"⟩
theorem rule_0149c14be79d_27 (e : Evidence) :
    review check_0149c14be79d_27 e = .unmet ↔ gap check_0149c14be79d_27 e :=
  gap_iff check_0149c14be79d_27 e
example : tests check_0149c14be79d_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第二条（节选）　在本省行政区域内从事气象探测、预报、信息收集与传播使用、科技服务、科学研究及气象灾害防御、气候资源开发利用和保护等活动，应当遵守本条例。
遵守执行核对
-/
def check_f284913e1242_2 : Rule := ⟨"在本省行政区域内从事气象探测、预报、信息收集与传播使用、科技服务、科学研究及气象灾害防御、气候资源开发利用和保护等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f284913e1242_2 (e : Evidence) :
    review check_f284913e1242_2 e = .unmet ↔ gap check_f284913e1242_2 e :=
  gap_iff check_f284913e1242_2 e
example : tests check_f284913e1242_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第二十八条（节选）　从事城乡规划、国家重点建设项目、重大区域性经济开发项目和大型气候资源开发利用项目的设计单位或者建设单位以及大气环境影响评价的单位，使用的气象资料应当符合国家气象技术标准。
符合要求核对
-/
def check_f284913e1242_28 : Rule := ⟨"从事城乡规划、国家重点建设项目、重大区域性经济开发项目和大型气候资源开发利用项目的设计单位或者建设单位以及大气环境影响评价的单位，使用的气象资料", none, .matchRule, "国家气象技术标准",
    "国家气象技术标准", [], none⟩
theorem rule_f284913e1242_28 (e : Evidence) :
    review check_f284913e1242_28 e = .unmet ↔ gap check_f284913e1242_28 e :=
  gap_iff check_f284913e1242_28 e
example : tests check_f284913e1242_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二条（节选）　在本省行政区域内从事测绘活动，应当遵守本条例。
遵守执行核对
-/
def check_67148e06e594_2 : Rule := ⟨"在本省行政区域内从事测绘活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_67148e06e594_2 (e : Evidence) :
    review check_67148e06e594_2 e = .unmet ↔ gap check_67148e06e594_2 e :=
  gap_iff check_67148e06e594_2 e
example : tests check_67148e06e594_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
遵守执行核对
-/
def check_e89378e5bdcf_2 : Rule := ⟨"经营者为消费者提供其生产、销售的商品或者提供服务，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e89378e5bdcf_2 (e : Evidence) :
    review check_e89378e5bdcf_2 e = .unmet ↔ gap check_e89378e5bdcf_2 e :=
  gap_iff check_e89378e5bdcf_2 e
example : tests check_e89378e5bdcf_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第五条（节选）　在本省行政区域内的单位和个人必须遵守本条例。
遵守执行核对
-/
def check_75633743746a_5 : Rule := ⟨"在本省行政区域内的单位和个人", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_75633743746a_5 (e : Evidence) :
    review check_75633743746a_5 e = .unmet ↔ gap check_75633743746a_5 e :=
  gap_iff check_75633743746a_5 e
example : tests check_75633743746a_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第三条（节选）　在本省行政区域内从事科技资金投入、使用、管理活动的组织和个人应当遵守本条例。
遵守执行核对
-/
def check_4f9d5559754f_3 : Rule := ⟨"在本省行政区域内从事科技资金投入、使用、管理活动的组织和个人", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4f9d5559754f_3 (e : Evidence) :
    review check_4f9d5559754f_3 e = .unmet ↔ gap check_4f9d5559754f_3 e :=
  gap_iff check_4f9d5559754f_3 e
example : tests check_4f9d5559754f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第三十八条（节选）　受委托企业应当执行国家质量标准和等级差价等收购政策。
遵守执行核对
-/
def check_4955515a8833_38 : Rule := ⟨"受委托企业", none, .observe, "国家质量标准和等级差价等收购政策",
    "国家质量标准和等级差价等收购政策", [], none⟩
theorem rule_4955515a8833_38 (e : Evidence) :
    review check_4955515a8833_38 e = .unmet ↔ gap check_4955515a8833_38 e :=
  gap_iff check_4955515a8833_38 e
example : tests check_4955515a8833_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第三十三条（节选）　县级以上人民政府水行政主管部门和其他有关主管部门，应当按照职责分工和双随机一公开的要求，对供水、用水单位节约用水情况进行监督检查。
依规办理核对
-/
def check_ee156d4894e9_33 : Rule := ⟨"县级以上人民政府水行政主管部门和其他有关主管部门，", none, .applyRule, "职责分工和双随机一公开的要求",
    "职责分工和双随机一公开的要求", [], some "对供水、用水单位节约用水情况进行监督检查"⟩
theorem rule_ee156d4894e9_33 (e : Evidence) :
    review check_ee156d4894e9_33 e = .unmet ↔ gap check_ee156d4894e9_33 e :=
  gap_iff check_ee156d4894e9_33 e
example : tests check_ee156d4894e9_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第十六条（节选）　项目建设、设计、施工和监理单位应当执行节能审查意见。
遵守执行核对
-/
def check_ff441e9bcb99_16 : Rule := ⟨"项目建设、设计、施工和监理单位", none, .observe, "节能审查意见",
    "节能审查意见", [], none⟩
theorem rule_ff441e9bcb99_16 (e : Evidence) :
    review check_ff441e9bcb99_16 e = .unmet ↔ gap check_ff441e9bcb99_16 e :=
  gap_iff check_ff441e9bcb99_16 e
example : tests check_ff441e9bcb99_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第二条（节选）　在本省行政区域内从事计量活动及其监督管理，应当遵守本条例。
遵守执行核对
-/
def check_ecb8dece76b6_2 : Rule := ⟨"在本省行政区域内从事计量活动及其监督管理，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ecb8dece76b6_2 (e : Evidence) :
    review check_ecb8dece76b6_2 e = .unmet ↔ gap check_ecb8dece76b6_2 e :=
  gap_iff check_ecb8dece76b6_2 e
example : tests check_ecb8dece76b6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第二条（节选）　赤水河流域规划建设、保护管理、资源利用及流域内的生产、生活等活动，应当遵守本条例。
遵守执行核对
-/
def check_346715be7abf_2 : Rule := ⟨"赤水河流域规划建设、保护管理、资源利用及流域内的生产、生活等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_346715be7abf_2 (e : Evidence) :
    review check_346715be7abf_2 e = .unmet ↔ gap check_346715be7abf_2 e :=
  gap_iff check_346715be7abf_2 e
example : tests check_346715be7abf_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二条（节选）　本省行政区域内的车辆驾驶人、车辆所有人、行人、乘车人以及与道路交通安全活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_38af5d638033_2 : Rule := ⟨"本省行政区域内的车辆驾驶人、车辆所有人、行人、乘车人以及与道路交通安全活动有关的单位和个人，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_38af5d638033_2 (e : Evidence) :
    review check_38af5d638033_2 e = .unmet ↔ gap check_38af5d638033_2 e :=
  gap_iff check_38af5d638033_2 e
example : tests check_38af5d638033_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第三十七条（节选）　审计部门应当根据法律、法规对专项资金的管理和使用进行审计监督。
办理依据核对
-/
def check_19b0f537fac5_37 : Rule := ⟨"审计部门", none, .basedOn, "法律、法规",
    "法律、法规", [], some "对专项资金的管理和使用进行审计监督"⟩
theorem rule_19b0f537fac5_37 (e : Evidence) :
    review check_19b0f537fac5_37 e = .unmet ↔ gap check_19b0f537fac5_37 e :=
  gap_iff check_19b0f537fac5_37 e
example : tests check_19b0f537fac5_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二条（节选）　在本省行政区域内从事江河、湖泊、水库洪水防治和防御、减轻洪涝灾害的活动，必须遵守本条例。
遵守执行核对
-/
def check_a817a50ad380_2 : Rule := ⟨"在本省行政区域内从事江河、湖泊、水库洪水防治和防御、减轻洪涝灾害的活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_a817a50ad380_2 (e : Evidence) :
    review check_a817a50ad380_2 e = .unmet ↔ gap check_a817a50ad380_2 e :=
  gap_iff check_a817a50ad380_2 e
example : tests check_a817a50ad380_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第十条（节选）　风景名胜区规划编制应当按照国家有关规定选择具有相应资质等级的规划设计单位承担。
依规办理核对
-/
def check_5398ec2875e1_10 : Rule := ⟨"风景名胜区规划编制", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "选择具有相应资质等级的规划设计单位承担"⟩
theorem rule_5398ec2875e1_10 (e : Evidence) :
    review check_5398ec2875e1_10 e = .unmet ↔ gap check_5398ec2875e1_10 e :=
  gap_iff check_5398ec2875e1_10 e
example : tests check_5398ec2875e1_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第二条（节选）　本省食用农产品的市场销售、有关质量安全地方标准的制定、有关安全信息的公布，应当遵守本条例。
遵守执行核对
-/
def check_fe71c29d6ed8_2 : Rule := ⟨"本省食用农产品的市场销售、有关质量安全地方标准的制定、有关安全信息的公布，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fe71c29d6ed8_2 (e : Evidence) :
    review check_fe71c29d6ed8_2 e = .unmet ↔ gap check_fe71c29d6ed8_2 e :=
  gap_iff check_fe71c29d6ed8_2 e
example : tests check_fe71c29d6ed8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第二条（节选）　本省行政区域内高速公路的养护、经营、使用、管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_286b61528f3a_2 : Rule := ⟨"本省行政区域内高速公路的养护、经营、使用、管理等活动，", some "本省行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_286b61528f3a_2 (e : Evidence) :
    review check_286b61528f3a_2 e = .unmet ↔ gap check_286b61528f3a_2 e :=
  gap_iff check_286b61528f3a_2 e
example : tests check_286b61528f3a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
