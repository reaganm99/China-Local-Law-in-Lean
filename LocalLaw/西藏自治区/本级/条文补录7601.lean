import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第十三条（节选）　人大地区工作委员会主任或副主任应当列席自治区人民代表大会常务委员会会议。
正向行为及其限定核对
-/
def check_0e96f363da99_13 : Rule :=
  ⟨"人大地区工作委员会主任或副主任", .duty, none, "列席", "自治区人民代表大会常务委员会会议"⟩
theorem rule_0e96f363da99_13 (e : Evidence) :
    review check_0e96f363da99_13 e = .fulfilled ∨ review check_0e96f363da99_13 e = .exercised ∨
      review check_0e96f363da99_13 e = .prohibited ↔ occurred check_0e96f363da99_13 e :=
  event_iff check_0e96f363da99_13 e
example : tests check_0e96f363da99_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第七条（节选）　提出重大事项的议案应当符合自治区实际，
正向行为及其限定核对
-/
def check_b64dcdc4c1c4_7 : Rule :=
  ⟨"提出重大事项的议案", .duty, none, "符合", "自治区实际"⟩
theorem rule_b64dcdc4c1c4_7 (e : Evidence) :
    review check_b64dcdc4c1c4_7 e = .fulfilled ∨ review check_b64dcdc4c1c4_7 e = .exercised ∨
      review check_b64dcdc4c1c4_7 e = .prohibited ↔ occurred check_b64dcdc4c1c4_7 e :=
  event_iff check_b64dcdc4c1c4_7 e
example : tests check_b64dcdc4c1c4_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第十二条（节选）　市场主体应当自觉维护国家统一、民族团结和社会稳定，
正向行为及其限定核对
-/
def check_dcc6233eef38_12 : Rule :=
  ⟨"市场主体", .duty, (some "自觉"), "维护", "国家统一、民族团结和社会稳定"⟩
theorem rule_dcc6233eef38_12 (e : Evidence) :
    review check_dcc6233eef38_12 e = .fulfilled ∨ review check_dcc6233eef38_12 e = .exercised ∨
      review check_dcc6233eef38_12 e = .prohibited ↔ occurred check_dcc6233eef38_12 e :=
  event_iff check_dcc6233eef38_12 e
example : tests check_dcc6233eef38_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十五条（节选）　公路养护资金，专项用于公路的养护、修理、技术改造和管理，不得挪作他用。
禁止行为与对象同案核对
-/
def check_e82a8b2dd0b1_35 : Rule :=
  ⟨"公路养护资金，专项用于公路的养护、修理、技术改造和管理，", .ban, none, "挪作", "他用"⟩
theorem rule_e82a8b2dd0b1_35 (e : Evidence) :
    review check_e82a8b2dd0b1_35 e = .fulfilled ∨ review check_e82a8b2dd0b1_35 e = .exercised ∨
      review check_e82a8b2dd0b1_35 e = .prohibited ↔ occurred check_e82a8b2dd0b1_35 e :=
  event_iff check_e82a8b2dd0b1_35 e
example : tests check_e82a8b2dd0b1_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十三条（节选）　任何单位和个人不得非法占用公路、公路用地，
禁止行为明示修饰语核对
-/
def check_e82a8b2dd0b1_43 : Rule :=
  ⟨"任何单位和个人", .ban, (some "非法"), "占用", "公路、公路用地"⟩
theorem rule_e82a8b2dd0b1_43 (e : Evidence) :
    review check_e82a8b2dd0b1_43 e = .fulfilled ∨ review check_e82a8b2dd0b1_43 e = .exercised ∨
      review check_e82a8b2dd0b1_43 e = .prohibited ↔ occurred check_e82a8b2dd0b1_43 e :=
  event_iff check_e82a8b2dd0b1_43 e
example : tests check_e82a8b2dd0b1_43 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第三十三条（节选）　重新鉴定应当委托原司法鉴定机构以外的司法鉴定机构进行；
正向行为及其限定核对
-/
def check_81acc089d611_33 : Rule :=
  ⟨"重新鉴定", .duty, none, "委托", "原司法鉴定机构以外的司法鉴定机构进行"⟩
theorem rule_81acc089d611_33 (e : Evidence) :
    review check_81acc089d611_33 e = .fulfilled ∨ review check_81acc089d611_33 e = .exercised ∨
      review check_81acc089d611_33 e = .prohibited ↔ occurred check_81acc089d611_33 e :=
  event_iff check_81acc089d611_33 e
example : tests check_81acc089d611_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第六条（节选）　推荐代表候选人，应当填写推荐表，
正向行为及其限定核对
-/
def check_41dd7a62095c_6 : Rule :=
  ⟨"推荐代表候选人，", .duty, none, "填写", "推荐表"⟩
theorem rule_41dd7a62095c_6 (e : Evidence) :
    review check_41dd7a62095c_6 e = .fulfilled ∨ review check_41dd7a62095c_6 e = .exercised ∨
      review check_41dd7a62095c_6 e = .prohibited ↔ occurred check_41dd7a62095c_6 e :=
  event_iff check_41dd7a62095c_6 e
example : tests check_41dd7a62095c_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第四条（节选）　自治区各级人民政府、人民法院、人民检察院应当自觉接受本级人大常委会的监督。
正向行为及其限定核对
-/
def check_89497bbd3ef3_4 : Rule :=
  ⟨"自治区各级人民政府、人民法院、人民检察院", .duty, (some "自觉"), "接受", "本级人大常委会的监督"⟩
theorem rule_89497bbd3ef3_4 (e : Evidence) :
    review check_89497bbd3ef3_4 e = .fulfilled ∨ review check_89497bbd3ef3_4 e = .exercised ∨
      review check_89497bbd3ef3_4 e = .prohibited ↔ occurred check_89497bbd3ef3_4 e :=
  event_iff check_89497bbd3ef3_4 e
example : tests check_89497bbd3ef3_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第二十六条（节选）　各级人民政府应当推动循环经济和清洁生产，
正向行为及其限定核对
-/
def check_a6481f2fc140_26 : Rule :=
  ⟨"各级人民政府", .duty, none, "推动", "循环经济和清洁生产"⟩
theorem rule_a6481f2fc140_26 (e : Evidence) :
    review check_a6481f2fc140_26 e = .fulfilled ∨ review check_a6481f2fc140_26 e = .exercised ∨
      review check_a6481f2fc140_26 e = .prohibited ↔ occurred check_a6481f2fc140_26 e :=
  event_iff check_a6481f2fc140_26 e
example : tests check_a6481f2fc140_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第四十八条（节选）　各级国家机关、企事业单位、社会团体等应当实行绿色采购，
正向行为及其限定核对
-/
def check_a6481f2fc140_48 : Rule :=
  ⟨"各级国家机关、企事业单位、社会团体等", .duty, none, "实行", "绿色采购"⟩
theorem rule_a6481f2fc140_48 (e : Evidence) :
    review check_a6481f2fc140_48 e = .fulfilled ∨ review check_a6481f2fc140_48 e = .exercised ∨
      review check_a6481f2fc140_48 e = .prohibited ↔ occurred check_a6481f2fc140_48 e :=
  event_iff check_a6481f2fc140_48 e
example : tests check_a6481f2fc140_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第五十二条（节选）　宗教团体、宗教院校、宗教活动场所应当遵循生态环保理念，
正向行为及其限定核对
-/
def check_a6481f2fc140_52 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", .duty, none, "遵循", "生态环保理念"⟩
theorem rule_a6481f2fc140_52 (e : Evidence) :
    review check_a6481f2fc140_52 e = .fulfilled ∨ review check_a6481f2fc140_52 e = .exercised ∨
      review check_a6481f2fc140_52 e = .prohibited ↔ occurred check_a6481f2fc140_52 e :=
  event_iff check_a6481f2fc140_52 e
example : tests check_a6481f2fc140_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第六十条（节选）　国家机关、企事业单位、社会团体等应当自觉接受舆论监督，
正向行为及其限定核对
-/
def check_a6481f2fc140_60 : Rule :=
  ⟨"国家机关、企事业单位、社会团体等", .duty, (some "自觉"), "接受", "舆论监督"⟩
theorem rule_a6481f2fc140_60 (e : Evidence) :
    review check_a6481f2fc140_60 e = .fulfilled ∨ review check_a6481f2fc140_60 e = .exercised ∨
      review check_a6481f2fc140_60 e = .prohibited ↔ occurred check_a6481f2fc140_60 e :=
  event_iff check_a6481f2fc140_60 e
example : tests check_a6481f2fc140_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第四十六条（节选）　生产、进口、销售和使用含挥发性有机物的原材料和产品，其挥发性有机物含量应当符合质量标准或者要求。
正向行为及其限定核对
-/
def check_1c5e40ec8ca9_46 : Rule :=
  ⟨"生产、进口、销售和使用含挥发性有机物的原材料和产品，其挥发性有机物含量", .duty, none, "符合", "质量标准或者要求"⟩
theorem rule_1c5e40ec8ca9_46 (e : Evidence) :
    review check_1c5e40ec8ca9_46 e = .fulfilled ∨ review check_1c5e40ec8ca9_46 e = .exercised ∨
      review check_1c5e40ec8ca9_46 e = .prohibited ↔ occurred check_1c5e40ec8ca9_46 e :=
  event_iff check_1c5e40ec8ca9_46 e
example : tests check_1c5e40ec8ca9_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_72b689561d53_5 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_72b689561d53_5 (e : Evidence) :
    review check_72b689561d53_5 e = .fulfilled ∨ review check_72b689561d53_5 e = .exercised ∨
      review check_72b689561d53_5 e = .prohibited ↔ occurred check_72b689561d53_5 e :=
  event_iff check_72b689561d53_5 e
example : tests check_72b689561d53_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十六条（节选）　在宗教活动场所内举办陈列展览、拍摄电影电视片、进行网络直播等活动，应当事先征得该宗教活动场所同意，
正向行为及其限定核对
-/
def check_72b689561d53_26 : Rule :=
  ⟨"在宗教活动场所内举办陈列展览、拍摄电影电视片、进行网络直播等活动，", .duty, (some "事先"), "征得", "该宗教活动场所同意"⟩
theorem rule_72b689561d53_26 (e : Evidence) :
    review check_72b689561d53_26 e = .fulfilled ∨ review check_72b689561d53_26 e = .exercised ∨
      review check_72b689561d53_26 e = .prohibited ↔ occurred check_72b689561d53_26 e :=
  event_iff check_72b689561d53_26 e
example : tests check_72b689561d53_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第三十一条（节选）　教育教学工作应当符合教育规律和学生身心发展特点，
正向行为及其限定核对
-/
def check_b7c3d480147a_31 : Rule :=
  ⟨"教育教学工作", .duty, none, "符合", "教育规律和学生身心发展特点"⟩
theorem rule_b7c3d480147a_31 (e : Evidence) :
    review check_b7c3d480147a_31 e = .fulfilled ∨ review check_b7c3d480147a_31 e = .exercised ∨
      review check_b7c3d480147a_31 e = .prohibited ↔ occurred check_b7c3d480147a_31 e :=
  event_iff check_b7c3d480147a_31 e
example : tests check_b7c3d480147a_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十四条（节选）　各级人民政府和有关部门平时必须做好预定的疏散地区建设和人员安置准备工作，
正向行为及其限定核对
-/
def check_06ea8b6e57bf_34 : Rule :=
  ⟨"各级人民政府和有关部门平时", .duty, none, "做好", "预定的疏散地区建设和人员安置准备工作"⟩
theorem rule_06ea8b6e57bf_34 (e : Evidence) :
    review check_06ea8b6e57bf_34 e = .fulfilled ∨ review check_06ea8b6e57bf_34 e = .exercised ∨
      review check_06ea8b6e57bf_34 e = .prohibited ↔ occurred check_06ea8b6e57bf_34 e :=
  event_iff check_06ea8b6e57bf_34 e
example : tests check_06ea8b6e57bf_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十八条（节选）　科技成果完成人或者课题负责人，不得阻碍职务科技成果的转化，
禁止行为与对象同案核对
-/
def check_62a7c8aac3fc_18 : Rule :=
  ⟨"科技成果完成人或者课题负责人，", .ban, none, "阻碍", "职务科技成果的转化"⟩
theorem rule_62a7c8aac3fc_18 (e : Evidence) :
    review check_62a7c8aac3fc_18 e = .fulfilled ∨ review check_62a7c8aac3fc_18 e = .exercised ∨
      review check_62a7c8aac3fc_18 e = .prohibited ↔ occurred check_62a7c8aac3fc_18 e :=
  event_iff check_62a7c8aac3fc_18 e
example : tests check_62a7c8aac3fc_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十二条（节选）　补选上一级人民代表大会的代表，应当征得上一级人民代表大会常务委员会的同意。
正向行为及其限定核对
-/
def check_758e72528b0c_62 : Rule :=
  ⟨"补选上一级人民代表大会的代表，", .duty, none, "征得", "上一级人民代表大会常务委员会的同意"⟩
theorem rule_758e72528b0c_62 (e : Evidence) :
    review check_758e72528b0c_62 e = .fulfilled ∨ review check_758e72528b0c_62 e = .exercised ∨
      review check_758e72528b0c_62 e = .prohibited ↔ occurred check_758e72528b0c_62 e :=
  event_iff check_758e72528b0c_62 e
example : tests check_758e72528b0c_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十二条（节选）　专项规划应当体现特定功能，
正向行为及其限定核对
-/
def check_b0e19c782bc7_12 : Rule :=
  ⟨"专项规划", .duty, none, "体现", "特定功能"⟩
theorem rule_b0e19c782bc7_12 (e : Evidence) :
    review check_b0e19c782bc7_12 e = .fulfilled ∨ review check_b0e19c782bc7_12 e = .exercised ∨
      review check_b0e19c782bc7_12 e = .prohibited ↔ occurred check_b0e19c782bc7_12 e :=
  event_iff check_b0e19c782bc7_12 e
example : tests check_b0e19c782bc7_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当保障妇女参加管理国家和社会事务的政治权利。
正向行为及其限定核对
-/
def check_c06d4353a3e2_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织，", .duty, none, "保障", "妇女参加管理国家和社会事务的政治权利"⟩
theorem rule_c06d4353a3e2_8 (e : Evidence) :
    review check_c06d4353a3e2_8 e = .fulfilled ∨ review check_c06d4353a3e2_8 e = .exercised ∨
      review check_c06d4353a3e2_8 e = .prohibited ↔ occurred check_c06d4353a3e2_8 e :=
  event_iff check_c06d4353a3e2_8 e
example : tests check_c06d4353a3e2_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第十四条（节选）　国家机关、社会团体、企业事业单位和其他组织应当保障妇女享有与男子平等的接受教育和开展文化体育活动的权益。
正向行为及其限定核对
-/
def check_c06d4353a3e2_14 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织", .duty, none, "保障", "妇女享有与男子平等的接受教育和开展文化体育活动的权益"⟩
theorem rule_c06d4353a3e2_14 (e : Evidence) :
    review check_c06d4353a3e2_14 e = .fulfilled ∨ review check_c06d4353a3e2_14 e = .exercised ∨
      review check_c06d4353a3e2_14 e = .prohibited ↔ occurred check_c06d4353a3e2_14 e :=
  event_iff check_c06d4353a3e2_14 e
example : tests check_c06d4353a3e2_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十九条（节选）　夫妻关系被依法解除后，任何人不得干扰女方的正常生活，
禁止行为与对象同案核对
-/
def check_c06d4353a3e2_39 : Rule :=
  ⟨"夫妻关系被依法解除后，任何人", .ban, none, "干扰", "女方的正常生活"⟩
theorem rule_c06d4353a3e2_39 (e : Evidence) :
    review check_c06d4353a3e2_39 e = .fulfilled ∨ review check_c06d4353a3e2_39 e = .exercised ∨
      review check_c06d4353a3e2_39 e = .prohibited ↔ occurred check_c06d4353a3e2_39 e :=
  event_iff check_c06d4353a3e2_39 e
example : tests check_c06d4353a3e2_39 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第三十四条（节选）　用人单位、公共就业服务机构、职业中介机构发布招聘信息，不得含有虚假或者就业歧视性的内容，
禁止行为与对象同案核对
-/
def check_c2c340bb3ca0_34 : Rule :=
  ⟨"用人单位、公共就业服务机构、职业中介机构发布招聘信息，", .ban, none, "含有", "虚假或者就业歧视性的内容"⟩
theorem rule_c2c340bb3ca0_34 (e : Evidence) :
    review check_c2c340bb3ca0_34 e = .fulfilled ∨ review check_c2c340bb3ca0_34 e = .exercised ∨
      review check_c2c340bb3ca0_34 e = .prohibited ↔ occurred check_c2c340bb3ca0_34 e :=
  event_iff check_c2c340bb3ca0_34 e
example : tests check_c2c340bb3ca0_34 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第十二条（节选）　共同生活的其他成年家庭成员应当协助未成年人的父母或者其他监护人抚养、教育和保护未成年人。
正向行为及其限定核对
-/
def check_4bf38e4a815f_12 : Rule :=
  ⟨"共同生活的其他成年家庭成员", .duty, none, "协助", "未成年人的父母或者其他监护人抚养、教育和保护未成年人"⟩
theorem rule_4bf38e4a815f_12 (e : Evidence) :
    review check_4bf38e4a815f_12 e = .fulfilled ∨ review check_4bf38e4a815f_12 e = .exercised ∨
      review check_4bf38e4a815f_12 e = .prohibited ↔ occurred check_4bf38e4a815f_12 e :=
  event_iff check_4bf38e4a815f_12 e
example : tests check_4bf38e4a815f_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十条（节选）　学校、幼儿园不得组织未成年人参加商业性活动，
禁止行为与对象同案核对
-/
def check_4bf38e4a815f_30 : Rule :=
  ⟨"学校、幼儿园", .ban, none, "组织", "未成年人参加商业性活动"⟩
theorem rule_4bf38e4a815f_30 (e : Evidence) :
    review check_4bf38e4a815f_30 e = .fulfilled ∨ review check_4bf38e4a815f_30 e = .exercised ∨
      review check_4bf38e4a815f_30 e = .prohibited ↔ occurred check_4bf38e4a815f_30 e :=
  event_iff check_4bf38e4a815f_30 e
example : tests check_4bf38e4a815f_30 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第三十八条（节选）　在学校、幼儿园周边，不得设置烟、酒、彩票销售网点，
禁止行为与对象同案核对
-/
def check_4bf38e4a815f_38 : Rule :=
  ⟨"在学校、幼儿园周边，", .ban, none, "设置", "烟、酒、彩票销售网点"⟩
theorem rule_4bf38e4a815f_38 (e : Evidence) :
    review check_4bf38e4a815f_38 e = .fulfilled ∨ review check_4bf38e4a815f_38 e = .exercised ∨
      review check_4bf38e4a815f_38 e = .prohibited ↔ occurred check_4bf38e4a815f_38 e :=
  event_iff check_4bf38e4a815f_38 e
example : tests check_4bf38e4a815f_38 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十三条（节选）　水土保持规划分为总体规划和专项规划，专项规划应当服从总体规划。
正向行为及其限定核对
-/
def check_e236ca883642_13 : Rule :=
  ⟨"水土保持规划分为总体规划和专项规划，专项规划", .duty, none, "服从", "总体规划"⟩
theorem rule_e236ca883642_13 (e : Evidence) :
    review check_e236ca883642_13 e = .fulfilled ∨ review check_e236ca883642_13 e = .exercised ∨
      review check_e236ca883642_13 e = .prohibited ↔ occurred check_e236ca883642_13 e :=
  event_iff check_e236ca883642_13 e
example : tests check_e236ca883642_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第十一条（节选）　编制水资源规划应当进行水资源综合考察、科学论证、全面评估。
正向行为及其限定核对
-/
def check_2a384ddce6c1_11 : Rule :=
  ⟨"编制水资源规划", .duty, none, "进行", "水资源综合考察、科学论证、全面评估"⟩
theorem rule_2a384ddce6c1_11 (e : Evidence) :
    review check_2a384ddce6c1_11 e = .fulfilled ∨ review check_2a384ddce6c1_11 e = .exercised ∨
      review check_2a384ddce6c1_11 e = .prohibited ↔ occurred check_2a384ddce6c1_11 e :=
  event_iff check_2a384ddce6c1_11 e
example : tests check_2a384ddce6c1_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第八条（节选）　消费者应当提高自我保护意识，
正向行为及其限定核对
-/
def check_eb986fca3ed3_8 : Rule :=
  ⟨"消费者", .duty, none, "提高", "自我保护意识"⟩
theorem rule_eb986fca3ed3_8 (e : Evidence) :
    review check_eb986fca3ed3_8 e = .fulfilled ∨ review check_eb986fca3ed3_8 e = .exercised ∨
      review check_eb986fca3ed3_8 e = .prohibited ↔ occurred check_eb986fca3ed3_8 e :=
  event_iff check_eb986fca3ed3_8 e
example : tests check_eb986fca3ed3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二十九条（节选）　经营者提供可选择性服务应当事先征得消费者同意。
正向行为及其限定核对
-/
def check_eb986fca3ed3_29 : Rule :=
  ⟨"经营者提供可选择性服务", .duty, (some "事先"), "征得", "消费者同意"⟩
theorem rule_eb986fca3ed3_29 (e : Evidence) :
    review check_eb986fca3ed3_29 e = .fulfilled ∨ review check_eb986fca3ed3_29 e = .exercised ∨
      review check_eb986fca3ed3_29 e = .prohibited ↔ occurred check_eb986fca3ed3_29 e :=
  event_iff check_eb986fca3ed3_29 e
example : tests check_eb986fca3ed3_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第四十条（节选）　电力部门应当保障畜禽养殖以及畜禽养殖污染防治设施运行的电力供应，
正向行为及其限定核对
-/
def check_ba9b2324490a_40 : Rule :=
  ⟨"电力部门", .duty, none, "保障", "畜禽养殖以及畜禽养殖污染防治设施运行的电力供应"⟩
theorem rule_ba9b2324490a_40 (e : Evidence) :
    review check_ba9b2324490a_40 e = .fulfilled ∨ review check_ba9b2324490a_40 e = .exercised ∨
      review check_ba9b2324490a_40 e = .prohibited ↔ occurred check_ba9b2324490a_40 e :=
  event_iff check_ba9b2324490a_40 e
example : tests check_ba9b2324490a_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十一条（节选）　已批准的设计方案如需更改矿山安全卫生设施，必须征得原参加的劳动行政主管部门和工会的同意。
正向行为及其限定核对
-/
def check_6dd67b2d6b66_11 : Rule :=
  ⟨"已批准的设计方案如需更改矿山安全卫生设施，", .duty, none, "征得", "原参加的劳动行政主管部门和工会的同意"⟩
theorem rule_6dd67b2d6b66_11 (e : Evidence) :
    review check_6dd67b2d6b66_11 e = .fulfilled ∨ review check_6dd67b2d6b66_11 e = .exercised ∨
      review check_6dd67b2d6b66_11 e = .prohibited ↔ occurred check_6dd67b2d6b66_11 e :=
  event_iff check_6dd67b2d6b66_11 e
example : tests check_6dd67b2d6b66_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第三条（节选）　科普工作应当贯彻政府主导、全社会参与、长期、稳定、有效发展的方针，
正向行为及其限定核对
-/
def check_e2d48b415f45_3 : Rule :=
  ⟨"科普工作", .duty, none, "贯彻", "政府主导、全社会参与、长期、稳定、有效发展的方针"⟩
theorem rule_e2d48b415f45_3 (e : Evidence) :
    review check_e2d48b415f45_3 e = .fulfilled ∨ review check_e2d48b415f45_3 e = .exercised ∨
      review check_e2d48b415f45_3 e = .prohibited ↔ occurred check_e2d48b415f45_3 e :=
  event_iff check_e2d48b415f45_3 e
example : tests check_e2d48b415f45_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第八条（节选）　全社会都应当尊重劳动、尊重知识、尊重人才、尊重创造，
正向行为及其限定核对
-/
def check_54079843570b_8 : Rule :=
  ⟨"全社会都", .duty, none, "尊重", "劳动、尊重知识、尊重人才、尊重创造"⟩
theorem rule_54079843570b_8 (e : Evidence) :
    review check_54079843570b_8 e = .fulfilled ∨ review check_54079843570b_8 e = .exercised ∨
      review check_54079843570b_8 e = .prohibited ↔ occurred check_54079843570b_8 e :=
  event_iff check_54079843570b_8 e
example : tests check_54079843570b_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第七条（节选）　县、乡、村（居）民委员会和社区等应当设立老年人协会或者其他老年人组织。
正向行为及其限定核对
-/
def check_d526e8aaf9ea_7 : Rule :=
  ⟨"县、乡、村（居）民委员会和社区等", .duty, none, "设立", "老年人协会或者其他老年人组织"⟩
theorem rule_d526e8aaf9ea_7 (e : Evidence) :
    review check_d526e8aaf9ea_7 e = .fulfilled ∨ review check_d526e8aaf9ea_7 e = .exercised ∨
      review check_d526e8aaf9ea_7 e = .prohibited ↔ occurred check_d526e8aaf9ea_7 e :=
  event_iff check_d526e8aaf9ea_7 e
example : tests check_d526e8aaf9ea_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第十七条（节选）　开展非物质文化遗产的调查和实物征集等活动时，应当征得被调查对象同意，
正向行为及其限定核对
-/
def check_2f78473c90f6_17 : Rule :=
  ⟨"开展非物质文化遗产的调查和实物征集等活动时，", .duty, none, "征得", "被调查对象同意"⟩
theorem rule_2f78473c90f6_17 (e : Evidence) :
    review check_2f78473c90f6_17 e = .fulfilled ∨ review check_2f78473c90f6_17 e = .exercised ∨
      review check_2f78473c90f6_17 e = .prohibited ↔ occurred check_2f78473c90f6_17 e :=
  event_iff check_2f78473c90f6_17 e
example : tests check_2f78473c90f6_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第三十七条（节选）　各类媒体应当宣传非物质文化遗产保护工作，
正向行为及其限定核对
-/
def check_2f78473c90f6_37 : Rule :=
  ⟨"各类媒体", .duty, none, "宣传", "非物质文化遗产保护工作"⟩
theorem rule_2f78473c90f6_37 (e : Evidence) :
    review check_2f78473c90f6_37 e = .fulfilled ∨ review check_2f78473c90f6_37 e = .exercised ∨
      review check_2f78473c90f6_37 e = .prohibited ↔ occurred check_2f78473c90f6_37 e :=
  event_iff check_2f78473c90f6_37 e
example : tests check_2f78473c90f6_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十四条（节选）　石油、电力等企业应当保障抗旱救灾所需的能源供应。
正向行为及其限定核对
-/
def check_cc96109000b4_34 : Rule :=
  ⟨"石油、电力等企业", .duty, none, "保障", "抗旱救灾所需的能源供应"⟩
theorem rule_cc96109000b4_34 (e : Evidence) :
    review check_cc96109000b4_34 e = .fulfilled ∨ review check_cc96109000b4_34 e = .exercised ∨
      review check_cc96109000b4_34 e = .prohibited ↔ occurred check_cc96109000b4_34 e :=
  event_iff check_cc96109000b4_34 e
example : tests check_cc96109000b4_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第三条（节选）　南北山绿化应当尊重自然、顺应自然、保护自然，
正向行为及其限定核对
-/
def check_c480ad08e44b_3 : Rule :=
  ⟨"南北山绿化", .duty, none, "尊重", "自然、顺应自然、保护自然"⟩
theorem rule_c480ad08e44b_3 (e : Evidence) :
    review check_c480ad08e44b_3 e = .fulfilled ∨ review check_c480ad08e44b_3 e = .exercised ∨
      review check_c480ad08e44b_3 e = .prohibited ↔ occurred check_c480ad08e44b_3 e :=
  event_iff check_c480ad08e44b_3 e
example : tests check_c480ad08e44b_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第十九条（节选）　教育督导可以采取经常性督导、专项督导和综合督导等方式。
可选行为及其限定核对
-/
def check_23ef6a56e9fa_19 : Rule :=
  ⟨"教育督导", .option, none, "采取", "经常性督导、专项督导和综合督导等方式"⟩
theorem rule_23ef6a56e9fa_19 (e : Evidence) :
    review check_23ef6a56e9fa_19 e = .fulfilled ∨ review check_23ef6a56e9fa_19 e = .exercised ∨
      review check_23ef6a56e9fa_19 e = .prohibited ↔ occurred check_23ef6a56e9fa_19 e :=
  event_iff check_23ef6a56e9fa_19 e
example : tests check_23ef6a56e9fa_19 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第十八条（节选）　经营活动应当体现社会效益和经济效益并重。
正向行为及其限定核对
-/
def check_b62d991f8e76_18 : Rule :=
  ⟨"经营活动", .duty, none, "体现", "社会效益和经济效益并重"⟩
theorem rule_b62d991f8e76_18 (e : Evidence) :
    review check_b62d991f8e76_18 e = .fulfilled ∨ review check_b62d991f8e76_18 e = .exercised ∨
      review check_b62d991f8e76_18 e = .prohibited ↔ occurred check_b62d991f8e76_18 e :=
  event_iff check_b62d991f8e76_18 e
example : tests check_b62d991f8e76_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三十三条（节选）　歌舞娱乐场所及兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所，应当安装节目录音录像设备，
正向行为及其限定核对
-/
def check_b62d991f8e76_33 : Rule :=
  ⟨"歌舞娱乐场所及兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所，", .duty, none, "安装", "节目录音录像设备"⟩
theorem rule_b62d991f8e76_33 (e : Evidence) :
    review check_b62d991f8e76_33 e = .fulfilled ∨ review check_b62d991f8e76_33 e = .exercised ∨
      review check_b62d991f8e76_33 e = .prohibited ↔ occurred check_b62d991f8e76_33 e :=
  event_iff check_b62d991f8e76_33 e
example : tests check_b62d991f8e76_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三十九条（节选）　从事音像制品批发、零售、出租的单位或者个人，不得经营非音像出版单位出版的音像制品或者非音像复制单位复制的音像制品，
禁止行为与对象同案核对
-/
def check_b62d991f8e76_39 : Rule :=
  ⟨"从事音像制品批发、零售、出租的单位或者个人，", .ban, none, "经营", "非音像出版单位出版的音像制品或者非音像复制单位复制的音像制品"⟩
theorem rule_b62d991f8e76_39 (e : Evidence) :
    review check_b62d991f8e76_39 e = .fulfilled ∨ review check_b62d991f8e76_39 e = .exercised ∨
      review check_b62d991f8e76_39 e = .prohibited ↔ occurred check_b62d991f8e76_39 e :=
  event_iff check_b62d991f8e76_39 e
example : tests check_b62d991f8e76_39 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十条（节选）　建设工程不得破坏文物保护单位的历史风貌，
禁止行为与对象同案核对
-/
def check_51bd77633b37_20 : Rule :=
  ⟨"建设工程", .ban, none, "破坏", "文物保护单位的历史风貌"⟩
theorem rule_51bd77633b37_20 (e : Evidence) :
    review check_51bd77633b37_20 e = .fulfilled ∨ review check_51bd77633b37_20 e = .exercised ∨
      review check_51bd77633b37_20 e = .prohibited ↔ occurred check_51bd77633b37_20 e :=
  event_iff check_51bd77633b37_20 e
example : tests check_51bd77633b37_20 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第九条（节选）　从事无线电业务的单位和个人应当自觉遵守国家法律法规，
正向行为及其限定核对
-/
def check_0bb85db506d1_9 : Rule :=
  ⟨"从事无线电业务的单位和个人", .duty, (some "自觉"), "遵守", "国家法律法规"⟩
theorem rule_0bb85db506d1_9 (e : Evidence) :
    review check_0bb85db506d1_9 e = .fulfilled ∨ review check_0bb85db506d1_9 e = .exercised ∨
      review check_0bb85db506d1_9 e = .prohibited ↔ occurred check_0bb85db506d1_9 e :=
  event_iff check_0bb85db506d1_9 e
example : tests check_0bb85db506d1_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第十九条（节选）　提名候选人时应当填写村民委员会主任、副主任、委员候选人提名表。
正向行为及其限定核对
-/
def check_86caae73d734_19 : Rule :=
  ⟨"提名候选人时", .duty, none, "填写", "村民委员会主任、副主任、委员候选人提名表"⟩
theorem rule_86caae73d734_19 (e : Evidence) :
    review check_86caae73d734_19 e = .fulfilled ∨ review check_86caae73d734_19 e = .exercised ∨
      review check_86caae73d734_19 e = .prohibited ↔ occurred check_86caae73d734_19 e :=
  event_iff check_86caae73d734_19 e
example : tests check_86caae73d734_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第四条（节选）　各族群众必须维护祖国统一、加强民族团结、旗帜鲜明反对分裂，
正向行为及其限定核对
-/
def check_a8e2555458c8_4 : Rule :=
  ⟨"各族群众", .duty, none, "维护", "祖国统一、加强民族团结、旗帜鲜明反对分裂"⟩
theorem rule_a8e2555458c8_4 (e : Evidence) :
    review check_a8e2555458c8_4 e = .fulfilled ∨ review check_a8e2555458c8_4 e = .exercised ∨
      review check_a8e2555458c8_4 e = .prohibited ↔ occurred check_a8e2555458c8_4 e :=
  event_iff check_a8e2555458c8_4 e
example : tests check_a8e2555458c8_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十五条（节选）　宗教团体、宗教院校、宗教活动场所应当开展民族团结进步和国家意识、公民意识、法治意识宣传教育，
正向行为及其限定核对
-/
def check_a8e2555458c8_25 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", .duty, none, "开展", "民族团结进步和国家意识、公民意识、法治意识宣传教育"⟩
theorem rule_a8e2555458c8_25 (e : Evidence) :
    review check_a8e2555458c8_25 e = .fulfilled ∨ review check_a8e2555458c8_25 e = .exercised ∨
      review check_a8e2555458c8_25 e = .prohibited ↔ occurred check_a8e2555458c8_25 e :=
  event_iff check_a8e2555458c8_25 e
example : tests check_a8e2555458c8_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十八条（节选）　公共场所、公用设施以及公共服务行业的招牌、广告、告示、标志牌等应当使用国家通用语言文字，
正向行为及其限定核对
-/
def check_a8e2555458c8_28 : Rule :=
  ⟨"公共场所、公用设施以及公共服务行业的招牌、广告、告示、标志牌等", .duty, none, "使用", "国家通用语言文字"⟩
theorem rule_a8e2555458c8_28 (e : Evidence) :
    review check_a8e2555458c8_28 e = .fulfilled ∨ review check_a8e2555458c8_28 e = .exercised ∨
      review check_a8e2555458c8_28 e = .prohibited ↔ occurred check_a8e2555458c8_28 e :=
  event_iff check_a8e2555458c8_28 e
example : tests check_a8e2555458c8_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第十条（节选）　对由此造成的损失,应当给予补偿或者依法采取其他补救措施。
正向行为及其限定核对
-/
def check_655d09f74285_10 : Rule :=
  ⟨"对由此造成的损失,", .duty, none, "给予", "补偿或者依法采取其他补救措施"⟩
theorem rule_655d09f74285_10 (e : Evidence) :
    review check_655d09f74285_10 e = .fulfilled ∨ review check_655d09f74285_10 e = .exercised ∨
      review check_655d09f74285_10 e = .prohibited ↔ occurred check_655d09f74285_10 e :=
  event_iff check_655d09f74285_10 e
example : tests check_655d09f74285_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三十四条（节选）　气候可行性论证，应当使用气象主管机构提供的气象资料或者经自治区气象主管机构审查认可的气象资料。
正向行为及其限定核对
-/
def check_94a51d5fa0e1_34 : Rule :=
  ⟨"气候可行性论证，", .duty, none, "使用", "气象主管机构提供的气象资料或者经自治区气象主管机构审查认可的气象资料"⟩
theorem rule_94a51d5fa0e1_34 (e : Evidence) :
    review check_94a51d5fa0e1_34 e = .fulfilled ∨ review check_94a51d5fa0e1_34 e = .exercised ∨
      review check_94a51d5fa0e1_34 e = .prohibited ↔ occurred check_94a51d5fa0e1_34 e :=
  event_iff check_94a51d5fa0e1_34 e
example : tests check_94a51d5fa0e1_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第二十三条（节选）　实施人工影响天气作业的组织必须具备自治区气象主管机构规定的条件，
正向行为及其限定核对
-/
def check_dab0a617fa17_23 : Rule :=
  ⟨"实施人工影响天气作业的组织", .duty, none, "具备", "自治区气象主管机构规定的条件"⟩
theorem rule_dab0a617fa17_23 (e : Evidence) :
    review check_dab0a617fa17_23 e = .fulfilled ∨ review check_dab0a617fa17_23 e = .exercised ∨
      review check_dab0a617fa17_23 e = .prohibited ↔ occurred check_dab0a617fa17_23 e :=
  event_iff check_dab0a617fa17_23 e
example : tests check_dab0a617fa17_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第二十八条（节选）　进行工程建设项目大气环境影响评价，应当使用符合国家气象技术标准的气象资料。
正向行为及其限定核对
-/
def check_dab0a617fa17_28 : Rule :=
  ⟨"进行工程建设项目大气环境影响评价，", .duty, none, "使用", "符合国家气象技术标准的气象资料"⟩
theorem rule_dab0a617fa17_28 (e : Evidence) :
    review check_dab0a617fa17_28 e = .fulfilled ∨ review check_dab0a617fa17_28 e = .exercised ∨
      review check_dab0a617fa17_28 e = .prohibited ↔ occurred check_dab0a617fa17_28 e :=
  event_iff check_dab0a617fa17_28 e
example : tests check_dab0a617fa17_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第八条（节选）　兴建（含新建、改建和扩建）水利工程应当服从流域规划和区域规划。
正向行为及其限定核对
-/
def check_f40b13485c62_8 : Rule :=
  ⟨"兴建（含新建、改建和扩建）水利工程", .duty, none, "服从", "流域规划和区域规划"⟩
theorem rule_f40b13485c62_8 (e : Evidence) :
    review check_f40b13485c62_8 e = .fulfilled ∨ review check_f40b13485c62_8 e = .exercised ∨
      review check_f40b13485c62_8 e = .prohibited ↔ occurred check_f40b13485c62_8 e :=
  event_iff check_f40b13485c62_8 e
example : tests check_f40b13485c62_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第二十四条（节选）　污水集中处理设施应当具备相应的处理能力，
正向行为及其限定核对
-/
def check_1b3607fc53e0_24 : Rule :=
  ⟨"污水集中处理设施", .duty, none, "具备", "相应的处理能力"⟩
theorem rule_1b3607fc53e0_24 (e : Evidence) :
    review check_1b3607fc53e0_24 e = .fulfilled ∨ review check_1b3607fc53e0_24 e = .exercised ∨
      review check_1b3607fc53e0_24 e = .prohibited ↔ occurred check_1b3607fc53e0_24 e :=
  event_iff check_1b3607fc53e0_24 e
example : tests check_1b3607fc53e0_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第四条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_b60c080c7ac0_4 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_b60c080c7ac0_4 (e : Evidence) :
    review check_b60c080c7ac0_4 e = .fulfilled ∨ review check_b60c080c7ac0_4 e = .exercised ∨
      review check_b60c080c7ac0_4 e = .prohibited ↔ occurred check_b60c080c7ac0_4 e :=
  event_iff check_b60c080c7ac0_4 e
example : tests check_b60c080c7ac0_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第三十九条（节选）　湿地的保护、修复和管理情况，应当纳入领导干部自然资源资产离任审计。
正向行为及其限定核对
-/
def check_78fb7a790ec8_39 : Rule :=
  ⟨"湿地的保护、修复和管理情况，", .duty, none, "纳入", "领导干部自然资源资产离任审计"⟩
theorem rule_78fb7a790ec8_39 (e : Evidence) :
    review check_78fb7a790ec8_39 e = .fulfilled ∨ review check_78fb7a790ec8_39 e = .exercised ∨
      review check_78fb7a790ec8_39 e = .prohibited ↔ occurred check_78fb7a790ec8_39 e :=
  event_iff check_78fb7a790ec8_39 e
example : tests check_78fb7a790ec8_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第二十三条（节选）　自治区人民政府体育、生态环境等主管部门以及山峰所在地县（区、市）、乡（镇）人民政府应当做好登山活动环境保护的宣传教育，
正向行为及其限定核对
-/
def check_f134837770a5_23 : Rule :=
  ⟨"自治区人民政府体育、生态环境等主管部门以及山峰所在地县（区、市）、乡（镇）人民政府", .duty, none, "做好", "登山活动环境保护的宣传教育"⟩
theorem rule_f134837770a5_23 (e : Evidence) :
    review check_f134837770a5_23 e = .fulfilled ∨ review check_f134837770a5_23 e = .exercised ∨
      review check_f134837770a5_23 e = .prohibited ↔ occurred check_f134837770a5_23 e :=
  event_iff check_f134837770a5_23 e
example : tests check_f134837770a5_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第二十六条（节选）　登山活动发起单位、登山团队应当保护山峰、营地和路线的环境卫生，
正向行为及其限定核对
-/
def check_f134837770a5_26 : Rule :=
  ⟨"登山活动发起单位、登山团队", .duty, none, "保护", "山峰、营地和路线的环境卫生"⟩
theorem rule_f134837770a5_26 (e : Evidence) :
    review check_f134837770a5_26 e = .fulfilled ∨ review check_f134837770a5_26 e = .exercised ∨
      review check_f134837770a5_26 e = .prohibited ↔ occurred check_f134837770a5_26 e :=
  event_iff check_f134837770a5_26 e
example : tests check_f134837770a5_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四条（节选）　各级人民政府对矿产资源的勘查、开发应当实行统一规划、合理布局、综合勘查、合理开采和综合利用的方针。
正向行为及其限定核对
-/
def check_94352a7cabee_4 : Rule :=
  ⟨"各级人民政府对矿产资源的勘查、开发", .duty, none, "实行", "统一规划、合理布局、综合勘查、合理开采和综合利用的方针"⟩
theorem rule_94352a7cabee_4 (e : Evidence) :
    review check_94352a7cabee_4 e = .fulfilled ∨ review check_94352a7cabee_4 e = .exercised ∨
      review check_94352a7cabee_4 e = .prohibited ↔ occurred check_94352a7cabee_4 e :=
  event_iff check_94352a7cabee_4 e
example : tests check_94352a7cabee_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_53969ad9ee78_5 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_53969ad9ee78_5 (e : Evidence) :
    review check_53969ad9ee78_5 e = .fulfilled ∨ review check_53969ad9ee78_5 e = .exercised ∨
      review check_53969ad9ee78_5 e = .prohibited ↔ occurred check_53969ad9ee78_5 e :=
  event_iff check_53969ad9ee78_5 e
example : tests check_53969ad9ee78_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_53969ad9ee78_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_53969ad9ee78_6 (e : Evidence) :
    review check_53969ad9ee78_6 e = .fulfilled ∨ review check_53969ad9ee78_6 e = .exercised ∨
      review check_53969ad9ee78_6 e = .prohibited ↔ occurred check_53969ad9ee78_6 e :=
  event_iff check_53969ad9ee78_6 e
example : tests check_53969ad9ee78_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第九条（节选）　对在企事业单位民主管理工作中做出突出贡献的职工代表，企事业单位应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_573444d651a1_9 : Rule :=
  ⟨"对在企事业单位民主管理工作中做出突出贡献的职工代表，企事业单位", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_573444d651a1_9 (e : Evidence) :
    review check_573444d651a1_9 e = .fulfilled ∨ review check_573444d651a1_9 e = .exercised ∨
      review check_573444d651a1_9 e = .prohibited ↔ occurred check_573444d651a1_9 e :=
  event_iff check_573444d651a1_9 e
example : tests check_573444d651a1_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第十条（节选）　职工代表应当具备相应的政治素质和议事能力。
正向行为及其限定核对
-/
def check_573444d651a1_10 : Rule :=
  ⟨"职工代表", .duty, none, "具备", "相应的政治素质和议事能力"⟩
theorem rule_573444d651a1_10 (e : Evidence) :
    review check_573444d651a1_10 e = .fulfilled ∨ review check_573444d651a1_10 e = .exercised ∨
      review check_573444d651a1_10 e = .prohibited ↔ occurred check_573444d651a1_10 e :=
  event_iff check_573444d651a1_10 e
example : tests check_573444d651a1_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十六条（节选）　班车客运、包车客运、旅游客运经营者在运营中不得强迫旅客乘车，
禁止行为与对象同案核对
-/
def check_0ee86020247a_26 : Rule :=
  ⟨"班车客运、包车客运、旅游客运经营者在运营中", .ban, none, "强迫", "旅客乘车"⟩
theorem rule_0ee86020247a_26 (e : Evidence) :
    review check_0ee86020247a_26 e = .fulfilled ∨ review check_0ee86020247a_26 e = .exercised ∨
      review check_0ee86020247a_26 e = .prohibited ↔ occurred check_0ee86020247a_26 e :=
  event_iff check_0ee86020247a_26 e
example : tests check_0ee86020247a_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三十七条（节选）　从事道路运输站（场）、机动车维修、机动车驾驶员培训、汽车租赁等道路运输相关业务经营的，应当具备法律、行政法规规定的条件，
正向行为及其限定核对
-/
def check_0ee86020247a_37 : Rule :=
  ⟨"从事道路运输站（场）、机动车维修、机动车驾驶员培训、汽车租赁等道路运输相关业务经营的，", .duty, none, "具备", "法律、行政法规规定的条件"⟩
theorem rule_0ee86020247a_37 (e : Evidence) :
    review check_0ee86020247a_37 e = .fulfilled ∨ review check_0ee86020247a_37 e = .exercised ∨
      review check_0ee86020247a_37 e = .prohibited ↔ occurred check_0ee86020247a_37 e :=
  event_iff check_0ee86020247a_37 e
example : tests check_0ee86020247a_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十六条（节选）　在业务经营中不得妨碍公用通信网的正常运行和通信建设，
禁止行为与对象同案核对
-/
def check_c351da1cef2c_26 : Rule :=
  ⟨"在业务经营中", .ban, none, "妨碍", "公用通信网的正常运行和通信建设"⟩
theorem rule_c351da1cef2c_26 (e : Evidence) :
    review check_c351da1cef2c_26 e = .fulfilled ∨ review check_c351da1cef2c_26 e = .exercised ∨
      review check_c351da1cef2c_26 e = .prohibited ↔ occurred check_c351da1cef2c_26 e :=
  event_iff check_c351da1cef2c_26 e
example : tests check_c351da1cef2c_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
