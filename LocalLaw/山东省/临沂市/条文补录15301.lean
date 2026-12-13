import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当鼓励和支持市场主体持续推进产品、技术、商业模式和管理创新，建立研发投入增长机制和研发准备金制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4042fff46363_24 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "鼓励和支持市场主体持续推进产品、技术、商业模式和管理创新，建立研发投入增长机制和研发准备金制度", .duty⟩
theorem rule_4042fff46363_24 (e : Evidence) :
    review check_4042fff46363_24 e = outcome check_4042fff46363_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4042fff46363_24.context = .yes ∧ e.party check_4042fff46363_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4042fff46363_24.action = .yes ∧ qualification check_4042fff46363_24 e = .yes :=
  review_iff check_4042fff46363_24 e
example : tests check_4042fff46363_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十四条（节选）　乡镇卫生院（社区卫生服务中心）应当设置中医药科室或者建立中医馆、国医堂等中医药综合服务区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2182ab675fe_34 : Rule :=
  ⟨"乡镇卫生院（社区卫生服务中心）", "本分句依上下文确定的适用主体", "", "设置中医药科室或者建立中医馆、国医堂等中医药综合服务区", .duty⟩
theorem rule_a2182ab675fe_34 (e : Evidence) :
    review check_a2182ab675fe_34 e = outcome check_a2182ab675fe_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2182ab675fe_34.context = .yes ∧ e.party check_a2182ab675fe_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2182ab675fe_34.action = .yes ∧ qualification check_a2182ab675fe_34 e = .yes :=
  review_iff check_a2182ab675fe_34 e
example : tests check_a2182ab675fe_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第四十二条（节选）　妇幼保健机构、乡镇卫生院（社区卫生服务中心）应当为农村适龄妇女提供宫颈癌和乳腺癌筛查、婚前保健、孕产期保健服务，保障妇女健康。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2182ab675fe_42 : Rule :=
  ⟨"妇幼保健机构、乡镇卫生院（社区卫生服务中心）", "本分句依上下文确定的适用主体", "", "为农村适龄妇女提供宫颈癌和乳腺癌筛查、婚前保健、孕产期保健服务，保障妇女健康", .duty⟩
theorem rule_a2182ab675fe_42 (e : Evidence) :
    review check_a2182ab675fe_42 e = outcome check_a2182ab675fe_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2182ab675fe_42.context = .yes ∧ e.party check_a2182ab675fe_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2182ab675fe_42.action = .yes ∧ qualification check_a2182ab675fe_42 e = .yes :=
  review_iff check_a2182ab675fe_42 e
example : tests check_a2182ab675fe_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十一条（节选）　在本市行政区域内行驶的机动车和使用的非道路移动机械不得超过标准排放大气污染物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9af02c37e22_31 : Rule :=
  ⟨"在本市行政区域内行驶的机动车和使用的非道路移动机械", "本分句依上下文确定的适用主体", "", "超过标准排放大气污染物", .ban⟩
theorem rule_e9af02c37e22_31 (e : Evidence) :
    review check_e9af02c37e22_31 e = outcome check_e9af02c37e22_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9af02c37e22_31.context = .yes ∧ e.party check_e9af02c37e22_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9af02c37e22_31.action = .yes ∧ qualification check_e9af02c37e22_31 e = .yes :=
  review_iff check_e9af02c37e22_31 e
example : tests check_e9af02c37e22_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十八条（节选）　市、县（区）人民政府农业农村主管部门应当指导农业生产经营者科学合理施用化肥，按照规定使用农药，减少农业生产活动造成的大气污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9af02c37e22_38 : Rule :=
  ⟨"市、县（区）人民政府农业农村主管部门", "市、县（区）人民政府农业农村主管部门", "", "指导农业生产经营者科学合理施用化肥，按照规定使用农药，减少农业生产活动造成的大气污染", .duty⟩
theorem rule_e9af02c37e22_38 (e : Evidence) :
    review check_e9af02c37e22_38 e = outcome check_e9af02c37e22_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9af02c37e22_38.context = .yes ∧ e.party check_e9af02c37e22_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9af02c37e22_38.action = .yes ∧ qualification check_e9af02c37e22_38 e = .yes :=
  review_iff check_e9af02c37e22_38 e
example : tests check_e9af02c37e22_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十九条（节选）　市、县（区）人民政府林业主管部门应当采取措施，鼓励和引导种植户种植不易产生飞絮的树木。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e9af02c37e22_39 : Rule :=
  ⟨"市、县（区）人民政府林业主管部门", "市、县（区）人民政府林业主管部门", "", "采取措施，鼓励和引导种植户种植不易产生飞絮的树木", .duty⟩
theorem rule_e9af02c37e22_39 (e : Evidence) :
    review check_e9af02c37e22_39 e = outcome check_e9af02c37e22_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9af02c37e22_39.context = .yes ∧ e.party check_e9af02c37e22_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9af02c37e22_39.action = .yes ∧ qualification check_e9af02c37e22_39 e = .yes :=
  review_iff check_e9af02c37e22_39 e
example : tests check_e9af02c37e22_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第四十一条（节选）　市、县（区）人民政府及有关部门应当公布投诉举报电话、信箱等，受理不文明行为的投诉、举报，依法及时处理，并为投诉人、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73eaa93fea6d_41 : Rule :=
  ⟨"市、县（区）人民政府及有关部门", "市、县（区）人民政府及有关部门", "", "公布投诉举报电话、信箱等，受理不文明行为的投诉、举报，依法及时处理，并为投诉人、举报人保密", .duty⟩
theorem rule_73eaa93fea6d_41 (e : Evidence) :
    review check_73eaa93fea6d_41 e = outcome check_73eaa93fea6d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_73eaa93fea6d_41.context = .yes ∧ e.party check_73eaa93fea6d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73eaa93fea6d_41.action = .yes ∧ qualification check_73eaa93fea6d_41 e = .yes :=
  review_iff check_73eaa93fea6d_41 e
example : tests check_73eaa93fea6d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十四条（节选）　电力发展应当综合考虑碳达峰碳中和目标、资源条件、供需形势等因素，构建多元协同发展的清洁能源供应体系，合理发展清洁高效煤电和气电，积极发展太阳能、风能、生物质能、氢能等新能源和可再生能源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a47a0798b4f2_14 : Rule :=
  ⟨"电力发展", "本分句依上下文确定的适用主体", "", "综合考虑碳达峰碳中和目标、资源条件、供需形势等因素，构建多元协同发展的清洁能源供应体系，合理发展清洁高效煤电和气电，积极发展太阳能、风能、生物质能、氢能等新能源和可再生能源", .duty⟩
theorem rule_a47a0798b4f2_14 (e : Evidence) :
    review check_a47a0798b4f2_14 e = outcome check_a47a0798b4f2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a47a0798b4f2_14.context = .yes ∧ e.party check_a47a0798b4f2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a47a0798b4f2_14.action = .yes ∧ qualification check_a47a0798b4f2_14 e = .yes :=
  review_iff check_a47a0798b4f2_14 e
example : tests check_a47a0798b4f2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第三十四条（节选）　10千伏及以上电力设施周围五百米范围内的废品收购站、露天垃圾消纳点、塑料大棚、彩钢房以及遮阳网、防尘网、塑料薄膜等轻质物体的所有人或者管理人，应当采取及时清理或者加固防护等措施，防止危及电力设施安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a47a0798b4f2_34 : Rule :=
  ⟨"10千伏及以上电力设施周围五百米范围内的废品收购站、露天垃圾消纳点、塑料大棚、彩钢房以及遮阳网、防尘网、塑料薄膜等轻质物体的所有人或者管理人，", "本分句依上下文确定的适用主体", "", "采取及时清理或者加固防护等措施，防止危及电力设施安全", .duty⟩
theorem rule_a47a0798b4f2_34 (e : Evidence) :
    review check_a47a0798b4f2_34 e = outcome check_a47a0798b4f2_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a47a0798b4f2_34.context = .yes ∧ e.party check_a47a0798b4f2_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a47a0798b4f2_34.action = .yes ∧ qualification check_a47a0798b4f2_34 e = .yes :=
  review_iff check_a47a0798b4f2_34 e
example : tests check_a47a0798b4f2_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十九条（节选）　沂蒙精神是本市红色文化的核心与灵魂，应当不断结合新的时代条件发扬光大。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f262eb76525_29 : Rule :=
  ⟨"沂蒙精神是本市红色文化的核心与灵魂，", "本分句依上下文确定的适用主体", "", "不断结合新的时代条件发扬光大", .duty⟩
theorem rule_8f262eb76525_29 (e : Evidence) :
    review check_8f262eb76525_29 e = outcome check_8f262eb76525_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f262eb76525_29.context = .yes ∧ e.party check_8f262eb76525_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f262eb76525_29.action = .yes ∧ qualification check_8f262eb76525_29 e = .yes :=
  review_iff check_8f262eb76525_29 e
example : tests check_8f262eb76525_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十七条（节选）　蒙山保护范围内经批准的建设项目，其绿化、环保、消防、防洪、安全、供电、供排水、环境卫生、水土保持、节水等设施，应当与主体工程同时设计、同时施工、同时投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_211ac0401dbe_17 : Rule :=
  ⟨"蒙山保护范围内经批准的建设项目，其绿化、环保、消防、防洪、安全、供电、供排水、环境卫生、水土保持、节水等设施，", "本分句依上下文确定的适用主体", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_211ac0401dbe_17 (e : Evidence) :
    review check_211ac0401dbe_17 e = outcome check_211ac0401dbe_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_211ac0401dbe_17.context = .yes ∧ e.party check_211ac0401dbe_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_211ac0401dbe_17.action = .yes ∧ qualification check_211ac0401dbe_17 e = .yes :=
  review_iff check_211ac0401dbe_17 e
example : tests check_211ac0401dbe_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
