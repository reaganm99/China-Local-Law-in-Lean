import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第二条（节选）　本办法所称代表议案，是指省人民代表大会十名以上的代表联名，向省人民代表大会提出属于省人民代表大会及其常务委员会职权范围内的议事原案。
术语与末尾属类同一对象核对
-/
def check_e3cb0d9b003f_2 : Rule :=
  ⟨"代表议案", "省人民代表大会十名以上的代表联名，向省人民代表大会提出属于省人民代表大会及其常务委员会职权范围内", "议事原案", none⟩
theorem rule_e3cb0d9b003f_2 (e : Evidence) :
    positive (review check_e3cb0d9b003f_2 e) ↔ confirmed check_e3cb0d9b003f_2 e :=
  positive_iff check_e3cb0d9b003f_2 e
example : tests check_e3cb0d9b003f_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第九条（节选）　本条例所称不良信息，是指对信息主体信用状况构成负面影响的公共信用信息。
术语与末尾属类同一对象核对
-/
def check_9254a041d75b_9 : Rule :=
  ⟨"不良信息", "对信息主体信用状况构成负面影响", "公共信用信息", none⟩
theorem rule_9254a041d75b_9 (e : Evidence) :
    positive (review check_9254a041d75b_9 e) ↔ confirmed check_9254a041d75b_9 e :=
  positive_iff check_9254a041d75b_9 e
example : tests check_9254a041d75b_9 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第五十一条（节选）　（三）集体经营性建设用地入市，是指集体经营性建设用地使用权按照依法、自愿、公平、公正以及与国有建设用地使用权同权同价的原则，以出让、出租、入股等有偿方式发生转移的行为。
分项释义同一对象核对
-/
def check_5d5bd3105c82_51 : Rule :=
  ⟨"集体经营性建设用地入市", "集体经营性建设用地使用权按照依法、自愿、公平、公正以及与国有建设用地使用权同权同价的原则，以出让、出租、入股等有偿方式发生转移", "行为", none⟩
theorem rule_5d5bd3105c82_51 (e : Evidence) :
    positive (review check_5d5bd3105c82_51 e) ↔ confirmed check_5d5bd3105c82_51 e :=
  positive_iff check_5d5bd3105c82_51 e
example : tests check_5d5bd3105c82_51 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第三十九条（节选）　（二）建设用地垦造为农用地，是指对农村地区散乱、废弃、闲置和低效利用的建设用地以及工矿建设用地，通过工程技术措施，改造为农用地的活动。
分项释义同一对象核对
-/
def check_0c33a0f57465_39 : Rule :=
  ⟨"建设用地垦造为农用地", "对农村地区散乱、废弃、闲置和低效利用的建设用地以及工矿建设用地，通过工程技术措施，改造为农用地", "活动", none⟩
theorem rule_0c33a0f57465_39 (e : Evidence) :
    positive (review check_0c33a0f57465_39 e) ↔ confirmed check_0c33a0f57465_39 e :=
  positive_iff check_0c33a0f57465_39 e
example : tests check_0c33a0f57465_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第三条（节选）　本条例所称城市景观风貌，是指由自然山水格局、历史文化遗存、建筑形态与容貌、公共开放空间、街道界面、园林绿化、公共环境艺术品等要素相互协调、有机融合构成的城市形象。
术语与末尾属类同一对象核对
-/
def check_13650b78b3d6_3 : Rule :=
  ⟨"城市景观风貌", "由自然山水格局、历史文化遗存、建筑形态与容貌、公共开放空间、街道界面、园林绿化、公共环境艺术品等要素相互协调、有机融合构成", "城市形象", none⟩
theorem rule_13650b78b3d6_3 (e : Evidence) :
    positive (review check_13650b78b3d6_3 e) ↔ confirmed check_13650b78b3d6_3 e :=
  positive_iff check_13650b78b3d6_3 e
example : tests check_13650b78b3d6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三条（节选）　本条例所称建设工程质量，是指建设工程符合国家、省有关工程质量的法律、法规和技术标准、规范、规程以及设计文件和合同规定的对工程安全、耐久、适用、经济、美观的综合要求。
术语与末尾属类同一对象核对
-/
def check_8ef5f872e704_3 : Rule :=
  ⟨"建设工程质量", "建设工程符合国家、省有关工程质量的法律、法规和技术标准、规范、规程以及设计文件和合同规定的对工程安全、耐久、适用、经济、美观", "综合要求", none⟩
theorem rule_8ef5f872e704_3 (e : Evidence) :
    positive (review check_8ef5f872e704_3 e) ↔ confirmed check_8ef5f872e704_3 e :=
  positive_iff check_8ef5f872e704_3 e
example : tests check_8ef5f872e704_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第四十条（节选）　（一）行政事业性收费，是指国家机关、事业单位、代行政府职能的社会团体和其他组织按照法律、法规和省级以上人民政府及其财政、价格部门规定，经过法定程序批准，在向公民、法人和其他组织提供特定服务过程中按照成本补偿和非盈利性原则收取的费用。
分项释义同一对象核对
-/
def check_bfbeabfd8dc9_40 : Rule :=
  ⟨"行政事业性收费", "国家机关、事业单位、代行政府职能的社会团体和其他组织按照法律、法规和省级以上人民政府及其财政、价格部门规定，经过法定程序批准，在向公民、法人和其他组织提供特定服务过程中按照成本补偿和非盈利性原则收取", "费用", none⟩
theorem rule_bfbeabfd8dc9_40 (e : Evidence) :
    positive (review check_bfbeabfd8dc9_40 e) ↔ confirmed check_bfbeabfd8dc9_40 e :=
  positive_iff check_bfbeabfd8dc9_40 e
example : tests check_bfbeabfd8dc9_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第三十七条（节选）　（一）清洁能源汽车，是指以清洁能源取代汽油、柴油作为动力来源的环保型汽车，包括混合动力汽车、天然气汽车、纯电动汽车、燃料电池汽车等。
释义及其明列示例核对
-/
def check_77ad534b25e0_37 : Rule :=
  ⟨"清洁能源汽车", "以清洁能源取代汽油、柴油作为动力来源", "环保型汽车", some "混合动力汽车、天然气汽车、纯电动汽车、燃料电池汽车等"⟩
theorem rule_77ad534b25e0_37 (e : Evidence) :
    positive (review check_77ad534b25e0_37 e) ↔ confirmed check_77ad534b25e0_37 e :=
  positive_iff check_77ad534b25e0_37 e
example : tests check_77ad534b25e0_37 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第五十四条（节选）　（一）水域，是指河湖临水边界线之间的区域。
分项释义同一对象核对
-/
def check_0f4c5c2f849f_54 : Rule :=
  ⟨"水域", "河湖临水边界线之间", "区域", none⟩
theorem rule_0f4c5c2f849f_54 (e : Evidence) :
    positive (review check_0f4c5c2f849f_54 e) ↔ confirmed check_0f4c5c2f849f_54 e :=
  positive_iff check_0f4c5c2f849f_54 e
example : tests check_0f4c5c2f849f_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第四十八条（节选）　（一）渔港，是指主要为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物、补给渔需物资的人工港口、自然港湾以及综合港的渔业港区，包括陆域、水域、岸线等。
释义及其明列示例核对
-/
def check_2b02537c1054_48 : Rule :=
  ⟨"渔港", "主要为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物、补给渔需物资的人工港口、自然港湾以及综合港", "渔业港区", some "陆域、水域、岸线等"⟩
theorem rule_2b02537c1054_48 (e : Evidence) :
    positive (review check_2b02537c1054_48 e) ↔ confirmed check_2b02537c1054_48 e :=
  positive_iff check_2b02537c1054_48 e
example : tests check_2b02537c1054_48 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第四十八条（节选）　（一）内河一级至七级航道，是指按照国家有关技术标准划定的内河航道。
分项释义同一对象核对
-/
def check_ca370df2a79b_48 : Rule :=
  ⟨"内河一级至七级航道", "按照国家有关技术标准划定", "内河航道", none⟩
theorem rule_ca370df2a79b_48 (e : Evidence) :
    positive (review check_ca370df2a79b_48 e) ↔ confirmed check_ca370df2a79b_48 e :=
  positive_iff check_ca370df2a79b_48 e
example : tests check_ca370df2a79b_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第四十九条（节选）　（一）计量器具，是指能用以直接或者间接测出被测对象量值的装置、仪器仪表、量具和用于统一量值的标准物质，包括计量基准、计量标准和工作计量器具。
释义及其明列示例核对
-/
def check_1bc26374fed5_49 : Rule :=
  ⟨"计量器具", "能用以直接或者间接测出被测对象量值的装置、仪器仪表、量具和用于统一量值", "标准物质", some "计量基准、计量标准和工作计量器具"⟩
theorem rule_1bc26374fed5_49 (e : Evidence) :
    positive (review check_1bc26374fed5_49 e) ↔ confirmed check_1bc26374fed5_49 e :=
  positive_iff check_1bc26374fed5_49 e
example : tests check_1bc26374fed5_49 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第八十二条（节选）　（四）服务质量招标方式，是指通过公开招标，对参加投标的客运经营者的质量信誉情况、经营规模、运力结构和安全保障措施、服务质量承诺、营运方案等因素进行综合评价，择优确定客运经营者的许可方式。
分项释义同一对象核对
-/
def check_d5b278273081_82 : Rule :=
  ⟨"服务质量招标方式", "通过公开招标，对参加投标的客运经营者的质量信誉情况、经营规模、运力结构和安全保障措施、服务质量承诺、营运方案等因素进行综合评价，择优确定客运经营者", "许可方式", none⟩
theorem rule_d5b278273081_82 (e : Evidence) :
    positive (review check_d5b278273081_82 e) ↔ confirmed check_d5b278273081_82 e :=
  positive_iff check_d5b278273081_82 e
example : tests check_d5b278273081_82 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
