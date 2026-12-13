import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第十九条（节选）　在水库水源保护区域内应当逐步减少化肥施用量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c728bf1fa98c_19 : Rule :=
  ⟨"在水库水源保护区域内", "本分句依上下文确定的适用主体", "", "逐步减少化肥施用量", .duty⟩
theorem rule_c728bf1fa98c_19 (e : Evidence) :
    review check_c728bf1fa98c_19 e = outcome check_c728bf1fa98c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c728bf1fa98c_19.context = .yes ∧ e.party check_c728bf1fa98c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c728bf1fa98c_19.action = .yes ∧ qualification check_c728bf1fa98c_19 e = .yes :=
  review_iff check_c728bf1fa98c_19 e
example : tests check_c728bf1fa98c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_098a6b3f1848_69 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_098a6b3f1848_69 (e : Evidence) :
    review check_098a6b3f1848_69 e = outcome check_098a6b3f1848_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_098a6b3f1848_69.context = .yes ∧ e.party check_098a6b3f1848_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_098a6b3f1848_69.action = .yes ∧ qualification check_098a6b3f1848_69 e = .yes :=
  review_iff check_098a6b3f1848_69 e
example : tests check_098a6b3f1848_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第十四条（节选）　公民就医应当尊重和配合医护人员工作，遵守各项诊疗服务制度，依法、有序、文明处理医疗纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ad5a704dfeb_14 : Rule :=
  ⟨"公民就医", "本分句依上下文确定的适用主体", "", "尊重和配合医护人员工作，遵守各项诊疗服务制度，依法、有序、文明处理医疗纠纷", .duty⟩
theorem rule_1ad5a704dfeb_14 (e : Evidence) :
    review check_1ad5a704dfeb_14 e = outcome check_1ad5a704dfeb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ad5a704dfeb_14.context = .yes ∧ e.party check_1ad5a704dfeb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ad5a704dfeb_14.action = .yes ∧ qualification check_1ad5a704dfeb_14 e = .yes :=
  review_iff check_1ad5a704dfeb_14 e
example : tests check_1ad5a704dfeb_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
