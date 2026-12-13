import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三条（节选）　本条例所称居家养老服务，是指以家庭为基础，以城乡社区（村）为依托，由政府提供基本公共服务，企业事业单位和社会组织提供专业化服务，基层群众性自治组织和志愿者提供公益和互助服务，以满足居家老年人需求的养老服务模式。
术语与末尾属类同一对象核对
-/
def check_d74f3835b931_3 : Rule :=
  ⟨"居家养老服务", "以家庭为基础，以城乡社区（村）为依托，由政府提供基本公共服务，企业事业单位和社会组织提供专业化服务，基层群众性自治组织和志愿者提供公益和互助服务，以满足居家老年人需求", "养老服务模式", none⟩
theorem rule_d74f3835b931_3 (e : Evidence) :
    positive (review check_d74f3835b931_3 e) ↔ confirmed check_d74f3835b931_3 e :=
  positive_iff check_d74f3835b931_3 e
example : tests check_d74f3835b931_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第二十七条（节选）　本条例所称散装水泥，是指不用包装，直接通过专用装备出厂、运输、储存和使用的水泥。
术语与末尾属类同一对象核对
-/
def check_c40d9fef15ef_27 : Rule :=
  ⟨"散装水泥", "不用包装，直接通过专用装备出厂、运输、储存和使用", "水泥", none⟩
theorem rule_c40d9fef15ef_27 (e : Evidence) :
    positive (review check_c40d9fef15ef_27 e) ↔ confirmed check_c40d9fef15ef_27 e :=
  positive_iff check_c40d9fef15ef_27 e
example : tests check_c40d9fef15ef_27 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第二条（节选）　本规定所称华侨投资是指华侨以其个人或其公司、企业及其他经济组织的名义在本省的投资。
术语与末尾属类同一对象核对
-/
def check_00e72ec6a4c3_2 : Rule :=
  ⟨"华侨投资", "华侨以其个人或其公司、企业及其他经济组织的名义在本省", "投资", none⟩
theorem rule_00e72ec6a4c3_2 (e : Evidence) :
    positive (review check_00e72ec6a4c3_2 e) ↔ confirmed check_00e72ec6a4c3_2 e :=
  positive_iff check_00e72ec6a4c3_2 e
example : tests check_00e72ec6a4c3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二条（节选）　本条例所称农业投资，是指国家、集体、个人用于种植业、林业、畜牧业和渔业，以及直接为上述各业服务的水利、农机、气象、农产品加工、农业技术教育、农业科学技术研究和推广的资金。
术语与末尾属类同一对象核对
-/
def check_f9c95c2d7e41_2 : Rule :=
  ⟨"农业投资", "国家、集体、个人用于种植业、林业、畜牧业和渔业，以及直接为上述各业服务的水利、农机、气象、农产品加工、农业技术教育、农业科学技术研究和推广", "资金", none⟩
theorem rule_f9c95c2d7e41_2 (e : Evidence) :
    positive (review check_f9c95c2d7e41_2 e) ↔ confirmed check_f9c95c2d7e41_2 e :=
  positive_iff check_f9c95c2d7e41_2 e
example : tests check_f9c95c2d7e41_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第七十条（节选）　本条例所称城镇供水，指城市、建制镇（乡）所在地的集中供水。
术语与末尾属类同一对象核对
-/
def check_0188c5294eeb_70 : Rule :=
  ⟨"城镇供水", "城市、建制镇（乡）所在地", "集中供水", none⟩
theorem rule_0188c5294eeb_70 (e : Evidence) :
    positive (review check_0188c5294eeb_70 e) ↔ confirmed check_0188c5294eeb_70 e :=
  positive_iff check_0188c5294eeb_70 e
example : tests check_0188c5294eeb_70 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第二条（节选）　本办法所称台湾同胞投资者，是指台湾同胞在台湾地区或者其他国家、地区投资设立的公司、企业、其他经济组织，以及以个人身份来闽投资的台湾同胞。
术语与末尾属类同一对象核对
-/
def check_c72ec35c080a_2 : Rule :=
  ⟨"台湾同胞投资者", "台湾同胞在台湾地区或者其他国家、地区投资设立的公司、企业、其他经济组织，以及以个人身份来闽投资", "台湾同胞", none⟩
theorem rule_c72ec35c080a_2 (e : Evidence) :
    positive (review check_c72ec35c080a_2 e) ↔ confirmed check_c72ec35c080a_2 e :=
  positive_iff check_c72ec35c080a_2 e
example : tests check_c72ec35c080a_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第七十六条（节选）　（一）项目审批部门，是指负责投资项目审批、核准、备案的地方各级人民政府发展改革、经贸部门，负责批准使用财政性资金的货物和服务采购项目、采购方式的地方各级人民政府财政部门以及法律、法规规定履行其他招标项目审批职能的部门。
分项释义同一对象核对
-/
def check_e6718b0a6d5c_76 : Rule :=
  ⟨"项目审批部门", "负责投资项目审批、核准、备案的地方各级人民政府发展改革、经贸部门，负责批准使用财政性资金的货物和服务采购项目、采购方式的地方各级人民政府财政部门以及法律、法规规定履行其他招标项目审批职能", "部门", none⟩
theorem rule_e6718b0a6d5c_76 (e : Evidence) :
    positive (review check_e6718b0a6d5c_76 e) ↔ confirmed check_e6718b0a6d5c_76 e :=
  positive_iff check_e6718b0a6d5c_76 e
example : tests check_e6718b0a6d5c_76 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第三十九条（节选）　（四）狭管效应，是指由于地形对气流的影响，当气流由开阔地带进入狭窄地带时，风速增大，流出狭窄地带时风速减缓的现象。
分项释义同一对象核对
-/
def check_2f2ccac6d2cf_39 : Rule :=
  ⟨"狭管效应", "由于地形对气流的影响，当气流由开阔地带进入狭窄地带时，风速增大，流出狭窄地带时风速减缓", "现象", none⟩
theorem rule_2f2ccac6d2cf_39 (e : Evidence) :
    positive (review check_2f2ccac6d2cf_39 e) ↔ confirmed check_2f2ccac6d2cf_39 e :=
  positive_iff check_2f2ccac6d2cf_39 e
example : tests check_2f2ccac6d2cf_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第三十七条（节选）　本条例所称海岸，是指海洋与陆地交汇地带（海岸带）中，海岸线向陆域侧延伸至临海乡镇、街道行政区划范围内的滨海陆地部分。
术语与末尾属类同一对象核对
-/
def check_2a297d8fe7c6_37 : Rule :=
  ⟨"海岸", "海洋与陆地交汇地带（海岸带）中，海岸线向陆域侧延伸至临海乡镇、街道行政区划范围内", "滨海陆地部分", none⟩
theorem rule_2a297d8fe7c6_37 (e : Evidence) :
    positive (review check_2a297d8fe7c6_37 e) ↔ confirmed check_2a297d8fe7c6_37 e :=
  positive_iff check_2a297d8fe7c6_37 e
example : tests check_2a297d8fe7c6_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第六十二条（节选）　（一）燃气，是指作为燃料使用并符合国家标准的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_1289ae3a3fe4_62 : Rule :=
  ⟨"燃气", "作为燃料使用并符合国家标准", "气体燃料", some "天然气（含煤层气）、液化石油气和人工煤气等"⟩
theorem rule_1289ae3a3fe4_62 (e : Evidence) :
    positive (review check_1289ae3a3fe4_62 e) ↔ confirmed check_1289ae3a3fe4_62 e :=
  positive_iff check_1289ae3a3fe4_62 e
example : tests check_1289ae3a3fe4_62 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第五十四条（节选）　（二）专利导航，是指在宏观决策、产业规划、企业经营和创新活动中，以专利数据为核心融合各类数据资源，分析区域发展定位、产业竞争格局、企业经营决策和技术创新方向，服务创新资源有效配置，提高决策精准度和科学性的新型专利信息应用模式。
分项释义同一对象核对
-/
def check_1a181ee11d8c_54 : Rule :=
  ⟨"专利导航", "在宏观决策、产业规划、企业经营和创新活动中，以专利数据为核心融合各类数据资源，分析区域发展定位、产业竞争格局、企业经营决策和技术创新方向，服务创新资源有效配置，提高决策精准度和科学性", "新型专利信息应用模式", none⟩
theorem rule_1a181ee11d8c_54 (e : Evidence) :
    positive (review check_1a181ee11d8c_54 e) ↔ confirmed check_1a181ee11d8c_54 e :=
  positive_iff check_1a181ee11d8c_54 e
example : tests check_1a181ee11d8c_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第五十一条（节选）　（一）社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在经济社会活动中履行法定义务、约定义务和践行承诺的状态。
分项释义同一对象核对
-/
def check_57dff31da651_51 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织等信用主体，在经济社会活动中履行法定义务、约定义务和践行承诺", "状态", none⟩
theorem rule_57dff31da651_51 (e : Evidence) :
    positive (review check_57dff31da651_51 e) ↔ confirmed check_57dff31da651_51 e :=
  positive_iff check_57dff31da651_51 e
example : tests check_57dff31da651_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第四十五条（节选）　航道，是指本省管辖的沿海港湾和内河中经规划并公布用于通航的水域。
术语与末尾属类同一对象核对
-/
def check_8279be21f511_45 : Rule :=
  ⟨"航道", "本省管辖的沿海港湾和内河中经规划并公布用于通航", "水域", none⟩
theorem rule_8279be21f511_45 (e : Evidence) :
    positive (review check_8279be21f511_45 e) ↔ confirmed check_8279be21f511_45 e :=
  positive_iff check_8279be21f511_45 e
example : tests check_8279be21f511_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
