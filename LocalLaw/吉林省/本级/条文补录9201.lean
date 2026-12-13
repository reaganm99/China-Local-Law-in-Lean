import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第七十四条（节选）　（三）失能老年人，是指按照国家规定评估确认的生活不能自理或者不能完全自理的老年人；
分项释义同一对象核对
-/
def check_7b8e5a0b6768_74 : Rule :=
  ⟨"失能老年人", "按照国家规定评估确认的生活不能自理或者不能完全自理", "老年人", none⟩
theorem rule_7b8e5a0b6768_74 (e : Evidence) :
    positive (review check_7b8e5a0b6768_74 e) ↔ confirmed check_7b8e5a0b6768_74 e :=
  positive_iff check_7b8e5a0b6768_74 e
example : tests check_7b8e5a0b6768_74 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二条（节选）　本条例所称农村审计，是指各级农村审计机构对农村集体经济组织及其所属、控股单位的财务收支以及相关经济活动的真实性、合法性、效益性和涉及农民负担的有关事项进行的审计监督。
术语与末尾属类同一对象核对
-/
def check_533c0384460f_2 : Rule :=
  ⟨"农村审计", "各级农村审计机构对农村集体经济组织及其所属、控股单位的财务收支以及相关经济活动的真实性、合法性、效益性和涉及农民负担的有关事项进行", "审计监督", none⟩
theorem rule_533c0384460f_2 (e : Evidence) :
    positive (review check_533c0384460f_2 e) ↔ confirmed check_533c0384460f_2 e :=
  positive_iff check_533c0384460f_2 e
example : tests check_533c0384460f_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第二条（节选）　本条例所称地方志，是指记述特定行政区域内自然、政治、经济、文化和社会的历史与现状的资料性文献，包括地方志书、综合年鉴。
释义及其明列示例核对
-/
def check_c89f8631037f_2 : Rule :=
  ⟨"地方志", "记述特定行政区域内自然、政治、经济、文化和社会的历史与现状", "资料性文献", some "地方志书、综合年鉴"⟩
theorem rule_c89f8631037f_2 (e : Evidence) :
    positive (review check_c89f8631037f_2 e) ↔ confirmed check_c89f8631037f_2 e :=
  positive_iff check_c89f8631037f_2 e
example : tests check_c89f8631037f_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第二条（节选）　本条例所称地方铁路是指地方人民政府监督管理的铁路。
术语与末尾属类同一对象核对
-/
def check_3e23d8a78fae_2 : Rule :=
  ⟨"地方铁路", "地方人民政府监督管理", "铁路", none⟩
theorem rule_3e23d8a78fae_2 (e : Evidence) :
    positive (review check_3e23d8a78fae_2 e) ↔ confirmed check_3e23d8a78fae_2 e :=
  positive_iff check_3e23d8a78fae_2 e
example : tests check_3e23d8a78fae_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第三条（节选）　城市公共汽电车客运，是指在城市内按照规定的线路、站点、时间和价格，为社会公众提供客运服务的经营活动。
术语与末尾属类同一对象核对
-/
def check_4f7b9d5e80c3_3 : Rule :=
  ⟨"城市公共汽电车客运", "在城市内按照规定的线路、站点、时间和价格，为社会公众提供客运服务", "经营活动", none⟩
theorem rule_4f7b9d5e80c3_3 (e : Evidence) :
    positive (review check_4f7b9d5e80c3_3 e) ↔ confirmed check_4f7b9d5e80c3_3 e :=
  positive_iff check_4f7b9d5e80c3_3 e
example : tests check_4f7b9d5e80c3_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三条（节选）　本条例所称多元化解纠纷，是指通过和解、调解、仲裁、行政裁决、行政复议、诉讼等纠纷化解途径，形成合理衔接、协调联动的纠纷化解机制，化解当事人的纠纷。
术语与末尾属类同一对象核对
-/
def check_7e9aa5386f95_3 : Rule :=
  ⟨"多元化解纠纷", "通过和解、调解、仲裁、行政裁决、行政复议、诉讼等纠纷化解途径，形成合理衔接、协调联动的纠纷化解机制，化解当事人", "纠纷", none⟩
theorem rule_7e9aa5386f95_3 (e : Evidence) :
    positive (review check_7e9aa5386f95_3 e) ↔ confirmed check_7e9aa5386f95_3 e :=
  positive_iff check_7e9aa5386f95_3 e
example : tests check_7e9aa5386f95_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二条（节选）　本条例所称散居少数民族，是指本省行政区域内居住在民族自治地方以外的少数民族和居住在民族自治地方但不是实行区域自治的少数民族。
术语与末尾属类同一对象核对
-/
def check_510bd08061f5_2 : Rule :=
  ⟨"散居少数民族", "本省行政区域内居住在民族自治地方以外的少数民族和居住在民族自治地方但不是实行区域自治", "少数民族", none⟩
theorem rule_510bd08061f5_2 (e : Evidence) :
    positive (review check_510bd08061f5_2 e) ↔ confirmed check_510bd08061f5_2 e :=
  positive_iff check_510bd08061f5_2 e
example : tests check_510bd08061f5_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第三条（节选）　本条例所称气象灾害，是指台风、暴雨、暴雪、大风、严寒、沙尘暴、大雾、霾、寒潮、高温、干旱、霜冻、低温冷害、冰冻、雷电和冰雹等所造成的灾害。
术语与末尾属类同一对象核对
-/
def check_fa80754e2ce7_3 : Rule :=
  ⟨"气象灾害", "台风、暴雨、暴雪、大风、严寒、沙尘暴、大雾、霾、寒潮、高温、干旱、霜冻、低温冷害、冰冻、雷电和冰雹等所造成", "灾害", none⟩
theorem rule_fa80754e2ce7_3 (e : Evidence) :
    positive (review check_fa80754e2ce7_3 e) ↔ confirmed check_fa80754e2ce7_3 e :=
  positive_iff check_fa80754e2ce7_3 e
example : tests check_fa80754e2ce7_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二条（节选）　本条例所称河湖长制，是指在相应河湖设立河长、湖长（以下统称河湖长），由河湖长对其责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等管理保护工作予以组织领导、监督协调，督促或者建议政府及相关部门履行法定职责，解决其责任河湖管理保护存在问题的工作机制。
术语与末尾属类同一对象核对
-/
def check_9a0e18412545_2 : Rule :=
  ⟨"河湖长制", "在相应河湖设立河长、湖长（以下统称河湖长），由河湖长对其责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等管理保护工作予以组织领导、监督协调，督促或者建议政府及相关部门履行法定职责，解决其责任河湖管理保护存在问题", "工作机制", none⟩
theorem rule_9a0e18412545_2 (e : Evidence) :
    positive (review check_9a0e18412545_2 e) ↔ confirmed check_9a0e18412545_2 e :=
  positive_iff check_9a0e18412545_2 e
example : tests check_9a0e18412545_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第二条（节选）　本条例所称清真食品，是指符合清真饮食习俗，以清真名义生产、经营的食品。
术语与末尾属类同一对象核对
-/
def check_218f4dce1bfa_2 : Rule :=
  ⟨"清真食品", "符合清真饮食习俗，以清真名义生产、经营", "食品", none⟩
theorem rule_218f4dce1bfa_2 (e : Evidence) :
    positive (review check_218f4dce1bfa_2 e) ↔ confirmed check_218f4dce1bfa_2 e :=
  positive_iff check_218f4dce1bfa_2 e
example : tests check_218f4dce1bfa_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第三条（节选）　本条例所称燃气是指供给生活、生产使用的煤制气、液化石油气、天然气和新型民用燃气等用作燃烧燃料的气体。
术语与末尾属类同一对象核对
-/
def check_9211ee88d043_3 : Rule :=
  ⟨"燃气", "供给生活、生产使用的煤制气、液化石油气、天然气和新型民用燃气等用作燃烧燃料", "气体", none⟩
theorem rule_9211ee88d043_3 (e : Evidence) :
    positive (review check_9211ee88d043_3 e) ↔ confirmed check_9211ee88d043_3 e :=
  positive_iff check_9211ee88d043_3 e
example : tests check_9211ee88d043_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第五十五条（节选）　（一）绿色建筑，是指在全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、适用和高效的使用空间，最大限度地实现人与自然和谐共生的高质量民用建筑。
分项释义同一对象核对
-/
def check_f4c0d6af6ef0_55 : Rule :=
  ⟨"绿色建筑", "在全寿命期内，节约资源、保护环境、减少污染，为人们提供健康、适用和高效的使用空间，最大限度地实现人与自然和谐共生", "高质量民用建筑", none⟩
theorem rule_f4c0d6af6ef0_55 (e : Evidence) :
    positive (review check_f4c0d6af6ef0_55 e) ↔ confirmed check_f4c0d6af6ef0_55 e :=
  positive_iff check_f4c0d6af6ef0_55 e
example : tests check_f4c0d6af6ef0_55 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第三条（节选）　本条例所称行政执法监督，是指上级人民政府对下级人民政府、县级以上人民政府对所属行政执法部门、上级行政执法部门对下级行政执法部门行政执法的监督。
术语与末尾属类同一对象核对
-/
def check_bf93147cfd79_3 : Rule :=
  ⟨"行政执法监督", "上级人民政府对下级人民政府、县级以上人民政府对所属行政执法部门、上级行政执法部门对下级行政执法部门行政执法", "监督", none⟩
theorem rule_bf93147cfd79_3 (e : Evidence) :
    positive (review check_bf93147cfd79_3 e) ↔ confirmed check_bf93147cfd79_3 e :=
  positive_iff check_bf93147cfd79_3 e
example : tests check_bf93147cfd79_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二条（节选）　本规定所称西部地区是指白城市全部，松原市区及前郭县、长岭县、乾安县，四平市的双辽市和省政府指定的扶余县、梨树县、公主岭市、农安县的部分乡镇。
术语与末尾属类同一对象核对
-/
def check_2aea0b61f66b_2 : Rule :=
  ⟨"西部地区", "白城市全部，松原市区及前郭县、长岭县、乾安县，四平市的双辽市和省政府指定的扶余县、梨树县、公主岭市、农安县", "部分乡镇", none⟩
theorem rule_2aea0b61f66b_2 (e : Evidence) :
    positive (review check_2aea0b61f66b_2 e) ↔ confirmed check_2aea0b61f66b_2 e :=
  positive_iff check_2aea0b61f66b_2 e
example : tests check_2aea0b61f66b_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第四条（节选）　本条例所称的国家工作人员，是指在国家机关中从事公务的人员，国有公司、企业、事业单位、人民团体中从事公务的人员和国家机关、国有公司、企业、事业单位委派到非国有公司、企业、事业单位、社会团体从事公务的人员，以及其他依照法律从事公务的人员。
术语与末尾属类同一对象核对
-/
def check_8459f33416d3_4 : Rule :=
  ⟨"国家工作人员", "在国家机关中从事公务的人员，国有公司、企业、事业单位、人民团体中从事公务的人员和国家机关、国有公司、企业、事业单位委派到非国有公司、企业、事业单位、社会团体从事公务的人员，以及其他依照法律从事公务", "人员", none⟩
theorem rule_8459f33416d3_4 (e : Evidence) :
    positive (review check_8459f33416d3_4 e) ↔ confirmed check_8459f33416d3_4 e :=
  positive_iff check_8459f33416d3_4 e
example : tests check_8459f33416d3_4 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第三条（节选）　本条例所称矿泉水是指从地下深处自然涌出或者经人工揭露的、未受污染，含有一定量的矿物盐、微量元素或者二氧化碳的地下矿水。
术语与末尾属类同一对象核对
-/
def check_c29aecaf7aab_3 : Rule :=
  ⟨"矿泉水", "从地下深处自然涌出或者经人工揭露的、未受污染，含有一定量的矿物盐、微量元素或者二氧化碳", "地下矿水", none⟩
theorem rule_c29aecaf7aab_3 (e : Evidence) :
    positive (review check_c29aecaf7aab_3 e) ↔ confirmed check_c29aecaf7aab_3 e :=
  positive_iff check_c29aecaf7aab_3 e
example : tests check_c29aecaf7aab_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
