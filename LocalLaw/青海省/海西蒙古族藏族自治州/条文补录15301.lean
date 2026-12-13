import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十八条（节选）　农牧业投入品生产者、销售者和使用者应当及时回收农兽药、肥料等农牧业投入品的包装废弃物和农膜等，并将农兽药包装废弃物进行回收利用或者无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03f029b654ac_28 : Rule :=
  ⟨"农牧业投入品生产者、销售者和使用者", "农牧业投入品生产者、销售者和使用者", "及时", "回收农兽药、肥料等农牧业投入品的包装废弃物和农膜等，并将农兽药包装废弃物进行回收利用或者无害化处理", .duty⟩
theorem rule_03f029b654ac_28 (e : Evidence) :
    review check_03f029b654ac_28 e = outcome check_03f029b654ac_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f029b654ac_28.context = .yes ∧ e.party check_03f029b654ac_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f029b654ac_28.action = .yes ∧ qualification check_03f029b654ac_28 e = .yes :=
  review_iff check_03f029b654ac_28 e
example : tests check_03f029b654ac_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十九条（节选）　从事畜禽养殖的单位和个人应当按照有关规定处理畜禽粪污和病死畜禽。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03f029b654ac_29 : Rule :=
  ⟨"从事畜禽养殖的单位和个人", "从事畜禽养殖的单位和个人", "", "按照有关规定处理畜禽粪污和病死畜禽", .duty⟩
theorem rule_03f029b654ac_29 (e : Evidence) :
    review check_03f029b654ac_29 e = outcome check_03f029b654ac_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_03f029b654ac_29.context = .yes ∧ e.party check_03f029b654ac_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03f029b654ac_29.action = .yes ∧ qualification check_03f029b654ac_29 e = .yes :=
  review_iff check_03f029b654ac_29 e
example : tests check_03f029b654ac_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第四十九条（节选）　建立城镇管理主管部门与公安机关协调配合机制，公安机关对阻碍城管执法人员依法执行职务的行为，应当及时制止。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a398d4df8c8_49 : Rule :=
  ⟨"建立城镇管理主管部门与公安机关协调配合机制，公安机关对阻碍城管执法人员依法执行职务的行为，", "本分句依上下文确定的适用主体", "", "及时制止", .duty⟩
theorem rule_0a398d4df8c8_49 (e : Evidence) :
    review check_0a398d4df8c8_49 e = outcome check_0a398d4df8c8_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a398d4df8c8_49.context = .yes ∧ e.party check_0a398d4df8c8_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a398d4df8c8_49.action = .yes ∧ qualification check_0a398d4df8c8_49 e = .yes :=
  review_iff check_0a398d4df8c8_49 e
example : tests check_0a398d4df8c8_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十六条（节选）　州、县（市）人民政府、大柴旦行委应当依托航空、公路、铁路为基础的立体交通网络服务体系，优化生态旅游自驾游精品线路，增加景区（点）停车位数量，建设具备住宿、露营、越野、休闲、餐饮、娱乐、度假、户外运动、信息服务、医疗、救援、汽车保养与维护、租赁等复合功能的生态旅游自驾游驿站和主题营地，完善自驾游服务体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c63a627c2ee_26 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委", "本分句依上下文确定的适用主体", "", "依托航空、公路、铁路为基础的立体交通网络服务体系，优化生态旅游自驾游精品线路，增加景区（点）停车位数量，建设具备住宿、露营、越野、休闲、餐饮、娱乐、度假、户外运动、信息服务、医疗、救援、汽车保养与维护、租赁等复合功能的生态旅游自驾游驿站和主题营地，完善自驾游服务体系", .duty⟩
theorem rule_4c63a627c2ee_26 (e : Evidence) :
    review check_4c63a627c2ee_26 e = outcome check_4c63a627c2ee_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c63a627c2ee_26.context = .yes ∧ e.party check_4c63a627c2ee_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c63a627c2ee_26.action = .yes ∧ qualification check_4c63a627c2ee_26 e = .yes :=
  review_iff check_4c63a627c2ee_26 e
example : tests check_4c63a627c2ee_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三十三条（节选）　景区所在地人民政府应当在重点生态旅游景区内依法设立警务室、矛盾纠纷调解组织，建立健全旅游纠纷矛盾化解机制，确保旅游景区安全、有序、文明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c63a627c2ee_33 : Rule :=
  ⟨"景区所在地人民政府", "景区所在地人民政府", "", "在重点生态旅游景区内依法设立警务室、矛盾纠纷调解组织，建立健全旅游纠纷矛盾化解机制，确保旅游景区安全、有序、文明", .duty⟩
theorem rule_4c63a627c2ee_33 (e : Evidence) :
    review check_4c63a627c2ee_33 e = outcome check_4c63a627c2ee_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c63a627c2ee_33.context = .yes ∧ e.party check_4c63a627c2ee_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c63a627c2ee_33.action = .yes ∧ qualification check_4c63a627c2ee_33 e = .yes :=
  review_iff check_4c63a627c2ee_33 e
example : tests check_4c63a627c2ee_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
