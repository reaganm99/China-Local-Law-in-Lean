import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十四条（节选）　市、县级人民政府应当聚焦企业诉求反映集中的高频次、共性问题，开展重点领域和区域治理；
层级履行核对
-/
def check_1880feb9a82f_34 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "聚焦企业诉求反映集中的高频次、共性问题，开展重点领域和区域治理"⟩
theorem rule_1880feb9a82f_34 (e : Evidence) :
    review check_1880feb9a82f_34 e = .differentLevel ↔
    (e check_1880feb9a82f_34).area = .yes ∧ ∃ k, (e check_1880feb9a82f_34).category = some k ∧
      k ∉ check_1880feb9a82f_34.named := other_level_iff check_1880feb9a82f_34 e
example : tests check_1880feb9a82f_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十三条（节选）　市、县级人民政府应当建立健全陶瓷文化资源非物质文化遗产代表性项目的代表性传承人、工艺美术大师政策扶持机制。
层级履行核对
-/
def check_138f7bc1137a_13 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全陶瓷文化资源非物质文化遗产代表性项目的代表性传承人、工艺美术大师政策扶持机制"⟩
theorem rule_138f7bc1137a_13 (e : Evidence) :
    review check_138f7bc1137a_13 e = .differentLevel ↔
    (e check_138f7bc1137a_13).area = .yes ∧ ∃ k, (e check_138f7bc1137a_13).category = some k ∧
      k ∉ check_138f7bc1137a_13.named := other_level_iff check_138f7bc1137a_13 e
example : tests check_138f7bc1137a_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十六条（节选）　市、县级人民政府应当围绕陶瓷产业链，加强重大项目引进，鼓励企业做大做强，培育互联共生、集约高效的产业链生态，形成产学研用协同联动、大中小企业合理分工、上下游产业配套衔接的产业格局，提升产业链、供应链水平。
层级履行核对
-/
def check_138f7bc1137a_16 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "围绕陶瓷产业链，加强重大项目引进，鼓励企业做大做强，培育互联共生、集约高效的产业链生态，形成产学研用协同联动、大中小企业合理分工、上下游产业配套衔接的产业格局，提升产业链、供应链水平"⟩
theorem rule_138f7bc1137a_16 (e : Evidence) :
    review check_138f7bc1137a_16 e = .differentLevel ↔
    (e check_138f7bc1137a_16).area = .yes ∧ ∃ k, (e check_138f7bc1137a_16).category = some k ∧
      k ∉ check_138f7bc1137a_16.named := other_level_iff check_138f7bc1137a_16 e
example : tests check_138f7bc1137a_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十六条（节选）　市、县级人民政府应当利用本地陶瓷文化资源，发展陶瓷文化创意产业，打造陶瓷中小企业创新服务平台，开发高附加值的陶瓷文化创意产品，提升品牌效应和文化内涵。
层级履行核对
-/
def check_138f7bc1137a_26 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用本地陶瓷文化资源，发展陶瓷文化创意产业，打造陶瓷中小企业创新服务平台，开发高附加值的陶瓷文化创意产品，提升品牌效应和文化内涵"⟩
theorem rule_138f7bc1137a_26 (e : Evidence) :
    review check_138f7bc1137a_26 e = .differentLevel ↔
    (e check_138f7bc1137a_26).area = .yes ∧ ∃ k, (e check_138f7bc1137a_26).category = some k ∧
      k ∉ check_138f7bc1137a_26.named := other_level_iff check_138f7bc1137a_26 e
example : tests check_138f7bc1137a_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第二十七条（节选）　市、县级人民政府应当在城乡规划建设中融入中国北方瓷都文化特色，将陶瓷文化元素应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名，推动陶瓷文化特色小镇、主题公园、特色文化街区建设。
层级履行核对
-/
def check_138f7bc1137a_27 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在城乡规划建设中融入中国北方瓷都文化特色，将陶瓷文化元素应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名，推动陶瓷文化特色小镇、主题公园、特色文化街区建设"⟩
theorem rule_138f7bc1137a_27 (e : Evidence) :
    review check_138f7bc1137a_27 e = .differentLevel ↔
    (e check_138f7bc1137a_27).area = .yes ∧ ∃ k, (e check_138f7bc1137a_27).category = some k ∧
      k ∉ check_138f7bc1137a_27.named := other_level_iff check_138f7bc1137a_27 e
example : tests check_138f7bc1137a_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第三十条（节选）　市、县级人民政府应当制定政策，支持陶瓷产业项目，在资金、用地、用人、用能、主要污染物总量指标等方面给予扶持，优化供给侧结构性改革，助力陶瓷企业降本增效。
层级履行核对
-/
def check_138f7bc1137a_30 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定政策，支持陶瓷产业项目，在资金、用地、用人、用能、主要污染物总量指标等方面给予扶持，优化供给侧结构性改革，助力陶瓷企业降本增效"⟩
theorem rule_138f7bc1137a_30 (e : Evidence) :
    review check_138f7bc1137a_30 e = .differentLevel ↔
    (e check_138f7bc1137a_30).area = .yes ∧ ∃ k, (e check_138f7bc1137a_30).category = some k ∧
      k ∉ check_138f7bc1137a_30.named := other_level_iff check_138f7bc1137a_30 e
example : tests check_138f7bc1137a_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十一条（节选）　市、县级人民政府及其有关部门应当根据不同领域特点、风险等级，采取分类监管措施。
层级履行核对
-/
def check_e0e297951f33_21 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "根据不同领域特点、风险等级，采取分类监管措施"⟩
theorem rule_e0e297951f33_21 (e : Evidence) :
    review check_e0e297951f33_21 e = .differentLevel ↔
    (e check_e0e297951f33_21).area = .yes ∧ ∃ k, (e check_e0e297951f33_21).category = some k ∧
      k ∉ check_e0e297951f33_21.named := other_level_iff check_e0e297951f33_21 e
example : tests check_e0e297951f33_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第八条（节选）　市、县（市）区人民政府负责组织有关部门编制本级科技项目年度计划，并对项目进行管理、指导和服务。
层级职责核对
-/
def check_e5b6c16f48c5_8 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织有关部门编制本级科技项目年度计划，并对项目进行管理、指导和服务"⟩
theorem rule_e5b6c16f48c5_8 (e : Evidence) :
    review check_e5b6c16f48c5_8 e = .differentLevel ↔
    (e check_e5b6c16f48c5_8).area = .yes ∧ ∃ k, (e check_e5b6c16f48c5_8).category = some k ∧
      k ∉ check_e5b6c16f48c5_8.named := other_level_iff check_e5b6c16f48c5_8 e
example : tests check_e5b6c16f48c5_8 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第九条（节选）　市、县（市）区人民政府应当在土地、规划、资金等方面，扶持科技特色产业基地建设。
层级履行核对
-/
def check_e5b6c16f48c5_9 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在土地、规划、资金等方面，扶持科技特色产业基地建设"⟩
theorem rule_e5b6c16f48c5_9 (e : Evidence) :
    review check_e5b6c16f48c5_9 e = .differentLevel ↔
    (e check_e5b6c16f48c5_9).area = .yes ∧ ∃ k, (e check_e5b6c16f48c5_9).category = some k ∧
      k ∉ check_e5b6c16f48c5_9.named := other_level_iff check_e5b6c16f48c5_9 e
example : tests check_e5b6c16f48c5_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四条（节选）　市、县级人民政府应当将全域旅游发展纳入国民经济和社会发展规划及年度计划，以实现全域宜居宜业宜游为目标，加强组织领导，建立和完善综合协调机制，加快旅游基础设施建设，培植旅游精品，开拓旅游市场，改善旅游发展环境，整合旅游资源，完善旅游服务体系，促进旅游业与相关产业的融合协调发展，充分发挥旅游业的引领作用，促进经济转型升级。
层级履行核对
-/
def check_7d91180beef9_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将全域旅游发展纳入国民经济和社会发展规划及年度计划，以实现全域宜居宜业宜游为目标，加强组织领导，建立和完善综合协调机制，加快旅游基础设施建设，培植旅游精品，开拓旅游市场，改善旅游发展环境，整合旅游资源，完善旅游服务体系，促进旅游业与相关产业的融合协调发展，充分发挥旅游业的引领作用，促进经济转型升级"⟩
theorem rule_7d91180beef9_4 (e : Evidence) :
    review check_7d91180beef9_4 e = .differentLevel ↔
    (e check_7d91180beef9_4).area = .yes ∧ ∃ k, (e check_7d91180beef9_4).category = some k ∧
      k ∉ check_7d91180beef9_4.named := other_level_iff check_7d91180beef9_4 e
example : tests check_7d91180beef9_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第十四条（节选）　市、县级人民政府应当根据相关法律、法规建立旅游资源开发经营退出机制，对不按照全域旅游发展规划开发建设和经营，造成旅游资源严重破坏或者长期闲置的，依法收回旅游资源开发经营权。
层级履行核对
-/
def check_7d91180beef9_14 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据相关法律、法规建立旅游资源开发经营退出机制，对不按照全域旅游发展规划开发建设和经营，造成旅游资源严重破坏或者长期闲置的，依法收回旅游资源开发经营权"⟩
theorem rule_7d91180beef9_14 (e : Evidence) :
    review check_7d91180beef9_14 e = .differentLevel ↔
    (e check_7d91180beef9_14).area = .yes ∧ ∃ k, (e check_7d91180beef9_14).category = some k ∧
      k ∉ check_7d91180beef9_14.named := other_level_iff check_7d91180beef9_14 e
example : tests check_7d91180beef9_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十二条（节选）　市、县级人民政府有关部门应当简化行政审批和办理程序，支持和促进旅游业发展。
层级履行核对
-/
def check_7d91180beef9_32 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), false, .duty, "简化行政审批和办理程序，支持和促进旅游业发展"⟩
theorem rule_7d91180beef9_32 (e : Evidence) :
    review check_7d91180beef9_32 e = .differentLevel ↔
    (e check_7d91180beef9_32).area = .yes ∧ ∃ k, (e check_7d91180beef9_32).category = some k ∧
      k ∉ check_7d91180beef9_32.named := other_level_iff check_7d91180beef9_32 e
example : tests check_7d91180beef9_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四十五条（节选）　市、县级人民政府负责本行政区内旅游安全工作，建立健全旅游安全工作责任制；
层级职责核对
-/
def check_7d91180beef9_45 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区内旅游安全工作，建立健全旅游安全工作责任制"⟩
theorem rule_7d91180beef9_45 (e : Evidence) :
    review check_7d91180beef9_45 e = .differentLevel ↔
    (e check_7d91180beef9_45).area = .yes ∧ ∃ k, (e check_7d91180beef9_45).category = some k ∧
      k ∉ check_7d91180beef9_45.named := other_level_iff check_7d91180beef9_45 e
example : tests check_7d91180beef9_45 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第七条（节选）　市、县（市）区人民政府应当对组织、开展全民健身活动成绩显著的单位和个人，给予表彰或者奖励。
层级履行核对
-/
def check_3a09da08384f_7 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对组织、开展全民健身活动成绩显著的单位和个人，给予表彰或者奖励"⟩
theorem rule_3a09da08384f_7 (e : Evidence) :
    review check_3a09da08384f_7 e = .differentLevel ↔
    (e check_3a09da08384f_7).area = .yes ∧ ∃ k, (e check_3a09da08384f_7).category = some k ∧
      k ∉ check_3a09da08384f_7.named := other_level_iff check_3a09da08384f_7 e
example : tests check_3a09da08384f_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第二十一条（节选）　市、县（市、区）人民政府可以规定在重点管理区内禁止遛犬的区域和时间，并设立标识；
层级权限核对
-/
def check_95c68c1d4b17_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "规定在重点管理区内禁止遛犬的区域和时间，并设立标识"⟩
theorem rule_95c68c1d4b17_21 (e : Evidence) :
    review check_95c68c1d4b17_21 e = .differentLevel ↔
    (e check_95c68c1d4b17_21).area = .yes ∧ ∃ k, (e check_95c68c1d4b17_21).category = some k ∧
      k ∉ check_95c68c1d4b17_21.named := other_level_iff check_95c68c1d4b17_21 e
example : tests check_95c68c1d4b17_21 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十七条（节选）　县级人民政府负责依法组织实施县道、乡道建设项目涉及的土地征收、房屋征收、补偿安置、社会保障等工作，办理用地报批手续，组织查处抢栽、抢建行为，落实项目补充耕地任务。
层级职责核对
-/
def check_ac3e881e7463_17 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .assignment, "依法组织实施县道、乡道建设项目涉及的土地征收、房屋征收、补偿安置、社会保障等工作，办理用地报批手续，组织查处抢栽、抢建行为，落实项目补充耕地任务"⟩
theorem rule_ac3e881e7463_17 (e : Evidence) :
    review check_ac3e881e7463_17 e = .differentLevel ↔
    (e check_ac3e881e7463_17).area = .yes ∧ ∃ k, (e check_ac3e881e7463_17).category = some k ∧
      k ∉ check_ac3e881e7463_17.named := other_level_iff check_ac3e881e7463_17 e
example : tests check_ac3e881e7463_17 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第七条（节选）　市、县级人民政府及其有关部门应当通过出版物、展览、广播、电视、互联网等媒介，加强对工业遗产保护的宣传教育，提高公民对工业遗产价值的认知，增强公民的工业遗产保护意识。
层级履行核对
-/
def check_ea45c1d5c9d0_7 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "通过出版物、展览、广播、电视、互联网等媒介，加强对工业遗产保护的宣传教育，提高公民对工业遗产价值的认知，增强公民的工业遗产保护意识"⟩
theorem rule_ea45c1d5c9d0_7 (e : Evidence) :
    review check_ea45c1d5c9d0_7 e = .differentLevel ↔
    (e check_ea45c1d5c9d0_7).area = .yes ∧ ∃ k, (e check_ea45c1d5c9d0_7).category = some k ∧
      k ∉ check_ea45c1d5c9d0_7.named := other_level_iff check_ea45c1d5c9d0_7 e
example : tests check_ea45c1d5c9d0_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第七条（节选）　市、县（市）区人民政府应当多渠道筹措资金，加强文物古迹的修缮工作。
层级履行核对
-/
def check_c63d367dcba8_7 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "多渠道筹措资金，加强文物古迹的修缮工作"⟩
theorem rule_c63d367dcba8_7 (e : Evidence) :
    review check_c63d367dcba8_7 e = .differentLevel ↔
    (e check_c63d367dcba8_7).area = .yes ∧ ∃ k, (e check_c63d367dcba8_7).category = some k ∧
      k ∉ check_c63d367dcba8_7.named := other_level_iff check_c63d367dcba8_7 e
example : tests check_c63d367dcba8_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第二十六条（节选）　市、县级人民政府应当在同级党委的领导下，将业主大会成立率、业主委员会组建率、业主委员会规范运行情况等关键指标纳入民生实事项目；
层级履行核对
-/
def check_25c00395baee_26 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在同级党委的领导下，将业主大会成立率、业主委员会组建率、业主委员会规范运行情况等关键指标纳入民生实事项目"⟩
theorem rule_25c00395baee_26 (e : Evidence) :
    review check_25c00395baee_26 e = .differentLevel ↔
    (e check_25c00395baee_26).area = .yes ∧ ∃ k, (e check_25c00395baee_26).category = some k ∧
      k ∉ check_25c00395baee_26.named := other_level_iff check_25c00395baee_26 e
example : tests check_25c00395baee_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第十九条（节选）　市、县级人民政府应当因地制宜采取消除地质灾害隐患、土地复垦、恢复植被、防治污染等措施，推进绿色矿山建设，加快历史遗留矿山生态环境修复工作，加强对在建和运行中矿山的监督管理，督促采矿权人切实履行矿山污染防治和生态环境修复责任。
层级履行核对
-/
def check_f9474c35c808_19 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "因地制宜采取消除地质灾害隐患、土地复垦、恢复植被、防治污染等措施，推进绿色矿山建设，加快历史遗留矿山生态环境修复工作，加强对在建和运行中矿山的监督管理，督促采矿权人切实履行矿山污染防治和生态环境修复责任"⟩
theorem rule_f9474c35c808_19 (e : Evidence) :
    review check_f9474c35c808_19 e = .differentLevel ↔
    (e check_f9474c35c808_19).area = .yes ∧ ∃ k, (e check_f9474c35c808_19).category = some k ∧
      k ∉ check_f9474c35c808_19.named := other_level_iff check_f9474c35c808_19 e
example : tests check_f9474c35c808_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第三十条（节选）　市、县级人民政府应当根据季节特点、气象规律等，结合企业能源消耗、环保绩效、安全生产、技术装备等因素，实施差异化管控，有针对性地实施精准化、差别化、区域化错峰生产和错峰运输，有效降低污染物排放总量。
层级履行核对
-/
def check_f9474c35c808_30 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据季节特点、气象规律等，结合企业能源消耗、环保绩效、安全生产、技术装备等因素，实施差异化管控，有针对性地实施精准化、差别化、区域化错峰生产和错峰运输，有效降低污染物排放总量"⟩
theorem rule_f9474c35c808_30 (e : Evidence) :
    review check_f9474c35c808_30 e = .differentLevel ↔
    (e check_f9474c35c808_30).area = .yes ∧ ∃ k, (e check_f9474c35c808_30).category = some k ∧
      k ∉ check_f9474c35c808_30.named := other_level_iff check_f9474c35c808_30 e
example : tests check_f9474c35c808_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第三十六条（节选）　市、县级人民政府及其有关部门应当按照规定有序禁止、限制部分塑料制品的生产、销售和使用，积极推广可循环、易回收、可降解的替代产品，规范塑料废弃物回收利用，建立健全长效机制，有力有序有效防治塑料污染。
层级履行核对
-/
def check_f9474c35c808_36 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "按照规定有序禁止、限制部分塑料制品的生产、销售和使用，积极推广可循环、易回收、可降解的替代产品，规范塑料废弃物回收利用，建立健全长效机制，有力有序有效防治塑料污染"⟩
theorem rule_f9474c35c808_36 (e : Evidence) :
    review check_f9474c35c808_36 e = .differentLevel ↔
    (e check_f9474c35c808_36).area = .yes ∧ ∃ k, (e check_f9474c35c808_36).category = some k ∧
      k ∉ check_f9474c35c808_36.named := other_level_iff check_f9474c35c808_36 e
example : tests check_f9474c35c808_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十七条（节选）　市、县级人民政府应当按照国家、省和市有关规定，在行政许可、财政资金和项目支持、公共资源交易、公共服务等方面，根据信用信息和信用评价结果信息，对诚实守信的信用主体采取激励措施，编制守信激励措施清单并公布。
层级履行核对
-/
def check_a34b40b41280_27 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照国家、省和市有关规定，在行政许可、财政资金和项目支持、公共资源交易、公共服务等方面，根据信用信息和信用评价结果信息，对诚实守信的信用主体采取激励措施，编制守信激励措施清单并公布"⟩
theorem rule_a34b40b41280_27 (e : Evidence) :
    review check_a34b40b41280_27 e = .differentLevel ↔
    (e check_a34b40b41280_27).area = .yes ∧ ∃ k, (e check_a34b40b41280_27).category = some k ∧
      k ∉ check_a34b40b41280_27.named := other_level_iff check_a34b40b41280_27 e
example : tests check_a34b40b41280_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第四条（节选）　市、县级人民政府应当成立防灾减灾救灾委员会，统一领导、组织、协调本行政区域内的防灾减灾救灾工作和域外重特大自然灾害的援助工作，监督、考核本级各成员单位及下级防灾减灾救灾委员会履行职责情况。
层级履行核对
-/
def check_bd806be771ec_4 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "成立防灾减灾救灾委员会，统一领导、组织、协调本行政区域内的防灾减灾救灾工作和域外重特大自然灾害的援助工作，监督、考核本级各成员单位及下级防灾减灾救灾委员会履行职责情况"⟩
theorem rule_bd806be771ec_4 (e : Evidence) :
    review check_bd806be771ec_4 e = .differentLevel ↔
    (e check_bd806be771ec_4).area = .yes ∧ ∃ k, (e check_bd806be771ec_4).category = some k ∧
      k ∉ check_bd806be771ec_4.named := other_level_iff check_bd806be771ec_4 e
example : tests check_bd806be771ec_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十四条（节选）　市、县级人民政府应当将应急避难场所的建设纳入城乡规划，根据当地人口数量和分布等情况，利用广场、绿地、公园、人防工程、体育场馆等空旷区域或者其他场所，统筹规划设立应急避难场所，安排其所需的交通、供水、供电、排污等基础设施，规范应急避难场所及其周围指示标志和导引图的设置，并由应急避难场所所属单位做好日常维护管理工作。
层级履行核对
-/
def check_bd806be771ec_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将应急避难场所的建设纳入城乡规划，根据当地人口数量和分布等情况，利用广场、绿地、公园、人防工程、体育场馆等空旷区域或者其他场所，统筹规划设立应急避难场所，安排其所需的交通、供水、供电、排污等基础设施，规范应急避难场所及其周围指示标志和导引图的设置，并由应急避难场所所属单位做好日常维护管理工作"⟩
theorem rule_bd806be771ec_24 (e : Evidence) :
    review check_bd806be771ec_24 e = .differentLevel ↔
    (e check_bd806be771ec_24).area = .yes ∧ ∃ k, (e check_bd806be771ec_24).category = some k ∧
      k ∉ check_bd806be771ec_24.named := other_level_iff check_bd806be771ec_24 e
example : tests check_bd806be771ec_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十九条（节选）　市、县级人民政府应当组织有关部门，根据自然灾害综合风险防治区划图，统筹规划、合理布局自然灾害监测站网。
层级履行核对
-/
def check_bd806be771ec_29 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织有关部门，根据自然灾害综合风险防治区划图，统筹规划、合理布局自然灾害监测站网"⟩
theorem rule_bd806be771ec_29 (e : Evidence) :
    review check_bd806be771ec_29 e = .differentLevel ↔
    (e check_bd806be771ec_29).area = .yes ∧ ∃ k, (e check_bd806be771ec_29).category = some k ∧
      k ∉ check_bd806be771ec_29.named := other_level_iff check_bd806be771ec_29 e
example : tests check_bd806be771ec_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第八条（节选）　市、县（市、区）人民政府应当鼓励、支持和引导有关防震减灾科学技术研究和先进科技成果运用，逐步提高防震减灾科学技术研究和应用经费投入，提高防震减灾工作水平。
层级履行核对
-/
def check_514c960d3cd1_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励、支持和引导有关防震减灾科学技术研究和先进科技成果运用，逐步提高防震减灾科学技术研究和应用经费投入，提高防震减灾工作水平"⟩
theorem rule_514c960d3cd1_8 (e : Evidence) :
    review check_514c960d3cd1_8 e = .differentLevel ↔
    (e check_514c960d3cd1_8).area = .yes ∧ ∃ k, (e check_514c960d3cd1_8).category = some k ∧
      k ∉ check_514c960d3cd1_8.named := other_level_iff check_514c960d3cd1_8 e
example : tests check_514c960d3cd1_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将农村公共建筑工程的抗震设防纳入基本建设管理程序，加强对农村民房建设抗震设防的规划和指导，逐步提高抗震能力。
层级履行核对
-/
def check_514c960d3cd1_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将农村公共建筑工程的抗震设防纳入基本建设管理程序，加强对农村民房建设抗震设防的规划和指导，逐步提高抗震能力"⟩
theorem rule_514c960d3cd1_29 (e : Evidence) :
    review check_514c960d3cd1_29 e = .differentLevel ↔
    (e check_514c960d3cd1_29).area = .yes ∧ ∃ k, (e check_514c960d3cd1_29).category = some k ∧
      k ∉ check_514c960d3cd1_29.named := other_level_iff check_514c960d3cd1_29 e
example : tests check_514c960d3cd1_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建设和完善地震应急指挥场所、抗震救灾现场应急指挥系统、信息报送系统，实现互联互通，资源共享。
层级履行核对
-/
def check_514c960d3cd1_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设和完善地震应急指挥场所、抗震救灾现场应急指挥系统、信息报送系统，实现互联互通，资源共享"⟩
theorem rule_514c960d3cd1_31 (e : Evidence) :
    review check_514c960d3cd1_31 e = .differentLevel ↔
    (e check_514c960d3cd1_31).area = .yes ∧ ∃ k, (e check_514c960d3cd1_31).category = some k ∧
      k ∉ check_514c960d3cd1_31.named := other_level_iff check_514c960d3cd1_31 e
example : tests check_514c960d3cd1_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当根据省人民政府发布的地震预报意见，按照相应的地震应急预案，组织有关部门做好临震应急反应准备工作。
层级履行核对
-/
def check_514c960d3cd1_37 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据省人民政府发布的地震预报意见，按照相应的地震应急预案，组织有关部门做好临震应急反应准备工作"⟩
theorem rule_514c960d3cd1_37 (e : Evidence) :
    review check_514c960d3cd1_37 e = .differentLevel ↔
    (e check_514c960d3cd1_37).area = .yes ∧ ∃ k, (e check_514c960d3cd1_37).category = some k ∧
      k ∉ check_514c960d3cd1_37.named := other_level_iff check_514c960d3cd1_37 e
example : tests check_514c960d3cd1_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第十条（节选）　市、县级人民政府应当采取相应的工程措施或者建设水源涵养林、护岸林和人工湿地等生态保护措施，保护饮用水水源水质。
层级履行核对
-/
def check_481b91635ff2_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取相应的工程措施或者建设水源涵养林、护岸林和人工湿地等生态保护措施，保护饮用水水源水质"⟩
theorem rule_481b91635ff2_10 (e : Evidence) :
    review check_481b91635ff2_10 e = .differentLevel ↔
    (e check_481b91635ff2_10).area = .yes ∧ ∃ k, (e check_481b91635ff2_10).category = some k ∧
      k ∉ check_481b91635ff2_10.named := other_level_iff check_481b91635ff2_10 e
example : tests check_481b91635ff2_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第十二条（节选）　市、县级人民政府应当组织生态环境等部门，对饮用水水源保护区、地下水型饮用水水源的补给区以及供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素，并采取相应的防范措施。
层级履行核对
-/
def check_481b91635ff2_12 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织生态环境等部门，对饮用水水源保护区、地下水型饮用水水源的补给区以及供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素，并采取相应的防范措施"⟩
theorem rule_481b91635ff2_12 (e : Evidence) :
    review check_481b91635ff2_12 e = .differentLevel ↔
    (e check_481b91635ff2_12).area = .yes ∧ ∃ k, (e check_481b91635ff2_12).category = some k ∧
      k ∉ check_481b91635ff2_12.named := other_level_iff check_481b91635ff2_12 e
example : tests check_481b91635ff2_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十二条（节选）　市、县级人民政府应当实行集中式饮用水水源地水环境保护目标责任制和考核评价制度，将目标完成情况作为对本级人民政府有关部门和下一级人民政府及其负责人考核的内容。
层级履行核对
-/
def check_481b91635ff2_22 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "实行集中式饮用水水源地水环境保护目标责任制和考核评价制度，将目标完成情况作为对本级人民政府有关部门和下一级人民政府及其负责人考核的内容"⟩
theorem rule_481b91635ff2_22 (e : Evidence) :
    review check_481b91635ff2_22 e = .differentLevel ↔
    (e check_481b91635ff2_22).area = .yes ∧ ∃ k, (e check_481b91635ff2_22).category = some k ∧
      k ∉ check_481b91635ff2_22.named := other_level_iff check_481b91635ff2_22 e
example : tests check_481b91635ff2_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第三十一条（节选）　市、县级人民政府应当结合实际情况制定专门学校、专门班级运行管理的实施细则，完善专门学校、专门班级的经费、人员、教育场所和设施等方面的保障制度。
层级履行核对
-/
def check_81ba530044de_31 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合实际情况制定专门学校、专门班级运行管理的实施细则，完善专门学校、专门班级的经费、人员、教育场所和设施等方面的保障制度"⟩
theorem rule_81ba530044de_31 (e : Evidence) :
    review check_81ba530044de_31 e = .differentLevel ↔
    (e check_81ba530044de_31).area = .yes ∧ ∃ k, (e check_81ba530044de_31).category = some k ∧
      k ∉ check_81ba530044de_31.named := other_level_iff check_81ba530044de_31 e
example : tests check_81ba530044de_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
