import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第十九条（节选）　运输垃圾、渣土、矿石、砂石、土方、灰浆以及其他散体等散装、流体物品物料的车辆，应当采取密闭、覆盖等防护措施，防止物料遗撒。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b0da92686d8_19 : Rule :=
  ⟨"运输垃圾、渣土、矿石、砂石、土方、灰浆以及其他散体等散装、流体物品物料的车辆，", "本分句依上下文确定的适用主体", "", "采取密闭、覆盖等防护措施，防止物料遗撒", .duty⟩
theorem rule_6b0da92686d8_19 (e : Evidence) :
    review check_6b0da92686d8_19 e = outcome check_6b0da92686d8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_19.context = .yes ∧ e.party check_6b0da92686d8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_19.action = .yes ∧ qualification check_6b0da92686d8_19 e = .yes :=
  review_iff check_6b0da92686d8_19 e
example : tests check_6b0da92686d8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十四条（节选）　州、县（市）农业农村行政主管部门应当会同有关部门科学制定畜禽产业发展规划，鼓励发展人畜分离、集中圈养的健康生态环保养殖模式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b0da92686d8_24 : Rule :=
  ⟨"州、县（市）农业农村行政主管部门", "州、县（市）农业农村行政主管部门", "", "会同有关部门科学制定畜禽产业发展规划，鼓励发展人畜分离、集中圈养的健康生态环保养殖模式", .duty⟩
theorem rule_6b0da92686d8_24 (e : Evidence) :
    review check_6b0da92686d8_24 e = outcome check_6b0da92686d8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_24.context = .yes ∧ e.party check_6b0da92686d8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_24.action = .yes ∧ qualification check_6b0da92686d8_24 e = .yes :=
  review_iff check_6b0da92686d8_24 e
example : tests check_6b0da92686d8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十五条（节选）　从事农业生产的单位和个人应当科学合理使用农药、化肥、农用薄膜、育苗器具等，并按照有关规定及时回收、处理包装废弃物，防止污染环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b0da92686d8_25 : Rule :=
  ⟨"从事农业生产的单位和个人", "从事农业生产的单位和个人", "", "科学合理使用农药、化肥、农用薄膜、育苗器具等，并按照有关规定及时回收、处理包装废弃物，防止污染环境", .duty⟩
theorem rule_6b0da92686d8_25 (e : Evidence) :
    review check_6b0da92686d8_25 e = outcome check_6b0da92686d8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_25.context = .yes ∧ e.party check_6b0da92686d8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_25.action = .yes ∧ qualification check_6b0da92686d8_25 e = .yes :=
  review_iff check_6b0da92686d8_25 e
example : tests check_6b0da92686d8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第十一条（节选）　县（市）人民政府应当组织有关部门对怒江美丽公路沿江两岸面山泥石流、滑坡、崩塌等不同险情等级的地质灾害点，采取拦挡、排导、防护网、拦渣坝及植树造林、封禁治理等工程和生物措施进行修复治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c75d590da3b6_11 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "组织有关部门对怒江美丽公路沿江两岸面山泥石流、滑坡、崩塌等不同险情等级的地质灾害点，采取拦挡、排导、防护网、拦渣坝及植树造林、封禁治理等工程和生物措施进行修复治理", .duty⟩
theorem rule_c75d590da3b6_11 (e : Evidence) :
    review check_c75d590da3b6_11 e = outcome check_c75d590da3b6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c75d590da3b6_11.context = .yes ∧ e.party check_c75d590da3b6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c75d590da3b6_11.action = .yes ∧ qualification check_c75d590da3b6_11 e = .yes :=
  review_iff check_c75d590da3b6_11 e
example : tests check_c75d590da3b6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
