import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第九条（节选）　任何单位和个人都有权对历史文化街区和历史建筑的保护、管理和利用提出意见和建议，对破坏或者危害历史文化街区和历史建筑的行为进行劝阻、举报。
适用语境与行使权利
-/
def check_0e2108622560_9 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "", "对历史文化街区和历史建筑的保护、管理和利用提出意见和建议，对破坏或者危害历史文化街区和历史建筑的行为进行劝阻、举报", .right⟩
theorem rule_0e2108622560_9 (e : Evidence) :
    review check_0e2108622560_9 e = outcome check_0e2108622560_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e2108622560_9.context = .yes ∧ e.party check_0e2108622560_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e2108622560_9.action = .yes ∧ qualification check_0e2108622560_9 e = .yes :=
  review_iff check_0e2108622560_9 e
example : tests check_0e2108622560_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第二十二条（节选）　重型载货汽车和半挂牵引车应当依法安装、使用符合国家标准的卫星定位装置、行驶记录仪。
适用语境与履行义务
-/
def check_d5a316941c3b_22 : Rule :=
  ⟨"重型载货汽车和半挂牵引车", "重型载货汽车和半挂牵引车", "", "依法安装、使用符合国家标准的卫星定位装置、行驶记录仪", .duty⟩
theorem rule_d5a316941c3b_22 (e : Evidence) :
    review check_d5a316941c3b_22 e = outcome check_d5a316941c3b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5a316941c3b_22.context = .yes ∧ e.party check_d5a316941c3b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5a316941c3b_22.action = .yes ∧ qualification check_d5a316941c3b_22 e = .yes :=
  review_iff check_d5a316941c3b_22 e
example : tests check_d5a316941c3b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十条（节选）　从事废品收购或者废弃物接纳作业的经营人应当保持作业场所整洁，采取围挡、遮盖等措施防止收购的废弃物向外散落。
适用语境与履行义务
-/
def check_d5a316941c3b_30 : Rule :=
  ⟨"从事废品收购或者废弃物接纳作业的经营人", "从事废品收购或者废弃物接纳作业的经营人", "", "保持作业场所整洁，采取围挡、遮盖等措施防止收购的废弃物向外散落", .duty⟩
theorem rule_d5a316941c3b_30 (e : Evidence) :
    review check_d5a316941c3b_30 e = outcome check_d5a316941c3b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5a316941c3b_30.context = .yes ∧ e.party check_d5a316941c3b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5a316941c3b_30.action = .yes ∧ qualification check_d5a316941c3b_30 e = .yes :=
  review_iff check_d5a316941c3b_30 e
example : tests check_d5a316941c3b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第十一条（节选）　暂未埋设于地下的管线应当逐步改造入地铺设或者采取隐蔽措施。
适用语境与履行义务
-/
def check_46c3ea00d35f_11 : Rule :=
  ⟨"暂未埋设于地下的管线", "暂未埋设于地下的管线", "", "逐步改造入地铺设或者采取隐蔽措施", .duty⟩
theorem rule_46c3ea00d35f_11 (e : Evidence) :
    review check_46c3ea00d35f_11 e = outcome check_46c3ea00d35f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_46c3ea00d35f_11.context = .yes ∧ e.party check_46c3ea00d35f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46c3ea00d35f_11.action = .yes ∧ qualification check_46c3ea00d35f_11 e = .yes :=
  review_iff check_46c3ea00d35f_11 e
example : tests check_46c3ea00d35f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十二条（节选）　居家社区养老服务用房和室外场地内应当配置适合老年人居住、就餐、照料、康复、娱乐、出行等功能的附属设施，建设必要的适老化和无障碍环境设施，为老年人提供舒适和便利的生活环境。
适用语境与履行义务
-/
def check_84d14424f208_12 : Rule :=
  ⟨"居家社区养老服务用房和室外场地内", "居家社区养老服务用房和室外场地内", "", "配置适合老年人居住、就餐、照料、康复、娱乐、出行等功能的附属设施，建设必要的适老化和无障碍环境设施，为老年人提供舒适和便利的生活环境", .duty⟩
theorem rule_84d14424f208_12 (e : Evidence) :
    review check_84d14424f208_12 e = outcome check_84d14424f208_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_84d14424f208_12.context = .yes ∧ e.party check_84d14424f208_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84d14424f208_12.action = .yes ∧ qualification check_84d14424f208_12 e = .yes :=
  review_iff check_84d14424f208_12 e
example : tests check_84d14424f208_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
