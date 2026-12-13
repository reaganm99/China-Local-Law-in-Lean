import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第二十三条（节选）　自贸试验区应当贯彻绿色、低碳发展战略，
正向行为及其限定核对
-/
def check_908c937e56f6_23 : Rule :=
  ⟨"自贸试验区", .duty, none, "贯彻", "绿色、低碳发展战略"⟩
theorem rule_908c937e56f6_23 (e : Evidence) :
    review check_908c937e56f6_23 e = .fulfilled ∨ review check_908c937e56f6_23 e = .exercised ∨
      review check_908c937e56f6_23 e = .prohibited ↔ occurred check_908c937e56f6_23 e :=
  event_iff check_908c937e56f6_23 e
example : tests check_908c937e56f6_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第十三条（节选）　义乌试验区应当优化物流设施布局，
正向行为及其限定核对
-/
def check_f257573178d3_13 : Rule :=
  ⟨"义乌试验区", .duty, none, "优化", "物流设施布局"⟩
theorem rule_f257573178d3_13 (e : Evidence) :
    review check_f257573178d3_13 e = .fulfilled ∨ review check_f257573178d3_13 e = .exercised ∨
      review check_f257573178d3_13 e = .prohibited ↔ occurred check_f257573178d3_13 e :=
  event_iff check_f257573178d3_13 e
example : tests check_f257573178d3_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第三十三条（节选）　教育教学工作应当符合教育规律和学生身心发展特点，
正向行为及其限定核对
-/
def check_741d521c1464_33 : Rule :=
  ⟨"教育教学工作", .duty, none, "符合", "教育规律和学生身心发展特点"⟩
theorem rule_741d521c1464_33 (e : Evidence) :
    review check_741d521c1464_33 e = .fulfilled ∨ review check_741d521c1464_33 e = .exercised ∨
      review check_741d521c1464_33 e = .prohibited ↔ occurred check_741d521c1464_33 e :=
  event_iff check_741d521c1464_33 e
example : tests check_741d521c1464_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十九条（节选）　乡镇人民代表大会干部的培养、选拔和任用应当纳入干部队伍建设总体规划。
正向行为及其限定核对
-/
def check_9b4fa6d2f573_39 : Rule :=
  ⟨"乡镇人民代表大会干部的培养、选拔和任用", .duty, none, "纳入", "干部队伍建设总体规划"⟩
theorem rule_9b4fa6d2f573_39 (e : Evidence) :
    review check_9b4fa6d2f573_39 e = .fulfilled ∨ review check_9b4fa6d2f573_39 e = .exercised ∨
      review check_9b4fa6d2f573_39 e = .prohibited ↔ occurred check_9b4fa6d2f573_39 e :=
  event_iff check_9b4fa6d2f573_39 e
example : tests check_9b4fa6d2f573_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十一条（节选）　禁止生产者、销售者和服务业经营者将本条例第八条规定的产品作为奖品或者赠品。
禁止行为与对象同案核对
-/
def check_1987789056d3_11 : Rule :=
  ⟨"", .ban, none, "生产", "者、销售者和服务业经营者将本条例第八条规定的产品作为奖品或者赠品"⟩
theorem rule_1987789056d3_11 (e : Evidence) :
    review check_1987789056d3_11 e = .fulfilled ∨ review check_1987789056d3_11 e = .exercised ∨
      review check_1987789056d3_11 e = .prohibited ↔ occurred check_1987789056d3_11 e :=
  event_iff check_1987789056d3_11 e
example : tests check_1987789056d3_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三十九条（节选）　各级人民政府及有关部门应当保障各类市场主体依法平等使用土地、劳动力、资本、技术、数据、资源环境等各类生产要素和公共服务资源；
正向行为及其限定核对
-/
def check_fd3f4ddfd8a6_39 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, none, "保障", "各类市场主体依法平等使用土地、劳动力、资本、技术、数据、资源环境等各类生产要素和公共服务资源"⟩
theorem rule_fd3f4ddfd8a6_39 (e : Evidence) :
    review check_fd3f4ddfd8a6_39 e = .fulfilled ∨ review check_fd3f4ddfd8a6_39 e = .exercised ∨
      review check_fd3f4ddfd8a6_39 e = .prohibited ↔ occurred check_fd3f4ddfd8a6_39 e :=
  event_iff check_fd3f4ddfd8a6_39 e
example : tests check_fd3f4ddfd8a6_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第四十四条（节选）　供水、供电、供气、通信网络等公共服务运营单位应当优化业务办理模式，
正向行为及其限定核对
-/
def check_fd3f4ddfd8a6_44 : Rule :=
  ⟨"供水、供电、供气、通信网络等公共服务运营单位", .duty, none, "优化", "业务办理模式"⟩
theorem rule_fd3f4ddfd8a6_44 (e : Evidence) :
    review check_fd3f4ddfd8a6_44 e = .fulfilled ∨ review check_fd3f4ddfd8a6_44 e = .exercised ∨
      review check_fd3f4ddfd8a6_44 e = .prohibited ↔ occurred check_fd3f4ddfd8a6_44 e :=
  event_iff check_fd3f4ddfd8a6_44 e
example : tests check_fd3f4ddfd8a6_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第七条（节选）　实行统一收件或者受理的办事事项，申请人只需按照办事指南提供一套申请材料，有关行政机关、综合行政服务机构不得要求申请人重复提供。
禁止行为与对象同案核对
-/
def check_75335300d542_7 : Rule :=
  ⟨"实行统一收件或者受理的办事事项，申请人只需按照办事指南提供一套申请材料，有关行政机关、综合行政服务机构", .ban, none, "要求", "申请人重复提供"⟩
theorem rule_75335300d542_7 (e : Evidence) :
    review check_75335300d542_7 e = .fulfilled ∨ review check_75335300d542_7 e = .exercised ∨
      review check_75335300d542_7 e = .prohibited ↔ occurred check_75335300d542_7 e :=
  event_iff check_75335300d542_7 e
example : tests check_75335300d542_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第四条（节选）　村集体经济组织应当保障妇女在集体资产的管理、使用及收益分配方面享有与男子平等的权利。
正向行为及其限定核对
-/
def check_5d5bd3105c82_4 : Rule :=
  ⟨"村集体经济组织", .duty, none, "保障", "妇女在集体资产的管理、使用及收益分配方面享有与男子平等的权利"⟩
theorem rule_5d5bd3105c82_4 (e : Evidence) :
    review check_5d5bd3105c82_4 e = .fulfilled ∨ review check_5d5bd3105c82_4 e = .exercised ∨
      review check_5d5bd3105c82_4 e = .prohibited ↔ occurred check_5d5bd3105c82_4 e :=
  event_iff check_5d5bd3105c82_4 e
example : tests check_5d5bd3105c82_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第十八条（节选）　承担历史文化名城、街区、名镇、名村保护规划编制工作的单位，应当具有国家规定的资质。
正向行为及其限定核对
-/
def check_40b7dda35bc5_18 : Rule :=
  ⟨"承担历史文化名城、街区、名镇、名村保护规划编制工作的单位，", .duty, none, "具有", "国家规定的资质"⟩
theorem rule_40b7dda35bc5_18 (e : Evidence) :
    review check_40b7dda35bc5_18 e = .fulfilled ∨ review check_40b7dda35bc5_18 e = .exercised ∨
      review check_40b7dda35bc5_18 e = .prohibited ↔ occurred check_40b7dda35bc5_18 e :=
  event_iff check_40b7dda35bc5_18 e
example : tests check_40b7dda35bc5_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第二十四条（节选）　编制或者修改国民经济和社会发展规划、国土空间规划等规划，应当体现历史文化名城、街区、名镇、名村保护的要求。
正向行为及其限定核对
-/
def check_40b7dda35bc5_24 : Rule :=
  ⟨"编制或者修改国民经济和社会发展规划、国土空间规划等规划，", .duty, none, "体现", "历史文化名城、街区、名镇、名村保护的要求"⟩
theorem rule_40b7dda35bc5_24 (e : Evidence) :
    review check_40b7dda35bc5_24 e = .fulfilled ∨ review check_40b7dda35bc5_24 e = .exercised ∨
      review check_40b7dda35bc5_24 e = .prohibited ↔ occurred check_40b7dda35bc5_24 e :=
  event_iff check_40b7dda35bc5_24 e
example : tests check_40b7dda35bc5_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第七条（节选）　县、乡两级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_9ec180083ac7_7 : Rule :=
  ⟨"县、乡两级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_9ec180083ac7_7 (e : Evidence) :
    review check_9ec180083ac7_7 e = .fulfilled ∨ review check_9ec180083ac7_7 e = .exercised ∨
      review check_9ec180083ac7_7 e = .prohibited ↔ occurred check_9ec180083ac7_7 e :=
  event_iff check_9ec180083ac7_7 e
example : tests check_9ec180083ac7_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第四条（节选）　发展规划是政府履行经济调节、市场监管、社会管理、公共服务、生态环境保护等职能的重要依据，应当体现战略性、宏观性、政策性，
正向行为及其限定核对
-/
def check_df5b44209454_4 : Rule :=
  ⟨"发展规划是政府履行经济调节、市场监管、社会管理、公共服务、生态环境保护等职能的重要依据，", .duty, none, "体现", "战略性、宏观性、政策性"⟩
theorem rule_df5b44209454_4 (e : Evidence) :
    review check_df5b44209454_4 e = .fulfilled ∨ review check_df5b44209454_4 e = .exercised ∨
      review check_df5b44209454_4 e = .prohibited ↔ occurred check_df5b44209454_4 e :=
  event_iff check_df5b44209454_4 e
example : tests check_df5b44209454_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第八条（节选）　编制发展规划应当开展前期研究。
正向行为及其限定核对
-/
def check_df5b44209454_8 : Rule :=
  ⟨"编制发展规划", .duty, none, "开展", "前期研究"⟩
theorem rule_df5b44209454_8 (e : Evidence) :
    review check_df5b44209454_8 e = .fulfilled ∨ review check_df5b44209454_8 e = .exercised ∨
      review check_df5b44209454_8 e = .prohibited ↔ occurred check_df5b44209454_8 e :=
  event_iff check_df5b44209454_8 e
example : tests check_df5b44209454_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第四十条（节选）　人民法院应当保障司法鉴定人的人身安全等合法权益。
正向行为及其限定核对
-/
def check_e4ea9ff0f7c0_40 : Rule :=
  ⟨"人民法院", .duty, none, "保障", "司法鉴定人的人身安全等合法权益"⟩
theorem rule_e4ea9ff0f7c0_40 (e : Evidence) :
    review check_e4ea9ff0f7c0_40 e = .fulfilled ∨ review check_e4ea9ff0f7c0_40 e = .exercised ∨
      review check_e4ea9ff0f7c0_40 e = .prohibited ↔ occurred check_e4ea9ff0f7c0_40 e :=
  event_iff check_e4ea9ff0f7c0_40 e
example : tests check_e4ea9ff0f7c0_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十三条（节选）　人民代表大会有关专门委员会、常务委员会有关工作机构对有关重大事项的议案或者报告，应当加强必要性、合法性、可行性审查、研究，
正向行为及其限定核对
-/
def check_3c66e5e410a9_13 : Rule :=
  ⟨"人民代表大会有关专门委员会、常务委员会有关工作机构对有关重大事项的议案或者报告，", .duty, none, "加强", "必要性、合法性、可行性审查、研究"⟩
theorem rule_3c66e5e410a9_13 (e : Evidence) :
    review check_3c66e5e410a9_13 e = .fulfilled ∨ review check_3c66e5e410a9_13 e = .exercised ∨
      review check_3c66e5e410a9_13 e = .prohibited ↔ occurred check_3c66e5e410a9_13 e :=
  event_iff check_3c66e5e410a9_13 e
example : tests check_3c66e5e410a9_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五十七条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_c36d7bfedabb_57 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_c36d7bfedabb_57 (e : Evidence) :
    review check_c36d7bfedabb_57 e = .fulfilled ∨ review check_c36d7bfedabb_57 e = .exercised ∨
      review check_c36d7bfedabb_57 e = .prohibited ↔ occurred check_c36d7bfedabb_57 e :=
  event_iff check_c36d7bfedabb_57 e
example : tests check_c36d7bfedabb_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第六条（节选）　城市设计应当保护自然山水格局和历史文化遗存，
正向行为及其限定核对
-/
def check_13650b78b3d6_6 : Rule :=
  ⟨"城市设计", .duty, none, "保护", "自然山水格局和历史文化遗存"⟩
theorem rule_13650b78b3d6_6 (e : Evidence) :
    review check_13650b78b3d6_6 e = .fulfilled ∨ review check_13650b78b3d6_6 e = .exercised ∨
      review check_13650b78b3d6_6 e = .prohibited ↔ occurred check_13650b78b3d6_6 e :=
  event_iff check_13650b78b3d6_6 e
example : tests check_13650b78b3d6_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第十七条（节选）　电子商务、网络文学、网络游戏、网络音视频、网络直播、网络社交等网络服务提供者应当加强对相关商品和内容的审核与管理，
正向行为及其限定核对
-/
def check_a5c2b52a8d2a_17 : Rule :=
  ⟨"电子商务、网络文学、网络游戏、网络音视频、网络直播、网络社交等网络服务提供者", .duty, none, "加强", "对相关商品和内容的审核与管理"⟩
theorem rule_a5c2b52a8d2a_17 (e : Evidence) :
    review check_a5c2b52a8d2a_17 e = .fulfilled ∨ review check_a5c2b52a8d2a_17 e = .exercised ∨
      review check_a5c2b52a8d2a_17 e = .prohibited ↔ occurred check_a5c2b52a8d2a_17 e :=
  event_iff check_a5c2b52a8d2a_17 e
example : tests check_a5c2b52a8d2a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第二十九条（节选）　用人单位应当保障职工依法享受婚假、产假、护理假和育儿假等国家和省规定的假期待遇。
正向行为及其限定核对
-/
def check_a5c2b52a8d2a_29 : Rule :=
  ⟨"用人单位", .duty, none, "保障", "职工依法享受婚假、产假、护理假和育儿假等国家和省规定的假期待遇"⟩
theorem rule_a5c2b52a8d2a_29 (e : Evidence) :
    review check_a5c2b52a8d2a_29 e = .fulfilled ∨ review check_a5c2b52a8d2a_29 e = .exercised ∨
      review check_a5c2b52a8d2a_29 e = .prohibited ↔ occurred check_a5c2b52a8d2a_29 e :=
  event_iff check_a5c2b52a8d2a_29 e
example : tests check_a5c2b52a8d2a_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第三十六条（节选）　在夫妻共同财产、家庭共有财产关系中，不得侵害妇女依法享有的权益。
禁止行为与对象同案核对
-/
def check_a5c2b52a8d2a_36 : Rule :=
  ⟨"在夫妻共同财产、家庭共有财产关系中，", .ban, none, "侵害", "妇女依法享有的权益"⟩
theorem rule_a5c2b52a8d2a_36 (e : Evidence) :
    review check_a5c2b52a8d2a_36 e = .fulfilled ∨ review check_a5c2b52a8d2a_36 e = .exercised ∨
      review check_a5c2b52a8d2a_36 e = .prohibited ↔ occurred check_a5c2b52a8d2a_36 e :=
  event_iff check_a5c2b52a8d2a_36 e
example : tests check_a5c2b52a8d2a_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三条（节选）　学前教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_0c1cdcfae74b_3 : Rule :=
  ⟨"学前教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_0c1cdcfae74b_3 (e : Evidence) :
    review check_0c1cdcfae74b_3 e = .fulfilled ∨ review check_0c1cdcfae74b_3 e = .exercised ∨
      review check_0c1cdcfae74b_3 e = .prohibited ↔ occurred check_0c1cdcfae74b_3 e :=
  event_iff check_0c1cdcfae74b_3 e
example : tests check_0c1cdcfae74b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第十条（节选）　农业科研单位和有关院校，应当适应农村经济发展的需要，
正向行为及其限定核对
-/
def check_f05d2daff2d5_10 : Rule :=
  ⟨"农业科研单位和有关院校，", .duty, none, "适应", "农村经济发展的需要"⟩
theorem rule_f05d2daff2d5_10 (e : Evidence) :
    review check_f05d2daff2d5_10 e = .fulfilled ∨ review check_f05d2daff2d5_10 e = .exercised ∨
      review check_f05d2daff2d5_10 e = .prohibited ↔ occurred check_f05d2daff2d5_10 e :=
  event_iff check_f05d2daff2d5_10 e
example : tests check_f05d2daff2d5_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第二十条（节选）　推广的农业技术必须具有科学性、先进性、适应性和经济合理性。
正向行为及其限定核对
-/
def check_f05d2daff2d5_20 : Rule :=
  ⟨"推广的农业技术", .duty, none, "具有", "科学性、先进性、适应性和经济合理性"⟩
theorem rule_f05d2daff2d5_20 (e : Evidence) :
    review check_f05d2daff2d5_20 e = .fulfilled ∨ review check_f05d2daff2d5_20 e = .exercised ∨
      review check_f05d2daff2d5_20 e = .prohibited ↔ occurred check_f05d2daff2d5_20 e :=
  event_iff check_f05d2daff2d5_20 e
example : tests check_f05d2daff2d5_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十一条（节选）　通过家庭承包方式取得的土地承包经营权可以依法采取转包、出租、互换、转让方式流转，
可选行为及其限定核对
-/
def check_368ae3638870_21 : Rule :=
  ⟨"通过家庭承包方式取得的土地承包经营权", .option, (some "依法"), "采取", "转包、出租、互换、转让方式流转"⟩
theorem rule_368ae3638870_21 (e : Evidence) :
    review check_368ae3638870_21 e = .fulfilled ∨ review check_368ae3638870_21 e = .exercised ∨
      review check_368ae3638870_21 e = .prohibited ↔ occurred check_368ae3638870_21 e :=
  event_iff check_368ae3638870_21 e
example : tests check_368ae3638870_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第七条（节选）　企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_685ed0246023_7 : Rule :=
  ⟨"企业主要负责人的近亲属", .ban, none, "作为", "本企业基层工会委员会成员的人选"⟩
theorem rule_685ed0246023_7 (e : Evidence) :
    review check_685ed0246023_7 e = .fulfilled ∨ review check_685ed0246023_7 e = .exercised ∨
      review check_685ed0246023_7 e = .prohibited ↔ occurred check_685ed0246023_7 e :=
  event_iff check_685ed0246023_7 e
example : tests check_685ed0246023_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十四条（节选）　工会应当尊重企业及其投资者的合法权益，
正向行为及其限定核对
-/
def check_685ed0246023_24 : Rule :=
  ⟨"工会", .duty, none, "尊重", "企业及其投资者的合法权益"⟩
theorem rule_685ed0246023_24 (e : Evidence) :
    review check_685ed0246023_24 e = .fulfilled ∨ review check_685ed0246023_24 e = .exercised ∨
      review check_685ed0246023_24 e = .prohibited ↔ occurred check_685ed0246023_24 e :=
  event_iff check_685ed0246023_24 e
example : tests check_685ed0246023_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十一条（节选）　工人文化宫、职工学校等职工活动场所、设施建设，应当列入当地城镇建设总体规划。
正向行为及其限定核对
-/
def check_685ed0246023_41 : Rule :=
  ⟨"工人文化宫、职工学校等职工活动场所、设施建设，", .duty, none, "列入", "当地城镇建设总体规划"⟩
theorem rule_685ed0246023_41 (e : Evidence) :
    review check_685ed0246023_41 e = .fulfilled ∨ review check_685ed0246023_41 e = .exercised ∨
      review check_685ed0246023_41 e = .prohibited ↔ occurred check_685ed0246023_41 e :=
  event_iff check_685ed0246023_41 e
example : tests check_685ed0246023_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十二条（节选）　归侨、侨眷在省内兴办公益事业的，各级人民政府应当给予支持、鼓励和保护，
正向行为及其限定核对
-/
def check_964c4b0f9b44_12 : Rule :=
  ⟨"归侨、侨眷在省内兴办公益事业的，各级人民政府", .duty, none, "给予", "支持、鼓励和保护"⟩
theorem rule_964c4b0f9b44_12 (e : Evidence) :
    review check_964c4b0f9b44_12 e = .fulfilled ∨ review check_964c4b0f9b44_12 e = .exercised ∨
      review check_964c4b0f9b44_12 e = .prohibited ↔ occurred check_964c4b0f9b44_12 e :=
  event_iff check_964c4b0f9b44_12 e
example : tests check_964c4b0f9b44_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第五条（节选）　在各级各类学校和其他教育机构中专门从事教育教学工作的人员，应当依法取得相应的教师资格。
正向行为及其限定核对
-/
def check_8862429a8bcc_5 : Rule :=
  ⟨"在各级各类学校和其他教育机构中专门从事教育教学工作的人员，", .duty, (some "依法"), "取得", "相应的教师资格"⟩
theorem rule_8862429a8bcc_5 (e : Evidence) :
    review check_8862429a8bcc_5 e = .fulfilled ∨ review check_8862429a8bcc_5 e = .exercised ∨
      review check_8862429a8bcc_5 e = .prohibited ↔ occurred check_8862429a8bcc_5 e :=
  event_iff check_8862429a8bcc_5 e
example : tests check_8862429a8bcc_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十四条（节选）　地下开采必须具备国家矿山安全规程规定的行人、通风、运输、提升、排水、防灭火、供电、通讯系统及其他有特殊安全要求的系统。
正向行为及其限定核对
-/
def check_faaa796157c7_14 : Rule :=
  ⟨"地下开采", .duty, none, "具备", "国家矿山安全规程规定的行人、通风、运输、提升、排水、防灭火、供电、通讯系统及其他有特殊安全要求的系统"⟩
theorem rule_faaa796157c7_14 (e : Evidence) :
    review check_faaa796157c7_14 e = .fulfilled ∨ review check_faaa796157c7_14 e = .exercised ∨
      review check_faaa796157c7_14 e = .prohibited ↔ occurred check_faaa796157c7_14 e :=
  event_iff check_faaa796157c7_14 e
example : tests check_faaa796157c7_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第七条（节选）　报刊、广播、电视等新闻媒体应当积极开展敬老、养老、助老宣传，
正向行为及其限定核对
-/
def check_a606f180ae58_7 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体", .duty, (some "积极"), "开展", "敬老、养老、助老宣传"⟩
theorem rule_a606f180ae58_7 (e : Evidence) :
    review check_a606f180ae58_7 e = .fulfilled ∨ review check_a606f180ae58_7 e = .exercised ∨
      review check_a606f180ae58_7 e = .prohibited ↔ occurred check_a606f180ae58_7 e :=
  event_iff check_a606f180ae58_7 e
example : tests check_a606f180ae58_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第六条（节选）　审计机关履行职责所需经费，应当列入预算予以保证。
正向行为及其限定核对
-/
def check_0c47ceb99515_6 : Rule :=
  ⟨"审计机关履行职责所需经费，", .duty, none, "列入", "预算予以保证"⟩
theorem rule_0c47ceb99515_6 (e : Evidence) :
    review check_0c47ceb99515_6 e = .fulfilled ∨ review check_0c47ceb99515_6 e = .exercised ∨
      review check_0c47ceb99515_6 e = .prohibited ↔ occurred check_0c47ceb99515_6 e :=
  event_iff check_0c47ceb99515_6 e
example : tests check_0c47ceb99515_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十八条（节选）　广播电视台（站）制作、播放广播电视节目，应当使用规范化文字和法定计量单位。
正向行为及其限定核对
-/
def check_572cf33c114c_28 : Rule :=
  ⟨"广播电视台（站）制作、播放广播电视节目，", .duty, none, "使用", "规范化文字和法定计量单位"⟩
theorem rule_572cf33c114c_28 (e : Evidence) :
    review check_572cf33c114c_28 e = .fulfilled ∨ review check_572cf33c114c_28 e = .exercised ∨
      review check_572cf33c114c_28 e = .prohibited ↔ occurred check_572cf33c114c_28 e :=
  event_iff check_572cf33c114c_28 e
example : tests check_572cf33c114c_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十条（节选）　工程勘察、设计文件应当符合项目可行性批准文件和工程勘察设计标准、规范、规程以及合同约定的质量、进度、投资控制等要求，
正向行为及其限定核对
-/
def check_9a4dde59e5ff_20 : Rule :=
  ⟨"工程勘察、设计文件", .duty, none, "符合", "项目可行性批准文件和工程勘察设计标准、规范、规程以及合同约定的质量、进度、投资控制等要求"⟩
theorem rule_9a4dde59e5ff_20 (e : Evidence) :
    review check_9a4dde59e5ff_20 e = .fulfilled ∨ review check_9a4dde59e5ff_20 e = .exercised ∨
      review check_9a4dde59e5ff_20 e = .prohibited ↔ occurred check_9a4dde59e5ff_20 e :=
  event_iff check_9a4dde59e5ff_20 e
example : tests check_9a4dde59e5ff_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第九条（节选）　业主提供建筑材料、设备、构配件，必须符合设计文件和合同约定的种类、规格、数量、质量等要求并有产品合格证明，
正向行为及其限定核对
-/
def check_8ef5f872e704_9 : Rule :=
  ⟨"业主提供建筑材料、设备、构配件，", .duty, none, "符合", "设计文件和合同约定的种类、规格、数量、质量等要求并有产品合格证明"⟩
theorem rule_8ef5f872e704_9 (e : Evidence) :
    review check_8ef5f872e704_9 e = .fulfilled ∨ review check_8ef5f872e704_9 e = .exercised ∨
      review check_8ef5f872e704_9 e = .prohibited ↔ occurred check_8ef5f872e704_9 e :=
  event_iff check_8ef5f872e704_9 e
example : tests check_8ef5f872e704_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第六条（节选）　共产主义青年团应当做好青年志愿服务工作，
正向行为及其限定核对
-/
def check_9333a2f21fd9_6 : Rule :=
  ⟨"共产主义青年团", .duty, none, "做好", "青年志愿服务工作"⟩
theorem rule_9333a2f21fd9_6 (e : Evidence) :
    review check_9333a2f21fd9_6 e = .fulfilled ∨ review check_9333a2f21fd9_6 e = .exercised ∨
      review check_9333a2f21fd9_6 e = .prohibited ↔ occurred check_9333a2f21fd9_6 e :=
  event_iff check_9333a2f21fd9_6 e
example : tests check_9333a2f21fd9_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第四十条（节选）　从事旅游客运的单位和个人应当具备法律、行政法规规定的相应资质、资格。
正向行为及其限定核对
-/
def check_41aaf2065c3f_40 : Rule :=
  ⟨"从事旅游客运的单位和个人", .duty, none, "具备", "法律、行政法规规定的相应资质、资格"⟩
theorem rule_41aaf2065c3f_40 (e : Evidence) :
    review check_41aaf2065c3f_40 e = .fulfilled ∨ review check_41aaf2065c3f_40 e = .exercised ∨
      review check_41aaf2065c3f_40 e = .prohibited ↔ occurred check_41aaf2065c3f_40 e :=
  event_iff check_41aaf2065c3f_40 e
example : tests check_41aaf2065c3f_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十六条（节选）　村经济合作社可以委托乡镇（街道）会计代理机构代理会计业务，
可选行为及其限定核对
-/
def check_edb23f184acc_36 : Rule :=
  ⟨"村经济合作社", .option, none, "委托", "乡镇（街道）会计代理机构代理会计业务"⟩
theorem rule_edb23f184acc_36 (e : Evidence) :
    review check_edb23f184acc_36 e = .fulfilled ∨ review check_edb23f184acc_36 e = .exercised ∨
      review check_edb23f184acc_36 e = .prohibited ↔ occurred check_edb23f184acc_36 e :=
  event_iff check_edb23f184acc_36 e
example : tests check_edb23f184acc_36 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十七条（节选）　村经济合作社应当实行财务公开和民主理财，
正向行为及其限定核对
-/
def check_edb23f184acc_37 : Rule :=
  ⟨"村经济合作社", .duty, none, "实行", "财务公开和民主理财"⟩
theorem rule_edb23f184acc_37 (e : Evidence) :
    review check_edb23f184acc_37 e = .fulfilled ∨ review check_edb23f184acc_37 e = .exercised ∨
      review check_edb23f184acc_37 e = .prohibited ↔ occurred check_edb23f184acc_37 e :=
  event_iff check_edb23f184acc_37 e
example : tests check_edb23f184acc_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第三条（节选）　标准化工作应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_93dc882ded32_3 : Rule :=
  ⟨"标准化工作", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_93dc882ded32_3 (e : Evidence) :
    review check_93dc882ded32_3 e = .fulfilled ∨ review check_93dc882ded32_3 e = .exercised ∨
      review check_93dc882ded32_3 e = .prohibited ↔ occurred check_93dc882ded32_3 e :=
  event_iff check_93dc882ded32_3 e
example : tests check_93dc882ded32_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二十一条（节选）　检验机构从事检验服务活动，应当符合有关标准、程序和技术方法。
正向行为及其限定核对
-/
def check_07db8d648960_21 : Rule :=
  ⟨"检验机构从事检验服务活动，", .duty, none, "符合", "有关标准、程序和技术方法"⟩
theorem rule_07db8d648960_21 (e : Evidence) :
    review check_07db8d648960_21 e = .fulfilled ∨ review check_07db8d648960_21 e = .exercised ∨
      review check_07db8d648960_21 e = .prohibited ↔ occurred check_07db8d648960_21 e :=
  event_iff check_07db8d648960_21 e
example : tests check_07db8d648960_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第四十三条（节选）　必要时，可以依法予以登记保存。
可选行为及其限定核对
-/
def check_07db8d648960_43 : Rule :=
  ⟨"必要时，", .option, (some "依法"), "予以", "登记保存"⟩
theorem rule_07db8d648960_43 (e : Evidence) :
    review check_07db8d648960_43 e = .fulfilled ∨ review check_07db8d648960_43 e = .exercised ∨
      review check_07db8d648960_43 e = .prohibited ↔ occurred check_07db8d648960_43 e :=
  event_iff check_07db8d648960_43 e
example : tests check_07db8d648960_43 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第十八条（节选）　经批准使用林地的单位或者个人，应当依法缴纳森林植被恢复费，
正向行为及其限定核对
-/
def check_1c112990b7c6_18 : Rule :=
  ⟨"经批准使用林地的单位或者个人，", .duty, (some "依法"), "缴纳", "森林植被恢复费"⟩
theorem rule_1c112990b7c6_18 (e : Evidence) :
    review check_1c112990b7c6_18 e = .fulfilled ∨ review check_1c112990b7c6_18 e = .exercised ∨
      review check_1c112990b7c6_18 e = .prohibited ↔ occurred check_1c112990b7c6_18 e :=
  event_iff check_1c112990b7c6_18 e
example : tests check_1c112990b7c6_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三十七条（节选）　气候可行性论证、大气环境影响评价应当使用符合国家气象技术标准的气象资料。
正向行为及其限定核对
-/
def check_7934e130489a_37 : Rule :=
  ⟨"气候可行性论证、大气环境影响评价", .duty, none, "使用", "符合国家气象技术标准的气象资料"⟩
theorem rule_7934e130489a_37 (e : Evidence) :
    review check_7934e130489a_37 e = .fulfilled ∨ review check_7934e130489a_37 e = .exercised ∨
      review check_7934e130489a_37 e = .prohibited ↔ occurred check_7934e130489a_37 e :=
  event_iff check_7934e130489a_37 e
example : tests check_7934e130489a_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第三十一条（节选）　任何单位和个人利用水利工程开展经营活动，不得危害水利工程安全和污染水源，
禁止行为与对象同案核对
-/
def check_5235ea733c1f_31 : Rule :=
  ⟨"任何单位和个人利用水利工程开展经营活动，", .ban, none, "危害", "水利工程安全和污染水源"⟩
theorem rule_5235ea733c1f_31 (e : Evidence) :
    review check_5235ea733c1f_31 e = .fulfilled ∨ review check_5235ea733c1f_31 e = .exercised ∨
      review check_5235ea733c1f_31 e = .prohibited ↔ occurred check_5235ea733c1f_31 e :=
  event_iff check_5235ea733c1f_31 e
example : tests check_5235ea733c1f_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第四十四条（节选）　运河沿线设区的市、县（市、区）人民政府应当做好运河文化保护传承利用工作，
正向行为及其限定核对
-/
def check_0f4c5c2f849f_44 : Rule :=
  ⟨"运河沿线设区的市、县（市、区）人民政府", .duty, none, "做好", "运河文化保护传承利用工作"⟩
theorem rule_0f4c5c2f849f_44 (e : Evidence) :
    review check_0f4c5c2f849f_44 e = .fulfilled ∨ review check_0f4c5c2f849f_44 e = .exercised ∨
      review check_0f4c5c2f849f_44 e = .prohibited ↔ occurred check_0f4c5c2f849f_44 e :=
  event_iff check_0f4c5c2f849f_44 e
example : tests check_0f4c5c2f849f_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三条（节选）　单位和个人使用海域，应当依法取得海域使用权。
正向行为及其限定核对
-/
def check_9f30a973ea2c_3 : Rule :=
  ⟨"单位和个人使用海域，", .duty, (some "依法"), "取得", "海域使用权"⟩
theorem rule_9f30a973ea2c_3 (e : Evidence) :
    review check_9f30a973ea2c_3 e = .fulfilled ∨ review check_9f30a973ea2c_3 e = .exercised ∨
      review check_9f30a973ea2c_3 e = .prohibited ↔ occurred check_9f30a973ea2c_3 e :=
  event_iff check_9f30a973ea2c_3 e
example : tests check_9f30a973ea2c_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第三十六条（节选）　海洋经济、交通运输、商务、海关、海事、移民管理等部门和沿海设区的市、县（市、区）人民政府应当优化港口口岸服务，
正向行为及其限定核对
-/
def check_b83d6c81f783_36 : Rule :=
  ⟨"海洋经济、交通运输、商务、海关、海事、移民管理等部门和沿海设区的市、县（市、区）人民政府", .duty, none, "优化", "港口口岸服务"⟩
theorem rule_b83d6c81f783_36 (e : Evidence) :
    review check_b83d6c81f783_36 e = .fulfilled ∨ review check_b83d6c81f783_36 e = .exercised ∨
      review check_b83d6c81f783_36 e = .prohibited ↔ occurred check_b83d6c81f783_36 e :=
  event_iff check_b83d6c81f783_36 e
example : tests check_b83d6c81f783_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十九条（节选）　街道办事处、乡镇人民政府和居民委员会应当配合物业主管部门或者受其委托调解业主或者非业主使用人与物业服务人在物业管理活动中发生的矛盾和争议。
正向行为及其限定核对
-/
def check_5c9164b4ade8_39 : Rule :=
  ⟨"街道办事处、乡镇人民政府和居民委员会", .duty, none, "配合", "物业主管部门或者受其委托调解业主或者非业主使用人与物业服务人在物业管理活动中发生的矛盾和争议"⟩
theorem rule_5c9164b4ade8_39 (e : Evidence) :
    review check_5c9164b4ade8_39 e = .fulfilled ∨ review check_5c9164b4ade8_39 e = .exercised ∨
      review check_5c9164b4ade8_39 e = .prohibited ↔ occurred check_5c9164b4ade8_39 e :=
  event_iff check_5c9164b4ade8_39 e
example : tests check_5c9164b4ade8_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十二条（节选）　经业主大会同意，在物业管理区域内设置临时停车位的，不得影响其他车辆和行人的正常通行，
禁止行为与对象同案核对
-/
def check_5c9164b4ade8_42 : Rule :=
  ⟨"经业主大会同意，在物业管理区域内设置临时停车位的，", .ban, none, "影响", "其他车辆和行人的正常通行"⟩
theorem rule_5c9164b4ade8_42 (e : Evidence) :
    review check_5c9164b4ade8_42 e = .fulfilled ∨ review check_5c9164b4ade8_42 e = .exercised ∨
      review check_5c9164b4ade8_42 e = .prohibited ↔ occurred check_5c9164b4ade8_42 e :=
  event_iff check_5c9164b4ade8_42 e
example : tests check_5c9164b4ade8_42 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三十四条（节选）　电力管理部门、电力企业应当提高电力负荷预测能力，
正向行为及其限定核对
-/
def check_db3c70e51283_34 : Rule :=
  ⟨"电力管理部门、电力企业", .duty, none, "提高", "电力负荷预测能力"⟩
theorem rule_db3c70e51283_34 (e : Evidence) :
    review check_db3c70e51283_34 e = .fulfilled ∨ review check_db3c70e51283_34 e = .exercised ∨
      review check_db3c70e51283_34 e = .prohibited ↔ occurred check_db3c70e51283_34 e :=
  event_iff check_db3c70e51283_34 e
example : tests check_db3c70e51283_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第六条（节选）　勘查、开采矿产资源必须依法取得探矿权、采矿权。
正向行为及其限定核对
-/
def check_92bb65534183_6 : Rule :=
  ⟨"勘查、开采矿产资源", .duty, (some "依法"), "取得", "探矿权、采矿权"⟩
theorem rule_92bb65534183_6 (e : Evidence) :
    review check_92bb65534183_6 e = .fulfilled ∨ review check_92bb65534183_6 e = .exercised ∨
      review check_92bb65534183_6 e = .prohibited ↔ occurred check_92bb65534183_6 e :=
  event_iff check_92bb65534183_6 e
example : tests check_92bb65534183_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第三十六条（节选）　勘查、开采矿产资源应当保护地质环境，
正向行为及其限定核对
-/
def check_92bb65534183_36 : Rule :=
  ⟨"勘查、开采矿产资源", .duty, none, "保护", "地质环境"⟩
theorem rule_92bb65534183_36 (e : Evidence) :
    review check_92bb65534183_36 e = .fulfilled ∨ review check_92bb65534183_36 e = .exercised ∨
      review check_92bb65534183_36 e = .prohibited ↔ occurred check_92bb65534183_36 e :=
  event_iff check_92bb65534183_36 e
example : tests check_92bb65534183_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第七条（节选）　浙江省科学技术奖应当优化评审规则、标准和程序，
正向行为及其限定核对
-/
def check_84498656d85e_7 : Rule :=
  ⟨"浙江省科学技术奖", .duty, none, "优化", "评审规则、标准和程序"⟩
theorem rule_84498656d85e_7 (e : Evidence) :
    review check_84498656d85e_7 e = .fulfilled ∨ review check_84498656d85e_7 e = .exercised ∨
      review check_84498656d85e_7 e = .prohibited ↔ occurred check_84498656d85e_7 e :=
  event_iff check_84498656d85e_7 e
example : tests check_84498656d85e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第十二条（节选）　非强制检定的计量器具，可以采用校准等方式进行量值溯源。
可选行为及其限定核对
-/
def check_1bc26374fed5_12 : Rule :=
  ⟨"非强制检定的计量器具，", .option, none, "采用", "校准等方式进行量值溯源"⟩
theorem rule_1bc26374fed5_12 (e : Evidence) :
    review check_1bc26374fed5_12 e = .fulfilled ∨ review check_1bc26374fed5_12 e = .exercised ∨
      review check_1bc26374fed5_12 e = .prohibited ↔ occurred check_1bc26374fed5_12 e :=
  event_iff check_1bc26374fed5_12 e
example : tests check_1bc26374fed5_12 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三十条（节选）　供水、供电、供气、供热单位应当保证计量器具的准确，
正向行为及其限定核对
-/
def check_1bc26374fed5_30 : Rule :=
  ⟨"供水、供电、供气、供热单位", .duty, none, "保证", "计量器具的准确"⟩
theorem rule_1bc26374fed5_30 (e : Evidence) :
    review check_1bc26374fed5_30 e = .fulfilled ∨ review check_1bc26374fed5_30 e = .exercised ∨
      review check_1bc26374fed5_30 e = .prohibited ↔ occurred check_1bc26374fed5_30 e :=
  event_iff check_1bc26374fed5_30 e
example : tests check_1bc26374fed5_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第四条（节选）　钱塘江河道管理应当服从防洪总体安排，
正向行为及其限定核对
-/
def check_8361e885f9b8_4 : Rule :=
  ⟨"钱塘江河道管理", .duty, none, "服从", "防洪总体安排"⟩
theorem rule_8361e885f9b8_4 (e : Evidence) :
    review check_8361e885f9b8_4 e = .fulfilled ∨ review check_8361e885f9b8_4 e = .exercised ∨
      review check_8361e885f9b8_4 e = .prohibited ↔ occurred check_8361e885f9b8_4 e :=
  event_iff check_8361e885f9b8_4 e
example : tests check_8361e885f9b8_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第八条（节选）　划定风景名胜区范围，应当保持自然景观、人文景观和生态环境的完整性，
正向行为及其限定核对
-/
def check_5e3d94522811_8 : Rule :=
  ⟨"划定风景名胜区范围，", .duty, none, "保持", "自然景观、人文景观和生态环境的完整性"⟩
theorem rule_5e3d94522811_8 (e : Evidence) :
    review check_5e3d94522811_8 e = .fulfilled ∨ review check_5e3d94522811_8 e = .exercised ∨
      review check_5e3d94522811_8 e = .prohibited ↔ occurred check_5e3d94522811_8 e :=
  event_iff check_5e3d94522811_8 e
example : tests check_5e3d94522811_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
