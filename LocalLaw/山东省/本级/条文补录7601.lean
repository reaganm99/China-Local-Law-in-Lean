import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第四条（节选）　义务教育必须贯彻国家教育方针，
正向行为及其限定核对
-/
def check_98ff8c4e68c3_4 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_98ff8c4e68c3_4 (e : Evidence) :
    review check_98ff8c4e68c3_4 e = .fulfilled ∨ review check_98ff8c4e68c3_4 e = .exercised ∨
      review check_98ff8c4e68c3_4 e = .prohibited ↔ occurred check_98ff8c4e68c3_4 e :=
  event_iff check_98ff8c4e68c3_4 e
example : tests check_98ff8c4e68c3_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第九条（节选）　常务委员会组成人员优先履行常务委员会组成人员职责，认真做好常务委员会工作，其他社会活动应当服从常务委员会工作需要。
正向行为及其限定核对
-/
def check_5938445851bf_9 : Rule :=
  ⟨"常务委员会组成人员优先履行常务委员会组成人员职责，认真做好常务委员会工作，其他社会活动", .duty, none, "服从", "常务委员会工作需要"⟩
theorem rule_5938445851bf_9 (e : Evidence) :
    review check_5938445851bf_9 e = .fulfilled ∨ review check_5938445851bf_9 e = .exercised ∨
      review check_5938445851bf_9 e = .prohibited ↔ occurred check_5938445851bf_9 e :=
  event_iff check_5938445851bf_9 e
example : tests check_5938445851bf_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十八条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织，不得限制外地企业到本地从事生产经营活动或者外地商品、服务进入本地市场，
禁止行为与对象同案核对
-/
def check_369c706ad985_18 : Rule :=
  ⟨"行政机关和法律、法规授权的具有管理公共事务职能的组织，", .ban, none, "限制", "外地企业到本地从事生产经营活动或者外地商品、服务进入本地市场"⟩
theorem rule_369c706ad985_18 (e : Evidence) :
    review check_369c706ad985_18 e = .fulfilled ∨ review check_369c706ad985_18 e = .exercised ∨
      review check_369c706ad985_18 e = .prohibited ↔ occurred check_369c706ad985_18 e :=
  event_iff check_369c706ad985_18 e
example : tests check_369c706ad985_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第八条（节选）　对为体育事业做出突出贡献的组织和个人，应当予以表彰、奖励。
正向行为及其限定核对
-/
def check_3c17d88d1e05_8 : Rule :=
  ⟨"对为体育事业做出突出贡献的组织和个人，", .duty, none, "予以", "表彰、奖励"⟩
theorem rule_3c17d88d1e05_8 (e : Evidence) :
    review check_3c17d88d1e05_8 e = .fulfilled ∨ review check_3c17d88d1e05_8 e = .exercised ∨
      review check_3c17d88d1e05_8 e = .prohibited ↔ occurred check_3c17d88d1e05_8 e :=
  event_iff check_3c17d88d1e05_8 e
example : tests check_3c17d88d1e05_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十七条（节选）　省人民政府设立的科技成果转化引导基金，应当引导社会资本、地方政府资金参与发起设立或者参股科技成果转化子基金，
正向行为及其限定核对
-/
def check_e048484a5eee_27 : Rule :=
  ⟨"省人民政府设立的科技成果转化引导基金，", .duty, none, "引导", "社会资本、地方政府资金参与发起设立或者参股科技成果转化子基金"⟩
theorem rule_e048484a5eee_27 (e : Evidence) :
    review check_e048484a5eee_27 e = .fulfilled ∨ review check_e048484a5eee_27 e = .exercised ∨
      review check_e048484a5eee_27 e = .prohibited ↔ occurred check_e048484a5eee_27 e :=
  event_iff check_e048484a5eee_27 e
example : tests check_e048484a5eee_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十七条（节选）　乡(镇)人民政府应当保证乡(镇)国家农业技术推广机构的技术人员以主要精力从事农业技术推广工作。
正向行为及其限定核对
-/
def check_207bebde888f_17 : Rule :=
  ⟨"乡(镇)人民政府", .duty, none, "保证", "乡(镇)国家农业技术推广机构的技术人员以主要精力从事农业技术推广工作"⟩
theorem rule_207bebde888f_17 (e : Evidence) :
    review check_207bebde888f_17 e = .fulfilled ∨ review check_207bebde888f_17 e = .exercised ∨
      review check_207bebde888f_17 e = .prohibited ↔ occurred check_207bebde888f_17 e :=
  event_iff check_207bebde888f_17 e
example : tests check_207bebde888f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十条（节选）　推广的农业技术必须具有科学性、先进性、适应性、经济合理性。
正向行为及其限定核对
-/
def check_207bebde888f_20 : Rule :=
  ⟨"推广的农业技术", .duty, none, "具有", "科学性、先进性、适应性、经济合理性"⟩
theorem rule_207bebde888f_20 (e : Evidence) :
    review check_207bebde888f_20 e = .fulfilled ∨ review check_207bebde888f_20 e = .exercised ∨
      review check_207bebde888f_20 e = .prohibited ↔ occurred check_207bebde888f_20 e :=
  event_iff check_207bebde888f_20 e
example : tests check_207bebde888f_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第四十九条（节选）　经营劳务派遣业务应当具备法律、行政法规规定的条件，
正向行为及其限定核对
-/
def check_7912c8cb29ce_49 : Rule :=
  ⟨"经营劳务派遣业务", .duty, none, "具备", "法律、行政法规规定的条件"⟩
theorem rule_7912c8cb29ce_49 (e : Evidence) :
    review check_7912c8cb29ce_49 e = .fulfilled ∨ review check_7912c8cb29ce_49 e = .exercised ∨
      review check_7912c8cb29ce_49 e = .prohibited ↔ occurred check_7912c8cb29ce_49 e :=
  event_iff check_7912c8cb29ce_49 e
example : tests check_7912c8cb29ce_49 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第二十二条（节选）　历史文化名城、名镇保护规划应当纳入城市或者县、镇国土空间总体规划，
正向行为及其限定核对
-/
def check_0e7762a63ea7_22 : Rule :=
  ⟨"历史文化名城、名镇保护规划", .duty, none, "纳入", "城市或者县、镇国土空间总体规划"⟩
theorem rule_0e7762a63ea7_22 (e : Evidence) :
    review check_0e7762a63ea7_22 e = .fulfilled ∨ review check_0e7762a63ea7_22 e = .exercised ∨
      review check_0e7762a63ea7_22 e = .prohibited ↔ occurred check_0e7762a63ea7_22 e :=
  event_iff check_0e7762a63ea7_22 e
example : tests check_0e7762a63ea7_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第十五条（节选）　县乡两级人民代表大会的代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_1e09e07284c3_15 : Rule :=
  ⟨"县乡两级人民代表大会的代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_1e09e07284c3_15 (e : Evidence) :
    review check_1e09e07284c3_15 e = .fulfilled ∨ review check_1e09e07284c3_15 e = .exercised ∨
      review check_1e09e07284c3_15 e = .prohibited ↔ occurred check_1e09e07284c3_15 e :=
  event_iff check_1e09e07284c3_15 e
example : tests check_1e09e07284c3_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第十三条（节选）　商场、超市以及农贸市场的食品经营者应当加强日常检查，
正向行为及其限定核对
-/
def check_8eb69f845e54_13 : Rule :=
  ⟨"商场、超市以及农贸市场的食品经营者", .duty, none, "加强", "日常检查"⟩
theorem rule_8eb69f845e54_13 (e : Evidence) :
    review check_8eb69f845e54_13 e = .fulfilled ∨ review check_8eb69f845e54_13 e = .exercised ∨
      review check_8eb69f845e54_13 e = .prohibited ↔ occurred check_8eb69f845e54_13 e :=
  event_iff check_8eb69f845e54_13 e
example : tests check_8eb69f845e54_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十九条（节选）　在台儿庄古城进行房屋装修装饰的单位和个人不得改变主体结构，
禁止行为与对象同案核对
-/
def check_8da92f8a6530_19 : Rule :=
  ⟨"在台儿庄古城进行房屋装修装饰的单位和个人", .ban, none, "改变", "主体结构"⟩
theorem rule_8da92f8a6530_19 (e : Evidence) :
    review check_8da92f8a6530_19 e = .fulfilled ∨ review check_8da92f8a6530_19 e = .exercised ∨
      review check_8da92f8a6530_19 e = .prohibited ↔ occurred check_8da92f8a6530_19 e :=
  event_iff check_8da92f8a6530_19 e
example : tests check_8da92f8a6530_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十一条（节选）　人民代表大会专门委员会、常务委员会工作机构应当加强沟通协作，
正向行为及其限定核对
-/
def check_3e603cd6703c_21 : Rule :=
  ⟨"人民代表大会专门委员会、常务委员会工作机构", .duty, none, "加强", "沟通协作"⟩
theorem rule_3e603cd6703c_21 (e : Evidence) :
    review check_3e603cd6703c_21 e = .fulfilled ∨ review check_3e603cd6703c_21 e = .exercised ∨
      review check_3e603cd6703c_21 e = .prohibited ↔ occurred check_3e603cd6703c_21 e :=
  event_iff check_3e603cd6703c_21 e
example : tests check_3e603cd6703c_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十五条（节选）　国家安全机关应当参与互联网行业年度审核工作，
正向行为及其限定核对
-/
def check_68e7e3060abe_15 : Rule :=
  ⟨"国家安全机关", .duty, none, "参与", "互联网行业年度审核工作"⟩
theorem rule_68e7e3060abe_15 (e : Evidence) :
    review check_68e7e3060abe_15 e = .fulfilled ∨ review check_68e7e3060abe_15 e = .exercised ∨
      review check_68e7e3060abe_15 e = .prohibited ↔ occurred check_68e7e3060abe_15 e :=
  event_iff check_68e7e3060abe_15 e
example : tests check_68e7e3060abe_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第十六条（节选）　国家安全机关应当参与信息安全产品、重要信息网络和系统的安全检测与风险评估；
正向行为及其限定核对
-/
def check_68e7e3060abe_16 : Rule :=
  ⟨"国家安全机关", .duty, none, "参与", "信息安全产品、重要信息网络和系统的安全检测与风险评估"⟩
theorem rule_68e7e3060abe_16 (e : Evidence) :
    review check_68e7e3060abe_16 e = .fulfilled ∨ review check_68e7e3060abe_16 e = .exercised ∨
      review check_68e7e3060abe_16 e = .prohibited ↔ occurred check_68e7e3060abe_16 e :=
  event_iff check_68e7e3060abe_16 e
example : tests check_68e7e3060abe_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第三十一条（节选）　输油管、储油罐、加油站的设计、建设和使用应当符合防腐蚀、防渗漏、防挥发等要求，
正向行为及其限定核对
-/
def check_3bab600ae07f_31 : Rule :=
  ⟨"输油管、储油罐、加油站的设计、建设和使用", .duty, none, "符合", "防腐蚀、防渗漏、防挥发等要求"⟩
theorem rule_3bab600ae07f_31 (e : Evidence) :
    review check_3bab600ae07f_31 e = .fulfilled ∨ review check_3bab600ae07f_31 e = .exercised ∨
      review check_3bab600ae07f_31 e = .prohibited ↔ occurred check_3bab600ae07f_31 e :=
  event_iff check_3bab600ae07f_31 e
example : tests check_3bab600ae07f_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第六条（节选）　从事地方史志编纂业务的人员应当具备相应的专业知识和学术水平。
正向行为及其限定核对
-/
def check_c0ce3d3cc229_6 : Rule :=
  ⟨"从事地方史志编纂业务的人员", .duty, none, "具备", "相应的专业知识和学术水平"⟩
theorem rule_c0ce3d3cc229_6 (e : Evidence) :
    review check_c0ce3d3cc229_6 e = .fulfilled ∨ review check_c0ce3d3cc229_6 e = .exercised ∨
      review check_c0ce3d3cc229_6 e = .prohibited ↔ occurred check_c0ce3d3cc229_6 e :=
  event_iff check_c0ce3d3cc229_6 e
example : tests check_c0ce3d3cc229_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六条（节选）　地方立法应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_0a3ad8d73c99_6 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_0a3ad8d73c99_6 (e : Evidence) :
    review check_0a3ad8d73c99_6 e = .fulfilled ∨ review check_0a3ad8d73c99_6 e = .exercised ∨
      review check_0a3ad8d73c99_6 e = .prohibited ↔ occurred check_0a3ad8d73c99_6 e :=
  event_iff check_0a3ad8d73c99_6 e
example : tests check_0a3ad8d73c99_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_0a3ad8d73c99_7 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_0a3ad8d73c99_7 (e : Evidence) :
    review check_0a3ad8d73c99_7 e = .fulfilled ∨ review check_0a3ad8d73c99_7 e = .exercised ∨
      review check_0a3ad8d73c99_7 e = .prohibited ↔ occurred check_0a3ad8d73c99_7 e :=
  event_iff check_0a3ad8d73c99_7 e
example : tests check_0a3ad8d73c99_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八条（节选）　地方立法应当符合本省的具体情况和实际需要，
正向行为及其限定核对
-/
def check_0a3ad8d73c99_8 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "本省的具体情况和实际需要"⟩
theorem rule_0a3ad8d73c99_8 (e : Evidence) :
    review check_0a3ad8d73c99_8 e = .fulfilled ∨ review check_0a3ad8d73c99_8 e = .exercised ∨
      review check_0a3ad8d73c99_8 e = .prohibited ↔ occurred check_0a3ad8d73c99_8 e :=
  event_iff check_0a3ad8d73c99_8 e
example : tests check_0a3ad8d73c99_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_0a3ad8d73c99_10 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_0a3ad8d73c99_10 (e : Evidence) :
    review check_0a3ad8d73c99_10 e = .fulfilled ∨ review check_0a3ad8d73c99_10 e = .exercised ∨
      review check_0a3ad8d73c99_10 e = .prohibited ↔ occurred check_0a3ad8d73c99_10 e :=
  event_iff check_0a3ad8d73c99_10 e
example : tests check_0a3ad8d73c99_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第八十二条（节选）　省地方性法规草案有关内容与省其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_0a3ad8d73c99_82 : Rule :=
  ⟨"省地方性法规草案有关内容与省其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_0a3ad8d73c99_82 (e : Evidence) :
    review check_0a3ad8d73c99_82 e = .fulfilled ∨ review check_0a3ad8d73c99_82 e = .exercised ∨
      review check_0a3ad8d73c99_82 e = .prohibited ↔ occurred check_0a3ad8d73c99_82 e :=
  event_iff check_0a3ad8d73c99_82 e
example : tests check_0a3ad8d73c99_82 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第三十二条（节选）　设立由法律、行政法规或者国务院决定授权省人民政府监督管理的小额贷款公司、融资担保公司以及其他金融组织，应当符合国家规定的条件，
正向行为及其限定核对
-/
def check_071ecaa0feff_32 : Rule :=
  ⟨"设立由法律、行政法规或者国务院决定授权省人民政府监督管理的小额贷款公司、融资担保公司以及其他金融组织，", .duty, none, "符合", "国家规定的条件"⟩
theorem rule_071ecaa0feff_32 (e : Evidence) :
    review check_071ecaa0feff_32 e = .fulfilled ∨ review check_071ecaa0feff_32 e = .exercised ∨
      review check_071ecaa0feff_32 e = .prohibited ↔ occurred check_071ecaa0feff_32 e :=
  event_iff check_071ecaa0feff_32 e
example : tests check_071ecaa0feff_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十七条（节选）　使用宅基地进行农村村民住宅建设，应当提交乡村建设规划许可证申请表、宅基地使用证明或者房屋权属证明、村（居）民委员会同意建设的书面意见、新建住宅相关图纸，
正向行为及其限定核对
-/
def check_7633544400d9_57 : Rule :=
  ⟨"使用宅基地进行农村村民住宅建设，", .duty, none, "提交", "乡村建设规划许可证申请表、宅基地使用证明或者房屋权属证明、村（居）民委员会同意建设的书面意见、新建住宅相关图纸"⟩
theorem rule_7633544400d9_57 (e : Evidence) :
    review check_7633544400d9_57 e = .fulfilled ∨ review check_7633544400d9_57 e = .exercised ∨
      review check_7633544400d9_57 e = .prohibited ↔ occurred check_7633544400d9_57 e :=
  event_iff check_7633544400d9_57 e
example : tests check_7633544400d9_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第六条（节选）　房地产开发经营应当符合国家的产业政策，
正向行为及其限定核对
-/
def check_3bf4cc48da8f_6 : Rule :=
  ⟨"房地产开发经营", .duty, none, "符合", "国家的产业政策"⟩
theorem rule_3bf4cc48da8f_6 (e : Evidence) :
    review check_3bf4cc48da8f_6 e = .fulfilled ∨ review check_3bf4cc48da8f_6 e = .exercised ∨
      review check_3bf4cc48da8f_6 e = .prohibited ↔ occurred check_3bf4cc48da8f_6 e :=
  event_iff check_3bf4cc48da8f_6 e
example : tests check_3bf4cc48da8f_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第二十八条（节选）　使用燃煤炉窑、煤气发生炉等设施的单位应当采用清洁生产工艺，
正向行为及其限定核对
-/
def check_3a96df763123_28 : Rule :=
  ⟨"使用燃煤炉窑、煤气发生炉等设施的单位", .duty, none, "采用", "清洁生产工艺"⟩
theorem rule_3a96df763123_28 (e : Evidence) :
    review check_3a96df763123_28 e = .fulfilled ∨ review check_3a96df763123_28 e = .exercised ∨
      review check_3a96df763123_28 e = .prohibited ↔ occurred check_3a96df763123_28 e :=
  event_iff check_3a96df763123_28 e
example : tests check_3a96df763123_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四条（节选）　学前教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_1aa457435d95_4 : Rule :=
  ⟨"学前教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_1aa457435d95_4 (e : Evidence) :
    review check_1aa457435d95_4 e = .fulfilled ∨ review check_1aa457435d95_4 e = .exercised ∨
      review check_1aa457435d95_4 e = .prohibited ↔ occurred check_1aa457435d95_4 e :=
  event_iff check_1aa457435d95_4 e
example : tests check_1aa457435d95_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第六条（节选）　其他组织或者个人在对外经济、文化等合作和交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_7c497a7af6eb_6 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作和交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_7c497a7af6eb_6 (e : Evidence) :
    review check_7c497a7af6eb_6 e = .fulfilled ∨ review check_7c497a7af6eb_6 e = .exercised ∨
      review check_7c497a7af6eb_6 e = .prohibited ↔ occurred check_7c497a7af6eb_6 e :=
  event_iff check_7c497a7af6eb_6 e
example : tests check_7c497a7af6eb_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十四条（节选）　有关单位和个人在宗教活动场所内设立必要的商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，应当事先征得该宗教活动场所同意。
正向行为及其限定核对
-/
def check_7c497a7af6eb_24 : Rule :=
  ⟨"有关单位和个人在宗教活动场所内设立必要的商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，", .duty, (some "事先"), "征得", "该宗教活动场所同意"⟩
theorem rule_7c497a7af6eb_24 (e : Evidence) :
    review check_7c497a7af6eb_24 e = .fulfilled ∨ review check_7c497a7af6eb_24 e = .exercised ∨
      review check_7c497a7af6eb_24 e = .prohibited ↔ occurred check_7c497a7af6eb_24 e :=
  event_iff check_7c497a7af6eb_24 e
example : tests check_7c497a7af6eb_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第十七条（节选）　发包方不得违背承包方的意愿，
禁止行为与对象同案核对
-/
def check_8d42223c7d3d_17 : Rule :=
  ⟨"发包方", .ban, none, "违背", "承包方的意愿"⟩
theorem rule_8d42223c7d3d_17 (e : Evidence) :
    review check_8d42223c7d3d_17 e = .fulfilled ∨ review check_8d42223c7d3d_17 e = .exercised ∨
      review check_8d42223c7d3d_17 e = .prohibited ↔ occurred check_8d42223c7d3d_17 e :=
  event_iff check_8d42223c7d3d_17 e
example : tests check_8d42223c7d3d_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第四条（节选）　国家机关工作人员在公务活动中应当使用普通话。
正向行为及其限定核对
-/
def check_2bb3173de388_4 : Rule :=
  ⟨"国家机关工作人员在公务活动中", .duty, none, "使用", "普通话"⟩
theorem rule_2bb3173de388_4 (e : Evidence) :
    review check_2bb3173de388_4 e = .fulfilled ∨ review check_2bb3173de388_4 e = .exercised ∨
      review check_2bb3173de388_4 e = .prohibited ↔ occurred check_2bb3173de388_4 e :=
  event_iff check_2bb3173de388_4 e
example : tests check_2bb3173de388_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十二条（节选）　乡（镇）公共设施、公益事业建设使用村农民集体所有的土地，应当给予被占地单位适当补偿。
正向行为及其限定核对
-/
def check_feb9c044a4c4_42 : Rule :=
  ⟨"乡（镇）公共设施、公益事业建设使用村农民集体所有的土地，", .duty, none, "给予", "被占地单位适当补偿"⟩
theorem rule_feb9c044a4c4_42 (e : Evidence) :
    review check_feb9c044a4c4_42 e = .fulfilled ∨ review check_feb9c044a4c4_42 e = .exercised ∨
      review check_feb9c044a4c4_42 e = .prohibited ↔ occurred check_feb9c044a4c4_42 e :=
  event_iff check_feb9c044a4c4_42 e
example : tests check_feb9c044a4c4_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十四条（节选）　用人单位行政主要负责人、法定代表人、合伙人及其近亲属不得作为本单位基层工会委员会组成人员的人选。
禁止行为与对象同案核对
-/
def check_b99f33e7e036_14 : Rule :=
  ⟨"用人单位行政主要负责人、法定代表人、合伙人及其近亲属", .ban, none, "作为", "本单位基层工会委员会组成人员的人选"⟩
theorem rule_b99f33e7e036_14 (e : Evidence) :
    review check_b99f33e7e036_14 e = .fulfilled ∨ review check_b99f33e7e036_14 e = .exercised ∨
      review check_b99f33e7e036_14 e = .prohibited ↔ occurred check_b99f33e7e036_14 e :=
  event_iff check_b99f33e7e036_14 e
example : tests check_b99f33e7e036_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十五条（节选）　集体合同草案应当提交职工代表大会或者全体职工讨论通过。
正向行为及其限定核对
-/
def check_b99f33e7e036_25 : Rule :=
  ⟨"集体合同草案", .duty, none, "提交", "职工代表大会或者全体职工讨论通过"⟩
theorem rule_b99f33e7e036_25 (e : Evidence) :
    review check_b99f33e7e036_25 e = .fulfilled ∨ review check_b99f33e7e036_25 e = .exercised ∨
      review check_b99f33e7e036_25 e = .prohibited ↔ occurred check_b99f33e7e036_25 e :=
  event_iff check_b99f33e7e036_25 e
example : tests check_b99f33e7e036_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第三条（节选）　教师应当具有良好的职业道德和业务素质，
正向行为及其限定核对
-/
def check_cf515eb8c550_3 : Rule :=
  ⟨"教师", .duty, none, "具有", "良好的职业道德和业务素质"⟩
theorem rule_cf515eb8c550_3 (e : Evidence) :
    review check_cf515eb8c550_3 e = .fulfilled ∨ review check_cf515eb8c550_3 e = .exercised ∨
      review check_cf515eb8c550_3 e = .prohibited ↔ occurred check_cf515eb8c550_3 e :=
  event_iff check_cf515eb8c550_3 e
example : tests check_cf515eb8c550_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第二十九条（节选）　任何单位和个人不得危害煤矿矿区的电力、通讯、水源、交通及其他生产设施，
禁止行为与对象同案核对
-/
def check_f44f060c38a5_29 : Rule :=
  ⟨"任何单位和个人", .ban, none, "危害", "煤矿矿区的电力、通讯、水源、交通及其他生产设施"⟩
theorem rule_f44f060c38a5_29 (e : Evidence) :
    review check_f44f060c38a5_29 e = .fulfilled ∨ review check_f44f060c38a5_29 e = .exercised ∨
      review check_f44f060c38a5_29 e = .prohibited ↔ occurred check_f44f060c38a5_29 e :=
  event_iff check_f44f060c38a5_29 e
example : tests check_f44f060c38a5_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第二十四条（节选）　新工人入矿必须进行厂（矿）、车间（工区）、岗位安全教育和专业技术培训，
正向行为及其限定核对
-/
def check_79f283f17670_24 : Rule :=
  ⟨"新工人入矿", .duty, none, "进行", "厂（矿）、车间（工区）、岗位安全教育和专业技术培训"⟩
theorem rule_79f283f17670_24 (e : Evidence) :
    review check_79f283f17670_24 e = .fulfilled ∨ review check_79f283f17670_24 e = .exercised ∨
      review check_79f283f17670_24 e = .prohibited ↔ occurred check_79f283f17670_24 e :=
  event_iff check_79f283f17670_24 e
example : tests check_79f283f17670_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第三十条（节选）　与防洪有关的水利工程设施，采取承包、租赁、拍卖、股份制或者股份合作制等方式经营的，经营者应当承担相应的防洪责任，
正向行为及其限定核对
-/
def check_765f52c60101_30 : Rule :=
  ⟨"与防洪有关的水利工程设施，采取承包、租赁、拍卖、股份制或者股份合作制等方式经营的，经营者", .duty, none, "承担", "相应的防洪责任"⟩
theorem rule_765f52c60101_30 (e : Evidence) :
    review check_765f52c60101_30 e = .fulfilled ∨ review check_765f52c60101_30 e = .exercised ∨
      review check_765f52c60101_30 e = .prohibited ↔ occurred check_765f52c60101_30 e :=
  event_iff check_765f52c60101_30 e
example : tests check_765f52c60101_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第二十四条（节选）　智能快件箱（信包箱）运营企业应当保证智能快件箱（信包箱）正常使用，
正向行为及其限定核对
-/
def check_95a1acd2776b_24 : Rule :=
  ⟨"智能快件箱（信包箱）运营企业", .duty, none, "保证", "智能快件箱（信包箱）正常使用"⟩
theorem rule_95a1acd2776b_24 (e : Evidence) :
    review check_95a1acd2776b_24 e = .fulfilled ∨ review check_95a1acd2776b_24 e = .exercised ∨
      review check_95a1acd2776b_24 e = .prohibited ↔ occurred check_95a1acd2776b_24 e :=
  event_iff check_95a1acd2776b_24 e
example : tests check_95a1acd2776b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第八条（节选）　技术贸易机构的合并、分立、撤销或者变更其他主要登记事项，应当依法办理注销登记或者变更登记。
正向行为及其限定核对
-/
def check_65ecae6791f3_8 : Rule :=
  ⟨"技术贸易机构的合并、分立、撤销或者变更其他主要登记事项，", .duty, (some "依法"), "办理", "注销登记或者变更登记"⟩
theorem rule_65ecae6791f3_8 (e : Evidence) :
    review check_65ecae6791f3_8 e = .fulfilled ∨ review check_65ecae6791f3_8 e = .exercised ∨
      review check_65ecae6791f3_8 e = .prohibited ↔ occurred check_65ecae6791f3_8 e :=
  event_iff check_65ecae6791f3_8 e
example : tests check_65ecae6791f3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十三条（节选）　从事技术交易活动，不得提供虚假技术信息，
禁止行为与对象同案核对
-/
def check_65ecae6791f3_13 : Rule :=
  ⟨"从事技术交易活动，", .ban, none, "提供", "虚假技术信息"⟩
theorem rule_65ecae6791f3_13 (e : Evidence) :
    review check_65ecae6791f3_13 e = .fulfilled ∨ review check_65ecae6791f3_13 e = .exercised ∨
      review check_65ecae6791f3_13 e = .prohibited ↔ occurred check_65ecae6791f3_13 e :=
  event_iff check_65ecae6791f3_13 e
example : tests check_65ecae6791f3_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十二条（节选）　督学应当接受国家或者省组织的教育督导培训。
正向行为及其限定核对
-/
def check_f565d27448f3_12 : Rule :=
  ⟨"督学", .duty, none, "接受", "国家或者省组织的教育督导培训"⟩
theorem rule_f565d27448f3_12 (e : Evidence) :
    review check_f565d27448f3_12 e = .fulfilled ∨ review check_f565d27448f3_12 e = .exercised ∨
      review check_f565d27448f3_12 e = .prohibited ↔ occurred check_f565d27448f3_12 e :=
  event_iff check_f565d27448f3_12 e
example : tests check_f565d27448f3_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第二条（节选）　促进新旧动能转换应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_1de61ddd5cf9_2 : Rule :=
  ⟨"促进新旧动能转换", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_1de61ddd5cf9_2 (e : Evidence) :
    review check_1de61ddd5cf9_2 e = .fulfilled ∨ review check_1de61ddd5cf9_2 e = .exercised ∨
      review check_1de61ddd5cf9_2 e = .prohibited ↔ occurred check_1de61ddd5cf9_2 e :=
  event_iff check_1de61ddd5cf9_2 e
example : tests check_1de61ddd5cf9_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十一条（节选）　无法避让的，应当提高防治标准，
正向行为及其限定核对
-/
def check_30cb59a90895_21 : Rule :=
  ⟨"无法避让的，", .duty, none, "提高", "防治标准"⟩
theorem rule_30cb59a90895_21 (e : Evidence) :
    review check_30cb59a90895_21 e = .fulfilled ∨ review check_30cb59a90895_21 e = .exercised ∨
      review check_30cb59a90895_21 e = .prohibited ↔ occurred check_30cb59a90895_21 e :=
  event_iff check_30cb59a90895_21 e
example : tests check_30cb59a90895_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第六条（节选）　直接或者间接排放水污染物的企业事业单位和其他生产经营者应当承担水污染防治主体责任，
正向行为及其限定核对
-/
def check_8979e7549857_6 : Rule :=
  ⟨"直接或者间接排放水污染物的企业事业单位和其他生产经营者", .duty, none, "承担", "水污染防治主体责任"⟩
theorem rule_8979e7549857_6 (e : Evidence) :
    review check_8979e7549857_6 e = .fulfilled ∨ review check_8979e7549857_6 e = .exercised ∨
      review check_8979e7549857_6 e = .prohibited ↔ occurred check_8979e7549857_6 e :=
  event_iff check_8979e7549857_6 e
example : tests check_8979e7549857_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第十一条（节选）　水生态环境保护规划或者实施方案应当符合生态保护红线的管控要求，
正向行为及其限定核对
-/
def check_8979e7549857_11 : Rule :=
  ⟨"水生态环境保护规划或者实施方案", .duty, none, "符合", "生态保护红线的管控要求"⟩
theorem rule_8979e7549857_11 (e : Evidence) :
    review check_8979e7549857_11 e = .fulfilled ∨ review check_8979e7549857_11 e = .exercised ∨
      review check_8979e7549857_11 e = .prohibited ↔ occurred check_8979e7549857_11 e :=
  event_iff check_8979e7549857_11 e
example : tests check_8979e7549857_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十九条（节选）　南水北调工程沿线区域煤炭、矿山、冶炼等用水量大且易回收使用的企业，应当建设相应的截蓄回用设施，
正向行为及其限定核对
-/
def check_8979e7549857_59 : Rule :=
  ⟨"南水北调工程沿线区域煤炭、矿山、冶炼等用水量大且易回收使用的企业，", .duty, none, "建设", "相应的截蓄回用设施"⟩
theorem rule_8979e7549857_59 (e : Evidence) :
    review check_8979e7549857_59 e = .fulfilled ∨ review check_8979e7549857_59 e = .exercised ∨
      review check_8979e7549857_59 e = .prohibited ↔ occurred check_8979e7549857_59 e :=
  event_iff check_8979e7549857_59 e
example : tests check_8979e7549857_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第八条（节选）　流域和行政区域内的涉水相关规划应当服从流域综合规划。
正向行为及其限定核对
-/
def check_c2914e3a6f34_8 : Rule :=
  ⟨"流域和行政区域内的涉水相关规划", .duty, none, "服从", "流域综合规划"⟩
theorem rule_c2914e3a6f34_8 (e : Evidence) :
    review check_c2914e3a6f34_8 e = .fulfilled ∨ review check_c2914e3a6f34_8 e = .exercised ∨
      review check_c2914e3a6f34_8 e = .prohibited ↔ occurred check_c2914e3a6f34_8 e :=
  event_iff check_c2914e3a6f34_8 e
example : tests check_c2914e3a6f34_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十三条（节选）　设置渡口应当符合防洪要求和渡运安全条件，
正向行为及其限定核对
-/
def check_be691cf34257_23 : Rule :=
  ⟨"设置渡口", .duty, none, "符合", "防洪要求和渡运安全条件"⟩
theorem rule_be691cf34257_23 (e : Evidence) :
    review check_be691cf34257_23 e = .fulfilled ∨ review check_be691cf34257_23 e = .exercised ∨
      review check_be691cf34257_23 e = .prohibited ↔ occurred check_be691cf34257_23 e :=
  event_iff check_be691cf34257_23 e
example : tests check_be691cf34257_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第二十六条（节选）　经营水路运输及其辅助业务，应当依法取得行政许可，
正向行为及其限定核对
-/
def check_be691cf34257_26 : Rule :=
  ⟨"经营水路运输及其辅助业务，", .duty, (some "依法"), "取得", "行政许可"⟩
theorem rule_be691cf34257_26 (e : Evidence) :
    review check_be691cf34257_26 e = .fulfilled ∨ review check_be691cf34257_26 e = .exercised ∨
      review check_be691cf34257_26 e = .prohibited ↔ occurred check_be691cf34257_26 e :=
  event_iff check_be691cf34257_26 e
example : tests check_be691cf34257_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十条（节选）　渡工应当具备相应的驾驶技术和安全技能，
正向行为及其限定核对
-/
def check_be691cf34257_40 : Rule :=
  ⟨"渡工", .duty, none, "具备", "相应的驾驶技术和安全技能"⟩
theorem rule_be691cf34257_40 (e : Evidence) :
    review check_be691cf34257_40 e = .fulfilled ∨ review check_be691cf34257_40 e = .exercised ∨
      review check_be691cf34257_40 e = .prohibited ↔ occurred check_be691cf34257_40 e :=
  event_iff check_be691cf34257_40 e
example : tests check_be691cf34257_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第四条（节选）　海域使用必须符合海洋功能区划，
正向行为及其限定核对
-/
def check_26f07fd0c6c7_4 : Rule :=
  ⟨"海域使用", .duty, none, "符合", "海洋功能区划"⟩
theorem rule_26f07fd0c6c7_4 (e : Evidence) :
    review check_26f07fd0c6c7_4 e = .fulfilled ∨ review check_26f07fd0c6c7_4 e = .exercised ∨
      review check_26f07fd0c6c7_4 e = .prohibited ↔ occurred check_26f07fd0c6c7_4 e :=
  event_iff check_26f07fd0c6c7_4 e
example : tests check_26f07fd0c6c7_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十四条（节选）　经营者应当使用经检定合格的计量器具，
正向行为及其限定核对
-/
def check_4ff885f9e29d_24 : Rule :=
  ⟨"经营者", .duty, none, "使用", "经检定合格的计量器具"⟩
theorem rule_4ff885f9e29d_24 (e : Evidence) :
    review check_4ff885f9e29d_24 e = .fulfilled ∨ review check_4ff885f9e29d_24 e = .exercised ∨
      review check_4ff885f9e29d_24 e = .prohibited ↔ occurred check_4ff885f9e29d_24 e :=
  event_iff check_4ff885f9e29d_24 e
example : tests check_4ff885f9e29d_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第十一条（节选）　价格认定机构开展涉案财物价格认定工作不得收取任何费用，
禁止行为与对象同案核对
-/
def check_34e1f9b0d3fe_11 : Rule :=
  ⟨"价格认定机构开展涉案财物价格认定工作", .ban, none, "收取", "任何费用"⟩
theorem rule_34e1f9b0d3fe_11 (e : Evidence) :
    review check_34e1f9b0d3fe_11 e = .fulfilled ∨ review check_34e1f9b0d3fe_11 e = .exercised ∨
      review check_34e1f9b0d3fe_11 e = .prohibited ↔ occurred check_34e1f9b0d3fe_11 e :=
  event_iff check_34e1f9b0d3fe_11 e
example : tests check_34e1f9b0d3fe_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十八条（节选）　解除或者终止物业服务合同，应当依法履行提前通知义务。
正向行为及其限定核对
-/
def check_4a45af942e52_58 : Rule :=
  ⟨"解除或者终止物业服务合同，", .duty, (some "依法"), "履行", "提前通知义务"⟩
theorem rule_4a45af942e52_58 (e : Evidence) :
    review check_4a45af942e52_58 e = .fulfilled ∨ review check_4a45af942e52_58 e = .exercised ∨
      review check_4a45af942e52_58 e = .prohibited ↔ occurred check_4a45af942e52_58 e :=
  event_iff check_4a45af942e52_58 e
example : tests check_4a45af942e52_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第三条（节选）　发展特殊教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_8055cd1bac91_3 : Rule :=
  ⟨"发展特殊教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_8055cd1bac91_3 (e : Evidence) :
    review check_8055cd1bac91_3 e = .fulfilled ∨ review check_8055cd1bac91_3 e = .exercised ∨
      review check_8055cd1bac91_3 e = .prohibited ↔ occurred check_8055cd1bac91_3 e :=
  event_iff check_8055cd1bac91_3 e
example : tests check_8055cd1bac91_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第四条（节选）　任何单位和个人不得危害电力设施安全，
禁止行为与对象同案核对
-/
def check_eb386d22c9e8_4 : Rule :=
  ⟨"任何单位和个人", .ban, none, "危害", "电力设施安全"⟩
theorem rule_eb386d22c9e8_4 (e : Evidence) :
    review check_eb386d22c9e8_4 e = .fulfilled ∨ review check_eb386d22c9e8_4 e = .exercised ∨
      review check_eb386d22c9e8_4 e = .prohibited ↔ occurred check_eb386d22c9e8_4 e :=
  event_iff check_eb386d22c9e8_4 e
example : tests check_eb386d22c9e8_4 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_6858842852fa_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_6858842852fa_3 (e : Evidence) :
    review check_6858842852fa_3 e = .fulfilled ∨ review check_6858842852fa_3 e = .exercised ∨
      review check_6858842852fa_3 e = .prohibited ↔ occurred check_6858842852fa_3 e :=
  event_iff check_6858842852fa_3 e
example : tests check_6858842852fa_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十条（节选）　国家机关、社会团体、企业事业单位以及其他组织，应当参与社会性禁毒宣传教育工作，
正向行为及其限定核对
-/
def check_6858842852fa_20 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织，", .duty, none, "参与", "社会性禁毒宣传教育工作"⟩
theorem rule_6858842852fa_20 (e : Evidence) :
    review check_6858842852fa_20 e = .fulfilled ∨ review check_6858842852fa_20 e = .exercised ∨
      review check_6858842852fa_20 e = .prohibited ↔ occurred check_6858842852fa_20 e :=
  event_iff check_6858842852fa_20 e
example : tests check_6858842852fa_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第三十八条（节选）　种子广告应当符合《中华人民共和国种子法》和有关广告的法律、法规规定，
正向行为及其限定核对
-/
def check_d9e5e12fe0d8_38 : Rule :=
  ⟨"种子广告", .duty, none, "符合", "《中华人民共和国种子法》和有关广告的法律、法规规定"⟩
theorem rule_d9e5e12fe0d8_38 (e : Evidence) :
    review check_d9e5e12fe0d8_38 e = .fulfilled ∨ review check_d9e5e12fe0d8_38 e = .exercised ∨
      review check_d9e5e12fe0d8_38 e = .prohibited ↔ occurred check_d9e5e12fe0d8_38 e :=
  event_iff check_d9e5e12fe0d8_38 e
example : tests check_d9e5e12fe0d8_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第十五条（节选）　机关、团体、企业事业单位以及其他组织应当参与社会性精神卫生宣传教育工作；
正向行为及其限定核对
-/
def check_2ea357cf28ea_15 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织", .duty, none, "参与", "社会性精神卫生宣传教育工作"⟩
theorem rule_2ea357cf28ea_15 (e : Evidence) :
    review check_2ea357cf28ea_15 e = .fulfilled ∨ review check_2ea357cf28ea_15 e = .exercised ∨
      review check_2ea357cf28ea_15 e = .prohibited ↔ occurred check_2ea357cf28ea_15 e :=
  event_iff check_2ea357cf28ea_15 e
example : tests check_2ea357cf28ea_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十六条（节选）　任何组织和个人不得阻碍红十字会工作人员依法履行职责，
禁止行为与对象同案核对
-/
def check_4a2b9f1a077d_36 : Rule :=
  ⟨"任何组织和个人", .ban, none, "阻碍", "红十字会工作人员依法履行职责"⟩
theorem rule_4a2b9f1a077d_36 (e : Evidence) :
    review check_4a2b9f1a077d_36 e = .fulfilled ∨ review check_4a2b9f1a077d_36 e = .exercised ∨
      review check_4a2b9f1a077d_36 e = .prohibited ↔ occurred check_4a2b9f1a077d_36 e :=
  event_iff check_4a2b9f1a077d_36 e
example : tests check_4a2b9f1a077d_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第三十八条（节选）　传承和弘扬红色文化应当尊重历史史实，
正向行为及其限定核对
-/
def check_da4d6a09815e_38 : Rule :=
  ⟨"传承和弘扬红色文化", .duty, none, "尊重", "历史史实"⟩
theorem rule_da4d6a09815e_38 (e : Evidence) :
    review check_da4d6a09815e_38 e = .fulfilled ∨ review check_da4d6a09815e_38 e = .exercised ∨
      review check_da4d6a09815e_38 e = .prohibited ↔ occurred check_da4d6a09815e_38 e :=
  event_iff check_da4d6a09815e_38 e
example : tests check_da4d6a09815e_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第十三条（节选）　具备条件的乡镇人民政府、街道办事处应当建设老年学校，
正向行为及其限定核对
-/
def check_eee2441a15a0_13 : Rule :=
  ⟨"具备条件的乡镇人民政府、街道办事处", .duty, none, "建设", "老年学校"⟩
theorem rule_eee2441a15a0_13 (e : Evidence) :
    review check_eee2441a15a0_13 e = .fulfilled ∨ review check_eee2441a15a0_13 e = .exercised ∨
      review check_eee2441a15a0_13 e = .prohibited ↔ occurred check_eee2441a15a0_13 e :=
  event_iff check_eee2441a15a0_13 e
example : tests check_eee2441a15a0_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第三十五条（节选）　职业学校的专业课教师（含实习指导教师）应当具有一定年限的相应工作经历或者实践经验，
正向行为及其限定核对
-/
def check_e10d17b81038_35 : Rule :=
  ⟨"职业学校的专业课教师（含实习指导教师）", .duty, none, "具有", "一定年限的相应工作经历或者实践经验"⟩
theorem rule_e10d17b81038_35 (e : Evidence) :
    review check_e10d17b81038_35 e = .fulfilled ∨ review check_e10d17b81038_35 e = .exercised ∨
      review check_e10d17b81038_35 e = .prohibited ↔ occurred check_e10d17b81038_35 e :=
  event_iff check_e10d17b81038_35 e
example : tests check_e10d17b81038_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二十条（节选）　生态环境主管部门应当加强对排污行为的监督管理，
正向行为及其限定核对
-/
def check_9575b7730ced_20 : Rule :=
  ⟨"生态环境主管部门", .duty, none, "加强", "对排污行为的监督管理"⟩
theorem rule_9575b7730ced_20 (e : Evidence) :
    review check_9575b7730ced_20 e = .fulfilled ∨ review check_9575b7730ced_20 e = .exercised ∨
      review check_9575b7730ced_20 e = .prohibited ↔ occurred check_9575b7730ced_20 e :=
  event_iff check_9575b7730ced_20 e
example : tests check_9575b7730ced_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第七条（节选）　收取行政事业性收费，必须使用财政部门统一监（印）制的非税收入票据。
正向行为及其限定核对
-/
def check_31db93e940da_7 : Rule :=
  ⟨"收取行政事业性收费，", .duty, none, "使用", "财政部门统一监（印）制的非税收入票据"⟩
theorem rule_31db93e940da_7 (e : Evidence) :
    review check_31db93e940da_7 e = .fulfilled ∨ review check_31db93e940da_7 e = .exercised ∨
      review check_31db93e940da_7 e = .prohibited ↔ occurred check_31db93e940da_7 e :=
  event_iff check_31db93e940da_7 e
example : tests check_31db93e940da_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第三条（节选）　县级人民政府编制的规划应当进行生态环境影响评价。
正向行为及其限定核对
-/
def check_93c4d81f64b3_3 : Rule :=
  ⟨"县级人民政府编制的规划", .duty, none, "进行", "生态环境影响评价"⟩
theorem rule_93c4d81f64b3_3 (e : Evidence) :
    review check_93c4d81f64b3_3 e = .fulfilled ∨ review check_93c4d81f64b3_3 e = .exercised ∨
      review check_93c4d81f64b3_3 e = .prohibited ↔ occurred check_93c4d81f64b3_3 e :=
  event_iff check_93c4d81f64b3_3 e
example : tests check_93c4d81f64b3_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十二条（节选）　供水、供电、供气和供热的经营者，应当保证计量器具的准确，
正向行为及其限定核对
-/
def check_aa7b921a7565_22 : Rule :=
  ⟨"供水、供电、供气和供热的经营者，", .duty, none, "保证", "计量器具的准确"⟩
theorem rule_aa7b921a7565_22 (e : Evidence) :
    review check_aa7b921a7565_22 e = .fulfilled ∨ review check_aa7b921a7565_22 e = .exercised ∨
      review check_aa7b921a7565_22 e = .prohibited ↔ occurred check_aa7b921a7565_22 e :=
  event_iff check_aa7b921a7565_22 e
example : tests check_aa7b921a7565_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十一条（节选）　建设项目用地范围内的通信管道、桥架等线缆通道以及建筑物内的设备间、暗管、暗线等，应当纳入建设项目的施工图设计文件，
正向行为及其限定核对
-/
def check_4df7a8190f50_11 : Rule :=
  ⟨"建设项目用地范围内的通信管道、桥架等线缆通道以及建筑物内的设备间、暗管、暗线等，", .duty, none, "纳入", "建设项目的施工图设计文件"⟩
theorem rule_4df7a8190f50_11 (e : Evidence) :
    review check_4df7a8190f50_11 e = .fulfilled ∨ review check_4df7a8190f50_11 e = .exercised ∨
      review check_4df7a8190f50_11 e = .prohibited ↔ occurred check_4df7a8190f50_11 e :=
  event_iff check_4df7a8190f50_11 e
example : tests check_4df7a8190f50_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十二条（节选）　保税港区内应当依法划定边检口岸限定区域，
正向行为及其限定核对
-/
def check_39e54b726faf_22 : Rule :=
  ⟨"保税港区内", .duty, (some "依法"), "划定", "边检口岸限定区域"⟩
theorem rule_39e54b726faf_22 (e : Evidence) :
    review check_39e54b726faf_22 e = .fulfilled ∨ review check_39e54b726faf_22 e = .exercised ∨
      review check_39e54b726faf_22 e = .prohibited ↔ occurred check_39e54b726faf_22 e :=
  event_iff check_39e54b726faf_22 e
example : tests check_39e54b726faf_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第九条（节选）　设立省级风景名胜区，应当符合国家和省规定的条件，
正向行为及其限定核对
-/
def check_9e65b85b63f3_9 : Rule :=
  ⟨"设立省级风景名胜区，", .duty, none, "符合", "国家和省规定的条件"⟩
theorem rule_9e65b85b63f3_9 (e : Evidence) :
    review check_9e65b85b63f3_9 e = .fulfilled ∨ review check_9e65b85b63f3_9 e = .exercised ∨
      review check_9e65b85b63f3_9 e = .prohibited ↔ occurred check_9e65b85b63f3_9 e :=
  event_iff check_9e65b85b63f3_9 e
example : tests check_9e65b85b63f3_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第十七条（节选）　编制风景名胜区规划，应当采用招标等公平竞争的方式选择具有相应资质等级的单位承担。
正向行为及其限定核对
-/
def check_9e65b85b63f3_17 : Rule :=
  ⟨"编制风景名胜区规划，", .duty, none, "采用", "招标等公平竞争的方式选择具有相应资质等级的单位承担"⟩
theorem rule_9e65b85b63f3_17 (e : Evidence) :
    review check_9e65b85b63f3_17 e = .fulfilled ∨ review check_9e65b85b63f3_17 e = .exercised ∨
      review check_9e65b85b63f3_17 e = .prohibited ↔ occurred check_9e65b85b63f3_17 e :=
  event_iff check_9e65b85b63f3_17 e
example : tests check_9e65b85b63f3_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第五十三条（节选）　在本条例实施前已经设立的市级风景名胜区，设区的市、县（市、区）人民政府应当做好风景名胜资源的保护和管理工作；
正向行为及其限定核对
-/
def check_9e65b85b63f3_53 : Rule :=
  ⟨"在本条例实施前已经设立的市级风景名胜区，设区的市、县（市、区）人民政府", .duty, none, "做好", "风景名胜资源的保护和管理工作"⟩
theorem rule_9e65b85b63f3_53 (e : Evidence) :
    review check_9e65b85b63f3_53 e = .fulfilled ∨ review check_9e65b85b63f3_53 e = .exercised ∨
      review check_9e65b85b63f3_53 e = .prohibited ↔ occurred check_9e65b85b63f3_53 e :=
  event_iff check_9e65b85b63f3_53 e
example : tests check_9e65b85b63f3_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第三条（节选）　食品安全工作应当实行预防为主、风险管理、全程控制、社会共治，
正向行为及其限定核对
-/
def check_715ec9a2c2e1_3 : Rule :=
  ⟨"食品安全工作", .duty, none, "实行", "预防为主、风险管理、全程控制、社会共治"⟩
theorem rule_715ec9a2c2e1_3 (e : Evidence) :
    review check_715ec9a2c2e1_3 e = .fulfilled ∨ review check_715ec9a2c2e1_3 e = .exercised ∨
      review check_715ec9a2c2e1_3 e = .prohibited ↔ occurred check_715ec9a2c2e1_3 e :=
  event_iff check_715ec9a2c2e1_3 e
example : tests check_715ec9a2c2e1_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十三条（节选）　高速公路沿线各级人民政府对高速公路建设依法征用土地和搬迁居民，应当给予支持和协助。
正向行为及其限定核对
-/
def check_f7c97ebb36e0_13 : Rule :=
  ⟨"高速公路沿线各级人民政府对高速公路建设依法征用土地和搬迁居民，", .duty, none, "给予", "支持和协助"⟩
theorem rule_f7c97ebb36e0_13 (e : Evidence) :
    review check_f7c97ebb36e0_13 e = .fulfilled ∨ review check_f7c97ebb36e0_13 e = .exercised ∨
      review check_f7c97ebb36e0_13 e = .prohibited ↔ occurred check_f7c97ebb36e0_13 e :=
  event_iff check_f7c97ebb36e0_13 e
example : tests check_f7c97ebb36e0_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第八条（节选）　各级黄河河务部门的主要负责人应当参与本级防汛指挥机构的指挥工作。
正向行为及其限定核对
-/
def check_cf0311615987_8 : Rule :=
  ⟨"各级黄河河务部门的主要负责人", .duty, none, "参与", "本级防汛指挥机构的指挥工作"⟩
theorem rule_cf0311615987_8 (e : Evidence) :
    review check_cf0311615987_8 e = .fulfilled ∨ review check_cf0311615987_8 e = .exercised ∨
      review check_cf0311615987_8 e = .prohibited ↔ occurred check_cf0311615987_8 e :=
  event_iff check_cf0311615987_8 e
example : tests check_cf0311615987_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第七条（节选）　省人民政府和泰安市、济南市人民政府应当采取措施切实保护泰山风景名胜区原有的地形地貌和自然人文景观。
正向行为及其限定核对
-/
def check_d05e811d8f05_7 : Rule :=
  ⟨"省人民政府和泰安市、济南市人民政府", .duty, none, "采取措施", "切实保护泰山风景名胜区原有的地形地貌和自然人文景观"⟩
theorem rule_d05e811d8f05_7 (e : Evidence) :
    review check_d05e811d8f05_7 e = .fulfilled ∨ review check_d05e811d8f05_7 e = .exercised ∨
      review check_d05e811d8f05_7 e = .prohibited ↔ occurred check_d05e811d8f05_7 e :=
  event_iff check_d05e811d8f05_7 e
example : tests check_d05e811d8f05_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十四条（节选）　泰山风景名胜区内的所有单位，必须服从当地人民政府对泰山风景名胜区的统一规划和管理。
正向行为及其限定核对
-/
def check_d05e811d8f05_24 : Rule :=
  ⟨"泰山风景名胜区内的所有单位，", .duty, none, "服从", "当地人民政府对泰山风景名胜区的统一规划和管理"⟩
theorem rule_d05e811d8f05_24 (e : Evidence) :
    review check_d05e811d8f05_24 e = .fulfilled ∨ review check_d05e811d8f05_24 e = .exercised ∨
      review check_d05e811d8f05_24 e = .prohibited ↔ occurred check_d05e811d8f05_24 e :=
  event_iff check_d05e811d8f05_24 e
example : tests check_d05e811d8f05_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
