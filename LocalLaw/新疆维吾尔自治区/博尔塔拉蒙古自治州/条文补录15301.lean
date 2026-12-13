import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十六条（节选）　常务委员会会议审议各项议题时，列席会议的自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院负责人应当全程参加会议；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f49b044c4245_16 : Rule :=
  ⟨"常务委员会会议审议各项议题时", "列席会议的自治州人民政府、自治州监察委员会、自治州中级人民法院、自治州人民检察院负责人", "", "全程参加会议", .duty⟩
theorem rule_f49b044c4245_16 (e : Evidence) :
    review check_f49b044c4245_16 e = outcome check_f49b044c4245_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f49b044c4245_16.context = .yes ∧ e.party check_f49b044c4245_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f49b044c4245_16.action = .yes ∧ qualification check_f49b044c4245_16 e = .yes :=
  review_iff check_f49b044c4245_16 e
example : tests check_f49b044c4245_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第三条（节选）　农田防护林的规划、建设、保护、修复和管理应当遵循政府主导、社会参与、统一规划、科学管理、因地制宜、严格保护的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_3 : Rule :=
  ⟨"农田防护林的规划、建设、保护、修复和管理", "农田防护林的规划、建设、保护、修复和管理", "", "遵循政府主导、社会参与、统一规划、科学管理、因地制宜、严格保护的原则", .duty⟩
theorem rule_89e37bd3c846_3 (e : Evidence) :
    review check_89e37bd3c846_3 e = outcome check_89e37bd3c846_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_3.context = .yes ∧ e.party check_89e37bd3c846_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_3.action = .yes ∧ qualification check_89e37bd3c846_3 e = .yes :=
  review_iff check_89e37bd3c846_3 e
example : tests check_89e37bd3c846_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第四条（节选）　自治州、县（市）人民政府应当加强对农田防护林建设和保护工作的领导，将农田防护林的建设和保护工作纳入国民经济和社会发展规划，农田防护林建设、保护、修复和管理所需经费列入本级财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_4 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强对农田防护林建设和保护工作的领导，将农田防护林的建设和保护工作纳入国民经济和社会发展规划，农田防护林建设、保护、修复和管理所需经费列入本级财政预算", .duty⟩
theorem rule_89e37bd3c846_4 (e : Evidence) :
    review check_89e37bd3c846_4 e = outcome check_89e37bd3c846_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_4.context = .yes ∧ e.party check_89e37bd3c846_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_4.action = .yes ∧ qualification check_89e37bd3c846_4 e = .yes :=
  review_iff check_89e37bd3c846_4 e
example : tests check_89e37bd3c846_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十条（节选）　县（市）人民政府应当根据农田防护林建设和保护规划，坚持为农业生产服务，遵循因害设防、因地制宜、节约用地的原则，充分利用农村道路沟渠、田坎等现有空间新建和完善农田防护林。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_10 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "根据农田防护林建设和保护规划，坚持为农业生产服务，遵循因害设防、因地制宜、节约用地的原则，充分利用农村道路沟渠、田坎等现有空间新建和完善农田防护林", .duty⟩
theorem rule_89e37bd3c846_10 (e : Evidence) :
    review check_89e37bd3c846_10 e = outcome check_89e37bd3c846_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_10.context = .yes ∧ e.party check_89e37bd3c846_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_10.action = .yes ∧ qualification check_89e37bd3c846_10 e = .yes :=
  review_iff check_89e37bd3c846_10 e
example : tests check_89e37bd3c846_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十一条（节选）　建设农田防护林应当科学规划，优化林种、树种结构，优先使用乡土树种和林木良种，营造混交林，提高造林绿化质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_11 : Rule :=
  ⟨"建设农田防护林", "本分句依上下文确定的适用主体", "", "科学规划，优化林种、树种结构，优先使用乡土树种和林木良种，营造混交林，提高造林绿化质量", .duty⟩
theorem rule_89e37bd3c846_11 (e : Evidence) :
    review check_89e37bd3c846_11 e = outcome check_89e37bd3c846_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_11.context = .yes ∧ e.party check_89e37bd3c846_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_11.action = .yes ∧ qualification check_89e37bd3c846_11 e = .yes :=
  review_iff check_89e37bd3c846_11 e
example : tests check_89e37bd3c846_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十二条（节选）　在国有土地上营造防护林，土地使用者应当按照规划的时间、地点、面积、林种、标准完成农田防护林建设任务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_12 : Rule :=
  ⟨"在国有土地上营造防护林", "土地使用者", "", "按照规划的时间、地点、面积、林种、标准完成农田防护林建设任务", .duty⟩
theorem rule_89e37bd3c846_12 (e : Evidence) :
    review check_89e37bd3c846_12 e = outcome check_89e37bd3c846_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_12.context = .yes ∧ e.party check_89e37bd3c846_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_12.action = .yes ∧ qualification check_89e37bd3c846_12 e = .yes :=
  review_iff check_89e37bd3c846_12 e
example : tests check_89e37bd3c846_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十五条（节选）　县（市）人民政府负责统筹协调推进县域内农田防护林建设各项工作，应当依据分配的社会经济用水指标，统筹安排农田防护林用水，保证农田防护林的生长和恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_15 : Rule :=
  ⟨"县（市）人民政府负责统筹协调推进县域内农田防护林建设各项工作，", "本分句依上下文确定的适用主体", "", "依据分配的社会经济用水指标，统筹安排农田防护林用水，保证农田防护林的生长和恢复", .duty⟩
theorem rule_89e37bd3c846_15 (e : Evidence) :
    review check_89e37bd3c846_15 e = outcome check_89e37bd3c846_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_15.context = .yes ∧ e.party check_89e37bd3c846_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_15.action = .yes ∧ qualification check_89e37bd3c846_15 e = .yes :=
  review_iff check_89e37bd3c846_15 e
example : tests check_89e37bd3c846_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十六条（节选）　农田防护林灌溉系统缺失的，县（市）人民政府应当恢复渠系或者增设农田防护林节水管网等灌溉配套设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_16 : Rule :=
  ⟨"农田防护林灌溉系统缺失的", "县（市）人民政府", "", "恢复渠系或者增设农田防护林节水管网等灌溉配套设施", .duty⟩
theorem rule_89e37bd3c846_16 (e : Evidence) :
    review check_89e37bd3c846_16 e = outcome check_89e37bd3c846_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_16.context = .yes ∧ e.party check_89e37bd3c846_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_16.action = .yes ∧ qualification check_89e37bd3c846_16 e = .yes :=
  review_iff check_89e37bd3c846_16 e
example : tests check_89e37bd3c846_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第十八条（节选）　自治州、县（市）人民政府林业和草原主管部门应当制定农田防护林修复完善计划，组织相关单位和个人对缺失农田防护林进行恢复、新建，对退化农田防护林进行修复改造，对成过熟农田防护林在采伐限额指标内按时采伐更新，提高农田防护林质量和生态保护功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_18 : Rule :=
  ⟨"自治州、县（市）人民政府林业和草原主管部门", "自治州、县（市）人民政府林业和草原主管部门", "", "制定农田防护林修复完善计划，组织相关单位和个人对缺失农田防护林进行恢复、新建，对退化农田防护林进行修复改造，对成过熟农田防护林在采伐限额指标内按时采伐更新，提高农田防护林质量和生态保护功能", .duty⟩
theorem rule_89e37bd3c846_18 (e : Evidence) :
    review check_89e37bd3c846_18 e = outcome check_89e37bd3c846_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_18.context = .yes ∧ e.party check_89e37bd3c846_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_18.action = .yes ∧ qualification check_89e37bd3c846_18 e = .yes :=
  review_iff check_89e37bd3c846_18 e
example : tests check_89e37bd3c846_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第二十一条（节选）　自治州、县（市）、乡（镇）人民政府应当组织相关部门做好农田防护林的火灾预防、扑救工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_21 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", "自治州、县（市）、乡（镇）人民政府", "", "组织相关部门做好农田防护林的火灾预防、扑救工作", .duty⟩
theorem rule_89e37bd3c846_21 (e : Evidence) :
    review check_89e37bd3c846_21 e = outcome check_89e37bd3c846_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_21.context = .yes ∧ e.party check_89e37bd3c846_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_21.action = .yes ∧ qualification check_89e37bd3c846_21 e = .yes :=
  review_iff check_89e37bd3c846_21 e
example : tests check_89e37bd3c846_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第二十五条（节选）　利用农田防护林土地资源和森林景观资源开展林下经济、森林旅游等活动应当严格遵守国家有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89e37bd3c846_25 : Rule :=
  ⟨"利用农田防护林土地资源和森林景观资源开展林下经济、森林旅游等活动", "利用农田防护林土地资源和森林景观资源开展林下经济、森林旅游等活动", "", "严格遵守国家有关规定", .duty⟩
theorem rule_89e37bd3c846_25 (e : Evidence) :
    review check_89e37bd3c846_25 e = outcome check_89e37bd3c846_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_89e37bd3c846_25.context = .yes ∧ e.party check_89e37bd3c846_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89e37bd3c846_25.action = .yes ∧ qualification check_89e37bd3c846_25 e = .yes :=
  review_iff check_89e37bd3c846_25 e
example : tests check_89e37bd3c846_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州冷水鱼产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156
原文节选
第五条（节选）　对养殖尾水定期进行监测，养殖尾水排放应当符合国家有关水产养殖尾水排放的行业标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_474fde3fc94e_5 : Rule :=
  ⟨"对养殖尾水定期进行监测，养殖尾水排放", "本分句依上下文确定的适用主体", "", "符合国家有关水产养殖尾水排放的行业标准", .duty⟩
theorem rule_474fde3fc94e_5 (e : Evidence) :
    review check_474fde3fc94e_5 e = outcome check_474fde3fc94e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_474fde3fc94e_5.context = .yes ∧ e.party check_474fde3fc94e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_474fde3fc94e_5.action = .yes ∧ qualification check_474fde3fc94e_5 e = .yes :=
  review_iff check_474fde3fc94e_5 e
example : tests check_474fde3fc94e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二十七条（节选）　县（市）级以上人民政府畜牧兽医主管部门应当加强畜禽养殖污染整治、无害化处理的监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb6ce32262eb_27 : Rule :=
  ⟨"县（市）级以上人民政府畜牧兽医主管部门", "县（市）级以上人民政府畜牧兽医主管部门", "", "加强畜禽养殖污染整治、无害化处理的监督管理工作", .duty⟩
theorem rule_eb6ce32262eb_27 (e : Evidence) :
    review check_eb6ce32262eb_27 e = outcome check_eb6ce32262eb_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb6ce32262eb_27.context = .yes ∧ e.party check_eb6ce32262eb_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb6ce32262eb_27.action = .yes ∧ qualification check_eb6ce32262eb_27 e = .yes :=
  review_iff check_eb6ce32262eb_27 e
example : tests check_eb6ce32262eb_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十一条（节选）　自治州、县（市）人民政府应当依托温泉、森林、草原、沙漠、生态农业等自然资源，丝路古道、草原游牧、西迁戍边、特色美食等文化资源以及特色医药资源，综合开发康养旅游产品、康养旅游线路和精品赛事活动，推动康养旅游产品专业化、品牌化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_326fc78b2464_11 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "依托温泉、森林、草原、沙漠、生态农业等自然资源，丝路古道、草原游牧、西迁戍边、特色美食等文化资源以及特色医药资源，综合开发康养旅游产品、康养旅游线路和精品赛事活动，推动康养旅游产品专业化、品牌化", .duty⟩
theorem rule_326fc78b2464_11 (e : Evidence) :
    review check_326fc78b2464_11 e = outcome check_326fc78b2464_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_11.context = .yes ∧ e.party check_326fc78b2464_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_11.action = .yes ∧ qualification check_326fc78b2464_11 e = .yes :=
  review_iff check_326fc78b2464_11 e
example : tests check_326fc78b2464_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十五条（节选）　自治州、县（市）人民政府文体广旅、卫生健康等主管部门应当加强对中医药非物质文化遗产的收集、整理、保护与传承，推动中医药产业与康养旅游产业融合发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_326fc78b2464_15 : Rule :=
  ⟨"自治州、县（市）人民政府文体广旅、卫生健康等主管部门", "自治州、县（市）人民政府文体广旅、卫生健康等主管部门", "", "加强对中医药非物质文化遗产的收集、整理、保护与传承，推动中医药产业与康养旅游产业融合发展", .duty⟩
theorem rule_326fc78b2464_15 (e : Evidence) :
    review check_326fc78b2464_15 e = outcome check_326fc78b2464_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_15.context = .yes ∧ e.party check_326fc78b2464_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_15.action = .yes ∧ qualification check_326fc78b2464_15 e = .yes :=
  review_iff check_326fc78b2464_15 e
example : tests check_326fc78b2464_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第十六条（节选）　利用自然资源发展康养旅游产业的，应当加强环境保护，维护相关区域整体性和自然景观特色，保护生物多样性、生态系统稳定性，保证自然资源可持续利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_326fc78b2464_16 : Rule :=
  ⟨"利用自然资源发展康养旅游产业的，", "本分句依上下文确定的适用主体", "", "加强环境保护，维护相关区域整体性和自然景观特色，保护生物多样性、生态系统稳定性，保证自然资源可持续利用", .duty⟩
theorem rule_326fc78b2464_16 (e : Evidence) :
    review check_326fc78b2464_16 e = outcome check_326fc78b2464_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_16.context = .yes ∧ e.party check_326fc78b2464_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_16.action = .yes ∧ qualification check_326fc78b2464_16 e = .yes :=
  review_iff check_326fc78b2464_16 e
example : tests check_326fc78b2464_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第二十六条（节选）　自治州、县（市）人民政府文体广旅主管部门应当会同公安、市场监管、交通运输、卫生健康等部门，建立健全康养旅游综合协调、执法信息共享、投诉快速反应等监管机制，加强对康养旅游市场规范管理和服务质量的监督检查，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_326fc78b2464_26 : Rule :=
  ⟨"自治州、县（市）人民政府文体广旅主管部门", "自治州、县（市）人民政府文体广旅主管部门", "", "会同公安、市场监管、交通运输、卫生健康等部门，建立健全康养旅游综合协调、执法信息共享、投诉快速反应等监管机制，加强对康养旅游市场规范管理和服务质量的监督检查，依法查处违法行为", .duty⟩
theorem rule_326fc78b2464_26 (e : Evidence) :
    review check_326fc78b2464_26 e = outcome check_326fc78b2464_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_326fc78b2464_26.context = .yes ∧ e.party check_326fc78b2464_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_326fc78b2464_26.action = .yes ∧ qualification check_326fc78b2464_26 e = .yes :=
  review_iff check_326fc78b2464_26 e
example : tests check_326fc78b2464_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十三条（节选）　自治州和精河县人民政府气象主管机构应当会同林业和草原、农业农村、水利等有关部门完善精河枸杞农业气象灾害监测、预警、预报网络，健全以大风、低温、沙尘、冰雹等气象灾害为重点的防控体系，提升灾害防御能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9c3cbbd5bd4_23 : Rule :=
  ⟨"自治州和精河县人民政府气象主管机构", "自治州和精河县人民政府气象主管机构", "", "会同林业和草原、农业农村、水利等有关部门完善精河枸杞农业气象灾害监测、预警、预报网络，健全以大风、低温、沙尘、冰雹等气象灾害为重点的防控体系，提升灾害防御能力", .duty⟩
theorem rule_f9c3cbbd5bd4_23 (e : Evidence) :
    review check_f9c3cbbd5bd4_23 e = outcome check_f9c3cbbd5bd4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_23.context = .yes ∧ e.party check_f9c3cbbd5bd4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_23.action = .yes ∧ qualification check_f9c3cbbd5bd4_23 e = .yes :=
  review_iff check_f9c3cbbd5bd4_23 e
example : tests check_f9c3cbbd5bd4_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十四条（节选）　精河枸杞生产企业、农民专业合作社应当根据质量安全控制要求自行或者委托检测机构对精河枸杞产品质量安全进行检测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9c3cbbd5bd4_34 : Rule :=
  ⟨"精河枸杞生产企业、农民专业合作社", "本分句依上下文确定的适用主体", "", "根据质量安全控制要求自行或者委托检测机构对精河枸杞产品质量安全进行检测", .duty⟩
theorem rule_f9c3cbbd5bd4_34 (e : Evidence) :
    review check_f9c3cbbd5bd4_34 e = outcome check_f9c3cbbd5bd4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c3cbbd5bd4_34.context = .yes ∧ e.party check_f9c3cbbd5bd4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c3cbbd5bd4_34.action = .yes ∧ qualification check_f9c3cbbd5bd4_34 e = .yes :=
  review_iff check_f9c3cbbd5bd4_34 e
example : tests check_f9c3cbbd5bd4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十四条（节选）　因特殊情况需要进行的，必须保证古城遗址的安全，并依法按程序报请批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c7bcf4807aa_14 : Rule :=
  ⟨"因特殊情况需要进行的，", "本分句依上下文确定的适用主体", "", "保证古城遗址的安全，并依法按程序报请批准", .duty⟩
theorem rule_3c7bcf4807aa_14 (e : Evidence) :
    review check_3c7bcf4807aa_14 e = outcome check_3c7bcf4807aa_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c7bcf4807aa_14.context = .yes ∧ e.party check_3c7bcf4807aa_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c7bcf4807aa_14.action = .yes ∧ qualification check_3c7bcf4807aa_14 e = .yes :=
  review_iff check_3c7bcf4807aa_14 e
example : tests check_3c7bcf4807aa_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十一条（节选）　自治州、阿拉山口市人民政府及管委会应当建立人才引进、培养、服务、激励等工作机制，制定人才发展措施，完善人才政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f42c88df1007_21 : Rule :=
  ⟨"自治州、阿拉山口市人民政府及管委会", "本分句依上下文确定的适用主体", "", "建立人才引进、培养、服务、激励等工作机制，制定人才发展措施，完善人才政策", .duty⟩
theorem rule_f42c88df1007_21 (e : Evidence) :
    review check_f42c88df1007_21 e = outcome check_f42c88df1007_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f42c88df1007_21.context = .yes ∧ e.party check_f42c88df1007_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f42c88df1007_21.action = .yes ∧ qualification check_f42c88df1007_21 e = .yes :=
  review_iff check_f42c88df1007_21 e
example : tests check_f42c88df1007_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
