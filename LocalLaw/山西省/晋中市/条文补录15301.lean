import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第六条（节选）　公安机关应当建立健全养犬管理电子档案和相关信息管理系统，与城市管理、农业农村、卫生健康、住房和城乡建设等有关部门实现信息共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f11c667e11e8_6 : Rule :=
  ⟨"公安机关", "公安机关", "", "建立健全养犬管理电子档案和相关信息管理系统，与城市管理、农业农村、卫生健康、住房和城乡建设等有关部门实现信息共享", .duty⟩
theorem rule_f11c667e11e8_6 (e : Evidence) :
    review check_f11c667e11e8_6 e = outcome check_f11c667e11e8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f11c667e11e8_6.context = .yes ∧ e.party check_f11c667e11e8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f11c667e11e8_6.action = .yes ∧ qualification check_f11c667e11e8_6 e = .yes :=
  review_iff check_f11c667e11e8_6 e
example : tests check_f11c667e11e8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第二十九条（节选）　县（市、区）人民政府应当在本条例施行之日起六个月内，规划建设适当规模的犬只收容留检场所，接收、检验流浪、没收和送交的犬只。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f11c667e11e8_29 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "在本条例施行之日起六个月内，规划建设适当规模的犬只收容留检场所，接收、检验流浪、没收和送交的犬只", .duty⟩
theorem rule_f11c667e11e8_29 (e : Evidence) :
    review check_f11c667e11e8_29 e = outcome check_f11c667e11e8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f11c667e11e8_29.context = .yes ∧ e.party check_f11c667e11e8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f11c667e11e8_29.action = .yes ∧ qualification check_f11c667e11e8_29 e = .yes :=
  review_iff check_f11c667e11e8_29 e
example : tests check_f11c667e11e8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第十五条（节选）　施工方应当建立并落实安全施工责任制度，负责施工现场的安全管理工作，及时排查并消除施工安全事故隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_866070201625_15 : Rule :=
  ⟨"施工方", "本分句依上下文确定的适用主体", "", "建立并落实安全施工责任制度，负责施工现场的安全管理工作，及时排查并消除施工安全事故隐患", .duty⟩
theorem rule_866070201625_15 (e : Evidence) :
    review check_866070201625_15 e = outcome check_866070201625_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_866070201625_15.context = .yes ∧ e.party check_866070201625_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_866070201625_15.action = .yes ∧ qualification check_866070201625_15 e = .yes :=
  review_iff check_866070201625_15 e
example : tests check_866070201625_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五条（节选）　制定地方性法规、规章，应当从本市实际出发，突出地方特色；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3155e3327e6_5 : Rule :=
  ⟨"制定地方性法规、规章，", "本分句依上下文确定的适用主体", "", "从本市实际出发，突出地方特色", .duty⟩
theorem rule_f3155e3327e6_5 (e : Evidence) :
    review check_f3155e3327e6_5 e = outcome check_f3155e3327e6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3155e3327e6_5.context = .yes ∧ e.party check_f3155e3327e6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3155e3327e6_5.action = .yes ∧ qualification check_f3155e3327e6_5 e = .yes :=
  review_iff check_f3155e3327e6_5 e
example : tests check_f3155e3327e6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第十六条（节选）　清运作业采用封闭式专用车辆，出口处设置洗车设施，对车辆漕帮和车轮冲洗干净，不得带泥土上路。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ae9c336785c_16 : Rule :=
  ⟨"清运作业采用封闭式专用车辆，出口处设置洗车设施，对车辆漕帮和车轮冲洗干净，", "本分句依上下文确定的适用主体", "", "带泥土上路", .ban⟩
theorem rule_8ae9c336785c_16 (e : Evidence) :
    review check_8ae9c336785c_16 e = outcome check_8ae9c336785c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ae9c336785c_16.context = .yes ∧ e.party check_8ae9c336785c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ae9c336785c_16.action = .yes ∧ qualification check_8ae9c336785c_16 e = .yes :=
  review_iff check_8ae9c336785c_16 e
example : tests check_8ae9c336785c_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第五条（节选）　市、县（市、区）人民政府发展改革、教育行政、工业和信息化、公安、财政、规划和自然资源、生态环境、住房城乡建设、城市管理、交通运输、水行政、林业、农业农村、文化和旅游、能源、卫生健康、民政以及公路管理、通信、国网供电等部门和单位应当按照各自职责做好极端天气应对工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c19816269e7_5 : Rule :=
  ⟨"市、县（市、区）人民政府发展改革、教育行政、工业和信息化、公安、财政、规划和自然资源、生态环境、住房城乡建设、城市管理、交通运输、水行政、林业、农业农村、文化和旅游、能源、卫生健康、民政以及公路管理、通信、国网供电等部门和单位", "市、县（市、区）人民政府发展改革、教育行政、工业和信息化、公安、财政、规划和自然资源、生态环境、住房城乡建设、城市管理、交通运输、水行政、林业、农业农村、文化和旅游、能源、卫生健康、民政以及公路管理、通信、国网供电等部门和单位", "", "按照各自职责做好极端天气应对工作", .duty⟩
theorem rule_1c19816269e7_5 (e : Evidence) :
    review check_1c19816269e7_5 e = outcome check_1c19816269e7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c19816269e7_5.context = .yes ∧ e.party check_1c19816269e7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c19816269e7_5.action = .yes ∧ qualification check_1c19816269e7_5 e = .yes :=
  review_iff check_1c19816269e7_5 e
example : tests check_1c19816269e7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
