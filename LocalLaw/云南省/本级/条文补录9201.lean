import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第二条（节选）　本办法所称代表议案，是指省人民代表大会会议期间10名以上的省人民代表大会代表联名，向省人民代表大会提出属于省人民代表大会及其常务委员会职权范围内的议事原案。
术语与末尾属类同一对象核对
-/
def check_e9109e2158a0_2 : Rule :=
  ⟨"代表议案", "省人民代表大会会议期间10名以上的省人民代表大会代表联名，向省人民代表大会提出属于省人民代表大会及其常务委员会职权范围内", "议事原案", none⟩
theorem rule_e9109e2158a0_2 (e : Evidence) :
    positive (review check_e9109e2158a0_2 e) ↔ confirmed check_e9109e2158a0_2 e :=
  positive_iff check_e9109e2158a0_2 e
example : tests check_e9109e2158a0_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十九条（节选）　科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果。
术语与末尾属类同一对象核对
-/
def check_063ba18f75c9_39 : Rule :=
  ⟨"科技成果", "通过科学研究与技术开发所产生的具有实用价值", "成果", none⟩
theorem rule_063ba18f75c9_39 (e : Evidence) :
    positive (review check_063ba18f75c9_39 e) ↔ confirmed check_063ba18f75c9_39 e :=
  positive_iff check_063ba18f75c9_39 e
example : tests check_063ba18f75c9_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第四十四条（节选）　信息化，是指充分利用信息技术，开发利用信息资源，促进信息交流和知识共享，提高经济增长质量，推动经济社会发展转型的历史进程。
术语与末尾属类同一对象核对
-/
def check_e153af2ce67c_44 : Rule :=
  ⟨"信息化", "充分利用信息技术，开发利用信息资源，促进信息交流和知识共享，提高经济增长质量，推动经济社会发展转型", "历史进程", none⟩
theorem rule_e153af2ce67c_44 (e : Evidence) :
    positive (review check_e153af2ce67c_44 e) ↔ confirmed check_e153af2ce67c_44 e :=
  positive_iff check_e153af2ce67c_44 e
example : tests check_e153af2ce67c_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第四十七条（节选）　（三）村道是指连接乡（镇）与村、村之间的公路。
分项释义同一对象核对
-/
def check_d68e3d3cfcfe_47 : Rule :=
  ⟨"村道", "连接乡（镇）与村、村之间", "公路", none⟩
theorem rule_d68e3d3cfcfe_47 (e : Evidence) :
    positive (review check_d68e3d3cfcfe_47 e) ↔ confirmed check_d68e3d3cfcfe_47 e :=
  positive_iff check_d68e3d3cfcfe_47 e
example : tests check_d68e3d3cfcfe_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第三条（节选）　本条例所称地热水资源，是指在特定地质条件下形成，赋存于地壳内部25℃以上的地下水。
术语与末尾属类同一对象核对
-/
def check_edc736bcaab6_3 : Rule :=
  ⟨"地热水资源", "在特定地质条件下形成，赋存于地壳内部25℃以上", "地下水", none⟩
theorem rule_edc736bcaab6_3 (e : Evidence) :
    positive (review check_edc736bcaab6_3 e) ↔ confirmed check_edc736bcaab6_3 e :=
  positive_iff check_edc736bcaab6_3 e
example : tests check_edc736bcaab6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二条（节选）　本条例所称少数民族教育，是指在本省行政区域内对少数民族学生和民族地区学生实施的教育。
术语与末尾属类同一对象核对
-/
def check_e0f5dbee46f3_2 : Rule :=
  ⟨"少数民族教育", "在本省行政区域内对少数民族学生和民族地区学生实施", "教育", none⟩
theorem rule_e0f5dbee46f3_2 (e : Evidence) :
    positive (review check_e0f5dbee46f3_2 e) ↔ confirmed check_e0f5dbee46f3_2 e :=
  positive_iff check_e0f5dbee46f3_2 e
example : tests check_e0f5dbee46f3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三条（节选）　中介服务机构，是指从事建设工程监理、工程技术和造价咨询以及招标代理等经营活动的单位。
术语与末尾属类同一对象核对
-/
def check_5ef6de54a6c4_3 : Rule :=
  ⟨"中介服务机构", "从事建设工程监理、工程技术和造价咨询以及招标代理等经营活动", "单位", none⟩
theorem rule_5ef6de54a6c4_3 (e : Evidence) :
    positive (review check_5ef6de54a6c4_3 e) ↔ confirmed check_5ef6de54a6c4_3 e :=
  positive_iff check_5ef6de54a6c4_3 e
example : tests check_5ef6de54a6c4_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第五十六条（节选）　（三）抗震设防标准，是指衡量建筑抗震能力高低的综合尺度，根据抗震设防要求及建（构）筑物使用功能的重要性确定。
分项释义同一对象核对
-/
def check_6f45621a6835_56 : Rule :=
  ⟨"抗震设防标准", "衡量建筑抗震能力高低的综合尺度，根据抗震设防要求及建（构）筑物使用功能", "重要性确定", none⟩
theorem rule_6f45621a6835_56 (e : Evidence) :
    positive (review check_6f45621a6835_56 e) ↔ confirmed check_6f45621a6835_56 e :=
  positive_iff check_6f45621a6835_56 e
example : tests check_6f45621a6835_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务或者约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_646339c1cae0_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务或者约定义务", "状态", none⟩
theorem rule_646339c1cae0_3 (e : Evidence) :
    positive (review check_646339c1cae0_3 e) ↔ confirmed check_646339c1cae0_3 e :=
  positive_iff check_646339c1cae0_3 e
example : tests check_646339c1cae0_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第五十条（节选）　快递，是指在承诺的时限内快速完成的寄递活动。
术语与末尾属类同一对象核对
-/
def check_5332dcce0624_50 : Rule :=
  ⟨"快递", "在承诺的时限内快速完成", "寄递活动", none⟩
theorem rule_5332dcce0624_50 (e : Evidence) :
    positive (review check_5332dcce0624_50 e) ↔ confirmed check_5332dcce0624_50 e :=
  positive_iff check_5332dcce0624_50 e
example : tests check_5332dcce0624_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
