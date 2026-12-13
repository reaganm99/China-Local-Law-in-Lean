import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十二条（节选）　县（市、区）人民政府对传统村落保护范围内与整体风貌不相协调的建（构）筑物，可以因地制宜采取措施，支持村（居）民自愿改造或者拆除。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd8705c5241_22 : Rule :=
  ⟨"县（市、区）人民政府对传统村落保护范围内与整体风貌不相协调的建（构）筑物，", "本分句依上下文确定的适用主体", "", "因地制宜采取措施，支持村（居）民自愿改造或者拆除", .choice⟩
theorem rule_6bd8705c5241_22 (e : Evidence) :
    review check_6bd8705c5241_22 e = outcome check_6bd8705c5241_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd8705c5241_22.context = .yes ∧ e.party check_6bd8705c5241_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd8705c5241_22.action = .yes ∧ qualification check_6bd8705c5241_22 e = .yes :=
  review_iff check_6bd8705c5241_22 e
example : tests check_6bd8705c5241_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第十三条（节选）　城市建成区、景观区的拆除工程，应当全封闭作业，工地周围设置拆除警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f964e7431002_13 : Rule :=
  ⟨"城市建成区、景观区的拆除工程，", "本分句依上下文确定的适用主体", "", "全封闭作业，工地周围设置拆除警示标志", .duty⟩
theorem rule_f964e7431002_13 (e : Evidence) :
    review check_f964e7431002_13 e = outcome check_f964e7431002_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f964e7431002_13.context = .yes ∧ e.party check_f964e7431002_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f964e7431002_13.action = .yes ∧ qualification check_f964e7431002_13 e = .yes :=
  review_iff check_f964e7431002_13 e
example : tests check_f964e7431002_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
