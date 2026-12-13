import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第六十二条（节选）　排放峰值，是指区域温室气体排放的最大值。
术语与末尾属类同一对象核对
-/
def check_ee196aaff2f9_62 : Rule :=
  ⟨"排放峰值", "区域温室气体排放", "最大值", none⟩
theorem rule_ee196aaff2f9_62 (e : Evidence) :
    positive (review check_ee196aaff2f9_62 e) ↔ confirmed check_ee196aaff2f9_62 e :=
  positive_iff check_ee196aaff2f9_62 e
example : tests check_ee196aaff2f9_62 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三条（节选）　本条例所称住房公积金，是指国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存的长期住房储金。
术语与末尾属类同一对象核对
-/
def check_f9e05c0efb2a_3 : Rule :=
  ⟨"住房公积金", "国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工缴存", "长期住房储金", none⟩
theorem rule_f9e05c0efb2a_3 (e : Evidence) :
    positive (review check_f9e05c0efb2a_3 e) ↔ confirmed check_f9e05c0efb2a_3 e :=
  positive_iff check_f9e05c0efb2a_3 e
example : tests check_f9e05c0efb2a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第六十条（节选）　贸易结算水表，是指用户与城市供水企业之间作为结算依据的水表。
术语与末尾属类同一对象核对
-/
def check_76fc65901529_60 : Rule :=
  ⟨"贸易结算水表", "用户与城市供水企业之间作为结算依据", "水表", none⟩
theorem rule_76fc65901529_60 (e : Evidence) :
    positive (review check_76fc65901529_60 e) ↔ confirmed check_76fc65901529_60 e :=
  positive_iff check_76fc65901529_60 e
example : tests check_76fc65901529_60 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第二条（节选）　本条例所称工会劳动法律监督，是指工会依法对各类企业、个体经济组织、民办非企业单位以及与劳动者建立了劳动关系的机关、团体、事业单位（以下称用人单位）遵守劳动法律、法规和规章情况进行的有组织的群众监督。
术语与末尾属类同一对象核对
-/
def check_e02a24ca1f51_2 : Rule :=
  ⟨"工会劳动法律监督", "工会依法对各类企业、个体经济组织、民办非企业单位以及与劳动者建立了劳动关系的机关、团体、事业单位（以下称用人单位）遵守劳动法律、法规和规章情况进行的有组织", "群众监督", none⟩
theorem rule_e02a24ca1f51_2 (e : Evidence) :
    positive (review check_e02a24ca1f51_2 e) ↔ confirmed check_e02a24ca1f51_2 e :=
  positive_iff check_e02a24ca1f51_2 e
example : tests check_e02a24ca1f51_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二条（节选）　本条例所称科学技术投入，是指对科学技术研究开发、科学技术成果转化、科学技术服务、科学技术基础条件与设施建设、科学技术普及和奖励等有关科学技术发展的资金投入。
术语与末尾属类同一对象核对
-/
def check_6314b74d9d4b_2 : Rule :=
  ⟨"科学技术投入", "对科学技术研究开发、科学技术成果转化、科学技术服务、科学技术基础条件与设施建设、科学技术普及和奖励等有关科学技术发展", "资金投入", none⟩
theorem rule_6314b74d9d4b_2 (e : Evidence) :
    positive (review check_6314b74d9d4b_2 e) ↔ confirmed check_6314b74d9d4b_2 e :=
  positive_iff check_6314b74d9d4b_2 e
example : tests check_6314b74d9d4b_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第二条（节选）　本条例所称粉煤灰，是指从燃煤锅炉烟气中收集的粉尘，各种燃煤锅炉产生的灰渣以及燃煤脱硫、脱氮过程中产生的灰渣。
术语与末尾属类同一对象核对
-/
def check_9c8449e245f8_2 : Rule :=
  ⟨"粉煤灰", "从燃煤锅炉烟气中收集的粉尘，各种燃煤锅炉产生的灰渣以及燃煤脱硫、脱氮过程中产生", "灰渣", none⟩
theorem rule_9c8449e245f8_2 (e : Evidence) :
    positive (review check_9c8449e245f8_2 e) ↔ confirmed check_9c8449e245f8_2 e :=
  positive_iff check_9c8449e245f8_2 e
example : tests check_9c8449e245f8_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
