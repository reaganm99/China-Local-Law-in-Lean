import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第三条（节选）　本条例所称住房公积金，是指在职职工个人及其所在单位按照职工工资一定比例逐月缴存的具有保障性、互助性和强制性的职工个人长期住房储金。
术语与末尾属类同一对象核对
-/
def check_9910a0d76cfa_3 : Rule :=
  ⟨"住房公积金", "在职职工个人及其所在单位按照职工工资一定比例逐月缴存的具有保障性、互助性和强制性", "职工个人长期住房储金", none⟩
theorem rule_9910a0d76cfa_3 (e : Evidence) :
    positive (review check_9910a0d76cfa_3 e) ↔ confirmed check_9910a0d76cfa_3 e :=
  positive_iff check_9910a0d76cfa_3 e
example : tests check_9910a0d76cfa_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第五十条（节选）　本条例所称综合公园是指内容丰富，有相应设施，适合于公众开展各类户外活动的规模较大的绿地。
术语与末尾属类同一对象核对
-/
def check_22daefde6d10_50 : Rule :=
  ⟨"综合公园", "内容丰富，有相应设施，适合于公众开展各类户外活动的规模较大", "绿地", none⟩
theorem rule_22daefde6d10_50 (e : Evidence) :
    positive (review check_22daefde6d10_50 e) ↔ confirmed check_22daefde6d10_50 e :=
  positive_iff check_22daefde6d10_50 e
example : tests check_22daefde6d10_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十九条（节选）　村级组织，是指农村集体经济组织或者代行其职能的村民委员会。
术语与末尾属类同一对象核对
-/
def check_76cfd516c917_59 : Rule :=
  ⟨"村级组织", "农村集体经济组织或者代行其职能", "村民委员会", none⟩
theorem rule_76cfd516c917_59 (e : Evidence) :
    positive (review check_76cfd516c917_59 e) ↔ confirmed check_76cfd516c917_59 e :=
  positive_iff check_76cfd516c917_59 e
example : tests check_76cfd516c917_59 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第三条（节选）　本条例所称城乡建设档案，是指在城乡规划、建设、管理活动中直接形成的，对国家和社会具有保存价值的文字、图纸、图表、声像等纸质、电子文件和其他载体形式的历史记录。
术语与末尾属类同一对象核对
-/
def check_3241ce50f9c9_3 : Rule :=
  ⟨"城乡建设档案", "在城乡规划、建设、管理活动中直接形成的，对国家和社会具有保存价值的文字、图纸、图表、声像等纸质、电子文件和其他载体形式", "历史记录", none⟩
theorem rule_3241ce50f9c9_3 (e : Evidence) :
    positive (review check_3241ce50f9c9_3 e) ↔ confirmed check_3241ce50f9c9_3 e :=
  positive_iff check_3241ce50f9c9_3 e
example : tests check_3241ce50f9c9_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第十三条（节选）　商品房，是指房地产开发企业经批准用于经营而建造的房屋。
术语与末尾属类同一对象核对
-/
def check_e25811167d23_13 : Rule :=
  ⟨"商品房", "房地产开发企业经批准用于经营而建造", "房屋", none⟩
theorem rule_e25811167d23_13 (e : Evidence) :
    positive (review check_e25811167d23_13 e) ↔ confirmed check_e25811167d23_13 e :=
  positive_iff check_e25811167d23_13 e
example : tests check_e25811167d23_13 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第二十五条（节选）　存量房，是指已被购买或者自建并取得所有权证书的房屋。
术语与末尾属类同一对象核对
-/
def check_e25811167d23_25 : Rule :=
  ⟨"存量房", "已被购买或者自建并取得所有权证书", "房屋", none⟩
theorem rule_e25811167d23_25 (e : Evidence) :
    positive (review check_e25811167d23_25 e) ↔ confirmed check_e25811167d23_25 e :=
  positive_iff check_e25811167d23_25 e
example : tests check_e25811167d23_25 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第三十八条（节选）　房屋租赁，是指房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金的行为。
术语与末尾属类同一对象核对
-/
def check_e25811167d23_38 : Rule :=
  ⟨"房屋租赁", "房屋所有权人作为出租人将其房屋出租给承租人使用，由承租人向出租人支付租金", "行为", none⟩
theorem rule_e25811167d23_38 (e : Evidence) :
    positive (review check_e25811167d23_38 e) ↔ confirmed check_e25811167d23_38 e :=
  positive_iff check_e25811167d23_38 e
example : tests check_e25811167d23_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第五十一条（节选）　再生水，是指经过城市污水集中处理设施净化处理，达到国家相关水质标准的非饮用水。
术语与末尾属类同一对象核对
-/
def check_67c417e9b154_51 : Rule :=
  ⟨"再生水", "经过城市污水集中处理设施净化处理，达到国家相关水质标准", "非饮用水", none⟩
theorem rule_67c417e9b154_51 (e : Evidence) :
    positive (review check_67c417e9b154_51 e) ↔ confirmed check_67c417e9b154_51 e :=
  positive_iff check_67c417e9b154_51 e
example : tests check_67c417e9b154_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第八条（节选）　本条例所称学前教育机构是指幼儿园、托儿所、早教中心以及其他对学龄前儿童实施保育和教育的机构。
术语与末尾属类同一对象核对
-/
def check_b700a3725558_8 : Rule :=
  ⟨"学前教育机构", "幼儿园、托儿所、早教中心以及其他对学龄前儿童实施保育和教育", "机构", none⟩
theorem rule_b700a3725558_8 (e : Evidence) :
    positive (review check_b700a3725558_8 e) ↔ confirmed check_b700a3725558_8 e :=
  positive_iff check_b700a3725558_8 e
example : tests check_b700a3725558_8 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第三条（节选）　本条例所称客运出租汽车，是指依法取得营运资格，按照乘客意愿提供客运服务并按照行驶里程、时间计费的巡游出租汽车。
术语与末尾属类同一对象核对
-/
def check_3d90e3285a65_3 : Rule :=
  ⟨"客运出租汽车", "依法取得营运资格，按照乘客意愿提供客运服务并按照行驶里程、时间计费", "巡游出租汽车", none⟩
theorem rule_3d90e3285a65_3 (e : Evidence) :
    positive (review check_3d90e3285a65_3 e) ↔ confirmed check_3d90e3285a65_3 e :=
  positive_iff check_3d90e3285a65_3 e
example : tests check_3d90e3285a65_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第三十八条（节选）　本条例所称雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式，控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
术语与末尾属类同一对象核对
-/
def check_1364724a2e98_38 : Rule :=
  ⟨"雨水年径流总量控制率", "通过自然与人工强化的渗透、滞蓄、净化等方式，控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量", "比值", none⟩
theorem rule_1364724a2e98_38 (e : Evidence) :
    positive (review check_1364724a2e98_38 e) ↔ confirmed check_1364724a2e98_38 e :=
  positive_iff check_1364724a2e98_38 e
example : tests check_1364724a2e98_38 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第二条（节选）　本条例所称生活垃圾分类，是指将生活垃圾按照不同成分、属性、利用价值、对环境的影响以及处理的要求进行分类。
术语与末尾属类同一对象核对
-/
def check_785c70d9d9af_2 : Rule :=
  ⟨"生活垃圾分类", "将生活垃圾按照不同成分、属性、利用价值、对环境的影响以及处理", "要求进行分类", none⟩
theorem rule_785c70d9d9af_2 (e : Evidence) :
    positive (review check_785c70d9d9af_2 e) ↔ confirmed check_785c70d9d9af_2 e :=
  positive_iff check_785c70d9d9af_2 e
example : tests check_785c70d9d9af_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第二十三条（节选）　（一）可回收物，是指适宜回收和可循环再利用的固体废物；
分项释义同一对象核对
-/
def check_785c70d9d9af_23 : Rule :=
  ⟨"可回收物", "适宜回收和可循环再利用", "固体废物", none⟩
theorem rule_785c70d9d9af_23 (e : Evidence) :
    positive (review check_785c70d9d9af_23 e) ↔ confirmed check_785c70d9d9af_23 e :=
  positive_iff check_785c70d9d9af_23 e
example : tests check_785c70d9d9af_23 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二条（节选）　本条例所称科学技术经费投入，是指科学技术研究与开发、科技成果转化与应用、科技服务活动的经费投入。
术语与末尾属类同一对象核对
-/
def check_7aa0757f96b2_2 : Rule :=
  ⟨"科学技术经费投入", "科学技术研究与开发、科技成果转化与应用、科技服务活动", "经费投入", none⟩
theorem rule_7aa0757f96b2_2 (e : Evidence) :
    positive (review check_7aa0757f96b2_2 e) ↔ confirmed check_7aa0757f96b2_2 e :=
  positive_iff check_7aa0757f96b2_2 e
example : tests check_7aa0757f96b2_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十九条（节选）　科技风险投资中介服务，是指为各类科技风险投资活动提供代理、咨询、评估、技术产权交易、信用及投资担保、会计、法律等有偿服务的机构。
术语与末尾属类同一对象核对
-/
def check_4bca7d91571b_29 : Rule :=
  ⟨"科技风险投资中介服务", "为各类科技风险投资活动提供代理、咨询、评估、技术产权交易、信用及投资担保、会计、法律等有偿服务", "机构", none⟩
theorem rule_4bca7d91571b_29 (e : Evidence) :
    positive (review check_4bca7d91571b_29 e) ↔ confirmed check_4bca7d91571b_29 e :=
  positive_iff check_4bca7d91571b_29 e
example : tests check_4bca7d91571b_29 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
