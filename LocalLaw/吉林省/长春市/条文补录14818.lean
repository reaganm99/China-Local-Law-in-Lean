import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十六条（节选）　幼儿园应当建立家长委员会等与家长的交流协作机制。
适用语境与履行义务
-/
def check_d9106782bc39_26 : Rule :=
  ⟨"幼儿园", "幼儿园", "", "建立家长委员会等与家长的交流协作机制", .duty⟩
theorem rule_d9106782bc39_26 (e : Evidence) :
    review check_d9106782bc39_26 e = outcome check_d9106782bc39_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9106782bc39_26.context = .yes ∧ e.party check_d9106782bc39_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9106782bc39_26.action = .yes ∧ qualification check_d9106782bc39_26 e = .yes :=
  review_iff check_d9106782bc39_26 e
example : tests check_d9106782bc39_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十二条（节选）　幼儿园应当鼓励、支持教师接受继续教育。
适用语境与履行义务
-/
def check_d9106782bc39_32 : Rule :=
  ⟨"幼儿园", "幼儿园", "", "鼓励、支持教师接受继续教育", .duty⟩
theorem rule_d9106782bc39_32 (e : Evidence) :
    review check_d9106782bc39_32 e = outcome check_d9106782bc39_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9106782bc39_32.context = .yes ∧ e.party check_d9106782bc39_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9106782bc39_32.action = .yes ∧ qualification check_d9106782bc39_32 e = .yes :=
  review_iff check_d9106782bc39_32 e
example : tests check_d9106782bc39_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第八条（节选）　电力、通信、供水、排水、供热、供气等相关单位，应当执行国家有关优惠政策,保证轨道交通建设和运营需要。
适用语境与履行义务
-/
def check_2ed894ca30c5_8 : Rule :=
  ⟨"电力、通信、供水、排水、供热、供气等相关单位", "电力、通信、供水、排水、供热、供气等相关单位", "", "执行国家有关优惠政策,保证轨道交通建设和运营需要", .duty⟩
theorem rule_2ed894ca30c5_8 (e : Evidence) :
    review check_2ed894ca30c5_8 e = outcome check_2ed894ca30c5_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ed894ca30c5_8.context = .yes ∧ e.party check_2ed894ca30c5_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ed894ca30c5_8.action = .yes ∧ qualification check_2ed894ca30c5_8 e = .yes :=
  review_iff check_2ed894ca30c5_8 e
example : tests check_2ed894ca30c5_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十七条（节选）　因节假日、大型群众活动等原因引起客流量上升，轨道交通运营单位应当及时增加运力，疏导乘客。
适用语境与履行义务
-/
def check_2ed894ca30c5_47 : Rule :=
  ⟨"因节假日、大型群众活动等原因引起客流量上升", "轨道交通运营单位", "", "及时增加运力，疏导乘客", .duty⟩
theorem rule_2ed894ca30c5_47 (e : Evidence) :
    review check_2ed894ca30c5_47 e = outcome check_2ed894ca30c5_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ed894ca30c5_47.context = .yes ∧ e.party check_2ed894ca30c5_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ed894ca30c5_47.action = .yes ∧ qualification check_2ed894ca30c5_47 e = .yes :=
  review_iff check_2ed894ca30c5_47 e
example : tests check_2ed894ca30c5_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第十八条（节选）　市、公主岭市人民政府应当健全生态环境空间管控体系，合理划定植被缓冲带和隔离带。
适用语境与履行义务
-/
def check_a5f58f2ad871_18 : Rule :=
  ⟨"市、公主岭市人民政府", "市、公主岭市人民政府", "", "健全生态环境空间管控体系，合理划定植被缓冲带和隔离带", .duty⟩
theorem rule_a5f58f2ad871_18 (e : Evidence) :
    review check_a5f58f2ad871_18 e = outcome check_a5f58f2ad871_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5f58f2ad871_18.context = .yes ∧ e.party check_a5f58f2ad871_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5f58f2ad871_18.action = .yes ∧ qualification check_a5f58f2ad871_18 e = .yes :=
  review_iff check_a5f58f2ad871_18 e
example : tests check_a5f58f2ad871_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
