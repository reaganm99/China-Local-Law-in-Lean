import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第二十六条（节选）　本市县级以上人民政府可以根据实际需要，设立犬只收容场所，负责收容、留检、处置流浪犬只、被没收犬只和养犬人自愿送交的犬只，或者通过购买服务的方式委托第三方实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6274aa828133_26 : Rule :=
  ⟨"本市县级以上人民政府", "本市县级以上人民政府", "", "根据实际需要，设立犬只收容场所，负责收容、留检、处置流浪犬只、被没收犬只和养犬人自愿送交的犬只，或者通过购买服务的方式委托第三方实施", .choice⟩
theorem rule_6274aa828133_26 (e : Evidence) :
    review check_6274aa828133_26 e = outcome check_6274aa828133_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6274aa828133_26.context = .yes ∧ e.party check_6274aa828133_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6274aa828133_26.action = .yes ∧ qualification check_6274aa828133_26 e = .yes :=
  review_iff check_6274aa828133_26 e
example : tests check_6274aa828133_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第十六条（节选）　公安机关交通管理部门办理电动自行车登记，应当通过组织观看宣传片、发放宣传资料等方式，确保电动自行车驾驶人知晓相应交通安全知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86e94c4effaf_16 : Rule :=
  ⟨"公安机关交通管理部门办理电动自行车登记，", "本分句依上下文确定的适用主体", "", "通过组织观看宣传片、发放宣传资料等方式，确保电动自行车驾驶人知晓相应交通安全知识", .duty⟩
theorem rule_86e94c4effaf_16 (e : Evidence) :
    review check_86e94c4effaf_16 e = outcome check_86e94c4effaf_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_86e94c4effaf_16.context = .yes ∧ e.party check_86e94c4effaf_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86e94c4effaf_16.action = .yes ∧ qualification check_86e94c4effaf_16 e = .yes :=
  review_iff check_86e94c4effaf_16 e
example : tests check_86e94c4effaf_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
