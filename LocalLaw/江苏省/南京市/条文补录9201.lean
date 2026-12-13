import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第二条（节选）　本条例所称企业国有资产，是指国家对企业各种形式的出资所形成的权益。
术语与末尾属类同一对象核对
-/
def check_7eb19cb50f17_2 : Rule :=
  ⟨"企业国有资产", "国家对企业各种形式的出资所形成", "权益", none⟩
theorem rule_7eb19cb50f17_2 (e : Evidence) :
    positive (review check_7eb19cb50f17_2 e) ↔ confirmed check_7eb19cb50f17_2 e :=
  positive_iff check_7eb19cb50f17_2 e
example : tests check_7eb19cb50f17_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第八十四条（节选）　（二）业主，是指登记在不动产登记簿中的权利人或者房屋买卖合同上记载的物业买受人；
分项释义同一对象核对
-/
def check_0d36b2fd5de1_84 : Rule :=
  ⟨"业主", "登记在不动产登记簿中的权利人或者房屋买卖合同上记载", "物业买受人", none⟩
theorem rule_0d36b2fd5de1_84 (e : Evidence) :
    positive (review check_0d36b2fd5de1_84 e) ↔ confirmed check_0d36b2fd5de1_84 e :=
  positive_iff check_0d36b2fd5de1_84 e
example : tests check_0d36b2fd5de1_84 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三条（节选）　本条例所称住房公积金是指在职职工及其所在单位按照职工工资的一定比例逐月缴存，具有保障性和互助性的长期住房储金。
术语与末尾属类同一对象核对
-/
def check_3bb4f3e4859a_3 : Rule :=
  ⟨"住房公积金", "在职职工及其所在单位按照职工工资的一定比例逐月缴存，具有保障性和互助性", "长期住房储金", none⟩
theorem rule_3bb4f3e4859a_3 (e : Evidence) :
    positive (review check_3bb4f3e4859a_3 e) ↔ confirmed check_3bb4f3e4859a_3 e :=
  positive_iff check_3bb4f3e4859a_3 e
example : tests check_3bb4f3e4859a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第五十五条（节选）　（二）用水，是指用户根据生活、生产或者其他活动需要而直接使用供水的行为；
分项释义同一对象核对
-/
def check_489c86034bc0_55 : Rule :=
  ⟨"用水", "用户根据生活、生产或者其他活动需要而直接使用供水", "行为", none⟩
theorem rule_489c86034bc0_55 (e : Evidence) :
    positive (review check_489c86034bc0_55 e) ↔ confirmed check_489c86034bc0_55 e :=
  positive_iff check_489c86034bc0_55 e
example : tests check_489c86034bc0_55 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三条（节选）　本条例所称的技术转移是指关于制造产品、应用工艺或者提供服务的系统知识从技术供给方向技术需求方的转移。
术语与末尾属类同一对象核对
-/
def check_69fd8b4c0f87_3 : Rule :=
  ⟨"技术转移", "关于制造产品、应用工艺或者提供服务的系统知识从技术供给方向技术需求方", "转移", none⟩
theorem rule_69fd8b4c0f87_3 (e : Evidence) :
    positive (review check_69fd8b4c0f87_3 e) ↔ confirmed check_69fd8b4c0f87_3 e :=
  positive_iff check_69fd8b4c0f87_3 e
example : tests check_69fd8b4c0f87_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第二条（节选）　公路路政管理，是指县级以上人民政府交通行政主管部门依法为保护公路、公路用地、公路设施（以下统称公路路产），控制公路两侧建设，促进公路事业发展所进行的行政管理。
术语与末尾属类同一对象核对
-/
def check_62b28c224f87_2 : Rule :=
  ⟨"公路路政管理", "县级以上人民政府交通行政主管部门依法为保护公路、公路用地、公路设施（以下统称公路路产），控制公路两侧建设，促进公路事业发展所进行", "行政管理", none⟩
theorem rule_62b28c224f87_2 (e : Evidence) :
    positive (review check_62b28c224f87_2 e) ↔ confirmed check_62b28c224f87_2 e :=
  positive_iff check_62b28c224f87_2 e
example : tests check_62b28c224f87_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三十二条（节选）　本条例所称历史地名是指中华人民共和国成立以前形成的具有历史文化价值和纪念意义的地名。
术语与末尾属类同一对象核对
-/
def check_607306b04582_32 : Rule :=
  ⟨"历史地名", "中华人民共和国成立以前形成的具有历史文化价值和纪念意义", "地名", none⟩
theorem rule_607306b04582_32 (e : Evidence) :
    positive (review check_607306b04582_32 e) ↔ confirmed check_607306b04582_32 e :=
  positive_iff check_607306b04582_32 e
example : tests check_607306b04582_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第六十三条（节选）　（一）生产经营单位，是指从事生产经营活动的企业、个体工商户以及其他能够独立承担民事责任的经营性组织；
分项释义同一对象核对
-/
def check_6ccc1caf355f_63 : Rule :=
  ⟨"生产经营单位", "从事生产经营活动的企业、个体工商户以及其他能够独立承担民事责任", "经营性组织", none⟩
theorem rule_6ccc1caf355f_63 (e : Evidence) :
    positive (review check_6ccc1caf355f_63 e) ↔ confirmed check_6ccc1caf355f_63 e :=
  positive_iff check_6ccc1caf355f_63 e
example : tests check_6ccc1caf355f_63 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第五十四条（节选）　（一）排水，是指向排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水、污水的行为；
分项释义同一对象核对
-/
def check_6c0d80ebec7c_54 : Rule :=
  ⟨"排水", "向排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水、污水", "行为", none⟩
theorem rule_6c0d80ebec7c_54 (e : Evidence) :
    positive (review check_6c0d80ebec7c_54 e) ↔ confirmed check_6c0d80ebec7c_54 e :=
  positive_iff check_6c0d80ebec7c_54 e
example : tests check_6c0d80ebec7c_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第四十七条（节选）　（一）中型水库，是指总库容一亿立方米以下，一千万立方米以上的水库。
分项释义同一对象核对
-/
def check_92795730f937_47 : Rule :=
  ⟨"中型水库", "总库容一亿立方米以下，一千万立方米以上", "水库", none⟩
theorem rule_92795730f937_47 (e : Evidence) :
    positive (review check_92795730f937_47 e) ↔ confirmed check_92795730f937_47 e :=
  positive_iff check_92795730f937_47 e
example : tests check_92795730f937_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体）在经济社会活动中依法履行职责、遵守法定义务、履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_515e0fb155dc_2 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称社会信用主体）在经济社会活动中依法履行职责、遵守法定义务、履行约定义务", "状态", none⟩
theorem rule_515e0fb155dc_2 (e : Evidence) :
    positive (review check_515e0fb155dc_2 e) ↔ confirmed check_515e0fb155dc_2 e :=
  positive_iff check_515e0fb155dc_2 e
example : tests check_515e0fb155dc_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第五十一条（节选）　（一）航道通航条件，是指航道的尺度、通航净空、通航流量、水位、水流等构成航道功能的基本要素；
分项释义同一对象核对
-/
def check_24d951f38b16_51 : Rule :=
  ⟨"航道通航条件", "航道的尺度、通航净空、通航流量、水位、水流等构成航道功能", "基本要素", none⟩
theorem rule_24d951f38b16_51 (e : Evidence) :
    positive (review check_24d951f38b16_51 e) ↔ confirmed check_24d951f38b16_51 e :=
  positive_iff check_24d951f38b16_51 e
example : tests check_24d951f38b16_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
