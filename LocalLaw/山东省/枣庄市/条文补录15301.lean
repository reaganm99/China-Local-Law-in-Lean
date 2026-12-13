import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第十二条（节选）　传统村落保护利用规划或者方案应当确定保护对象及其保护措施，划定保护范围，明确控制要求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d3a89d2005b_12 : Rule :=
  ⟨"传统村落保护利用规划或者方案", "传统村落保护利用规划或者方案", "", "确定保护对象及其保护措施，划定保护范围，明确控制要求", .duty⟩
theorem rule_0d3a89d2005b_12 (e : Evidence) :
    review check_0d3a89d2005b_12 e = outcome check_0d3a89d2005b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d3a89d2005b_12.context = .yes ∧ e.party check_0d3a89d2005b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d3a89d2005b_12.action = .yes ∧ qualification check_0d3a89d2005b_12 e = .yes :=
  review_iff check_0d3a89d2005b_12 e
example : tests check_0d3a89d2005b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第十条（节选）　规定本市行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a1ff0c24bb8_10 : Rule :=
  ⟨"规定本市行政区域特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_1a1ff0c24bb8_10 (e : Evidence) :
    review check_1a1ff0c24bb8_10 e = outcome check_1a1ff0c24bb8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a1ff0c24bb8_10.context = .yes ∧ e.party check_1a1ff0c24bb8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a1ff0c24bb8_10.action = .yes ∧ qualification check_1a1ff0c24bb8_10 e = .yes :=
  review_iff check_1a1ff0c24bb8_10 e
example : tests check_1a1ff0c24bb8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十五条（节选）　城市管理、公安、交通运输、卫生健康、教育、市场监督管理、文化和旅游、自然资源和规划、生态环境、商务、民政、住房城乡建设、农业农村等部门应当按照各自职责，及时纠正不文明行为，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47f0f1481999_25 : Rule :=
  ⟨"城市管理、公安、交通运输、卫生健康、教育、市场监督管理、文化和旅游、自然资源和规划、生态环境、商务、民政、住房城乡建设、农业农村等部门", "城市管理、公安、交通运输、卫生健康、教育、市场监督管理、文化和旅游、自然资源和规划、生态环境、商务、民政、住房城乡建设、农业农村等部门", "", "按照各自职责，及时纠正不文明行为，依法查处违法行为", .duty⟩
theorem rule_47f0f1481999_25 (e : Evidence) :
    review check_47f0f1481999_25 e = outcome check_47f0f1481999_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_47f0f1481999_25.context = .yes ∧ e.party check_47f0f1481999_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47f0f1481999_25.action = .yes ∧ qualification check_47f0f1481999_25 e = .yes :=
  review_iff check_47f0f1481999_25 e
example : tests check_47f0f1481999_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十九条（节选）　住房城乡建设、公安、交通运输、商务、应急管理、市场监督管理、城市管理等部门以及消防救援机构，应当相互配合、齐抓共管，依法做好燃气监督管理工作，对监督检查中发现的燃气安全隐患依法进行处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_82a418a2be96_39 : Rule :=
  ⟨"住房城乡建设、公安、交通运输、商务、应急管理、市场监督管理、城市管理等部门以及消防救援机构，", "本分句依上下文确定的适用主体", "", "相互配合、齐抓共管，依法做好燃气监督管理工作，对监督检查中发现的燃气安全隐患依法进行处理", .duty⟩
theorem rule_82a418a2be96_39 (e : Evidence) :
    review check_82a418a2be96_39 e = outcome check_82a418a2be96_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_82a418a2be96_39.context = .yes ∧ e.party check_82a418a2be96_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82a418a2be96_39.action = .yes ∧ qualification check_82a418a2be96_39 e = .yes :=
  review_iff check_82a418a2be96_39 e
example : tests check_82a418a2be96_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第十条（节选）　生产经营石榴种苗的单位和个人，应当依法办理林草种子生产经营许可证，规范使用林木种苗标签和使用说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48e95e2d42da_10 : Rule :=
  ⟨"生产经营石榴种苗的单位和个人，", "本分句依上下文确定的适用主体", "依法", "办理林草种子生产经营许可证，规范使用林木种苗标签和使用说明", .duty⟩
theorem rule_48e95e2d42da_10 (e : Evidence) :
    review check_48e95e2d42da_10 e = outcome check_48e95e2d42da_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e95e2d42da_10.context = .yes ∧ e.party check_48e95e2d42da_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e95e2d42da_10.action = .yes ∧ qualification check_48e95e2d42da_10 e = .yes :=
  review_iff check_48e95e2d42da_10 e
example : tests check_48e95e2d42da_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
