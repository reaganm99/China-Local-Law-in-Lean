import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第十七条（节选）　通过认证的企业可以按照有关规定，享受相关的便利措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_113d7b3ae463_17 : Rule :=
  ⟨"通过认证的企业", "通过认证的企业", "", "按照有关规定，享受相关的便利措施", .choice⟩
theorem rule_113d7b3ae463_17 (e : Evidence) :
    review check_113d7b3ae463_17 e = outcome check_113d7b3ae463_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_113d7b3ae463_17.context = .yes ∧ e.party check_113d7b3ae463_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_113d7b3ae463_17.action = .yes ∧ qualification check_113d7b3ae463_17 e = .yes :=
  review_iff check_113d7b3ae463_17 e
example : tests check_113d7b3ae463_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十七条（节选）　黑河片区、绥芬河片区应当推进互市贸易落地加工产业发展壮大，推动建设互市贸易物流加工产业园区，开展粮食、油料、水产品、中药材等初加工和精深加工，提高产品附加值和竞争力，打造进口产品加工集群和集散中心。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_113d7b3ae463_27 : Rule :=
  ⟨"黑河片区、绥芬河片区", "本分句依上下文确定的适用主体", "", "推进互市贸易落地加工产业发展壮大，推动建设互市贸易物流加工产业园区，开展粮食、油料、水产品、中药材等初加工和精深加工，提高产品附加值和竞争力，打造进口产品加工集群和集散中心", .duty⟩
theorem rule_113d7b3ae463_27 (e : Evidence) :
    review check_113d7b3ae463_27 e = outcome check_113d7b3ae463_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_113d7b3ae463_27.context = .yes ∧ e.party check_113d7b3ae463_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_113d7b3ae463_27.action = .yes ∧ qualification check_113d7b3ae463_27 e = .yes :=
  review_iff check_113d7b3ae463_27 e
example : tests check_113d7b3ae463_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第九条（节选）　省人民政府医药储备主管部门可以结合本省实际，将中药材及中药饮片、中成药等中药品种纳入年度省级医药储备计划目录。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff926fcc50f5_9 : Rule :=
  ⟨"省人民政府医药储备主管部门", "省人民政府医药储备主管部门", "", "结合本省实际，将中药材及中药饮片、中成药等中药品种纳入年度省级医药储备计划目录", .choice⟩
theorem rule_ff926fcc50f5_9 (e : Evidence) :
    review check_ff926fcc50f5_9 e = outcome check_ff926fcc50f5_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_9.context = .yes ∧ e.party check_ff926fcc50f5_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_9.action = .yes ∧ qualification check_ff926fcc50f5_9 e = .yes :=
  review_iff check_ff926fcc50f5_9 e
example : tests check_ff926fcc50f5_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第十二条（节选）　社会力量可以举办只提供中医药服务的中医诊所、门诊部、中医馆。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff926fcc50f5_12 : Rule :=
  ⟨"社会力量", "本分句依上下文确定的适用主体", "", "举办只提供中医药服务的中医诊所、门诊部、中医馆", .choice⟩
theorem rule_ff926fcc50f5_12 (e : Evidence) :
    review check_ff926fcc50f5_12 e = outcome check_ff926fcc50f5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_12.context = .yes ∧ e.party check_ff926fcc50f5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_12.action = .yes ∧ qualification check_ff926fcc50f5_12 e = .yes :=
  review_iff check_ff926fcc50f5_12 e
example : tests check_ff926fcc50f5_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第二十五条（节选）　设区的市（地）、县级人民政府应当因地制宜引导道地中药材规模化种植，保护并支持中药材种植者依法采取土地经营权流转方式扩大种植面积，推动中药材种植集约化、规模化发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff926fcc50f5_25 : Rule :=
  ⟨"设区的市（地）、县级人民政府", "设区的市（地）、县级人民政府", "", "因地制宜引导道地中药材规模化种植，保护并支持中药材种植者依法采取土地经营权流转方式扩大种植面积，推动中药材种植集约化、规模化发展", .duty⟩
theorem rule_ff926fcc50f5_25 (e : Evidence) :
    review check_ff926fcc50f5_25 e = outcome check_ff926fcc50f5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_25.context = .yes ∧ e.party check_ff926fcc50f5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_25.action = .yes ∧ qualification check_ff926fcc50f5_25 e = .yes :=
  review_iff check_ff926fcc50f5_25 e
example : tests check_ff926fcc50f5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第二十八条（节选）　设区的市（地）、县级人民政府应当鼓励按照绿色食品、有机农产品标准种植中药材，大力推广中药材生态种植、野生抚育和仿生栽培，保证中药材品质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff926fcc50f5_28 : Rule :=
  ⟨"设区的市（地）、县级人民政府", "设区的市（地）、县级人民政府", "", "鼓励按照绿色食品、有机农产品标准种植中药材，大力推广中药材生态种植、野生抚育和仿生栽培，保证中药材品质", .duty⟩
theorem rule_ff926fcc50f5_28 (e : Evidence) :
    review check_ff926fcc50f5_28 e = outcome check_ff926fcc50f5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_28.context = .yes ∧ e.party check_ff926fcc50f5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_28.action = .yes ∧ qualification check_ff926fcc50f5_28 e = .yes :=
  review_iff check_ff926fcc50f5_28 e
example : tests check_ff926fcc50f5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第三十八条（节选）　省、设区的市级人民政府应当支持科研机构、高等院校、医疗机构开展中医药基础理论和应用技术理论研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff926fcc50f5_38 : Rule :=
  ⟨"省、设区的市级人民政府", "省、设区的市级人民政府", "", "支持科研机构、高等院校、医疗机构开展中医药基础理论和应用技术理论研究", .duty⟩
theorem rule_ff926fcc50f5_38 (e : Evidence) :
    review check_ff926fcc50f5_38 e = outcome check_ff926fcc50f5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_38.context = .yes ∧ e.party check_ff926fcc50f5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_38.action = .yes ∧ qualification check_ff926fcc50f5_38 e = .yes :=
  review_iff check_ff926fcc50f5_38 e
example : tests check_ff926fcc50f5_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第三十九条（节选）　省、设区的市级人民政府应当将中医药科学研究和技术开发纳入科技发展规划，建立和完善中医药科技创新体系、评价体系和管理体制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff926fcc50f5_39 : Rule :=
  ⟨"省、设区的市级人民政府", "省、设区的市级人民政府", "", "将中医药科学研究和技术开发纳入科技发展规划，建立和完善中医药科技创新体系、评价体系和管理体制", .duty⟩
theorem rule_ff926fcc50f5_39 (e : Evidence) :
    review check_ff926fcc50f5_39 e = outcome check_ff926fcc50f5_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff926fcc50f5_39.context = .yes ∧ e.party check_ff926fcc50f5_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff926fcc50f5_39.action = .yes ∧ qualification check_ff926fcc50f5_39 e = .yes :=
  review_iff check_ff926fcc50f5_39 e
example : tests check_ff926fcc50f5_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第六条（节选）　村民委员会、农村集体经济组织等应当在乡镇人民政府的指导下，组织、动员村民积极参与乡村振兴工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2774f6746c99_6 : Rule :=
  ⟨"村民委员会、农村集体经济组织等", "本分句依上下文确定的适用主体", "", "在乡镇人民政府的指导下，组织、动员村民积极参与乡村振兴工作", .duty⟩
theorem rule_2774f6746c99_6 (e : Evidence) :
    review check_2774f6746c99_6 e = outcome check_2774f6746c99_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2774f6746c99_6.context = .yes ∧ e.party check_2774f6746c99_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2774f6746c99_6.action = .yes ∧ qualification check_2774f6746c99_6 e = .yes :=
  review_iff check_2774f6746c99_6 e
example : tests check_2774f6746c99_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第二十三条（节选）　县级以上人民政府应当大力培育农业品牌，构建以“黑土优品”为龙头、农产品区域公用品牌为引领、农业企业品牌为支撑、农产品品牌为基础的农业品牌体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2774f6746c99_23 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "大力培育农业品牌，构建以“黑土优品”为龙头、农产品区域公用品牌为引领、农业企业品牌为支撑、农产品品牌为基础的农业品牌体系", .duty⟩
theorem rule_2774f6746c99_23 (e : Evidence) :
    review check_2774f6746c99_23 e = outcome check_2774f6746c99_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2774f6746c99_23.context = .yes ∧ e.party check_2774f6746c99_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2774f6746c99_23.action = .yes ∧ qualification check_2774f6746c99_23 e = .yes :=
  review_iff check_2774f6746c99_23 e
example : tests check_2774f6746c99_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二条（节选）　在五大连池世界地质公园（以下简称地质公园）内从事旅游、疗养、科学研究、宗教文化、生产经营、开发建设、行政管理等活动的单位和个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8471662bcb3_2 : Rule :=
  ⟨"在五大连池世界地质公园（以下简称地质公园）内从事旅游、疗养、科学研究、宗教文化、生产经营、开发建设、行政管理等活动的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_c8471662bcb3_2 (e : Evidence) :
    review check_c8471662bcb3_2 e = outcome check_c8471662bcb3_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8471662bcb3_2.context = .yes ∧ e.party check_c8471662bcb3_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8471662bcb3_2.action = .yes ∧ qualification check_c8471662bcb3_2 e = .yes :=
  review_iff check_c8471662bcb3_2 e
example : tests check_c8471662bcb3_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二条（节选）　在本省辖区内从事产品生产、销售活动，必须遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e72f3df432_2 : Rule :=
  ⟨"在本省辖区内从事产品生产、销售活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_d5e72f3df432_2 (e : Evidence) :
    review check_d5e72f3df432_2 e = outcome check_d5e72f3df432_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e72f3df432_2.context = .yes ∧ e.party check_d5e72f3df432_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e72f3df432_2.action = .yes ∧ qualification check_d5e72f3df432_2 e = .yes :=
  review_iff check_d5e72f3df432_2 e
example : tests check_d5e72f3df432_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十五条（节选）　生产者、销售者对批量交易、以质定价的产品可以向产品质量检验机构申请公正检验。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e72f3df432_15 : Rule :=
  ⟨"生产者、销售者对批量交易、以质定价的产品", "生产者、销售者对批量交易、以质定价的产品", "", "向产品质量检验机构申请公正检验", .choice⟩
theorem rule_d5e72f3df432_15 (e : Evidence) :
    review check_d5e72f3df432_15 e = outcome check_d5e72f3df432_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e72f3df432_15.context = .yes ∧ e.party check_d5e72f3df432_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e72f3df432_15.action = .yes ∧ qualification check_d5e72f3df432_15 e = .yes :=
  review_iff check_d5e72f3df432_15 e
example : tests check_d5e72f3df432_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十条（节选）　限期使用的进口产品应当有中文注明的失效日期。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e72f3df432_20 : Rule :=
  ⟨"限期使用的进口产品", "限期使用的进口产品", "", "有中文注明的失效日期", .duty⟩
theorem rule_d5e72f3df432_20 (e : Evidence) :
    review check_d5e72f3df432_20 e = outcome check_d5e72f3df432_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e72f3df432_20.context = .yes ∧ e.party check_d5e72f3df432_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e72f3df432_20.action = .yes ∧ qualification check_d5e72f3df432_20 e = .yes :=
  review_iff check_d5e72f3df432_20 e
example : tests check_d5e72f3df432_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十八条（节选）　对生产者专门用于生产不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的产品，国家明令淘汰的产品或者以假充真的产品的原辅材料、包装物、生产工具，应当予以没收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5e72f3df432_38 : Rule :=
  ⟨"对生产者专门用于生产不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的产品，国家明令淘汰的产品或者以假充真的产品的原辅材料、包装物、生产工具，", "本分句依上下文确定的适用主体", "", "予以没收", .duty⟩
theorem rule_d5e72f3df432_38 (e : Evidence) :
    review check_d5e72f3df432_38 e = outcome check_d5e72f3df432_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e72f3df432_38.context = .yes ∧ e.party check_d5e72f3df432_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e72f3df432_38.action = .yes ∧ qualification check_d5e72f3df432_38 e = .yes :=
  review_iff check_d5e72f3df432_38 e
example : tests check_d5e72f3df432_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十二条（节选）　决定接受辞职后，应当报省人民代表大会备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95416d903dba_12 : Rule :=
  ⟨"决定接受辞职后，", "本分句依上下文确定的适用主体", "", "报省人民代表大会备案", .duty⟩
theorem rule_95416d903dba_12 (e : Evidence) :
    review check_95416d903dba_12 e = outcome check_95416d903dba_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_95416d903dba_12.context = .yes ∧ e.party check_95416d903dba_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95416d903dba_12.action = .yes ∧ qualification check_95416d903dba_12 e = .yes :=
  review_iff check_95416d903dba_12 e
example : tests check_95416d903dba_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十九条（节选）　省人大常委会审议副省长、秘书长、厅长、委员会主任等省人民政府组成人员，省监察委员会副主任、省高级人民法院副院长和省人民检察院副检察长等领导人员的任命时，拟任职人员应当到会作供职发言并回答常委会组成人员的询问。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95416d903dba_19 : Rule :=
  ⟨"省人大常委会审议副省长、秘书长、厅长、委员会主任等省人民政府组成人员，省监察委员会副主任、省高级人民法院副院长和省人民检察院副检察长等领导人员的任命时", "拟任职人员", "", "到会作供职发言并回答常委会组成人员的询问", .duty⟩
theorem rule_95416d903dba_19 (e : Evidence) :
    review check_95416d903dba_19 e = outcome check_95416d903dba_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_95416d903dba_19.context = .yes ∧ e.party check_95416d903dba_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95416d903dba_19.action = .yes ∧ qualification check_95416d903dba_19 e = .yes :=
  review_iff check_95416d903dba_19 e
example : tests check_95416d903dba_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十七条（节选）　省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数可以多一人，进行差额选举；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_812790524f39_47 : Rule :=
  ⟨"省人民代表大会常务委员会主任、秘书长，省人民政府省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长的候选人数", "本分句依上下文确定的适用主体", "", "多一人，进行差额选举", .choice⟩
theorem rule_812790524f39_47 (e : Evidence) :
    review check_812790524f39_47 e = outcome check_812790524f39_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_812790524f39_47.context = .yes ∧ e.party check_812790524f39_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_812790524f39_47.action = .yes ∧ qualification check_812790524f39_47 e = .yes :=
  review_iff check_812790524f39_47 e
example : tests check_812790524f39_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十六条（节选）　省人民代表大会会议期间，十名以上的代表联名，可以书面提出对省人民政府及其各部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_812790524f39_56 : Rule :=
  ⟨"省人民代表大会会议期间，十名以上的代表联名，", "本分句依上下文确定的适用主体", "", "书面提出对省人民政府及其各部门、省监察委员会、省高级人民法院、省人民检察院的质询案", .choice⟩
theorem rule_812790524f39_56 (e : Evidence) :
    review check_812790524f39_56 e = outcome check_812790524f39_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_812790524f39_56.context = .yes ∧ e.party check_812790524f39_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_812790524f39_56.action = .yes ∧ qualification check_812790524f39_56 e = .yes :=
  review_iff check_812790524f39_56 e
example : tests check_812790524f39_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第七十五条（节选）　在实施行业规划过程中，行业主管部门在新旧规划衔接期间，应当制定过渡时期解决方案，明确办理相关行政审批的条件、流程、材料、时限等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d525f3e32ae3_75 : Rule :=
  ⟨"在实施行业规划过程中，行业主管部门在新旧规划衔接期间，", "本分句依上下文确定的适用主体", "", "制定过渡时期解决方案，明确办理相关行政审批的条件、流程、材料、时限等内容", .duty⟩
theorem rule_d525f3e32ae3_75 (e : Evidence) :
    review check_d525f3e32ae3_75 e = outcome check_d525f3e32ae3_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_d525f3e32ae3_75.context = .yes ∧ e.party check_d525f3e32ae3_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d525f3e32ae3_75.action = .yes ∧ qualification check_d525f3e32ae3_75 e = .yes :=
  review_iff check_d525f3e32ae3_75 e
example : tests check_d525f3e32ae3_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第五十四条（节选）　县级人民政府应当确定对物业管理区域内的物业管理、公共秩序、消防、人防工程、房屋经营、建设工程质量、环境保护、园林绿化、特种设备安全、环境卫生等活动实施监督管理的行政主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2ed5c52b1e0_54 : Rule :=
  ⟨"县级人民政府", "县级人民政府", "", "确定对物业管理区域内的物业管理、公共秩序、消防、人防工程、房屋经营、建设工程质量、环境保护、园林绿化、特种设备安全、环境卫生等活动实施监督管理的行政主管部门", .duty⟩
theorem rule_e2ed5c52b1e0_54 (e : Evidence) :
    review check_e2ed5c52b1e0_54 e = outcome check_e2ed5c52b1e0_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2ed5c52b1e0_54.context = .yes ∧ e.party check_e2ed5c52b1e0_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2ed5c52b1e0_54.action = .yes ∧ qualification check_e2ed5c52b1e0_54 e = .yes :=
  review_iff check_e2ed5c52b1e0_54 e
example : tests check_e2ed5c52b1e0_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十条（节选）　电梯、机械式停车设备等特种设备，应当按照特种设备安全管理有关规定，委托具有相应资质的专业机构进行定期检验、检测和维护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2ed5c52b1e0_60 : Rule :=
  ⟨"电梯、机械式停车设备等特种设备，", "本分句依上下文确定的适用主体", "", "按照特种设备安全管理有关规定，委托具有相应资质的专业机构进行定期检验、检测和维护", .duty⟩
theorem rule_e2ed5c52b1e0_60 (e : Evidence) :
    review check_e2ed5c52b1e0_60 e = outcome check_e2ed5c52b1e0_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2ed5c52b1e0_60.context = .yes ∧ e.party check_e2ed5c52b1e0_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2ed5c52b1e0_60.action = .yes ∧ qualification check_e2ed5c52b1e0_60 e = .yes :=
  review_iff check_e2ed5c52b1e0_60 e
example : tests check_e2ed5c52b1e0_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十三条（节选）　维修资金的应急使用办法可以由市（地）根据国家规定制定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2ed5c52b1e0_63 : Rule :=
  ⟨"维修资金的应急使用办法", "维修资金的应急使用办法", "", "由市（地）根据国家规定制定", .choice⟩
theorem rule_e2ed5c52b1e0_63 (e : Evidence) :
    review check_e2ed5c52b1e0_63 e = outcome check_e2ed5c52b1e0_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2ed5c52b1e0_63.context = .yes ∧ e.party check_e2ed5c52b1e0_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2ed5c52b1e0_63.action = .yes ∧ qualification check_e2ed5c52b1e0_63 e = .yes :=
  review_iff check_e2ed5c52b1e0_63 e
example : tests check_e2ed5c52b1e0_63 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第十四条（节选）　非公共体育场所除用本单位的体育活动外，可以创造条件向社会开放。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c19d20ccd193_14 : Rule :=
  ⟨"非公共体育场所除用本单位的体育活动外，", "本分句依上下文确定的适用主体", "", "创造条件向社会开放", .choice⟩
theorem rule_c19d20ccd193_14 (e : Evidence) :
    review check_c19d20ccd193_14 e = outcome check_c19d20ccd193_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19d20ccd193_14.context = .yes ∧ e.party check_c19d20ccd193_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19d20ccd193_14.action = .yes ∧ qualification check_c19d20ccd193_14 e = .yes :=
  review_iff check_c19d20ccd193_14 e
example : tests check_c19d20ccd193_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第二十二条（节选）　对在实施全民健身、培育优秀运动员工作中取得显著成绩的体育活动经营者和对揭发、检举体育经营活动中违法行为的有功人员，应当予以表彰奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb96892ab8e8_22 : Rule :=
  ⟨"对在实施全民健身、培育优秀运动员工作中取得显著成绩的体育活动经营者和对揭发、检举体育经营活动中违法行为的有功人员，", "本分句依上下文确定的适用主体", "", "予以表彰奖励", .duty⟩
theorem rule_cb96892ab8e8_22 (e : Evidence) :
    review check_cb96892ab8e8_22 e = outcome check_cb96892ab8e8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb96892ab8e8_22.context = .yes ∧ e.party check_cb96892ab8e8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb96892ab8e8_22.action = .yes ∧ qualification check_cb96892ab8e8_22 e = .yes :=
  review_iff check_cb96892ab8e8_22 e
example : tests check_cb96892ab8e8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第四十九条（节选）　公共管理和服务机构通过共享获取的文书类、证照类、合同类、票据类公共数据，可以作为政务服务的依据，与纸质原件具有同等效力。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c60da1b0126d_49 : Rule :=
  ⟨"公共管理和服务机构通过共享获取的文书类、证照类、合同类、票据类公共数据，", "本分句依上下文确定的适用主体", "", "作为政务服务的依据，与纸质原件具有同等效力", .choice⟩
theorem rule_c60da1b0126d_49 (e : Evidence) :
    review check_c60da1b0126d_49 e = outcome check_c60da1b0126d_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_c60da1b0126d_49.context = .yes ∧ e.party check_c60da1b0126d_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c60da1b0126d_49.action = .yes ∧ qualification check_c60da1b0126d_49 e = .yes :=
  review_iff check_c60da1b0126d_49 e
example : tests check_c60da1b0126d_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第十条（节选）　确需在禁行路段行驶的散装水泥、预拌混凝土和预拌砂浆等专用车辆，凭当地散装水泥管理机构出具的证明，公安机关交通管理部门应当为其办理临时或者长期通行证，并保证其运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7511d632e827_10 : Rule :=
  ⟨"确需在禁行路段行驶的散装水泥、预拌混凝土和预拌砂浆等专用车辆，凭当地散装水泥管理机构出具的证明", "公安机关交通管理部门", "", "为其办理临时或者长期通行证，并保证其运行", .duty⟩
theorem rule_7511d632e827_10 (e : Evidence) :
    review check_7511d632e827_10 e = outcome check_7511d632e827_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7511d632e827_10.context = .yes ∧ e.party check_7511d632e827_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7511d632e827_10.action = .yes ∧ qualification check_7511d632e827_10 e = .yes :=
  review_iff check_7511d632e827_10 e
example : tests check_7511d632e827_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第三条（节选）　发展旅游业应当发挥绿水青山、冰天雪地比较优势以及神州北极、华夏东极独特优势，突出沿边区位、地质地貌和历史文化等地域特色，建设国际冰雪旅游度假胜地、中国生态康养旅游目的地、中国自驾与户外运动旅游目的地；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d49744e4d96_3 : Rule :=
  ⟨"发展旅游业", "本分句依上下文确定的适用主体", "", "发挥绿水青山、冰天雪地比较优势以及神州北极、华夏东极独特优势，突出沿边区位、地质地貌和历史文化等地域特色，建设国际冰雪旅游度假胜地、中国生态康养旅游目的地、中国自驾与户外运动旅游目的地", .duty⟩
theorem rule_1d49744e4d96_3 (e : Evidence) :
    review check_1d49744e4d96_3 e = outcome check_1d49744e4d96_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d49744e4d96_3.context = .yes ∧ e.party check_1d49744e4d96_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d49744e4d96_3.action = .yes ∧ qualification check_1d49744e4d96_3 e = .yes :=
  review_iff check_1d49744e4d96_3 e
example : tests check_1d49744e4d96_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第五十二条（节选）　开展商业促销活动的，除赠送景区门票外，赠送国内旅游、出境旅游等产品应当交由具备相应资质的旅行社承担。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d49744e4d96_52 : Rule :=
  ⟨"开展商业促销活动的，除赠送景区门票外", "赠送国内旅游、出境旅游等产品", "", "交由具备相应资质的旅行社承担", .duty⟩
theorem rule_1d49744e4d96_52 (e : Evidence) :
    review check_1d49744e4d96_52 e = outcome check_1d49744e4d96_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d49744e4d96_52.context = .yes ∧ e.party check_1d49744e4d96_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d49744e4d96_52.action = .yes ∧ qualification check_1d49744e4d96_52 e = .yes :=
  review_iff check_1d49744e4d96_52 e
example : tests check_1d49744e4d96_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第十四条（节选）　公共场所和特种行业的法定代表人或者负责人、保安员、治安员应当接受治安业务培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_864f6caba34a_14 : Rule :=
  ⟨"公共场所和特种行业的法定代表人或者负责人、保安员、治安员", "本分句依上下文确定的适用主体", "", "接受治安业务培训", .duty⟩
theorem rule_864f6caba34a_14 (e : Evidence) :
    review check_864f6caba34a_14 e = outcome check_864f6caba34a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_864f6caba34a_14.context = .yes ∧ e.party check_864f6caba34a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_864f6caba34a_14.action = .yes ∧ qualification check_864f6caba34a_14 e = .yes :=
  review_iff check_864f6caba34a_14 e
example : tests check_864f6caba34a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第二十六条（节选）　公共场所和特种行业依法建立的行业协会，应当协助公安机关做好公共场所、特种行业的治安管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_864f6caba34a_26 : Rule :=
  ⟨"公共场所和特种行业依法建立的行业协会，", "本分句依上下文确定的适用主体", "", "协助公安机关做好公共场所、特种行业的治安管理工作", .duty⟩
theorem rule_864f6caba34a_26 (e : Evidence) :
    review check_864f6caba34a_26 e = outcome check_864f6caba34a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_864f6caba34a_26.context = .yes ∧ e.party check_864f6caba34a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_864f6caba34a_26.action = .yes ∧ qualification check_864f6caba34a_26 e = .yes :=
  review_iff check_864f6caba34a_26 e
example : tests check_864f6caba34a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第三条（节选）　辅警应当在公安机关及其人民警察的指挥或者带领下开展工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_3 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "在公安机关及其人民警察的指挥或者带领下开展工作", .duty⟩
theorem rule_1c05df9149d2_3 (e : Evidence) :
    review check_1c05df9149d2_3 e = outcome check_1c05df9149d2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_3.context = .yes ∧ e.party check_1c05df9149d2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_3.action = .yes ∧ qualification check_1c05df9149d2_3 e = .yes :=
  review_iff check_1c05df9149d2_3 e
example : tests check_1c05df9149d2_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第九条（节选）　艰苦边远地区、特殊岗位和急需紧缺人才，年龄上限可以放宽到四十周岁；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_9 : Rule :=
  ⟨"艰苦边远地区、特殊岗位和急需紧缺人才，年龄上限", "本分句依上下文确定的适用主体", "", "放宽到四十周岁", .choice⟩
theorem rule_1c05df9149d2_9 (e : Evidence) :
    review check_1c05df9149d2_9 e = outcome check_1c05df9149d2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_9.context = .yes ∧ e.party check_1c05df9149d2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_9.action = .yes ∧ qualification check_1c05df9149d2_9 e = .yes :=
  review_iff check_1c05df9149d2_9 e
example : tests check_1c05df9149d2_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第十七条（节选）　公安机关可以在非执法岗位设置文职辅警，协助人民警察从事行政管理、技术支持、警务保障等工作；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_17 : Rule :=
  ⟨"公安机关", "公安机关", "", "在非执法岗位设置文职辅警，协助人民警察从事行政管理、技术支持、警务保障等工作", .choice⟩
theorem rule_1c05df9149d2_17 (e : Evidence) :
    review check_1c05df9149d2_17 e = outcome check_1c05df9149d2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_17.context = .yes ∧ e.party check_1c05df9149d2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_17.action = .yes ∧ qualification check_1c05df9149d2_17 e = .yes :=
  review_iff check_1c05df9149d2_17 e
example : tests check_1c05df9149d2_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第二十二条（节选）　遇有正在危害公共安全、扰乱社会秩序和侵害公民人身、财产安全的情形时，辅警可以在人民警察的带领下，协助使用必要的警械予以制止。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_22 : Rule :=
  ⟨"遇有正在危害公共安全、扰乱社会秩序和侵害公民人身、财产安全的情形时，辅警", "本分句依上下文确定的适用主体", "", "在人民警察的带领下，协助使用必要的警械予以制止", .choice⟩
theorem rule_1c05df9149d2_22 (e : Evidence) :
    review check_1c05df9149d2_22 e = outcome check_1c05df9149d2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_22.context = .yes ∧ e.party check_1c05df9149d2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_22.action = .yes ∧ qualification check_1c05df9149d2_22 e = .yes :=
  review_iff check_1c05df9149d2_22 e
example : tests check_1c05df9149d2_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第二十七条（节选）　公安机关对在本职岗位表现突出、有显著成绩和贡献的辅警，应当参照《公安机关人民警察奖励条令》给予相应奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_27 : Rule :=
  ⟨"公安机关对在本职岗位表现突出、有显著成绩和贡献的辅警，", "本分句依上下文确定的适用主体", "", "参照《公安机关人民警察奖励条令》给予相应奖励", .duty⟩
theorem rule_1c05df9149d2_27 (e : Evidence) :
    review check_1c05df9149d2_27 e = outcome check_1c05df9149d2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_27.context = .yes ∧ e.party check_1c05df9149d2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_27.action = .yes ∧ qualification check_1c05df9149d2_27 e = .yes :=
  review_iff check_1c05df9149d2_27 e
example : tests check_1c05df9149d2_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第三十五条（节选）　新招聘的辅警上岗前，公安机关应当参照人民警察宣誓规定，组织辅警宣誓。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_35 : Rule :=
  ⟨"新招聘的辅警上岗前", "公安机关", "", "参照人民警察宣誓规定，组织辅警宣誓", .duty⟩
theorem rule_1c05df9149d2_35 (e : Evidence) :
    review check_1c05df9149d2_35 e = outcome check_1c05df9149d2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_35.context = .yes ∧ e.party check_1c05df9149d2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_35.action = .yes ∧ qualification check_1c05df9149d2_35 e = .yes :=
  review_iff check_1c05df9149d2_35 e
example : tests check_1c05df9149d2_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第三十八条（节选）　辅警协助人民警察开展与执法有关辅助性工作时，应当佩戴执法记录仪，全程录音录像，并按照有关规定存贮备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_38 : Rule :=
  ⟨"辅警协助人民警察开展与执法有关辅助性工作时，", "本分句依上下文确定的适用主体", "", "佩戴执法记录仪，全程录音录像，并按照有关规定存贮备查", .duty⟩
theorem rule_1c05df9149d2_38 (e : Evidence) :
    review check_1c05df9149d2_38 e = outcome check_1c05df9149d2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_38.context = .yes ∧ e.party check_1c05df9149d2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_38.action = .yes ∧ qualification check_1c05df9149d2_38 e = .yes :=
  review_iff check_1c05df9149d2_38 e
example : tests check_1c05df9149d2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四十条（节选）　辅警在协助从事警务活动过程中，遇有可能影响其公正执行警务辅助活动的情形，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_40 : Rule :=
  ⟨"辅警在协助从事警务活动过程中，遇有可能影响其公正执行警务辅助活动的情形，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_1c05df9149d2_40 (e : Evidence) :
    review check_1c05df9149d2_40 e = outcome check_1c05df9149d2_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_40.context = .yes ∧ e.party check_1c05df9149d2_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_40.action = .yes ∧ qualification check_1c05df9149d2_40 e = .yes :=
  review_iff check_1c05df9149d2_40 e
example : tests check_1c05df9149d2_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四十五条（节选）　监察机关对辅警违纪违法行为进行查处，应当对公安机关及其人民警察管理失职失责行为一并追责问责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c05df9149d2_45 : Rule :=
  ⟨"监察机关对辅警违纪违法行为进行查处，", "本分句依上下文确定的适用主体", "", "对公安机关及其人民警察管理失职失责行为一并追责问责", .duty⟩
theorem rule_1c05df9149d2_45 (e : Evidence) :
    review check_1c05df9149d2_45 e = outcome check_1c05df9149d2_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c05df9149d2_45.context = .yes ∧ e.party check_1c05df9149d2_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c05df9149d2_45.action = .yes ∧ qualification check_1c05df9149d2_45 e = .yes :=
  review_iff check_1c05df9149d2_45 e
example : tests check_1c05df9149d2_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三十四条（节选）　符合国家收费规定的公路，经省人民政府批准，可以设置车辆通行费收费站。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_847340ced319_34 : Rule :=
  ⟨"符合国家收费规定的公路，经省人民政府批准，", "本分句依上下文确定的适用主体", "", "设置车辆通行费收费站", .choice⟩
theorem rule_847340ced319_34 (e : Evidence) :
    review check_847340ced319_34 e = outcome check_847340ced319_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_847340ced319_34.context = .yes ∧ e.party check_847340ced319_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847340ced319_34.action = .yes ∧ qualification check_847340ced319_34 e = .yes :=
  review_iff check_847340ced319_34 e
example : tests check_847340ced319_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第八条（节选）　内部审计人员办理审计事项，应当遵守内部审计职业规范，忠于职守，做到独立、客观、公正、保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8a8b0246b34_8 : Rule :=
  ⟨"内部审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "遵守内部审计职业规范，忠于职守，做到独立、客观、公正、保密", .duty⟩
theorem rule_b8a8b0246b34_8 (e : Evidence) :
    review check_b8a8b0246b34_8 e = outcome check_b8a8b0246b34_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8a8b0246b34_8.context = .yes ∧ e.party check_b8a8b0246b34_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8a8b0246b34_8.action = .yes ∧ qualification check_b8a8b0246b34_8 e = .yes :=
  review_iff check_b8a8b0246b34_8 e
example : tests check_b8a8b0246b34_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第三十一条（节选）　审计机关发现内部审计报告不适当或者不合法，应当责令其单位限期改正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8a8b0246b34_31 : Rule :=
  ⟨"审计机关发现内部审计报告不适当或者不合法，", "本分句依上下文确定的适用主体", "", "责令其单位限期改正", .duty⟩
theorem rule_b8a8b0246b34_31 (e : Evidence) :
    review check_b8a8b0246b34_31 e = outcome check_b8a8b0246b34_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8a8b0246b34_31.context = .yes ∧ e.party check_b8a8b0246b34_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8a8b0246b34_31.action = .yes ∧ qualification check_b8a8b0246b34_31 e = .yes :=
  review_iff check_b8a8b0246b34_31 e
example : tests check_b8a8b0246b34_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第二十五条（节选）　涉及国家安全、国家秘密气象资料的提供和使用等活动，应当同时遵守有关国家安全和保守国家秘密的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1fd2b37119a_25 : Rule :=
  ⟨"涉及国家安全、国家秘密气象资料的提供和使用等活动，", "本分句依上下文确定的适用主体", "", "同时遵守有关国家安全和保守国家秘密的规定", .duty⟩
theorem rule_d1fd2b37119a_25 (e : Evidence) :
    review check_d1fd2b37119a_25 e = outcome check_d1fd2b37119a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1fd2b37119a_25.context = .yes ∧ e.party check_d1fd2b37119a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1fd2b37119a_25.action = .yes ∧ qualification check_d1fd2b37119a_25 e = .yes :=
  review_iff check_d1fd2b37119a_25 e
example : tests check_d1fd2b37119a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第三条（节选）　在本省辖区内从事商品经营和提供服务的法人，其他组织和个人（以下简称经营者）应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5381e953ac77_3 : Rule :=
  ⟨"在本省辖区内从事商品经营和提供服务的法人，其他组织和个人（以下简称经营者）", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_5381e953ac77_3 (e : Evidence) :
    review check_5381e953ac77_3 e = outcome check_5381e953ac77_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5381e953ac77_3.context = .yes ∧ e.party check_5381e953ac77_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5381e953ac77_3.action = .yes ∧ qualification check_5381e953ac77_3 e = .yes :=
  review_iff check_5381e953ac77_3 e
example : tests check_5381e953ac77_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十七条（节选）　进入或者途经本省运输动物的车辆，应当在指定通道通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d327951cded6_27 : Rule :=
  ⟨"进入或者途经本省运输动物的车辆，", "本分句依上下文确定的适用主体", "", "在指定通道通行", .duty⟩
theorem rule_d327951cded6_27 (e : Evidence) :
    review check_d327951cded6_27 e = outcome check_d327951cded6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d327951cded6_27.context = .yes ∧ e.party check_d327951cded6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d327951cded6_27.action = .yes ∧ qualification check_d327951cded6_27 e = .yes :=
  review_iff check_d327951cded6_27 e
example : tests check_d327951cded6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第六条（节选）　医疗救助基金与基本医疗保险基金的统筹层次应当相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afcbd31cdcbd_6 : Rule :=
  ⟨"医疗救助基金与基本医疗保险基金的统筹层次", "本分句依上下文确定的适用主体", "", "相协调", .duty⟩
theorem rule_afcbd31cdcbd_6 (e : Evidence) :
    review check_afcbd31cdcbd_6 e = outcome check_afcbd31cdcbd_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcbd31cdcbd_6.context = .yes ∧ e.party check_afcbd31cdcbd_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcbd31cdcbd_6.action = .yes ∧ qualification check_afcbd31cdcbd_6 e = .yes :=
  review_iff check_afcbd31cdcbd_6 e
example : tests check_afcbd31cdcbd_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第四十五条（节选）　医疗保障经办机构、定点医药机构等单位及其工作人员和参保人员等人员不得通过伪造、变造、隐匿、涂改、销毁医学文书、医学证明、会计凭证、电子信息等有关资料，或者虚构医药服务项目等方式，骗取医疗保障基金。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afcbd31cdcbd_45 : Rule :=
  ⟨"医疗保障经办机构、定点医药机构等单位及其工作人员和参保人员等人员", "医疗保障经办机构、定点医药机构等单位及其工作人员和参保人员等人员", "", "通过伪造、变造、隐匿、涂改、销毁医学文书、医学证明、会计凭证、电子信息等有关资料，或者虚构医药服务项目等方式，骗取医疗保障基金", .ban⟩
theorem rule_afcbd31cdcbd_45 (e : Evidence) :
    review check_afcbd31cdcbd_45 e = outcome check_afcbd31cdcbd_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcbd31cdcbd_45.context = .yes ∧ e.party check_afcbd31cdcbd_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcbd31cdcbd_45.action = .yes ∧ qualification check_afcbd31cdcbd_45 e = .yes :=
  review_iff check_afcbd31cdcbd_45 e
example : tests check_afcbd31cdcbd_45 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第六十四条（节选）　城乡居民大病保险资金、长期护理保险资金的使用按照国家有关规定执行，县级以上人民政府医疗保障行政部门应当加强监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afcbd31cdcbd_64 : Rule :=
  ⟨"城乡居民大病保险资金、长期护理保险资金的使用按照国家有关规定执行", "县级以上人民政府医疗保障行政部门", "", "加强监督", .duty⟩
theorem rule_afcbd31cdcbd_64 (e : Evidence) :
    review check_afcbd31cdcbd_64 e = outcome check_afcbd31cdcbd_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcbd31cdcbd_64.context = .yes ∧ e.party check_afcbd31cdcbd_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcbd31cdcbd_64.action = .yes ∧ qualification check_afcbd31cdcbd_64 e = .yes :=
  review_iff check_afcbd31cdcbd_64 e
example : tests check_afcbd31cdcbd_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十二条（节选）　建（构）筑物的所有权人、管理人、使用人以及其他单位和个人，可以选择向建（构）筑物所在地城市、县文物或者城乡规划主管部门推荐不可移动文物、历史建筑。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a7768162515_12 : Rule :=
  ⟨"建（构）筑物的所有权人、管理人、使用人以及其他单位和个人，", "本分句依上下文确定的适用主体", "", "选择向建（构）筑物所在地城市、县文物或者城乡规划主管部门推荐不可移动文物、历史建筑", .choice⟩
theorem rule_6a7768162515_12 (e : Evidence) :
    review check_6a7768162515_12 e = outcome check_6a7768162515_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a7768162515_12.context = .yes ∧ e.party check_6a7768162515_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a7768162515_12.action = .yes ∧ qualification check_6a7768162515_12 e = .yes :=
  review_iff check_6a7768162515_12 e
example : tests check_6a7768162515_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十九条（节选）　经营者不得就自己经营商品的质量、性能、价格、交易条件等与其他经营者经营的同类商品作对比宣传，或者捏造、散布虚假事实，损害竞争对手的商业信誉、商品声誉。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_edfff2d48ad5_19 : Rule :=
  ⟨"经营者", "经营者", "", "就自己经营商品的质量、性能、价格、交易条件等与其他经营者经营的同类商品作对比宣传，或者捏造、散布虚假事实，损害竞争对手的商业信誉、商品声誉", .ban⟩
theorem rule_edfff2d48ad5_19 (e : Evidence) :
    review check_edfff2d48ad5_19 e = outcome check_edfff2d48ad5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_edfff2d48ad5_19.context = .yes ∧ e.party check_edfff2d48ad5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edfff2d48ad5_19.action = .yes ∧ qualification check_edfff2d48ad5_19 e = .yes :=
  review_iff check_edfff2d48ad5_19 e
example : tests check_edfff2d48ad5_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十条（节选）　人身安全保护令由人民法院执行，公安部门以及居民委员会、村民委员会、妇女联合会、学校等应当协助执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f945b5241f_30 : Rule :=
  ⟨"人身安全保护令由人民法院执行，公安部门以及居民委员会、村民委员会、妇女联合会、学校等", "本分句依上下文确定的适用主体", "", "协助执行", .duty⟩
theorem rule_b1f945b5241f_30 (e : Evidence) :
    review check_b1f945b5241f_30 e = outcome check_b1f945b5241f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f945b5241f_30.context = .yes ∧ e.party check_b1f945b5241f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f945b5241f_30.action = .yes ∧ qualification check_b1f945b5241f_30 e = .yes :=
  review_iff check_b1f945b5241f_30 e
example : tests check_b1f945b5241f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第三十九条（节选）　电力行政管理部门向公安机关移送涉嫌犯罪的窃电案件，应当附涉嫌犯罪案件的调查报告、涉案物品清单以及其他有关涉嫌犯罪的材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad98c66443ab_39 : Rule :=
  ⟨"电力行政管理部门向公安机关移送涉嫌犯罪的窃电案件，", "本分句依上下文确定的适用主体", "", "附涉嫌犯罪案件的调查报告、涉案物品清单以及其他有关涉嫌犯罪的材料", .duty⟩
theorem rule_ad98c66443ab_39 (e : Evidence) :
    review check_ad98c66443ab_39 e = outcome check_ad98c66443ab_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad98c66443ab_39.context = .yes ∧ e.party check_ad98c66443ab_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad98c66443ab_39.action = .yes ∧ qualification check_ad98c66443ab_39 e = .yes :=
  review_iff check_ad98c66443ab_39 e
example : tests check_ad98c66443ab_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第十三条（节选）　行业资质被取消后不得从事司法鉴定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7757cac9279_13 : Rule :=
  ⟨"行业资质被取消后", "本分句依上下文确定的适用主体", "", "从事司法鉴定", .ban⟩
theorem rule_a7757cac9279_13 (e : Evidence) :
    review check_a7757cac9279_13 e = outcome check_a7757cac9279_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7757cac9279_13.context = .yes ∧ e.party check_a7757cac9279_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7757cac9279_13.action = .yes ∧ qualification check_a7757cac9279_13 e = .yes :=
  review_iff check_a7757cac9279_13 e
example : tests check_a7757cac9279_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第二十六条（节选）　司法鉴定机构受理鉴定委托后，应当指派本机构两名以上具有相关专业司法鉴定事项执业资格的司法鉴定人进行鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7757cac9279_26 : Rule :=
  ⟨"司法鉴定机构受理鉴定委托后，", "本分句依上下文确定的适用主体", "", "指派本机构两名以上具有相关专业司法鉴定事项执业资格的司法鉴定人进行鉴定", .duty⟩
theorem rule_a7757cac9279_26 (e : Evidence) :
    review check_a7757cac9279_26 e = outcome check_a7757cac9279_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7757cac9279_26.context = .yes ∧ e.party check_a7757cac9279_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7757cac9279_26.action = .yes ∧ qualification check_a7757cac9279_26 e = .yes :=
  review_iff check_a7757cac9279_26 e
example : tests check_a7757cac9279_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第四条（节选）　渤海上京遗址的保护应当坚持保护为主、抢救第一、合理利用、加强管理的方针，确保渤海上京遗址的真实性和完整性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65200513a5f1_4 : Rule :=
  ⟨"渤海上京遗址的保护", "渤海上京遗址的保护", "", "坚持保护为主、抢救第一、合理利用、加强管理的方针，确保渤海上京遗址的真实性和完整性", .duty⟩
theorem rule_65200513a5f1_4 (e : Evidence) :
    review check_65200513a5f1_4 e = outcome check_65200513a5f1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_65200513a5f1_4.context = .yes ∧ e.party check_65200513a5f1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65200513a5f1_4.action = .yes ∧ qualification check_65200513a5f1_4 e = .yes :=
  review_iff check_65200513a5f1_4 e
example : tests check_65200513a5f1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十六条（节选）　跨省转入危险废物应当以综合利用为主，严格控制危险废物转入本省进行焚烧、填埋处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e85cf7fb87a_26 : Rule :=
  ⟨"跨省转入危险废物", "本分句依上下文确定的适用主体", "", "以综合利用为主，严格控制危险废物转入本省进行焚烧、填埋处置", .duty⟩
theorem rule_9e85cf7fb87a_26 (e : Evidence) :
    review check_9e85cf7fb87a_26 e = outcome check_9e85cf7fb87a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e85cf7fb87a_26.context = .yes ∧ e.party check_9e85cf7fb87a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e85cf7fb87a_26.action = .yes ∧ qualification check_9e85cf7fb87a_26 e = .yes :=
  review_iff check_9e85cf7fb87a_26 e
example : tests check_9e85cf7fb87a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十七条（节选）　设区的市级人民政府之间可以建立跨行政区域危险废物污染联防联控机制，加强信息共享、区域合作和执法联动。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e85cf7fb87a_27 : Rule :=
  ⟨"设区的市级人民政府之间", "本分句依上下文确定的适用主体", "", "建立跨行政区域危险废物污染联防联控机制，加强信息共享、区域合作和执法联动", .choice⟩
theorem rule_9e85cf7fb87a_27 (e : Evidence) :
    review check_9e85cf7fb87a_27 e = outcome check_9e85cf7fb87a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e85cf7fb87a_27.context = .yes ∧ e.party check_9e85cf7fb87a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e85cf7fb87a_27.action = .yes ∧ qualification check_9e85cf7fb87a_27 e = .yes :=
  review_iff check_9e85cf7fb87a_27 e
example : tests check_9e85cf7fb87a_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第三十条（节选）　相邻设区的市级人民政府可以开展区域合作，统筹处置医疗废物和参照医疗废物管理的固体废物。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e85cf7fb87a_30 : Rule :=
  ⟨"相邻设区的市级人民政府", "相邻设区的市级人民政府", "", "开展区域合作，统筹处置医疗废物和参照医疗废物管理的固体废物", .choice⟩
theorem rule_9e85cf7fb87a_30 (e : Evidence) :
    review check_9e85cf7fb87a_30 e = outcome check_9e85cf7fb87a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e85cf7fb87a_30.context = .yes ∧ e.party check_9e85cf7fb87a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e85cf7fb87a_30.action = .yes ∧ qualification check_9e85cf7fb87a_30 e = .yes :=
  review_iff check_9e85cf7fb87a_30 e
example : tests check_9e85cf7fb87a_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第三十二条（节选）　检测居民室内温度时，应当以居民卧室、起居室（厅）门进深二分之一处距地面一点四米高点为检测点进行检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e963ceef32e_32 : Rule :=
  ⟨"检测居民室内温度时，", "本分句依上下文确定的适用主体", "", "以居民卧室、起居室（厅）门进深二分之一处距地面一点四米高点为检测点进行检测", .duty⟩
theorem rule_4e963ceef32e_32 (e : Evidence) :
    review check_4e963ceef32e_32 e = outcome check_4e963ceef32e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e963ceef32e_32.context = .yes ∧ e.party check_4e963ceef32e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e963ceef32e_32.action = .yes ∧ qualification check_4e963ceef32e_32 e = .yes :=
  review_iff check_4e963ceef32e_32 e
example : tests check_4e963ceef32e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十三条（节选）　房地产开发用地应当以出让方式取得；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd1a5c8936f2_13 : Rule :=
  ⟨"房地产开发用地", "本分句依上下文确定的适用主体", "", "以出让方式取得", .duty⟩
theorem rule_cd1a5c8936f2_13 (e : Evidence) :
    review check_cd1a5c8936f2_13 e = outcome check_cd1a5c8936f2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd1a5c8936f2_13.context = .yes ∧ e.party check_cd1a5c8936f2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd1a5c8936f2_13.action = .yes ∧ qualification check_cd1a5c8936f2_13 e = .yes :=
  review_iff check_cd1a5c8936f2_13 e
example : tests check_cd1a5c8936f2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十二条（节选）　省生态环境主管部门对超过重点大气污染物排放总量控制指标或者未完成大气环境质量目标的地区，应当暂停审批该地区新增重点大气污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97badc8bd6e7_12 : Rule :=
  ⟨"省生态环境主管部门对超过重点大气污染物排放总量控制指标或者未完成大气环境质量目标的地区，", "本分句依上下文确定的适用主体", "", "暂停审批该地区新增重点大气污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表", .duty⟩
theorem rule_97badc8bd6e7_12 (e : Evidence) :
    review check_97badc8bd6e7_12 e = outcome check_97badc8bd6e7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_97badc8bd6e7_12.context = .yes ∧ e.party check_97badc8bd6e7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97badc8bd6e7_12.action = .yes ∧ qualification check_97badc8bd6e7_12 e = .yes :=
  review_iff check_97badc8bd6e7_12 e
example : tests check_97badc8bd6e7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第三十九条（节选）　公安机关交通管理部门对不符合注册登记地执行的排放标准的机动车，不得办理注册登记。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97badc8bd6e7_39 : Rule :=
  ⟨"公安机关交通管理部门对不符合注册登记地执行的排放标准的机动车，", "本分句依上下文确定的适用主体", "", "办理注册登记", .ban⟩
theorem rule_97badc8bd6e7_39 (e : Evidence) :
    review check_97badc8bd6e7_39 e = outcome check_97badc8bd6e7_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_97badc8bd6e7_39.context = .yes ∧ e.party check_97badc8bd6e7_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97badc8bd6e7_39.action = .yes ∧ qualification check_97badc8bd6e7_39 e = .yes :=
  review_iff check_97badc8bd6e7_39 e
example : tests check_97badc8bd6e7_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第六十一条（节选）　重点区域内设区的市级人民政府应当制定更高标准的预警预报要求和应对措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97badc8bd6e7_61 : Rule :=
  ⟨"重点区域内设区的市级人民政府", "重点区域内设区的市级人民政府", "", "制定更高标准的预警预报要求和应对措施", .duty⟩
theorem rule_97badc8bd6e7_61 (e : Evidence) :
    review check_97badc8bd6e7_61 e = outcome check_97badc8bd6e7_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_97badc8bd6e7_61.context = .yes ∧ e.party check_97badc8bd6e7_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97badc8bd6e7_61.action = .yes ∧ qualification check_97badc8bd6e7_61 e = .yes :=
  review_iff check_97badc8bd6e7_61 e
example : tests check_97badc8bd6e7_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十三条（节选）　企业和奶站从收购生牛奶之时起应当在四十八小时内公布常规检验结果，并通知奶样检验不符合质量标准的奶户、场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0256bb63654b_33 : Rule :=
  ⟨"企业和奶站从收购生牛奶之时起", "本分句依上下文确定的适用主体", "", "在四十八小时内公布常规检验结果，并通知奶样检验不符合质量标准的奶户、场", .duty⟩
theorem rule_0256bb63654b_33 (e : Evidence) :
    review check_0256bb63654b_33 e = outcome check_0256bb63654b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0256bb63654b_33.context = .yes ∧ e.party check_0256bb63654b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0256bb63654b_33.action = .yes ∧ qualification check_0256bb63654b_33 e = .yes :=
  review_iff check_0256bb63654b_33 e
example : tests check_0256bb63654b_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十九条（节选）　宗教教职人员及宗教团体、宗教院校、宗教活动场所的工作人员离职或者死亡后，其保管、使用的属于宗教团体、宗教院校、宗教活动场所的财产，应当交还或者予以收回。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38e54e2cbd06_39 : Rule :=
  ⟨"宗教教职人员及宗教团体、宗教院校、宗教活动场所的工作人员离职或者死亡后，其保管、使用的属于宗教团体、宗教院校、宗教活动场所的财产，", "本分句依上下文确定的适用主体", "", "交还或者予以收回", .duty⟩
theorem rule_38e54e2cbd06_39 (e : Evidence) :
    review check_38e54e2cbd06_39 e = outcome check_38e54e2cbd06_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_38e54e2cbd06_39.context = .yes ∧ e.party check_38e54e2cbd06_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38e54e2cbd06_39.action = .yes ∧ qualification check_38e54e2cbd06_39 e = .yes :=
  review_iff check_38e54e2cbd06_39 e
example : tests check_38e54e2cbd06_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三条（节选）　义务教育必须贯彻国家教育方针，努力提高教育质量，使儿童、少年在品德、智力、体质等方面全面发展，为培养有理想、有道德、有文化、有纪律的社会主义建设人才打下良好基础。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32b7abce4e02_3 : Rule :=
  ⟨"义务教育", "本分句依上下文确定的适用主体", "", "贯彻国家教育方针，努力提高教育质量，使儿童、少年在品德、智力、体质等方面全面发展，为培养有理想、有道德、有文化、有纪律的社会主义建设人才打下良好基础", .duty⟩
theorem rule_32b7abce4e02_3 (e : Evidence) :
    review check_32b7abce4e02_3 e = outcome check_32b7abce4e02_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_32b7abce4e02_3.context = .yes ∧ e.party check_32b7abce4e02_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32b7abce4e02_3.action = .yes ∧ qualification check_32b7abce4e02_3 e = .yes :=
  review_iff check_32b7abce4e02_3 e
example : tests check_32b7abce4e02_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第三条（节选）　常务委员会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c1bc09cc0a7_3 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使", .duty⟩
theorem rule_4c1bc09cc0a7_3 (e : Evidence) :
    review check_4c1bc09cc0a7_3 e = outcome check_4c1bc09cc0a7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c1bc09cc0a7_3.context = .yes ∧ e.party check_4c1bc09cc0a7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c1bc09cc0a7_3.action = .yes ∧ qualification check_4c1bc09cc0a7_3 e = .yes :=
  review_iff check_4c1bc09cc0a7_3 e
example : tests check_4c1bc09cc0a7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十四条（节选）　收支帐目应当及时公布，接受居民监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_caba268d0afc_24 : Rule :=
  ⟨"收支帐目", "本分句依上下文确定的适用主体", "及时", "公布，接受居民监督", .duty⟩
theorem rule_caba268d0afc_24 (e : Evidence) :
    review check_caba268d0afc_24 e = outcome check_caba268d0afc_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_caba268d0afc_24.context = .yes ∧ e.party check_caba268d0afc_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caba268d0afc_24.action = .yes ∧ qualification check_caba268d0afc_24 e = .yes :=
  review_iff check_caba268d0afc_24 e
example : tests check_caba268d0afc_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十六条（节选）　居民委员会讨论有关问题，需要这些单位参加会议时，这些单位应当派代表参加，并且遵守居民委员会的有关决定和居民公约。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_caba268d0afc_26 : Rule :=
  ⟨"居民委员会讨论有关问题，需要这些单位参加会议时", "这些单位", "", "派代表参加，并且遵守居民委员会的有关决定和居民公约", .duty⟩
theorem rule_caba268d0afc_26 (e : Evidence) :
    review check_caba268d0afc_26 e = outcome check_caba268d0afc_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_caba268d0afc_26.context = .yes ∧ e.party check_caba268d0afc_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caba268d0afc_26.action = .yes ∧ qualification check_caba268d0afc_26 e = .yes :=
  review_iff check_caba268d0afc_26 e
example : tests check_caba268d0afc_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第九条（节选）　取得教师资格的公民，可以在本级及其以下等级的各类学校和其他教育机构担任教师。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_34ed1c097421_9 : Rule :=
  ⟨"取得教师资格的公民，", "本分句依上下文确定的适用主体", "", "在本级及其以下等级的各类学校和其他教育机构担任教师", .choice⟩
theorem rule_34ed1c097421_9 (e : Evidence) :
    review check_34ed1c097421_9 e = outcome check_34ed1c097421_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_34ed1c097421_9.context = .yes ∧ e.party check_34ed1c097421_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34ed1c097421_9.action = .yes ∧ qualification check_34ed1c097421_9 e = .yes :=
  review_iff check_34ed1c097421_9 e
example : tests check_34ed1c097421_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第十四条（节选）　民族自治地方人民政府在执行国家税法时，除应由国家统一审批的减免税收项目以外，对属于地方财政收入需要从税收上加以照顾和鼓励的，经报请省人民政府批准，可以实行减税或免税。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4304734b002e_14 : Rule :=
  ⟨"民族自治地方人民政府在执行国家税法时，除应由国家统一审批的减免税收项目以外，对属于地方财政收入需要从税收上加以照顾和鼓励的，经报请省人民政府批准，", "本分句依上下文确定的适用主体", "", "实行减税或免税", .choice⟩
theorem rule_4304734b002e_14 (e : Evidence) :
    review check_4304734b002e_14 e = outcome check_4304734b002e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4304734b002e_14.context = .yes ∧ e.party check_4304734b002e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4304734b002e_14.action = .yes ∧ qualification check_4304734b002e_14 e = .yes :=
  review_iff check_4304734b002e_14 e
example : tests check_4304734b002e_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十八条（节选）　临时应急取水结束后，应当停止取水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abb45b412ec9_18 : Rule :=
  ⟨"临时应急取水结束后，", "本分句依上下文确定的适用主体", "", "停止取水", .duty⟩
theorem rule_abb45b412ec9_18 (e : Evidence) :
    review check_abb45b412ec9_18 e = outcome check_abb45b412ec9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_abb45b412ec9_18.context = .yes ∧ e.party check_abb45b412ec9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abb45b412ec9_18.action = .yes ∧ qualification check_abb45b412ec9_18 e = .yes :=
  review_iff check_abb45b412ec9_18 e
example : tests check_abb45b412ec9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第五条（节选）　动物实验设计和实验活动应当遵循替代、减少和优化的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba49bb382bdf_5 : Rule :=
  ⟨"动物实验设计和实验活动", "动物实验设计和实验活动", "", "遵循替代、减少和优化的原则", .duty⟩
theorem rule_ba49bb382bdf_5 (e : Evidence) :
    review check_ba49bb382bdf_5 e = outcome check_ba49bb382bdf_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba49bb382bdf_5.context = .yes ∧ e.party check_ba49bb382bdf_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba49bb382bdf_5.action = .yes ∧ qualification check_ba49bb382bdf_5 e = .yes :=
  review_iff check_ba49bb382bdf_5 e
example : tests check_ba49bb382bdf_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第六条（节选）　审计机关和审计人员办理审计事项，应当客观公正，实事求是，廉洁奉公，保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8b5bce993c6_6 : Rule :=
  ⟨"审计机关和审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "客观公正，实事求是，廉洁奉公，保守秘密", .duty⟩
theorem rule_b8b5bce993c6_6 (e : Evidence) :
    review check_b8b5bce993c6_6 e = outcome check_b8b5bce993c6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_6.context = .yes ∧ e.party check_b8b5bce993c6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_6.action = .yes ∧ qualification check_b8b5bce993c6_6 e = .yes :=
  review_iff check_b8b5bce993c6_6 e
example : tests check_b8b5bce993c6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十七条（节选）　审计机关通报或者公布审计结果，应当遵守法律、法规规定，依法保守国家秘密和被审计单位的商业秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8b5bce993c6_37 : Rule :=
  ⟨"审计机关通报或者公布审计结果，", "本分句依上下文确定的适用主体", "", "遵守法律、法规规定，依法保守国家秘密和被审计单位的商业秘密", .duty⟩
theorem rule_b8b5bce993c6_37 (e : Evidence) :
    review check_b8b5bce993c6_37 e = outcome check_b8b5bce993c6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_37.context = .yes ∧ e.party check_b8b5bce993c6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_37.action = .yes ∧ qualification check_b8b5bce993c6_37 e = .yes :=
  review_iff check_b8b5bce993c6_37 e
example : tests check_b8b5bce993c6_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十六条（节选）　被审计单位拒不执行的，应当申请人民法院强制执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8b5bce993c6_46 : Rule :=
  ⟨"被审计单位拒不执行的，", "本分句依上下文确定的适用主体", "", "申请人民法院强制执行", .duty⟩
theorem rule_b8b5bce993c6_46 (e : Evidence) :
    review check_b8b5bce993c6_46 e = outcome check_b8b5bce993c6_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8b5bce993c6_46.context = .yes ∧ e.party check_b8b5bce993c6_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8b5bce993c6_46.action = .yes ∧ qualification check_b8b5bce993c6_46 e = .yes :=
  review_iff check_b8b5bce993c6_46 e
example : tests check_b8b5bce993c6_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三十四条（节选）　设区的市的人民政府（行政公署）、县级人民政府应当依托本地区气候、森林、温泉、民族医药、红色文化、民族文化等资源，开发和引进健康养生、避暑养老、旅居养老、生态康养、中医保健等地方特色品牌康养项目，发展“银发经济”，推进居家和社区养老服务多业态发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fce799a30c2e_34 : Rule :=
  ⟨"设区的市的人民政府（行政公署）、县级人民政府", "设区的市的人民政府（行政公署）、县级人民政府", "", "依托本地区气候、森林、温泉、民族医药、红色文化、民族文化等资源，开发和引进健康养生、避暑养老、旅居养老、生态康养、中医保健等地方特色品牌康养项目，发展“银发经济”，推进居家和社区养老服务多业态发展", .duty⟩
theorem rule_fce799a30c2e_34 (e : Evidence) :
    review check_fce799a30c2e_34 e = outcome check_fce799a30c2e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fce799a30c2e_34.context = .yes ∧ e.party check_fce799a30c2e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fce799a30c2e_34.action = .yes ∧ qualification check_fce799a30c2e_34 e = .yes :=
  review_iff check_fce799a30c2e_34 e
example : tests check_fce799a30c2e_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二十条（节选）　工会应当督促企业科学确定新就业形态劳动者的工作时间、工作量、劳动强度、劳动报酬构成、劳动报酬支付办法等，强化职业伤害保障，依法参加社会保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d15cef4cd80c_20 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "督促企业科学确定新就业形态劳动者的工作时间、工作量、劳动强度、劳动报酬构成、劳动报酬支付办法等，强化职业伤害保障，依法参加社会保险", .duty⟩
theorem rule_d15cef4cd80c_20 (e : Evidence) :
    review check_d15cef4cd80c_20 e = outcome check_d15cef4cd80c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d15cef4cd80c_20.context = .yes ∧ e.party check_d15cef4cd80c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d15cef4cd80c_20.action = .yes ∧ qualification check_d15cef4cd80c_20 e = .yes :=
  review_iff check_d15cef4cd80c_20 e
example : tests check_d15cef4cd80c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第二十四条（节选）　县级以上人民政府及有关部门、各类园区应当支持企业、高等学校、科研机构等建设数字经济领域科技企业孵化器、大学科技园和众创空间等线上线下创新创业平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40d861e5aaf1_24 : Rule :=
  ⟨"县级以上人民政府及有关部门、各类园区", "本分句依上下文确定的适用主体", "", "支持企业、高等学校、科研机构等建设数字经济领域科技企业孵化器、大学科技园和众创空间等线上线下创新创业平台", .duty⟩
theorem rule_40d861e5aaf1_24 (e : Evidence) :
    review check_40d861e5aaf1_24 e = outcome check_40d861e5aaf1_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_40d861e5aaf1_24.context = .yes ∧ e.party check_40d861e5aaf1_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40d861e5aaf1_24.action = .yes ∧ qualification check_40d861e5aaf1_24 e = .yes :=
  review_iff check_40d861e5aaf1_24 e
example : tests check_40d861e5aaf1_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第七十七条（节选）　县级以上人民政府应当落实本省人才振兴政策措施，以柔性引进、人才返乡、人才项目等多元手段，加大数字经济人才引进力度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40d861e5aaf1_77 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "落实本省人才振兴政策措施，以柔性引进、人才返乡、人才项目等多元手段，加大数字经济人才引进力度", .duty⟩
theorem rule_40d861e5aaf1_77 (e : Evidence) :
    review check_40d861e5aaf1_77 e = outcome check_40d861e5aaf1_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_40d861e5aaf1_77.context = .yes ∧ e.party check_40d861e5aaf1_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40d861e5aaf1_77.action = .yes ∧ qualification check_40d861e5aaf1_77 e = .yes :=
  review_iff check_40d861e5aaf1_77 e
example : tests check_40d861e5aaf1_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十七条（节选）　本条例规定范围内的单位，开展文明单位建设活动一年以上，取得明显成绩，经过自评，可以向县（市、区）精神文明建设指导委员会办公室起始申报县级文明单位。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_199f3cada03f_17 : Rule :=
  ⟨"本条例规定范围内的单位，开展文明单位建设活动一年以上，取得明显成绩，经过自评，", "本分句依上下文确定的适用主体", "", "向县（市、区）精神文明建设指导委员会办公室起始申报县级文明单位", .choice⟩
theorem rule_199f3cada03f_17 (e : Evidence) :
    review check_199f3cada03f_17 e = outcome check_199f3cada03f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_199f3cada03f_17.context = .yes ∧ e.party check_199f3cada03f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_199f3cada03f_17.action = .yes ∧ qualification check_199f3cada03f_17 e = .yes :=
  review_iff check_199f3cada03f_17 e
example : tests check_199f3cada03f_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第二十七条（节选）　学校应当主动配合公安机关维护校园周边治安，预防和制止扰乱教学秩序或者危害未成年学生人身、财产安全的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e306630cda0_27 : Rule :=
  ⟨"学校", "学校", "", "主动配合公安机关维护校园周边治安，预防和制止扰乱教学秩序或者危害未成年学生人身、财产安全的行为", .duty⟩
theorem rule_8e306630cda0_27 (e : Evidence) :
    review check_8e306630cda0_27 e = outcome check_8e306630cda0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e306630cda0_27.context = .yes ∧ e.party check_8e306630cda0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e306630cda0_27.action = .yes ∧ qualification check_8e306630cda0_27 e = .yes :=
  review_iff check_8e306630cda0_27 e
example : tests check_8e306630cda0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十七条（节选）　社区居民委员会、村民委员会应当协助有关部门预防和制止侵害未成年人合法权益的违法犯罪行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8e306630cda0_37 : Rule :=
  ⟨"社区居民委员会、村民委员会", "社区居民委员会、村民委员会", "", "协助有关部门预防和制止侵害未成年人合法权益的违法犯罪行为", .duty⟩
theorem rule_8e306630cda0_37 (e : Evidence) :
    review check_8e306630cda0_37 e = outcome check_8e306630cda0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e306630cda0_37.context = .yes ∧ e.party check_8e306630cda0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e306630cda0_37.action = .yes ∧ qualification check_8e306630cda0_37 e = .yes :=
  review_iff check_8e306630cda0_37 e
example : tests check_8e306630cda0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第六条（节选）　县级以上人民政府发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设（城市管理）、交通运输、水行政、农业农村、文化和旅游、应急管理、国有资产监督管理等部门应当加强协作配合，按照职责分工做好林长制相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08e2b34a6958_6 : Rule :=
  ⟨"县级以上人民政府发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设（城市管理）、交通运输、水行政、农业农村、文化和旅游、应急管理、国有资产监督管理等部门", "县级以上人民政府发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设（城市管理）、交通运输、水行政、农业农村、文化和旅游、应急管理、国有资产监督管理等部门", "", "加强协作配合，按照职责分工做好林长制相关工作", .duty⟩
theorem rule_08e2b34a6958_6 (e : Evidence) :
    review check_08e2b34a6958_6 e = outcome check_08e2b34a6958_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_08e2b34a6958_6.context = .yes ∧ e.party check_08e2b34a6958_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08e2b34a6958_6.action = .yes ∧ qualification check_08e2b34a6958_6 e = .yes :=
  review_iff check_08e2b34a6958_6 e
example : tests check_08e2b34a6958_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第四条（节选）　县级以上人民政府应当加强基层林场（所）森林防火能力建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca5fde6b4452_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强基层林场（所）森林防火能力建设", .duty⟩
theorem rule_ca5fde6b4452_4 (e : Evidence) :
    review check_ca5fde6b4452_4 e = outcome check_ca5fde6b4452_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca5fde6b4452_4.context = .yes ∧ e.party check_ca5fde6b4452_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca5fde6b4452_4.action = .yes ∧ qualification check_ca5fde6b4452_4 e = .yes :=
  review_iff check_ca5fde6b4452_4 e
example : tests check_ca5fde6b4452_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第四十一条（节选）　民政部门对符合医疗救助条件的贫困残疾人和重度残疾人，应当按照医疗救助政策给予救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c10d98d54c1_41 : Rule :=
  ⟨"民政部门对符合医疗救助条件的贫困残疾人和重度残疾人，", "本分句依上下文确定的适用主体", "", "按照医疗救助政策给予救助", .duty⟩
theorem rule_0c10d98d54c1_41 (e : Evidence) :
    review check_0c10d98d54c1_41 e = outcome check_0c10d98d54c1_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c10d98d54c1_41.context = .yes ∧ e.party check_0c10d98d54c1_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c10d98d54c1_41.action = .yes ∧ qualification check_0c10d98d54c1_41 e = .yes :=
  review_iff check_0c10d98d54c1_41 e
example : tests check_0c10d98d54c1_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第八条（节选）　县级以上人民政府卫生和计划生育行政部门，应当将本行政区域内经市级以上人民政府卫生和计划生育行政部门许可的开展婚前保健工作的妇幼保健机构或者医疗机构（以下统称医疗保健机构）的名单，送同级人民政府民政部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2faecfb8e650_8 : Rule :=
  ⟨"县级以上人民政府卫生和计划生育行政部门，", "本分句依上下文确定的适用主体", "", "将本行政区域内经市级以上人民政府卫生和计划生育行政部门许可的开展婚前保健工作的妇幼保健机构或者医疗机构（以下统称医疗保健机构）的名单，送同级人民政府民政部门备案", .duty⟩
theorem rule_2faecfb8e650_8 (e : Evidence) :
    review check_2faecfb8e650_8 e = outcome check_2faecfb8e650_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2faecfb8e650_8.context = .yes ∧ e.party check_2faecfb8e650_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2faecfb8e650_8.action = .yes ∧ qualification check_2faecfb8e650_8 e = .yes :=
  review_iff check_2faecfb8e650_8 e
example : tests check_2faecfb8e650_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十一条（节选）　婚姻登记机关在办理结婚登记时，应当查验并留存男女双方婚前医学检查证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2faecfb8e650_11 : Rule :=
  ⟨"婚姻登记机关在办理结婚登记时，", "本分句依上下文确定的适用主体", "", "查验并留存男女双方婚前医学检查证明", .duty⟩
theorem rule_2faecfb8e650_11 (e : Evidence) :
    review check_2faecfb8e650_11 e = outcome check_2faecfb8e650_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2faecfb8e650_11.context = .yes ∧ e.party check_2faecfb8e650_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2faecfb8e650_11.action = .yes ∧ qualification check_2faecfb8e650_11 e = .yes :=
  review_iff check_2faecfb8e650_11 e
example : tests check_2faecfb8e650_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十三条（节选）　对边远贫困地区交费确有困难的人员应当减免婚前医学检查费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2faecfb8e650_13 : Rule :=
  ⟨"对边远贫困地区交费确有困难的人员", "对边远贫困地区交费确有困难的人员", "", "减免婚前医学检查费用", .duty⟩
theorem rule_2faecfb8e650_13 (e : Evidence) :
    review check_2faecfb8e650_13 e = outcome check_2faecfb8e650_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2faecfb8e650_13.context = .yes ∧ e.party check_2faecfb8e650_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2faecfb8e650_13.action = .yes ∧ qualification check_2faecfb8e650_13 e = .yes :=
  review_iff check_2faecfb8e650_13 e
example : tests check_2faecfb8e650_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十五条（节选）　为民族乡定向培养的教师、干部、医务人员及其他技术人员必须回本乡工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d80eb2d91e9_35 : Rule :=
  ⟨"为民族乡定向培养的教师、干部、医务人员及其他技术人员", "为民族乡定向培养的教师、干部、医务人员及其他技术人员", "", "回本乡工作", .duty⟩
theorem rule_8d80eb2d91e9_35 (e : Evidence) :
    review check_8d80eb2d91e9_35 e = outcome check_8d80eb2d91e9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d80eb2d91e9_35.context = .yes ∧ e.party check_8d80eb2d91e9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d80eb2d91e9_35.action = .yes ∧ qualification check_8d80eb2d91e9_35 e = .yes :=
  review_iff check_8d80eb2d91e9_35 e
example : tests check_8d80eb2d91e9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十二条（节选）　使用涉及国家秘密的气象探测资料，应当经省气象主管机构进行保密技术处理，并按照保密等级采取必要的措施，确保其使用的气象探测资料的安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c50aadf5543a_22 : Rule :=
  ⟨"使用涉及国家秘密的气象探测资料，", "本分句依上下文确定的适用主体", "", "经省气象主管机构进行保密技术处理，并按照保密等级采取必要的措施，确保其使用的气象探测资料的安全", .duty⟩
theorem rule_c50aadf5543a_22 (e : Evidence) :
    review check_c50aadf5543a_22 e = outcome check_c50aadf5543a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c50aadf5543a_22.context = .yes ∧ e.party check_c50aadf5543a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c50aadf5543a_22.action = .yes ∧ qualification check_c50aadf5543a_22 e = .yes :=
  review_iff check_c50aadf5543a_22 e
example : tests check_c50aadf5543a_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第三条（节选）　在本省行政区域内从事气象灾害和气象衍生灾害（以下统称气象灾害）的监测、预报、预警、预防和其他减轻气象灾害等防御活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d08e0b01843_3 : Rule :=
  ⟨"在本省行政区域内从事气象灾害和气象衍生灾害（以下统称气象灾害）的监测、预报、预警、预防和其他减轻气象灾害等防御活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_4d08e0b01843_3 (e : Evidence) :
    review check_4d08e0b01843_3 e = outcome check_4d08e0b01843_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_3.context = .yes ∧ e.party check_4d08e0b01843_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_3.action = .yes ∧ qualification check_4d08e0b01843_3 e = .yes :=
  review_iff check_4d08e0b01843_3 e
example : tests check_4d08e0b01843_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第十六条（节选）　公共媒体和设有气象灾害预警信号播发设施的单位，应当及时、准确地传播气象主管机构所属气象台（站）发布的气象灾害预警信号。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d08e0b01843_16 : Rule :=
  ⟨"公共媒体和设有气象灾害预警信号播发设施的单位，", "本分句依上下文确定的适用主体", "", "及时、准确地传播气象主管机构所属气象台（站）发布的气象灾害预警信号", .duty⟩
theorem rule_4d08e0b01843_16 (e : Evidence) :
    review check_4d08e0b01843_16 e = outcome check_4d08e0b01843_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_16.context = .yes ∧ e.party check_4d08e0b01843_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_16.action = .yes ∧ qualification check_4d08e0b01843_16 e = .yes :=
  review_iff check_4d08e0b01843_16 e
example : tests check_4d08e0b01843_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二十二条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d08e0b01843_22 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_4d08e0b01843_22 (e : Evidence) :
    review check_4d08e0b01843_22 e = outcome check_4d08e0b01843_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_22.context = .yes ∧ e.party check_4d08e0b01843_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_22.action = .yes ∧ qualification check_4d08e0b01843_22 e = .yes :=
  review_iff check_4d08e0b01843_22 e
example : tests check_4d08e0b01843_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二十四条（节选）　气象灾害防御应急预案的启动和终止，应当及时向社会公布，并报告上一级人民政府。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d08e0b01843_24 : Rule :=
  ⟨"气象灾害防御应急预案的启动和终止，", "本分句依上下文确定的适用主体", "及时", "向社会公布，并报告上一级人民政府", .duty⟩
theorem rule_4d08e0b01843_24 (e : Evidence) :
    review check_4d08e0b01843_24 e = outcome check_4d08e0b01843_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d08e0b01843_24.context = .yes ∧ e.party check_4d08e0b01843_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d08e0b01843_24.action = .yes ∧ qualification check_4d08e0b01843_24 e = .yes :=
  review_iff check_4d08e0b01843_24 e
example : tests check_4d08e0b01843_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第八条（节选）　市、县志愿者组织机构可以动员具有相关知识和技能的成年志愿者组成水上搜寻救助队伍，需要时可在水上搜救指挥中心的指挥下参加水上搜寻救助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_918676760e8d_8 : Rule :=
  ⟨"市、县志愿者组织机构", "市、县志愿者组织机构", "", "动员具有相关知识和技能的成年志愿者组成水上搜寻救助队伍，需要时可在水上搜救指挥中心的指挥下参加水上搜寻救助", .choice⟩
theorem rule_918676760e8d_8 (e : Evidence) :
    review check_918676760e8d_8 e = outcome check_918676760e8d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_918676760e8d_8.context = .yes ∧ e.party check_918676760e8d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_918676760e8d_8.action = .yes ∧ qualification check_918676760e8d_8 e = .yes :=
  review_iff check_918676760e8d_8 e
example : tests check_918676760e8d_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十二条（节选）　承担水上搜寻救助和水上遇险报警值守的单位应当对水上搜寻救助设施、遇险报警设备进行定期维护，使其处于良好状态，确保正常使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_918676760e8d_32 : Rule :=
  ⟨"承担水上搜寻救助和水上遇险报警值守的单位", "承担水上搜寻救助和水上遇险报警值守的单位", "", "对水上搜寻救助设施、遇险报警设备进行定期维护，使其处于良好状态，确保正常使用", .duty⟩
theorem rule_918676760e8d_32 (e : Evidence) :
    review check_918676760e8d_32 e = outcome check_918676760e8d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_918676760e8d_32.context = .yes ∧ e.party check_918676760e8d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_918676760e8d_32.action = .yes ∧ qualification check_918676760e8d_32 e = .yes :=
  review_iff check_918676760e8d_32 e
example : tests check_918676760e8d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第二十五条（节选）　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c25f6946a96_25 : Rule :=
  ⟨"排放工业废水的企业", "排放工业废水的企业", "", "采取有效措施，收集和处理产生的全部废水，防止污染环境", .duty⟩
theorem rule_2c25f6946a96_25 (e : Evidence) :
    review check_2c25f6946a96_25 e = outcome check_2c25f6946a96_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c25f6946a96_25.context = .yes ∧ e.party check_2c25f6946a96_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c25f6946a96_25.action = .yes ∧ qualification check_2c25f6946a96_25 e = .yes :=
  review_iff check_2c25f6946a96_25 e
example : tests check_2c25f6946a96_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十三条（节选）　民族自治地方各类公章，公共场所的各类标牌和本区域内生产的各种商品的标识，使用汉字时，应当使用规范汉字。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb04d6a5d824_23 : Rule :=
  ⟨"民族自治地方各类公章，公共场所的各类标牌和本区域内生产的各种商品的标识，使用汉字时，", "本分句依上下文确定的适用主体", "", "使用规范汉字", .duty⟩
theorem rule_eb04d6a5d824_23 (e : Evidence) :
    review check_eb04d6a5d824_23 e = outcome check_eb04d6a5d824_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb04d6a5d824_23.context = .yes ∧ e.party check_eb04d6a5d824_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb04d6a5d824_23.action = .yes ∧ qualification check_eb04d6a5d824_23 e = .yes :=
  review_iff check_eb04d6a5d824_23 e
example : tests check_eb04d6a5d824_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
