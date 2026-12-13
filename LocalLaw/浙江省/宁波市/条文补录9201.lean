import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第十二条（节选）　（五）行业组织负责管理所属中等职业学校，指导本行业的中初级人才培养工作，协助教育部门做好中等职业教育的协调管理工作。
分项释义同一对象核对
-/
def check_a89cd1c9031c_12 : Rule :=
  ⟨"行业组织负责管理所属中等职业学校", "导本行业的中初级人才培养工作，协助教育部门做好中等职业教育", "协调管理工作", none⟩
theorem rule_a89cd1c9031c_12 (e : Evidence) :
    positive (review check_a89cd1c9031c_12 e) ↔ confirmed check_a89cd1c9031c_12 e :=
  positive_iff check_a89cd1c9031c_12 e
example : tests check_a89cd1c9031c_12 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三条（节选）　公共供水，是指城市、镇（乡）公共供水企业和村级水站管理单位（以下统称公共供水单位）以公共供水管道及其附属设施向单位和居民的生活、生产以及其他各项建设提供用水的活动。
术语与末尾属类同一对象核对
-/
def check_6a34b440c0dd_3 : Rule :=
  ⟨"公共供水", "城市、镇（乡）公共供水企业和村级水站管理单位（以下统称公共供水单位）以公共供水管道及其附属设施向单位和居民的生活、生产以及其他各项建设提供用水", "活动", none⟩
theorem rule_6a34b440c0dd_3 (e : Evidence) :
    positive (review check_6a34b440c0dd_3 e) ↔ confirmed check_6a34b440c0dd_3 e :=
  positive_iff check_6a34b440c0dd_3 e
example : tests check_6a34b440c0dd_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第四十二条（节选）　信息系统，是指由计算机、信息网络及其配套的设施、设备构成的，按照一定的应用目标和规则对信息进行存储、传输、处理的运行体系。
术语与末尾属类同一对象核对
-/
def check_ee8ab006d478_42 : Rule :=
  ⟨"信息系统", "由计算机、信息网络及其配套的设施、设备构成的，按照一定的应用目标和规则对信息进行存储、传输、处理", "运行体系", none⟩
theorem rule_ee8ab006d478_42 (e : Evidence) :
    positive (review check_ee8ab006d478_42 e) ↔ confirmed check_ee8ab006d478_42 e :=
  positive_iff check_ee8ab006d478_42 e
example : tests check_ee8ab006d478_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第四十六条（节选）　（四）社会体育指导员，是指不以收取报酬为目的，向公众提供传授运动健身技能、组织健身活动、宣传科学健身知识等服务，并获得技术等级称号的人员。
分项释义同一对象核对
-/
def check_9278970dc434_46 : Rule :=
  ⟨"社会体育指导员", "不以收取报酬为目的，向公众提供传授运动健身技能、组织健身活动、宣传科学健身知识等服务，并获得技术等级称号", "人员", none⟩
theorem rule_9278970dc434_46 (e : Evidence) :
    positive (review check_9278970dc434_46 e) ↔ confirmed check_9278970dc434_46 e :=
  positive_iff check_9278970dc434_46 e
example : tests check_9278970dc434_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第五十二条（节选）　本条例所称流浪犬只，是指未被有效管控、无法现场查明养犬人身份信息的犬只，包括无主、遗弃、走失犬只等。
释义及其明列示例核对
-/
def check_7b35da58f37a_52 : Rule :=
  ⟨"流浪犬只", "未被有效管控、无法现场查明养犬人身份信息", "犬只", some "无主、遗弃、走失犬只等"⟩
theorem rule_7b35da58f37a_52 (e : Evidence) :
    positive (review check_7b35da58f37a_52 e) ↔ confirmed check_7b35da58f37a_52 e :=
  positive_iff check_7b35da58f37a_52 e
example : tests check_7b35da58f37a_52 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《宁波市地理信息资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
原文节选
第三条（节选）　本条例所称地理信息资源，是指地理空间位置信息以及与地理空间位置相关联的自然、经济、社会等地理信息的集合，包括基础地理信息资源和专题地理信息资源。
释义及其明列示例核对
-/
def check_e85c6ecd56fb_3 : Rule :=
  ⟨"地理信息资源", "地理空间位置信息以及与地理空间位置相关联的自然、经济、社会等地理信息", "集合", some "基础地理信息资源和专题地理信息资源"⟩
theorem rule_e85c6ecd56fb_3 (e : Evidence) :
    positive (review check_e85c6ecd56fb_3 e) ↔ confirmed check_e85c6ecd56fb_3 e :=
  positive_iff check_e85c6ecd56fb_3 e
example : tests check_e85c6ecd56fb_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第四十八条（节选）　（一）排水，是指向排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水和污水的行为；
分项释义同一对象核对
-/
def check_6ce645655e0c_48 : Rule :=
  ⟨"排水", "向排水设施排放雨水、污水，以及接纳、输送、处理、再生利用雨水和污水", "行为", none⟩
theorem rule_6ce645655e0c_48 (e : Evidence) :
    positive (review check_6ce645655e0c_48 e) ↔ confirmed check_6ce645655e0c_48 e :=
  positive_iff check_6ce645655e0c_48 e
example : tests check_6ce645655e0c_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第四十六条（节选）　（三）学校安全，是指校园和学校周边环境安全以及学校组织的校外活动安全。
分项释义同一对象核对
-/
def check_d0bbd11e06a9_46 : Rule :=
  ⟨"学校安全", "校园和学校周边环境安全以及学校组织", "校外活动安全", none⟩
theorem rule_d0bbd11e06a9_46 (e : Evidence) :
    positive (review check_d0bbd11e06a9_46 e) ↔ confirmed check_d0bbd11e06a9_46 e :=
  positive_iff check_d0bbd11e06a9_46 e
example : tests check_d0bbd11e06a9_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第四十五条（节选）　（三）计划生育特殊家庭，是指独生子女死亡或者伤病残的家庭。
分项释义同一对象核对
-/
def check_ee6df81f37b6_45 : Rule :=
  ⟨"计划生育特殊家庭", "独生子女死亡或者伤病残", "家庭", none⟩
theorem rule_ee6df81f37b6_45 (e : Evidence) :
    positive (review check_ee6df81f37b6_45 e) ↔ confirmed check_ee6df81f37b6_45 e :=
  positive_iff check_ee6df81f37b6_45 e
example : tests check_ee6df81f37b6_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第二条（节选）　本条例所称工会劳动保障法律监督，是指各级工会依法对用人单位遵守劳动保障法律、法规、规章的情况进行有组织的群众监督。
术语与末尾属类同一对象核对
-/
def check_832f856add25_2 : Rule :=
  ⟨"工会劳动保障法律监督", "各级工会依法对用人单位遵守劳动保障法律、法规、规章的情况进行有组织", "群众监督", none⟩
theorem rule_832f856add25_2 (e : Evidence) :
    positive (review check_832f856add25_2 e) ↔ confirmed check_832f856add25_2 e :=
  positive_iff check_832f856add25_2 e
example : tests check_832f856add25_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第五十三条（节选）　（四）城市地下综合管廊设施，是指在城市地下用于集中敷设供水、排水、供电、供气、通信、广播电视等公用管线的公共隧道。
分项释义同一对象核对
-/
def check_d9814042bbfa_53 : Rule :=
  ⟨"城市地下综合管廊设施", "在城市地下用于集中敷设供水、排水、供电、供气、通信、广播电视等公用管线", "公共隧道", none⟩
theorem rule_d9814042bbfa_53 (e : Evidence) :
    positive (review check_d9814042bbfa_53 e) ↔ confirmed check_d9814042bbfa_53 e :=
  positive_iff check_d9814042bbfa_53 e
example : tests check_d9814042bbfa_53 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第五十七条（节选）　（二）资源化利用，是指将建筑垃圾可利用部分作为主要原料，生产建筑垃圾再生产品或者可利用原料的利用方式。
分项释义同一对象核对
-/
def check_4308aac2db1e_57 : Rule :=
  ⟨"资源化利用", "将建筑垃圾可利用部分作为主要原料，生产建筑垃圾再生产品或者可利用原料", "利用方式", none⟩
theorem rule_4308aac2db1e_57 (e : Evidence) :
    positive (review check_4308aac2db1e_57 e) ↔ confirmed check_4308aac2db1e_57 e :=
  positive_iff check_4308aac2db1e_57 e
example : tests check_4308aac2db1e_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第三十七条（节选）　（二）气候资源区划，是指对一定区域范围内的气候资源，按照相关特征的差异程度，依据特定指标参数划分出若干等级的区域单位。
分项释义同一对象核对
-/
def check_ef22c24a3374_37 : Rule :=
  ⟨"气候资源区划", "对一定区域范围内的气候资源，按照相关特征的差异程度，依据特定指标参数划分出若干等级", "区域单位", none⟩
theorem rule_ef22c24a3374_37 (e : Evidence) :
    positive (review check_ef22c24a3374_37 e) ↔ confirmed check_ef22c24a3374_37 e :=
  positive_iff check_ef22c24a3374_37 e
example : tests check_ef22c24a3374_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第六十条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_96e9ff15fea7_60 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气和人工煤气等"⟩
theorem rule_96e9ff15fea7_60 (e : Evidence) :
    positive (review check_96e9ff15fea7_60 e) ↔ confirmed check_96e9ff15fea7_60 e :=
  positive_iff check_96e9ff15fea7_60 e
example : tests check_96e9ff15fea7_60 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务或者约定义务的状况。
术语与末尾属类同一对象核对
-/
def check_ad1ef6f1b9bd_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定义务或者约定义务", "状况", none⟩
theorem rule_ad1ef6f1b9bd_3 (e : Evidence) :
    positive (review check_ad1ef6f1b9bd_3 e) ↔ confirmed check_ad1ef6f1b9bd_3 e :=
  positive_iff check_ad1ef6f1b9bd_3 e
example : tests check_ad1ef6f1b9bd_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第二条（节选）　本条例所称的职业教育校企合作，是指职业院校与相关企业在人才培养与职工培训、科技创新与技术服务、资源共享与共同发展等方面开展的合作。
术语与末尾属类同一对象核对
-/
def check_e16403980e23_2 : Rule :=
  ⟨"职业教育校企合作", "职业院校与相关企业在人才培养与职工培训、科技创新与技术服务、资源共享与共同发展等方面开展", "合作", none⟩
theorem rule_e16403980e23_2 (e : Evidence) :
    positive (review check_e16403980e23_2 e) ↔ confirmed check_e16403980e23_2 e :=
  positive_iff check_e16403980e23_2 e
example : tests check_e16403980e23_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第四十八条（节选）　（三）电力需求侧管理，是指通过提高终端用电效率和优化用电方式，在完成同样用电功能的同时减少电量消耗和电力需求，达到节能和保护环境，实现低成本电力服务所进行的用电管理活动。
分项释义同一对象核对
-/
def check_1787aa1f89ec_48 : Rule :=
  ⟨"电力需求侧管理", "通过提高终端用电效率和优化用电方式，在完成同样用电功能的同时减少电量消耗和电力需求，达到节能和保护环境，实现低成本电力服务所进行", "用电管理活动", none⟩
theorem rule_1787aa1f89ec_48 (e : Evidence) :
    positive (review check_1787aa1f89ec_48 e) ↔ confirmed check_1787aa1f89ec_48 e :=
  positive_iff check_1787aa1f89ec_48 e
example : tests check_1787aa1f89ec_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
