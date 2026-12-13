import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第二十一条（节选）　市交通运输主管部门发现安全隐患，应当责令有关单位立即排除。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb0a7a86f671_21 : Rule :=
  ⟨"市交通运输主管部门发现安全隐患，", "本分句依上下文确定的适用主体", "", "责令有关单位立即排除", .duty⟩
theorem rule_cb0a7a86f671_21 (e : Evidence) :
    review check_cb0a7a86f671_21 e = outcome check_cb0a7a86f671_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb0a7a86f671_21.context = .yes ∧ e.party check_cb0a7a86f671_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb0a7a86f671_21.action = .yes ∧ qualification check_cb0a7a86f671_21 e = .yes :=
  review_iff check_cb0a7a86f671_21 e
example : tests check_cb0a7a86f671_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四十五条（节选）　市、县（市）燃气主管部门应当会同有关部门，按照国家有关标准和规定划定燃气设施保护范围，编制燃气设施保护方案，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8474f0cee302_45 : Rule :=
  ⟨"市、县（市）燃气主管部门", "市、县（市）燃气主管部门", "", "会同有关部门，按照国家有关标准和规定划定燃气设施保护范围，编制燃气设施保护方案，并向社会公布", .duty⟩
theorem rule_8474f0cee302_45 (e : Evidence) :
    review check_8474f0cee302_45 e = outcome check_8474f0cee302_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_8474f0cee302_45.context = .yes ∧ e.party check_8474f0cee302_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8474f0cee302_45.action = .yes ∧ qualification check_8474f0cee302_45 e = .yes :=
  review_iff check_8474f0cee302_45 e
example : tests check_8474f0cee302_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，坚持源头治理，规划先行，转变经济发展方式，优化产业结构和布局，调整能源结构，遵循防治结合、综合整治、损害担责的原则，建立政府主导、部门监管、企业为主体、社会组织和公众共同参与的防治体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61235a447140_3 : Rule :=
  ⟨"防治大气污染，", "本分句依上下文确定的适用主体", "", "以改善大气环境质量为目标，坚持源头治理，规划先行，转变经济发展方式，优化产业结构和布局，调整能源结构，遵循防治结合、综合整治、损害担责的原则，建立政府主导、部门监管、企业为主体、社会组织和公众共同参与的防治体系", .duty⟩
theorem rule_61235a447140_3 (e : Evidence) :
    review check_61235a447140_3 e = outcome check_61235a447140_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_61235a447140_3.context = .yes ∧ e.party check_61235a447140_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61235a447140_3.action = .yes ∧ qualification check_61235a447140_3 e = .yes :=
  review_iff check_61235a447140_3 e
example : tests check_61235a447140_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十二条（节选）　市、县（市）区农业农村主管部门应当指导农业生产经营者科学合理施用化肥并按照规定使用农药，降低农业生产活动产生的大气污染物排放量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61235a447140_32 : Rule :=
  ⟨"市、县（市）区农业农村主管部门", "市、县（市）区农业农村主管部门", "", "指导农业生产经营者科学合理施用化肥并按照规定使用农药，降低农业生产活动产生的大气污染物排放量", .duty⟩
theorem rule_61235a447140_32 (e : Evidence) :
    review check_61235a447140_32 e = outcome check_61235a447140_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_61235a447140_32.context = .yes ∧ e.party check_61235a447140_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61235a447140_32.action = .yes ∧ qualification check_61235a447140_32 e = .yes :=
  review_iff check_61235a447140_32 e
example : tests check_61235a447140_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十一条（节选）　市科学技术管理部门应当采取措施保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b88db53c693_11 : Rule :=
  ⟨"市科学技术管理部门", "市科学技术管理部门", "", "采取措施保守秘密", .duty⟩
theorem rule_2b88db53c693_11 (e : Evidence) :
    review check_2b88db53c693_11 e = outcome check_2b88db53c693_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b88db53c693_11.context = .yes ∧ e.party check_2b88db53c693_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b88db53c693_11.action = .yes ∧ qualification check_2b88db53c693_11 e = .yes :=
  review_iff check_2b88db53c693_11 e
example : tests check_2b88db53c693_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第三十条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b4fdfd03549_30 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "将厨余垃圾交由具备相应资质条件的单位进行无害化处理", .duty⟩
theorem rule_6b4fdfd03549_30 (e : Evidence) :
    review check_6b4fdfd03549_30 e = outcome check_6b4fdfd03549_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b4fdfd03549_30.context = .yes ∧ e.party check_6b4fdfd03549_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b4fdfd03549_30.action = .yes ∧ qualification check_6b4fdfd03549_30 e = .yes :=
  review_iff check_6b4fdfd03549_30 e
example : tests check_6b4fdfd03549_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十一条（节选）　对可能被损毁的耕地、林地、草地等，应当进行表土剥离，分层存放，分层回填，以加快植被的恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cab53316512f_21 : Rule :=
  ⟨"对可能被损毁的耕地、林地、草地等，", "本分句依上下文确定的适用主体", "", "进行表土剥离，分层存放，分层回填，以加快植被的恢复", .duty⟩
theorem rule_cab53316512f_21 (e : Evidence) :
    review check_cab53316512f_21 e = outcome check_cab53316512f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cab53316512f_21.context = .yes ∧ e.party check_cab53316512f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cab53316512f_21.action = .yes ∧ qualification check_cab53316512f_21 e = .yes :=
  review_iff check_cab53316512f_21 e
example : tests check_cab53316512f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十五条（节选）　管委会应当加强风景区内的安全、治安管理，建立健全突发事件应急预案等各项管理制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9b6e26766b2_15 : Rule :=
  ⟨"管委会", "本分句依上下文确定的适用主体", "", "加强风景区内的安全、治安管理，建立健全突发事件应急预案等各项管理制度", .duty⟩
theorem rule_f9b6e26766b2_15 (e : Evidence) :
    review check_f9b6e26766b2_15 e = outcome check_f9b6e26766b2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9b6e26766b2_15.context = .yes ∧ e.party check_f9b6e26766b2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9b6e26766b2_15.action = .yes ∧ qualification check_f9b6e26766b2_15 e = .yes :=
  review_iff check_f9b6e26766b2_15 e
example : tests check_f9b6e26766b2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第十七条（节选）　企业有权依法独立经营、自主决策、自行制定生产经营计划，筹措、运用资金，采购生产资料，销售产品，按有关规定自行确定工资标准、工资形式和奖励、津贴制度；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d29969ce931_17 : Rule :=
  ⟨"企业", "企业", "依法", "独立经营、自主决策、自行制定生产经营计划，筹措、运用资金，采购生产资料，销售产品，按有关规定自行确定工资标准、工资形式和奖励、津贴制度", .right⟩
theorem rule_6d29969ce931_17 (e : Evidence) :
    review check_6d29969ce931_17 e = outcome check_6d29969ce931_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d29969ce931_17.context = .yes ∧ e.party check_6d29969ce931_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d29969ce931_17.action = .yes ∧ qualification check_6d29969ce931_17 e = .yes :=
  review_iff check_6d29969ce931_17 e
example : tests check_6d29969ce931_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

end LocalLaw.Supplement
