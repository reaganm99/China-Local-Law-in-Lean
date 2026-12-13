import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第二十七条（节选）　单位和个人发现流浪犬、无主犬，可以报告公安机关处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95e45d76a4ab_27 : Rule :=
  ⟨"单位和个人发现流浪犬、无主犬，", "本分句依上下文确定的适用主体", "", "报告公安机关处理", .choice⟩
theorem rule_95e45d76a4ab_27 (e : Evidence) :
    review check_95e45d76a4ab_27 e = outcome check_95e45d76a4ab_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_95e45d76a4ab_27.context = .yes ∧ e.party check_95e45d76a4ab_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95e45d76a4ab_27.action = .yes ∧ qualification check_95e45d76a4ab_27 e = .yes :=
  review_iff check_95e45d76a4ab_27 e
example : tests check_95e45d76a4ab_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第十二条（节选）　建筑外立面装饰装修、改造、维护等，设计和施工应当符合消防技术标准和规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2c355d8f302_12 : Rule :=
  ⟨"建筑外立面装饰装修、改造、维护等，设计和施工", "本分句依上下文确定的适用主体", "", "符合消防技术标准和规定", .duty⟩
theorem rule_d2c355d8f302_12 (e : Evidence) :
    review check_d2c355d8f302_12 e = outcome check_d2c355d8f302_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c355d8f302_12.context = .yes ∧ e.party check_d2c355d8f302_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c355d8f302_12.action = .yes ∧ qualification check_d2c355d8f302_12 e = .yes :=
  review_iff check_d2c355d8f302_12 e
example : tests check_d2c355d8f302_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第三十条（节选）　任何单位和个人未经批准，不得擅自引进、释放或者丢弃外来物种。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d69535dbb2d1_30 : Rule :=
  ⟨"任何单位和个人未经批准，", "本分句依上下文确定的适用主体", "擅自", "引进、释放或者丢弃外来物种", .ban⟩
theorem rule_d69535dbb2d1_30 (e : Evidence) :
    review check_d69535dbb2d1_30 e = outcome check_d69535dbb2d1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d69535dbb2d1_30.context = .yes ∧ e.party check_d69535dbb2d1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d69535dbb2d1_30.action = .yes ∧ qualification check_d69535dbb2d1_30 e = .yes :=
  review_iff check_d69535dbb2d1_30 e
example : tests check_d69535dbb2d1_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
