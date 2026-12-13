import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第六十二条（节选）　（三）政府定价，是指价格主管部门或者其他有关部门按照定价权限和范围制定的价格；
分项释义同一对象核对
-/
def check_1a4f310e09fc_62 : Rule :=
  ⟨"政府定价", "价格主管部门或者其他有关部门按照定价权限和范围制定", "价格", none⟩
theorem rule_1a4f310e09fc_62 (e : Evidence) :
    positive (review check_1a4f310e09fc_62 e) ↔ confirmed check_1a4f310e09fc_62 e :=
  positive_iff check_1a4f310e09fc_62 e
example : tests check_1a4f310e09fc_62 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第四十三条（节选）　本条例所称工资,是指用人单位以货币形式支付给劳动者的劳动报酬。
术语与末尾属类同一对象核对
-/
def check_0abbfd823baa_43 : Rule :=
  ⟨"工资,", "用人单位以货币形式支付给劳动者", "劳动报酬", none⟩
theorem rule_0abbfd823baa_43 (e : Evidence) :
    positive (review check_0abbfd823baa_43 e) ↔ confirmed check_0abbfd823baa_43 e :=
  positive_iff check_0abbfd823baa_43 e
example : tests check_0abbfd823baa_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第五十三条（节选）　（四）净收入，是指科技成果转让、许可收入扣除相关税费、单位维护该科技成果的费用，以及交易过程中的评估、鉴定等直接费用后的余额。
分项释义同一对象核对
-/
def check_5ca6a00e416d_53 : Rule :=
  ⟨"净收入", "科技成果转让、许可收入扣除相关税费、单位维护该科技成果的费用，以及交易过程中的评估、鉴定等直接费用后", "余额", none⟩
theorem rule_5ca6a00e416d_53 (e : Evidence) :
    positive (review check_5ca6a00e416d_53 e) ↔ confirmed check_5ca6a00e416d_53 e :=
  positive_iff check_5ca6a00e416d_53 e
example : tests check_5ca6a00e416d_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第八十二条（节选）　养老机构，是指依法办理登记，为老年人提供全日集中食宿、照料和护理服务，床位数在十张以上的机构，包括营利性养老机构和非营利性养老机构。
释义及其明列示例核对
-/
def check_a2b3d4085241_82 : Rule :=
  ⟨"养老机构", "依法办理登记，为老年人提供全日集中食宿、照料和护理服务，床位数在十张以上", "机构", some "营利性养老机构和非营利性养老机构"⟩
theorem rule_a2b3d4085241_82 (e : Evidence) :
    positive (review check_a2b3d4085241_82 e) ↔ confirmed check_a2b3d4085241_82 e :=
  positive_iff check_a2b3d4085241_82 e
example : tests check_a2b3d4085241_82 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第六十六条（节选）　（二）历史文化街区，是指经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域。
分项释义同一对象核对
-/
def check_d3e0ed22b841_66 : Rule :=
  ⟨"历史文化街区", "经省人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", none⟩
theorem rule_d3e0ed22b841_66 (e : Evidence) :
    positive (review check_d3e0ed22b841_66 e) ↔ confirmed check_d3e0ed22b841_66 e :=
  positive_iff check_d3e0ed22b841_66 e
example : tests check_d3e0ed22b841_66 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第三条（节选）　本条例所称的涉案财物价格认定，是指价格认定机构就纪检监察机关、司法机关和行政机关（以下统称为提出机关）在办理案件过程中提出对价格不明或者价格有争议的涉案财物进行价格确认的行为。
术语与末尾属类同一对象核对
-/
def check_9667a1721f6c_3 : Rule :=
  ⟨"涉案财物价格认定", "价格认定机构就纪检监察机关、司法机关和行政机关（以下统称为提出机关）在办理案件过程中提出对价格不明或者价格有争议的涉案财物进行价格确认", "行为", none⟩
theorem rule_9667a1721f6c_3 (e : Evidence) :
    positive (review check_9667a1721f6c_3 e) ↔ confirmed check_9667a1721f6c_3 e :=
  positive_iff check_9667a1721f6c_3 e
example : tests check_9667a1721f6c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第三十一条（节选）　（二）价格认定目的，是指价格认定结论的用途；
分项释义同一对象核对
-/
def check_9667a1721f6c_31 : Rule :=
  ⟨"价格认定目的", "价格认定结论", "用途", none⟩
theorem rule_9667a1721f6c_31 (e : Evidence) :
    positive (review check_9667a1721f6c_31 e) ↔ confirmed check_9667a1721f6c_31 e :=
  positive_iff check_9667a1721f6c_31 e
example : tests check_9667a1721f6c_31 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第二条（节选）　本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_5a07a741cbbe_2 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气和人工煤气等"⟩
theorem rule_5a07a741cbbe_2 (e : Evidence) :
    positive (review check_5a07a741cbbe_2 e) ↔ confirmed check_5a07a741cbbe_2 e :=
  positive_iff check_5a07a741cbbe_2 e
example : tests check_5a07a741cbbe_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二条（节选）　本条例所称石峁遗址是指位于神木市高家堡镇，经国务院公布为全国重点文物保护单位的新石器时代晚期至夏代早期超大型石筑城址。
术语与末尾属类同一对象核对
-/
def check_e26d9d33de57_2 : Rule :=
  ⟨"石峁遗址", "位于神木市高家堡镇，经国务院公布为全国重点文物保护单位", "新石器时代晚期至夏代早期超大型石筑城址", none⟩
theorem rule_e26d9d33de57_2 (e : Evidence) :
    positive (review check_e26d9d33de57_2 e) ↔ confirmed check_e26d9d33de57_2 e :=
  positive_iff check_e26d9d33de57_2 e
example : tests check_e26d9d33de57_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务和约定义务的状况。
术语与末尾属类同一对象核对
-/
def check_4f2315f8572f_2 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务和约定义务", "状况", none⟩
theorem rule_4f2315f8572f_2 (e : Evidence) :
    positive (review check_4f2315f8572f_2 e) ↔ confirmed check_4f2315f8572f_2 e :=
  positive_iff check_4f2315f8572f_2 e
example : tests check_4f2315f8572f_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第六十一条（节选）　（一）能效水平对标，是指企业为提高能效水平，与同行业先进企业能效指标进行对比分析，确定标杆，通过管理和技术措施，达到标杆或更高能效水平的能源管理活动。
分项释义同一对象核对
-/
def check_4c1341e9c87e_61 : Rule :=
  ⟨"能效水平对标", "企业为提高能效水平，与同行业先进企业能效指标进行对比分析，确定标杆，通过管理和技术措施，达到标杆或更高能效水平", "能源管理活动", none⟩
theorem rule_4c1341e9c87e_61 (e : Evidence) :
    positive (review check_4c1341e9c87e_61 e) ↔ confirmed check_4c1341e9c87e_61 e :=
  positive_iff check_4c1341e9c87e_61 e
example : tests check_4c1341e9c87e_61 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三条（节选）　本条例所称行政事业性收费，是指国家机关、事业单位、法律法规授权的组织在实施社会公共事务管理，以及在向公民、法人和其他组织提供特定公共服务过程中，依法向特定对象收取的费用。
术语与末尾属类同一对象核对
-/
def check_3a6329e2eed0_3 : Rule :=
  ⟨"行政事业性收费", "国家机关、事业单位、法律法规授权的组织在实施社会公共事务管理，以及在向公民、法人和其他组织提供特定公共服务过程中，依法向特定对象收取", "费用", none⟩
theorem rule_3a6329e2eed0_3 (e : Evidence) :
    positive (review check_3a6329e2eed0_3 e) ↔ confirmed check_3a6329e2eed0_3 e :=
  positive_iff check_3a6329e2eed0_3 e
example : tests check_3a6329e2eed0_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第四十二条（节选）　（二）食盐批发，是指食盐定点批发企业向其他食盐定点批发企业、零售单位（含个体经营者），以及直接对食品加工企业（含个体工商户）、餐饮、酒店及商业性集中用餐单位等销售食盐的活动。
分项释义同一对象核对
-/
def check_3dbf31db2e1d_42 : Rule :=
  ⟨"食盐批发", "食盐定点批发企业向其他食盐定点批发企业、零售单位（含个体经营者），以及直接对食品加工企业（含个体工商户）、餐饮、酒店及商业性集中用餐单位等销售食盐", "活动", none⟩
theorem rule_3dbf31db2e1d_42 (e : Evidence) :
    positive (review check_3dbf31db2e1d_42 e) ↔ confirmed check_3dbf31db2e1d_42 e :=
  positive_iff check_3dbf31db2e1d_42 e
example : tests check_3dbf31db2e1d_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三条（节选）　本条例所称高新技术产业，是指列入国家和本省高新技术产业规划及高新技术产业化领域指南,具有知识密集、技术密集、创新性、高成长性等特征，能够规模化生产，有利于调整产业结构和转变经济发展方式的产业。
术语与末尾属类同一对象核对
-/
def check_28b65dc24aef_3 : Rule :=
  ⟨"高新技术产业", "列入国家和本省高新技术产业规划及高新技术产业化领域指南,具有知识密集、技术密集、创新性、高成长性等特征，能够规模化生产，有利于调整产业结构和转变经济发展方式", "产业", none⟩
theorem rule_28b65dc24aef_3 (e : Evidence) :
    positive (review check_28b65dc24aef_3 e) ↔ confirmed check_28b65dc24aef_3 e :=
  positive_iff check_28b65dc24aef_3 e
example : tests check_28b65dc24aef_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
