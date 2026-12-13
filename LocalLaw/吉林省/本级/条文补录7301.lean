import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第二条（节选）　本条例所称保护区是指经国务院批准的、为保护十六座火山锥体而划定的特定区域。
定义的属类与限定语核对
-/
def check_812a4f9f750c_2 : Rule :=
  ⟨"保护区", "经国务院批准的、为保护十六座火山锥体而划定", "特定区域", []⟩
theorem rule_812a4f9f750c_2 (e : Evidence) :
    review check_812a4f9f750c_2 e = .matched ↔ fits check_812a4f9f750c_2 e :=
  matched_iff check_812a4f9f750c_2 e
example : tests check_812a4f9f750c_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第二条（节选）　本条例所称科技企业是指以技术创新为主旨，主要从事科技成果产业化以及技术开发、技术转让、技术咨询、技术服务等活动的企业。
定义的属类与限定语核对
-/
def check_8abb7fa66e9d_2 : Rule :=
  ⟨"科技企业", "以技术创新为主旨，主要从事科技成果产业化以及技术开发、技术转让、技术咨询、技术服务等活动", "企业", []⟩
theorem rule_8abb7fa66e9d_2 (e : Evidence) :
    review check_8abb7fa66e9d_2 e = .matched ↔ fits check_8abb7fa66e9d_2 e :=
  matched_iff check_8abb7fa66e9d_2 e
example : tests check_8abb7fa66e9d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第十九条（节选）　本条例所称全民健身设施，是指公共体育设施和其他向公众开放用于开展全民健身活动的设施。
定义的属类与限定语核对
-/
def check_1924b68527be_19 : Rule :=
  ⟨"全民健身设施", "公共体育设施和其他向公众开放用于开展全民健身活动", "设施", []⟩
theorem rule_1924b68527be_19 (e : Evidence) :
    review check_1924b68527be_19 e = .matched ↔ fits check_1924b68527be_19 e :=
  matched_iff check_1924b68527be_19 e
example : tests check_1924b68527be_19 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二条（节选）　本条例所称农民专业合作社，是指在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
定义的属类与限定语核对
-/
def check_9b3e29d2d188_2 : Rule :=
  ⟨"农民专业合作社", "在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理", "互助性经济组织", []⟩
theorem rule_9b3e29d2d188_2 (e : Evidence) :
    review check_9b3e29d2d188_2 e = .matched ↔ fits check_9b3e29d2d188_2 e :=
  matched_iff check_9b3e29d2d188_2 e
example : tests check_9b3e29d2d188_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第二条（节选）　本条例所称劳动保障监察是指劳动保障主管部门依法对用人单位、就业中介服务机构遵守劳动保障法律、法规的情况进行监督检查，并对违反劳动保障法律、法规的行为依法作出处理的行政执法活动。
定义的属类与限定语核对
-/
def check_83574a9fca6b_2 : Rule :=
  ⟨"劳动保障监察", "劳动保障主管部门依法对用人单位、就业中介服务机构遵守劳动保障法律、法规的情况进行监督检查，并对违反劳动保障法律、法规的行为依法作出处理", "行政执法活动", []⟩
theorem rule_83574a9fca6b_2 (e : Evidence) :
    review check_83574a9fca6b_2 e = .matched ↔ fits check_83574a9fca6b_2 e :=
  matched_iff check_83574a9fca6b_2 e
example : tests check_83574a9fca6b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三条（节选）　本条例所称博物馆，是指以教育、研究和欣赏为目的，收藏、保护并向公众展示人类活动和自然环境的见证物，经登记管理机关依法登记的非营利组织。
定义的属类与限定语核对
-/
def check_c585ace03d55_3 : Rule :=
  ⟨"博物馆", "以教育、研究和欣赏为目的，收藏、保护并向公众展示人类活动和自然环境的见证物，经登记管理机关依法登记", "非营利组织", []⟩
theorem rule_c585ace03d55_3 (e : Evidence) :
    review check_c585ace03d55_3 e = .matched ↔ fits check_c585ace03d55_3 e :=
  matched_iff check_c585ace03d55_3 e
example : tests check_c585ace03d55_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第三条（节选）　本条例所称热生产企业是指为热经营企业提供热能的单位。
定义的属类与限定语核对
-/
def check_1e8b5130c80e_3 : Rule :=
  ⟨"热生产企业", "为热经营企业提供热能", "单位", []⟩
theorem rule_1e8b5130c80e_3 (e : Evidence) :
    review check_1e8b5130c80e_3 e = .matched ↔ fits check_1e8b5130c80e_3 e :=
  matched_iff check_1e8b5130c80e_3 e
example : tests check_1e8b5130c80e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第三条（节选）　本条例所称学前教育机构是指对三周岁以上六周岁以下儿童实施保育和教育活动的机构。
定义的属类与限定语核对
-/
def check_fa9cb7ce2361_3 : Rule :=
  ⟨"学前教育机构", "对三周岁以上六周岁以下儿童实施保育和教育活动", "机构", []⟩
theorem rule_fa9cb7ce2361_3 (e : Evidence) :
    review check_fa9cb7ce2361_3 e = .matched ↔ fits check_fa9cb7ce2361_3 e :=
  matched_iff check_fa9cb7ce2361_3 e
example : tests check_fa9cb7ce2361_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第五十九条（节选）　本条例所称普惠性民办学前教育机构，是指面向大众，以非营利为目的，按照政府指导价收取费用的民办学前教育机构。
定义的属类与限定语核对
-/
def check_fa9cb7ce2361_59 : Rule :=
  ⟨"普惠性民办学前教育机构", "面向大众，以非营利为目的，按照政府指导价收取费用", "民办学前教育机构", []⟩
theorem rule_fa9cb7ce2361_59 (e : Evidence) :
    review check_fa9cb7ce2361_59 e = .matched ↔ fits check_fa9cb7ce2361_59 e :=
  matched_iff check_fa9cb7ce2361_59 e
example : tests check_fa9cb7ce2361_59 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三条（节选）　本条例所称志愿服务是指志愿者及志愿服务组织不以获取报酬为目的，利用自己的时间、技能和资源等，自愿为国家、社会和他人提供服务的公益性行为。
定义的属类与限定语核对
-/
def check_00447b73b3b8_3 : Rule :=
  ⟨"志愿服务", "志愿者及志愿服务组织不以获取报酬为目的，利用自己的时间、技能和资源等，自愿为国家、社会和他人提供服务", "公益性行为", []⟩
theorem rule_00447b73b3b8_3 (e : Evidence) :
    review check_00447b73b3b8_3 e = .matched ↔ fits check_00447b73b3b8_3 e :=
  matched_iff check_00447b73b3b8_3 e
example : tests check_00447b73b3b8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三条（节选）　本条例所称村镇规划区，是指村镇建成区和因村镇建设及发展需要实行规划控制的区域。
定义的属类与限定语核对
-/
def check_19385eb33238_3 : Rule :=
  ⟨"村镇规划区", "村镇建成区和因村镇建设及发展需要实行规划控制", "区域", []⟩
theorem rule_19385eb33238_3 (e : Evidence) :
    review check_19385eb33238_3 e = .matched ↔ fits check_19385eb33238_3 e :=
  matched_iff check_19385eb33238_3 e
example : tests check_19385eb33238_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第四十九条（节选）　本条例所称机场管理机构，是指负责机场安全和运营管理的吉林省民航机场集团公司。
定义的属类与限定语核对
-/
def check_91b31d7a41ce_49 : Rule :=
  ⟨"机场管理机构", "负责机场安全和运营管理", "吉林省民航机场集团公司", []⟩
theorem rule_91b31d7a41ce_49 (e : Evidence) :
    review check_91b31d7a41ce_49 e = .matched ↔ fits check_91b31d7a41ce_49 e :=
  matched_iff check_91b31d7a41ce_49 e
example : tests check_91b31d7a41ce_49 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二条（节选）　本条例所称老年人是指六十周岁以上的公民。
定义的属类与限定语核对
-/
def check_d20e77ef9e0b_2 : Rule :=
  ⟨"老年人", "六十周岁以上", "公民", []⟩
theorem rule_d20e77ef9e0b_2 (e : Evidence) :
    review check_d20e77ef9e0b_2 e = .matched ↔ fits check_d20e77ef9e0b_2 e :=
  matched_iff check_d20e77ef9e0b_2 e
example : tests check_d20e77ef9e0b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第二条（节选）　本条例所称职业教育学校（以下称学校），是指本省行政区域内各类主体依法举办的中等职业学校、高等职业学校和开展职业教育的普通本科高等学校。
定义的属类与限定语核对
-/
def check_0cf2fb8e93ea_2 : Rule :=
  ⟨"职业教育学校（以下称学校）", "本省行政区域内各类主体依法举办的中等职业学校、高等职业学校和开展职业教育", "普通本科高等学校", []⟩
theorem rule_0cf2fb8e93ea_2 (e : Evidence) :
    review check_0cf2fb8e93ea_2 e = .matched ↔ fits check_0cf2fb8e93ea_2 e :=
  matched_iff check_0cf2fb8e93ea_2 e
example : tests check_0cf2fb8e93ea_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第五十条（节选）　本条例所称铁路监督管理机构，是指国家铁路行业监督管理部门设立的负责本省行政区域内铁路安全监督管理工作的地区铁路监督管理机构。
定义的属类与限定语核对
-/
def check_72b5d14dd88c_50 : Rule :=
  ⟨"铁路监督管理机构", "国家铁路行业监督管理部门设立的负责本省行政区域内铁路安全监督管理工作", "地区铁路监督管理机构", []⟩
theorem rule_72b5d14dd88c_50 (e : Evidence) :
    review check_72b5d14dd88c_50 e = .matched ↔ fits check_72b5d14dd88c_50 e :=
  matched_iff check_72b5d14dd88c_50 e
example : tests check_72b5d14dd88c_50 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
