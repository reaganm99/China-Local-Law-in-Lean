import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本市行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3b295c1678ae_46 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本市行政区域或者有关区域内实施", .choice⟩
theorem rule_3b295c1678ae_46 (e : Evidence) :
    review check_3b295c1678ae_46 e = outcome check_3b295c1678ae_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b295c1678ae_46.context = .yes ∧ e.party check_3b295c1678ae_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b295c1678ae_46.action = .yes ∧ qualification check_3b295c1678ae_46 e = .yes :=
  review_iff check_3b295c1678ae_46 e
example : tests check_3b295c1678ae_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第十四条（节选）　新建煤矿应当同步建设配套的煤炭洗选设施，使煤炭的硫分、灰分含量达到规定标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_73e2ce57868f_14 : Rule :=
  ⟨"新建煤矿", "本分句依上下文确定的适用主体", "同步", "建设配套的煤炭洗选设施，使煤炭的硫分、灰分含量达到规定标准", .duty⟩
theorem rule_73e2ce57868f_14 (e : Evidence) :
    review check_73e2ce57868f_14 e = outcome check_73e2ce57868f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_73e2ce57868f_14.context = .yes ∧ e.party check_73e2ce57868f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73e2ce57868f_14.action = .yes ∧ qualification check_73e2ce57868f_14 e = .yes :=
  review_iff check_73e2ce57868f_14 e
example : tests check_73e2ce57868f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十二条（节选）　地表水饮用水水源一级保护区内的水质，不得低于国家现行地表水质量Ⅱ类标准；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a55d12502045_12 : Rule :=
  ⟨"地表水饮用水水源一级保护区内的水质，", "本分句依上下文确定的适用主体", "", "低于国家现行地表水质量Ⅱ类标准", .ban⟩
theorem rule_a55d12502045_12 (e : Evidence) :
    review check_a55d12502045_12 e = outcome check_a55d12502045_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a55d12502045_12.context = .yes ∧ e.party check_a55d12502045_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a55d12502045_12.action = .yes ∧ qualification check_a55d12502045_12 e = .yes :=
  review_iff check_a55d12502045_12 e
example : tests check_a55d12502045_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十七条（节选）　人工回灌补给地下水的水质，不得低于国家地表水质量Ⅲ类标准；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a55d12502045_17 : Rule :=
  ⟨"人工回灌补给地下水的水质，", "本分句依上下文确定的适用主体", "", "低于国家地表水质量Ⅲ类标准", .ban⟩
theorem rule_a55d12502045_17 (e : Evidence) :
    review check_a55d12502045_17 e = outcome check_a55d12502045_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a55d12502045_17.context = .yes ∧ e.party check_a55d12502045_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a55d12502045_17.action = .yes ∧ qualification check_a55d12502045_17 e = .yes :=
  review_iff check_a55d12502045_17 e
example : tests check_a55d12502045_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
