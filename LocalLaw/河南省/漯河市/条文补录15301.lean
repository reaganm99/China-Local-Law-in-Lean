import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十六条（节选）　经依法批准的控制性详细规划不得擅自修改。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a828623c4362_16 : Rule :=
  ⟨"经依法批准的控制性详细规划", "经依法批准的控制性详细规划", "", "擅自修改", .ban⟩
theorem rule_a828623c4362_16 (e : Evidence) :
    review check_a828623c4362_16 e = outcome check_a828623c4362_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a828623c4362_16.context = .yes ∧ e.party check_a828623c4362_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a828623c4362_16.action = .yes ∧ qualification check_a828623c4362_16 e = .yes :=
  review_iff check_a828623c4362_16 e
example : tests check_a828623c4362_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第二十四条（节选）　因安全、保密、环保、卫生、交通、水利等原因需要单独设置的建设项目或者重大基础设施项目，经市、县人民政府批准后可以单独选址，实施规划许可。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a828623c4362_24 : Rule :=
  ⟨"因安全、保密、环保、卫生、交通、水利等原因需要单独设置的建设项目或者重大基础设施项目，经市、县人民政府批准后", "本分句依上下文确定的适用主体", "", "单独选址，实施规划许可", .choice⟩
theorem rule_a828623c4362_24 (e : Evidence) :
    review check_a828623c4362_24 e = outcome check_a828623c4362_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a828623c4362_24.context = .yes ∧ e.party check_a828623c4362_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a828623c4362_24.action = .yes ∧ qualification check_a828623c4362_24 e = .yes :=
  review_iff check_a828623c4362_24 e
example : tests check_a828623c4362_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第二十条（节选）　市、县、区人民政府应当依法科学划定畜禽禁养区，防止畜禽养殖污染河湖水体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dca7a61bd553_20 : Rule :=
  ⟨"市、县、区人民政府", "市、县、区人民政府", "依法", "科学划定畜禽禁养区，防止畜禽养殖污染河湖水体", .duty⟩
theorem rule_dca7a61bd553_20 (e : Evidence) :
    review check_dca7a61bd553_20 e = outcome check_dca7a61bd553_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_dca7a61bd553_20.context = .yes ∧ e.party check_dca7a61bd553_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dca7a61bd553_20.action = .yes ∧ qualification check_dca7a61bd553_20 e = .yes :=
  review_iff check_dca7a61bd553_20 e
example : tests check_dca7a61bd553_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
