import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十六条（节选）　立法规划和年度立法计划在实施过程中需要调整的，有关机关或者组织应当提出报告，
首项明确行为的履行义务
-/
def check_88a1a68cbcbc_16 : Rule :=
  ⟨"立法规划和年度立法计划在实施过程中需要调整的", "有关机关或者组织", "", "提出报告", .duty⟩
theorem rule_88a1a68cbcbc_16 (e : Evidence) :
    review check_88a1a68cbcbc_16 e = outcome check_88a1a68cbcbc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_88a1a68cbcbc_16.context = .yes ∧ e.party check_88a1a68cbcbc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88a1a68cbcbc_16.action = .yes ∧ qualification check_88a1a68cbcbc_16 e = .yes :=
  review_iff check_88a1a68cbcbc_16 e
example : tests check_88a1a68cbcbc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十二条（节选）　公民应当维护公共环境卫生，
首项明确行为的履行义务
-/
def check_4a9ba984cbda_12 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "维护公共环境卫生", .duty⟩
theorem rule_4a9ba984cbda_12 (e : Evidence) :
    review check_4a9ba984cbda_12 e = outcome check_4a9ba984cbda_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a9ba984cbda_12.context = .yes ∧ e.party check_4a9ba984cbda_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a9ba984cbda_12.action = .yes ∧ qualification check_4a9ba984cbda_12 e = .yes :=
  review_iff check_4a9ba984cbda_12 e
example : tests check_4a9ba984cbda_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第十六条（节选）　公民应当维护健康安全的网络环境，
首项明确行为的履行义务
-/
def check_4a9ba984cbda_16 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "维护健康安全的网络环境", .duty⟩
theorem rule_4a9ba984cbda_16 (e : Evidence) :
    review check_4a9ba984cbda_16 e = outcome check_4a9ba984cbda_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a9ba984cbda_16.context = .yes ∧ e.party check_4a9ba984cbda_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a9ba984cbda_16.action = .yes ∧ qualification check_4a9ba984cbda_16 e = .yes :=
  review_iff check_4a9ba984cbda_16 e
example : tests check_4a9ba984cbda_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第二十三条（节选）　市公安机关交通管理部门应当在智能网联汽车通行路段设置相应的标识和安全提示，
首项明确行为的履行义务
-/
def check_682d85304e29_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市公安机关交通管理部门", "", "在智能网联汽车通行路段设置相应的标识和安全提示", .duty⟩
theorem rule_682d85304e29_23 (e : Evidence) :
    review check_682d85304e29_23 e = outcome check_682d85304e29_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_682d85304e29_23.context = .yes ∧ e.party check_682d85304e29_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_682d85304e29_23.action = .yes ∧ qualification check_682d85304e29_23 e = .yes :=
  review_iff check_682d85304e29_23 e
example : tests check_682d85304e29_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十一条（节选）　公民应当遵守社会卫生行为规范，
首项明确行为的履行义务
-/
def check_3ae52e018cc5_21 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "遵守社会卫生行为规范", .duty⟩
theorem rule_3ae52e018cc5_21 (e : Evidence) :
    review check_3ae52e018cc5_21 e = outcome check_3ae52e018cc5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ae52e018cc5_21.context = .yes ∧ e.party check_3ae52e018cc5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ae52e018cc5_21.action = .yes ∧ qualification check_3ae52e018cc5_21 e = .yes :=
  review_iff check_3ae52e018cc5_21 e
example : tests check_3ae52e018cc5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第三十六条（节选）　物业服务企业、管理单位、村民委员会、居民委员会、业主委员会有权对管理区域内电动自行车的停放、充电实施消防安全管理，
首项明确行为的行使权利
-/
def check_6d4f4192b9b5_36 : Rule :=
  ⟨"本条适用范围与共同条件", "物业服务企业、管理单位、村民委员会、居民委员会、业主委员会", "", "对管理区域内电动自行车的停放、充电实施消防安全管理", .right⟩
theorem rule_6d4f4192b9b5_36 (e : Evidence) :
    review check_6d4f4192b9b5_36 e = outcome check_6d4f4192b9b5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d4f4192b9b5_36.context = .yes ∧ e.party check_6d4f4192b9b5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d4f4192b9b5_36.action = .yes ∧ qualification check_6d4f4192b9b5_36 e = .yes :=
  review_iff check_6d4f4192b9b5_36 e
example : tests check_6d4f4192b9b5_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
