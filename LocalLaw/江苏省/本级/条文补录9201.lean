import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第三条（节选）　本条例所称人力资源市场，是指通过求职者求职、用人单位招聘以及人力资源服务机构提供人力资源服务等活动，实现人力资源有效配置的机制。
术语与末尾属类同一对象核对
-/
def check_4ca68e2d3199_3 : Rule :=
  ⟨"人力资源市场", "通过求职者求职、用人单位招聘以及人力资源服务机构提供人力资源服务等活动，实现人力资源有效配置", "机制", none⟩
theorem rule_4ca68e2d3199_3 (e : Evidence) :
    positive (review check_4ca68e2d3199_3 e) ↔ confirmed check_4ca68e2d3199_3 e :=
  positive_iff check_4ca68e2d3199_3 e
example : tests check_4ca68e2d3199_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第四十一条（节选）　本条例所称危及人身财产安全的农业机械，是指对人身财产安全可能造成损害的农业机械，包括拖拉机、联合收割机、机动植保机械、机动脱粒机、饲料粉碎机、插秧机、铡草机、微耕机等。
释义及其明列示例核对
-/
def check_911b9463b56c_41 : Rule :=
  ⟨"危及人身财产安全的农业机械", "对人身财产安全可能造成损害", "农业机械", some "拖拉机、联合收割机、机动植保机械、机动脱粒机、饲料粉碎机、插秧机、铡草机、微耕机等"⟩
theorem rule_911b9463b56c_41 (e : Evidence) :
    positive (review check_911b9463b56c_41 e) ↔ confirmed check_911b9463b56c_41 e :=
  positive_iff check_911b9463b56c_41 e
example : tests check_911b9463b56c_41 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第五十三条（节选）　本条例所称难以更新的地下水，是指与大气降水和地表水体没有密切水力联系，无法补给或者补给非常缓慢的地下水。
术语与末尾属类同一对象核对
-/
def check_3aa230e66e8c_53 : Rule :=
  ⟨"难以更新的地下水", "与大气降水和地表水体没有密切水力联系，无法补给或者补给非常缓慢", "地下水", none⟩
theorem rule_3aa230e66e8c_53 (e : Evidence) :
    positive (review check_3aa230e66e8c_53 e) ↔ confirmed check_3aa230e66e8c_53 e :=
  positive_iff check_3aa230e66e8c_53 e
example : tests check_3aa230e66e8c_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第二十八条（节选）　房屋租赁，是指房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金的行为。
术语与末尾属类同一对象核对
-/
def check_6f9de4c4238f_28 : Rule :=
  ⟨"房屋租赁", "房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金", "行为", none⟩
theorem rule_6f9de4c4238f_28 (e : Evidence) :
    positive (review check_6f9de4c4238f_28 e) ↔ confirmed check_6f9de4c4238f_28 e :=
  positive_iff check_6f9de4c4238f_28 e
example : tests check_6f9de4c4238f_28 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第二条（节选）　本条例所称工会劳动法律监督，是指工会对用人单位遵守劳动法律法规、保障劳动者合法权益情况进行的监督。
术语与末尾属类同一对象核对
-/
def check_9ceba6c05c3d_2 : Rule :=
  ⟨"工会劳动法律监督", "工会对用人单位遵守劳动法律法规、保障劳动者合法权益情况进行", "监督", none⟩
theorem rule_9ceba6c05c3d_2 (e : Evidence) :
    positive (review check_9ceba6c05c3d_2 e) ↔ confirmed check_9ceba6c05c3d_2 e :=
  positive_iff check_9ceba6c05c3d_2 e
example : tests check_9ceba6c05c3d_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第三十一条（节选）　本条例所称综合档案馆，是指按行政区划或者历史时期设置的，收集和管理所辖范围内多种门类档案的档案馆。
术语与末尾属类同一对象核对
-/
def check_65364a9ef3d4_31 : Rule :=
  ⟨"综合档案馆", "按行政区划或者历史时期设置的，收集和管理所辖范围内多种门类档案", "档案馆", none⟩
theorem rule_65364a9ef3d4_31 (e : Evidence) :
    positive (review check_65364a9ef3d4_31 e) ↔ confirmed check_65364a9ef3d4_31 e :=
  positive_iff check_65364a9ef3d4_31 e
example : tests check_65364a9ef3d4_31 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第三条（节选）　本条例所称气象灾害，是指热带气旋（含台风）、暴雨（雪）、雷电、寒潮、大风、干旱、大雾、高温、低温、龙卷风、冰雹、霜冻、连阴雨等灾害性天气气候造成的灾害。
术语与末尾属类同一对象核对
-/
def check_4eaed6f18972_3 : Rule :=
  ⟨"气象灾害", "热带气旋（含台风）、暴雨（雪）、雷电、寒潮、大风、干旱、大雾、高温、低温、龙卷风、冰雹、霜冻、连阴雨等灾害性天气气候造成", "灾害", none⟩
theorem rule_4eaed6f18972_3 (e : Evidence) :
    positive (review check_4eaed6f18972_3 e) ↔ confirmed check_4eaed6f18972_3 e :=
  positive_iff check_4eaed6f18972_3 e
example : tests check_4eaed6f18972_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第五十二条（节选）　（一）渔业港口布局规划，是指根据渔业生产情况确定的全省渔业港口分布规划。
分项释义同一对象核对
-/
def check_8b440ac3f355_52 : Rule :=
  ⟨"渔业港口布局规划", "根据渔业生产情况确定", "全省渔业港口分布规划", none⟩
theorem rule_8b440ac3f355_52 (e : Evidence) :
    positive (review check_8b440ac3f355_52 e) ↔ confirmed check_8b440ac3f355_52 e :=
  positive_iff check_8b440ac3f355_52 e
example : tests check_8b440ac3f355_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第六十四条（节选）　可中断负荷，指在市场激励机制下，用户自愿与电网企业协商签订经济合同（协议），提供不影响用电安全的可中断供电的电力负荷；
术语与末尾属类同一对象核对
-/
def check_f19cabe5c762_64 : Rule :=
  ⟨"可中断负荷", "在市场激励机制下，用户自愿与电网企业协商签订经济合同（协议），提供不影响用电安全的可中断供电", "电力负荷", none⟩
theorem rule_f19cabe5c762_64 (e : Evidence) :
    positive (review check_f19cabe5c762_64 e) ↔ confirmed check_f19cabe5c762_64 e :=
  positive_iff check_f19cabe5c762_64 e
example : tests check_f19cabe5c762_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第六十五条（节选）　发电企业，指从事电力生产的企业；
术语与末尾属类同一对象核对
-/
def check_f19cabe5c762_65 : Rule :=
  ⟨"发电企业", "从事电力生产", "企业", none⟩
theorem rule_f19cabe5c762_65 (e : Evidence) :
    positive (review check_f19cabe5c762_65 e) ↔ confirmed check_f19cabe5c762_65 e :=
  positive_iff check_f19cabe5c762_65 e
example : tests check_f19cabe5c762_65 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中遵守法定义务、履行约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_1e7b9c7ee0a1_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中遵守法定义务、履行约定义务", "状态", none⟩
theorem rule_1e7b9c7ee0a1_3 (e : Evidence) :
    positive (review check_1e7b9c7ee0a1_3 e) ↔ confirmed check_1e7b9c7ee0a1_3 e :=
  positive_iff check_1e7b9c7ee0a1_3 e
example : tests check_1e7b9c7ee0a1_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第四十二条（节选）　（一）电磁辐射污染，是指人类活动产生的超过国家电磁辐射排放标准的非电离辐射。
分项释义同一对象核对
-/
def check_b2882868ba6d_42 : Rule :=
  ⟨"电磁辐射污染", "人类活动产生的超过国家电磁辐射排放标准", "非电离辐射", none⟩
theorem rule_b2882868ba6d_42 (e : Evidence) :
    positive (review check_b2882868ba6d_42 e) ↔ confirmed check_b2882868ba6d_42 e :=
  positive_iff check_b2882868ba6d_42 e
example : tests check_b2882868ba6d_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三条（节选）　本条例所称高速公路，是指符合国家高速公路工程技术标准，经验收合格并向社会公告，专供汽车通行的公路。
术语与末尾属类同一对象核对
-/
def check_c88e4faede7c_3 : Rule :=
  ⟨"高速公路", "符合国家高速公路工程技术标准，经验收合格并向社会公告，专供汽车通行", "公路", none⟩
theorem rule_c88e4faede7c_3 (e : Evidence) :
    positive (review check_c88e4faede7c_3 e) ↔ confirmed check_c88e4faede7c_3 e :=
  positive_iff check_c88e4faede7c_3 e
example : tests check_c88e4faede7c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
