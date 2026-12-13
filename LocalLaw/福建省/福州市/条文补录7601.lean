import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第九条（节选）　在教育教学活动期间，学校依法对学生负有安全教育、管理和保护的职责;法律有特别规定或者学校接受委托承担相应监护职责的，学校应当承担监护职责。
正向行为及其限定核对
-/
def check_0db562e02bfe_9 : Rule :=
  ⟨"在教育教学活动期间，学校依法对学生负有安全教育、管理和保护的职责;法律有特别规定或者学校接受委托承担相应监护职责的，学校", .duty, none, "承担", "监护职责"⟩
theorem rule_0db562e02bfe_9 (e : Evidence) :
    review check_0db562e02bfe_9 e = .fulfilled ∨ review check_0db562e02bfe_9 e = .exercised ∨
      review check_0db562e02bfe_9 e = .prohibited ↔ occurred check_0db562e02bfe_9 e :=
  event_iff check_0db562e02bfe_9 e
example : tests check_0db562e02bfe_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第四条（节选）　地方立法应当严格遵循立法法规定的各项基本原则，
正向行为及其限定核对
-/
def check_9a18f0e06cd7_4 : Rule :=
  ⟨"地方立法", .duty, (some "严格"), "遵循", "立法法规定的各项基本原则"⟩
theorem rule_9a18f0e06cd7_4 (e : Evidence) :
    review check_9a18f0e06cd7_4 e = .fulfilled ∨ review check_9a18f0e06cd7_4 e = .exercised ∨
      review check_9a18f0e06cd7_4 e = .prohibited ↔ occurred check_9a18f0e06cd7_4 e :=
  event_iff check_9a18f0e06cd7_4 e
example : tests check_9a18f0e06cd7_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第三条（节选）　市人大常委会任免国家机关工作人员，必须贯彻中国共产党的干部路线，
正向行为及其限定核对
-/
def check_06b594e3f5ab_3 : Rule :=
  ⟨"市人大常委会任免国家机关工作人员，", .duty, none, "贯彻", "中国共产党的干部路线"⟩
theorem rule_06b594e3f5ab_3 (e : Evidence) :
    review check_06b594e3f5ab_3 e = .fulfilled ∨ review check_06b594e3f5ab_3 e = .exercised ∨
      review check_06b594e3f5ab_3 e = .prohibited ↔ occurred check_06b594e3f5ab_3 e :=
  event_iff check_06b594e3f5ab_3 e
example : tests check_06b594e3f5ab_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第六条（节选）　村（居）民委员会、业主委员会、物业服务企业应当协助乡（镇）人民政府或者街道办事处做好住宅专项维修资金相关工作。
正向行为及其限定核对
-/
def check_a7b399073dfb_6 : Rule :=
  ⟨"村（居）民委员会、业主委员会、物业服务企业", .duty, none, "协助", "乡（镇）人民政府或者街道办事处做好住宅专项维修资金相关工作"⟩
theorem rule_a7b399073dfb_6 (e : Evidence) :
    review check_a7b399073dfb_6 e = .fulfilled ∨ review check_a7b399073dfb_6 e = .exercised ∨
      review check_a7b399073dfb_6 e = .prohibited ↔ occurred check_a7b399073dfb_6 e :=
  event_iff check_a7b399073dfb_6 e
example : tests check_a7b399073dfb_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第二十八条（节选）　工业园区以及园区内的企业应当建设雨水与工业废水分流管网，
正向行为及其限定核对
-/
def check_7b43cc60864e_28 : Rule :=
  ⟨"工业园区以及园区内的企业", .duty, none, "建设", "雨水与工业废水分流管网"⟩
theorem rule_7b43cc60864e_28 (e : Evidence) :
    review check_7b43cc60864e_28 e = .fulfilled ∨ review check_7b43cc60864e_28 e = .exercised ∨
      review check_7b43cc60864e_28 e = .prohibited ↔ occurred check_7b43cc60864e_28 e :=
  event_iff check_7b43cc60864e_28 e
example : tests check_7b43cc60864e_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十四条（节选）　大中型水库、引调水等水资源配置工程建设，应当进行科学论证，
正向行为及其限定核对
-/
def check_7b43cc60864e_44 : Rule :=
  ⟨"大中型水库、引调水等水资源配置工程建设，", .duty, none, "进行", "科学论证"⟩
theorem rule_7b43cc60864e_44 (e : Evidence) :
    review check_7b43cc60864e_44 e = .fulfilled ∨ review check_7b43cc60864e_44 e = .exercised ∨
      review check_7b43cc60864e_44 e = .prohibited ↔ occurred check_7b43cc60864e_44 e :=
  event_iff check_7b43cc60864e_44 e
example : tests check_7b43cc60864e_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十四条（节选）　历史文化街区、历史风貌区和历史建筑群范围内的商业经营布局，应当符合专项保护规划并与其内环境、功能相配套，
正向行为及其限定核对
-/
def check_25f57fdafde8_24 : Rule :=
  ⟨"历史文化街区、历史风貌区和历史建筑群范围内的商业经营布局，", .duty, none, "符合", "专项保护规划并与其内环境、功能相配套"⟩
theorem rule_25f57fdafde8_24 (e : Evidence) :
    review check_25f57fdafde8_24 e = .fulfilled ∨ review check_25f57fdafde8_24 e = .exercised ∨
      review check_25f57fdafde8_24 e = .prohibited ↔ occurred check_25f57fdafde8_24 e :=
  event_iff check_25f57fdafde8_24 e
example : tests check_25f57fdafde8_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十条（节选）　在历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群的环境协调区内进行建设活动，应当保护其依存的自然与人文环境，
正向行为及其限定核对
-/
def check_25f57fdafde8_30 : Rule :=
  ⟨"在历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群的环境协调区内进行建设活动，", .duty, none, "保护", "其依存的自然与人文环境"⟩
theorem rule_25f57fdafde8_30 (e : Evidence) :
    review check_25f57fdafde8_30 e = .fulfilled ∨ review check_25f57fdafde8_30 e = .exercised ∨
      review check_25f57fdafde8_30 e = .prohibited ↔ occurred check_25f57fdafde8_30 e :=
  event_iff check_25f57fdafde8_30 e
example : tests check_25f57fdafde8_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十五条（节选）　用户不得采取故意损坏水表、私自开启水表封印、私自拆卸水表、倒装水表、表前接管、对磁卡水表的磁卡非法充值等方式窃水。
禁止行为与对象同案核对
-/
def check_d57f67a8d2c5_25 : Rule :=
  ⟨"用户", .ban, none, "采取", "故意损坏水表、私自开启水表封印、私自拆卸水表、倒装水表、表前接管、对磁卡水表的磁卡非法充值等方式窃水"⟩
theorem rule_d57f67a8d2c5_25 (e : Evidence) :
    review check_d57f67a8d2c5_25 e = .fulfilled ∨ review check_d57f67a8d2c5_25 e = .exercised ∨
      review check_d57f67a8d2c5_25 e = .prohibited ↔ occurred check_d57f67a8d2c5_25 e :=
  event_iff check_d57f67a8d2c5_25 e
example : tests check_d57f67a8d2c5_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第七条（节选）　各种建筑物、构筑物以及其他设施应当符合规定的城市容貌标准，
正向行为及其限定核对
-/
def check_37220ab34002_7 : Rule :=
  ⟨"各种建筑物、构筑物以及其他设施", .duty, none, "符合", "规定的城市容貌标准"⟩
theorem rule_37220ab34002_7 (e : Evidence) :
    review check_37220ab34002_7 e = .fulfilled ∨ review check_37220ab34002_7 e = .exercised ∨
      review check_37220ab34002_7 e = .prohibited ↔ occurred check_37220ab34002_7 e :=
  event_iff check_37220ab34002_7 e
example : tests check_37220ab34002_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第二十六条（节选）　靠泊客船的码头或者设施应当具备船舶安全靠泊和乘客安全登离条件，
正向行为及其限定核对
-/
def check_229fb5a4feb6_26 : Rule :=
  ⟨"靠泊客船的码头或者设施", .duty, none, "具备", "船舶安全靠泊和乘客安全登离条件"⟩
theorem rule_229fb5a4feb6_26 (e : Evidence) :
    review check_229fb5a4feb6_26 e = .fulfilled ∨ review check_229fb5a4feb6_26 e = .exercised ∨
      review check_229fb5a4feb6_26 e = .prohibited ↔ occurred check_229fb5a4feb6_26 e :=
  event_iff check_229fb5a4feb6_26 e
example : tests check_229fb5a4feb6_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十八条（节选）　人员密集场所和人防工程、地下通道的使用或者营业区域，在使用、营业期间不得进行电焊、气焊、气割等可能产生火焰、火花和炽热表面的动火施工作业；
禁止行为与对象同案核对
-/
def check_31bbeea1599a_28 : Rule :=
  ⟨"人员密集场所和人防工程、地下通道的使用或者营业区域，在使用、营业期间", .ban, none, "进行", "电焊、气焊、气割等可能产生火焰、火花和炽热表面的动火施工作业"⟩
theorem rule_31bbeea1599a_28 (e : Evidence) :
    review check_31bbeea1599a_28 e = .fulfilled ∨ review check_31bbeea1599a_28 e = .exercised ∨
      review check_31bbeea1599a_28 e = .prohibited ↔ occurred check_31bbeea1599a_28 e :=
  event_iff check_31bbeea1599a_28 e
example : tests check_31bbeea1599a_28 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三十六条（节选）　市、沿海县（市、区）人民政府应当加大互花米草防治投入，
正向行为及其限定核对
-/
def check_39f63e2f1184_36 : Rule :=
  ⟨"市、沿海县（市、区）人民政府", .duty, none, "加大", "互花米草防治投入"⟩
theorem rule_39f63e2f1184_36 (e : Evidence) :
    review check_39f63e2f1184_36 e = .fulfilled ∨ review check_39f63e2f1184_36 e = .exercised ∨
      review check_39f63e2f1184_36 e = .prohibited ↔ occurred check_39f63e2f1184_36 e :=
  event_iff check_39f63e2f1184_36 e
example : tests check_39f63e2f1184_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第三十四条（节选）　国家机关、事业单位、社会团体、公共场所管理单位以及国有企业应当使用有利于保护环境的产品、设备和设施，
正向行为及其限定核对
-/
def check_f7489d76a3d3_34 : Rule :=
  ⟨"国家机关、事业单位、社会团体、公共场所管理单位以及国有企业", .duty, none, "使用", "有利于保护环境的产品、设备和设施"⟩
theorem rule_f7489d76a3d3_34 (e : Evidence) :
    review check_f7489d76a3d3_34 e = .fulfilled ∨ review check_f7489d76a3d3_34 e = .exercised ∨
      review check_f7489d76a3d3_34 e = .prohibited ↔ occurred check_f7489d76a3d3_34 e :=
  event_iff check_f7489d76a3d3_34 e
example : tests check_f7489d76a3d3_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第六条（节选）　私营企业工会主席、副主席和委员依法选举产生，企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_5fb2c26f7de6_6 : Rule :=
  ⟨"私营企业工会主席、副主席和委员依法选举产生，企业主要负责人的近亲属", .ban, none, "作为", "本企业基层工会委员会成员的人选"⟩
theorem rule_5fb2c26f7de6_6 (e : Evidence) :
    review check_5fb2c26f7de6_6 e = .fulfilled ∨ review check_5fb2c26f7de6_6 e = .exercised ∨
      review check_5fb2c26f7de6_6 e = .prohibited ↔ occurred check_5fb2c26f7de6_6 e :=
  event_iff check_5fb2c26f7de6_6 e
example : tests check_5fb2c26f7de6_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第七条（节选）　私营企业工会应当维护职工合法权益，
正向行为及其限定核对
-/
def check_5fb2c26f7de6_7 : Rule :=
  ⟨"私营企业工会", .duty, none, "维护", "职工合法权益"⟩
theorem rule_5fb2c26f7de6_7 (e : Evidence) :
    review check_5fb2c26f7de6_7 e = .fulfilled ∨ review check_5fb2c26f7de6_7 e = .exercised ∨
      review check_5fb2c26f7de6_7 e = .prohibited ↔ occurred check_5fb2c26f7de6_7 e :=
  event_iff check_5fb2c26f7de6_7 e
example : tests check_5fb2c26f7de6_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十二条（节选）　绿化保护带内的森林、林木应当实行封育管护。
正向行为及其限定核对
-/
def check_f7de1b83eb1d_12 : Rule :=
  ⟨"绿化保护带内的森林、林木", .duty, none, "实行", "封育管护"⟩
theorem rule_f7de1b83eb1d_12 (e : Evidence) :
    review check_f7de1b83eb1d_12 e = .fulfilled ∨ review check_f7de1b83eb1d_12 e = .exercised ∨
      review check_f7de1b83eb1d_12 e = .prohibited ↔ occurred check_f7de1b83eb1d_12 e :=
  event_iff check_f7de1b83eb1d_12 e
example : tests check_f7de1b83eb1d_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第十二条（节选）　市教育、人力资源和社会保障行政主管部门应当支持本市行政区域内的高等院校和中等职业学校，
正向行为及其限定核对
-/
def check_2ad1c08051fc_12 : Rule :=
  ⟨"市教育、人力资源和社会保障行政主管部门", .duty, none, "支持", "本市行政区域内的高等院校和中等职业学校"⟩
theorem rule_2ad1c08051fc_12 (e : Evidence) :
    review check_2ad1c08051fc_12 e = .fulfilled ∨ review check_2ad1c08051fc_12 e = .exercised ∨
      review check_2ad1c08051fc_12 e = .prohibited ↔ occurred check_2ad1c08051fc_12 e :=
  event_iff check_2ad1c08051fc_12 e
example : tests check_2ad1c08051fc_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第十八条（节选）　市博物馆、市非物质文化遗产展示馆等公共文化场所应当设立脱胎漆器专区，
正向行为及其限定核对
-/
def check_2ad1c08051fc_18 : Rule :=
  ⟨"市博物馆、市非物质文化遗产展示馆等公共文化场所", .duty, none, "设立", "脱胎漆器专区"⟩
theorem rule_2ad1c08051fc_18 (e : Evidence) :
    review check_2ad1c08051fc_18 e = .fulfilled ∨ review check_2ad1c08051fc_18 e = .exercised ∨
      review check_2ad1c08051fc_18 e = .prohibited ↔ occurred check_2ad1c08051fc_18 e :=
  event_iff check_2ad1c08051fc_18 e
example : tests check_2ad1c08051fc_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第十七条（节选）　市博物馆、市非物质文化遗产展示馆等公共文化场所应当设立软木画专区，
正向行为及其限定核对
-/
def check_458bcebead27_17 : Rule :=
  ⟨"市博物馆、市非物质文化遗产展示馆等公共文化场所", .duty, none, "设立", "软木画专区"⟩
theorem rule_458bcebead27_17 (e : Evidence) :
    review check_458bcebead27_17 e = .fulfilled ∨ review check_458bcebead27_17 e = .exercised ∨
      review check_458bcebead27_17 e = .prohibited ↔ occurred check_458bcebead27_17 e :=
  event_iff check_458bcebead27_17 e
example : tests check_458bcebead27_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第九条（节选）　市、县（市、区）人力资源和社会保障主管部门应当做好闽剧编剧、导演、音乐、舞台美术、表演等专业人才专项招考的指导和服务保障工作，
正向行为及其限定核对
-/
def check_1087593c9d7e_9 : Rule :=
  ⟨"市、县（市、区）人力资源和社会保障主管部门", .duty, none, "做好", "闽剧编剧、导演、音乐、舞台美术、表演等专业人才专项招考的指导和服务保障工作"⟩
theorem rule_1087593c9d7e_9 (e : Evidence) :
    review check_1087593c9d7e_9 e = .fulfilled ∨ review check_1087593c9d7e_9 e = .exercised ∨
      review check_1087593c9d7e_9 e = .prohibited ↔ occurred check_1087593c9d7e_9 e :=
  event_iff check_1087593c9d7e_9 e
example : tests check_1087593c9d7e_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
