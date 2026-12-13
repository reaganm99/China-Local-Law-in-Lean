import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二十六条（节选）　重点保护传统建筑应当保持原有的体量、外观形象及色彩等，原则上实行整体保护和原址保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26db3c0682d0_26 : Rule :=
  ⟨"重点保护传统建筑", "本分句依上下文确定的适用主体", "", "保持原有的体量、外观形象及色彩等，原则上实行整体保护和原址保护", .duty⟩
theorem rule_26db3c0682d0_26 (e : Evidence) :
    review check_26db3c0682d0_26 e = outcome check_26db3c0682d0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_26db3c0682d0_26.context = .yes ∧ e.party check_26db3c0682d0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26db3c0682d0_26.action = .yes ∧ qualification check_26db3c0682d0_26 e = .yes :=
  review_iff check_26db3c0682d0_26 e
example : tests check_26db3c0682d0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第二十三条（节选）　经准许进入公园广场的车辆，应当按照公园广场管理机构的要求行驶和停放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdcc39418e9d_23 : Rule :=
  ⟨"经准许进入公园广场的车辆，", "本分句依上下文确定的适用主体", "", "按照公园广场管理机构的要求行驶和停放", .duty⟩
theorem rule_fdcc39418e9d_23 (e : Evidence) :
    review check_fdcc39418e9d_23 e = outcome check_fdcc39418e9d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdcc39418e9d_23.context = .yes ∧ e.party check_fdcc39418e9d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdcc39418e9d_23.action = .yes ∧ qualification check_fdcc39418e9d_23 e = .yes :=
  review_iff check_fdcc39418e9d_23 e
example : tests check_fdcc39418e9d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第二十五条（节选）　有条件的公园广场，可以划定宠物活动区域。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdcc39418e9d_25 : Rule :=
  ⟨"有条件的公园广场，", "本分句依上下文确定的适用主体", "", "划定宠物活动区域", .choice⟩
theorem rule_fdcc39418e9d_25 (e : Evidence) :
    review check_fdcc39418e9d_25 e = outcome check_fdcc39418e9d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdcc39418e9d_25.context = .yes ∧ e.party check_fdcc39418e9d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdcc39418e9d_25.action = .yes ∧ qualification check_fdcc39418e9d_25 e = .yes :=
  review_iff check_fdcc39418e9d_25 e
example : tests check_fdcc39418e9d_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第二十七条（节选）　场内经营者应当在农贸市场开办者指定的存放区、宰杀区、售卖区存放、宰杀、加工、销售活禽。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6182c57cd7c0_27 : Rule :=
  ⟨"场内经营者", "场内经营者", "", "在农贸市场开办者指定的存放区、宰杀区、售卖区存放、宰杀、加工、销售活禽", .duty⟩
theorem rule_6182c57cd7c0_27 (e : Evidence) :
    review check_6182c57cd7c0_27 e = outcome check_6182c57cd7c0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6182c57cd7c0_27.context = .yes ∧ e.party check_6182c57cd7c0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6182c57cd7c0_27.action = .yes ∧ qualification check_6182c57cd7c0_27 e = .yes :=
  review_iff check_6182c57cd7c0_27 e
example : tests check_6182c57cd7c0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第二十八条（节选）　畜禽散养密集区所在地县、乡级人民政府应当组织对畜禽粪便污水进行分户收集、集中处理利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ced97e37df00_28 : Rule :=
  ⟨"畜禽散养密集区所在地县、乡级人民政府", "畜禽散养密集区所在地县、乡级人民政府", "", "组织对畜禽粪便污水进行分户收集、集中处理利用", .duty⟩
theorem rule_ced97e37df00_28 (e : Evidence) :
    review check_ced97e37df00_28 e = outcome check_ced97e37df00_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ced97e37df00_28.context = .yes ∧ e.party check_ced97e37df00_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ced97e37df00_28.action = .yes ∧ qualification check_ced97e37df00_28 e = .yes :=
  review_iff check_ced97e37df00_28 e
example : tests check_ced97e37df00_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第七条（节选）　市人民代表大会常务委员会制定和修改除应当由市人民代表大会制定的地方性法规以外的其他地方性法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_625dff11d637_7 : Rule :=
  ⟨"市人民代表大会常务委员会制定和修改除", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定的地方性法规以外的其他地方性法规", .duty⟩
theorem rule_625dff11d637_7 (e : Evidence) :
    review check_625dff11d637_7 e = outcome check_625dff11d637_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_625dff11d637_7.context = .yes ∧ e.party check_625dff11d637_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_625dff11d637_7.action = .yes ∧ qualification check_625dff11d637_7 e = .yes :=
  review_iff check_625dff11d637_7 e
example : tests check_625dff11d637_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第七十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_625dff11d637_72 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_625dff11d637_72 (e : Evidence) :
    review check_625dff11d637_72 e = outcome check_625dff11d637_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_625dff11d637_72.context = .yes ∧ e.party check_625dff11d637_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_625dff11d637_72.action = .yes ∧ qualification check_625dff11d637_72 e = .yes :=
  review_iff check_625dff11d637_72 e
example : tests check_625dff11d637_72 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
