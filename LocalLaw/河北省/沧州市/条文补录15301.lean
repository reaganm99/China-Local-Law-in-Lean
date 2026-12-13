import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六条（节选）　涉及本行政区域特别重大事项或者法律、法规规定由市人民代表大会制定地方性法规的事项，应当由市人民代表大会制定地方性法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97292c2c5e99_6 : Rule :=
  ⟨"涉及本行政区域特别重大事项或者法律、法规规定由市人民代表大会制定地方性法规的事项，", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定地方性法规", .duty⟩
theorem rule_97292c2c5e99_6 (e : Evidence) :
    review check_97292c2c5e99_6 e = outcome check_97292c2c5e99_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_97292c2c5e99_6.context = .yes ∧ e.party check_97292c2c5e99_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97292c2c5e99_6.action = .yes ∧ qualification check_97292c2c5e99_6 e = .yes :=
  review_iff check_97292c2c5e99_6 e
example : tests check_97292c2c5e99_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第十六条（节选）　培训和考核情况应当建档备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d18274ccfc10_16 : Rule :=
  ⟨"培训和考核情况", "本分句依上下文确定的适用主体", "", "建档备查", .duty⟩
theorem rule_d18274ccfc10_16 (e : Evidence) :
    review check_d18274ccfc10_16 e = outcome check_d18274ccfc10_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d18274ccfc10_16.context = .yes ∧ e.party check_d18274ccfc10_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d18274ccfc10_16.action = .yes ∧ qualification check_d18274ccfc10_16 e = .yes :=
  review_iff check_d18274ccfc10_16 e
example : tests check_d18274ccfc10_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第十九条（节选）　网信主管部门应当会同公安、教育等主管部门推动网络文明建设，制定互联网文明行为规范，加强网络空间治理，净化网络环境，倡导文明上网；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70fe7d2fcdf7_19 : Rule :=
  ⟨"网信主管部门", "网信主管部门", "", "会同公安、教育等主管部门推动网络文明建设，制定互联网文明行为规范，加强网络空间治理，净化网络环境，倡导文明上网", .duty⟩
theorem rule_70fe7d2fcdf7_19 (e : Evidence) :
    review check_70fe7d2fcdf7_19 e = outcome check_70fe7d2fcdf7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_70fe7d2fcdf7_19.context = .yes ∧ e.party check_70fe7d2fcdf7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70fe7d2fcdf7_19.action = .yes ∧ qualification check_70fe7d2fcdf7_19 e = .yes :=
  review_iff check_70fe7d2fcdf7_19 e
example : tests check_70fe7d2fcdf7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第十五条（节选）　报刊、广播、电视、网络等新闻媒体应当设立固定栏目开展健康知识宣传，引导公民养成文明健康绿色环保生活方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb1eab8ac1fa_15 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体", "本分句依上下文确定的适用主体", "", "设立固定栏目开展健康知识宣传，引导公民养成文明健康绿色环保生活方式", .duty⟩
theorem rule_bb1eab8ac1fa_15 (e : Evidence) :
    review check_bb1eab8ac1fa_15 e = outcome check_bb1eab8ac1fa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1eab8ac1fa_15.context = .yes ∧ e.party check_bb1eab8ac1fa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1eab8ac1fa_15.action = .yes ∧ qualification check_bb1eab8ac1fa_15 e = .yes :=
  review_iff check_bb1eab8ac1fa_15 e
example : tests check_bb1eab8ac1fa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十五条（节选）　爱卫会应当建立健全病媒生物预防控制宣传教育工作机制，根据病媒生物孳生和习性特点，组织开展消除病媒生物活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb1eab8ac1fa_25 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制宣传教育工作机制，根据病媒生物孳生和习性特点，组织开展消除病媒生物活动", .duty⟩
theorem rule_bb1eab8ac1fa_25 (e : Evidence) :
    review check_bb1eab8ac1fa_25 e = outcome check_bb1eab8ac1fa_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1eab8ac1fa_25.context = .yes ∧ e.party check_bb1eab8ac1fa_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1eab8ac1fa_25.action = .yes ∧ qualification check_bb1eab8ac1fa_25 e = .yes :=
  review_iff check_bb1eab8ac1fa_25 e
example : tests check_bb1eab8ac1fa_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十七条（节选）　市、县级人民政府或者其爱卫会应当对达到卫生标准的村镇和单位授予相应的卫生村镇、卫生先进单位称号；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb1eab8ac1fa_27 : Rule :=
  ⟨"市、县级人民政府或者其爱卫会", "本分句依上下文确定的适用主体", "", "对达到卫生标准的村镇和单位授予相应的卫生村镇、卫生先进单位称号", .duty⟩
theorem rule_bb1eab8ac1fa_27 (e : Evidence) :
    review check_bb1eab8ac1fa_27 e = outcome check_bb1eab8ac1fa_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1eab8ac1fa_27.context = .yes ∧ e.party check_bb1eab8ac1fa_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1eab8ac1fa_27.action = .yes ∧ qualification check_bb1eab8ac1fa_27 e = .yes :=
  review_iff check_bb1eab8ac1fa_27 e
example : tests check_bb1eab8ac1fa_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
