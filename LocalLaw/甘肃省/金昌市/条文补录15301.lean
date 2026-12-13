import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7ab5fc4ae73_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_a7ab5fc4ae73_7 (e : Evidence) :
    review check_a7ab5fc4ae73_7 e = outcome check_a7ab5fc4ae73_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7ab5fc4ae73_7.context = .yes ∧ e.party check_a7ab5fc4ae73_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7ab5fc4ae73_7.action = .yes ∧ qualification check_a7ab5fc4ae73_7 e = .yes :=
  review_iff check_a7ab5fc4ae73_7 e
example : tests check_a7ab5fc4ae73_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第二十五条（节选）　城市道路两侧、景观区域和临街建（构）筑物，可以选用透景围墙、栅栏、绿篱或者花坛（池）、草坪等作分界，并保持安全、整洁、美观。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_70b5883bd33c_25 : Rule :=
  ⟨"城市道路两侧、景观区域和临街建（构）筑物，", "本分句依上下文确定的适用主体", "", "选用透景围墙、栅栏、绿篱或者花坛（池）、草坪等作分界，并保持安全、整洁、美观", .choice⟩
theorem rule_70b5883bd33c_25 (e : Evidence) :
    review check_70b5883bd33c_25 e = outcome check_70b5883bd33c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_70b5883bd33c_25.context = .yes ∧ e.party check_70b5883bd33c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70b5883bd33c_25.action = .yes ∧ qualification check_70b5883bd33c_25 e = .yes :=
  review_iff check_70b5883bd33c_25 e
example : tests check_70b5883bd33c_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第十一条（节选）　市政公用设施建设应当由取得相应资质证书的设计、施工、监理单位承担，并按照法律规定实行招投标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf855e6c3864_11 : Rule :=
  ⟨"市政公用设施建设", "市政公用设施建设", "", "由取得相应资质证书的设计、施工、监理单位承担，并按照法律规定实行招投标", .duty⟩
theorem rule_cf855e6c3864_11 (e : Evidence) :
    review check_cf855e6c3864_11 e = outcome check_cf855e6c3864_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf855e6c3864_11.context = .yes ∧ e.party check_cf855e6c3864_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf855e6c3864_11.action = .yes ∧ qualification check_cf855e6c3864_11 e = .yes :=
  review_iff check_cf855e6c3864_11 e
example : tests check_cf855e6c3864_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第三十二条（节选）　供热设施的更新、改造、养护和维修，由产权人自行负责，发生跑、冒、滴、漏等现象应及时进行检修，不得影响其他用户的正常供热。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf855e6c3864_32 : Rule :=
  ⟨"供热设施的更新、改造、养护和维修，由产权人自行负责，发生跑、冒、滴、漏等现象应及时进行检修，", "本分句依上下文确定的适用主体", "", "影响其他用户的正常供热", .ban⟩
theorem rule_cf855e6c3864_32 (e : Evidence) :
    review check_cf855e6c3864_32 e = outcome check_cf855e6c3864_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf855e6c3864_32.context = .yes ∧ e.party check_cf855e6c3864_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf855e6c3864_32.action = .yes ∧ qualification check_cf855e6c3864_32 e = .yes :=
  review_iff check_cf855e6c3864_32 e
example : tests check_cf855e6c3864_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
