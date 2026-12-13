import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十二条（节选）　人员密度较大的公园应当设置公安警务室或流动警务站（车），负责公园治安管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8541475737e4_12 : Rule :=
  ⟨"人员密度较大的公园", "本分句依上下文确定的适用主体", "", "设置公安警务室或流动警务站（车），负责公园治安管理", .duty⟩
theorem rule_8541475737e4_12 (e : Evidence) :
    review check_8541475737e4_12 e = outcome check_8541475737e4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8541475737e4_12.context = .yes ∧ e.party check_8541475737e4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8541475737e4_12.action = .yes ∧ qualification check_8541475737e4_12 e = .yes :=
  review_iff check_8541475737e4_12 e
example : tests check_8541475737e4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第十七条（节选）　城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，可以由城市管理主管部门会同公安机关交通管理、自然资源和规划、住房和城乡建设等部门设置临时性停车泊位。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db33760e3529_17 : Rule :=
  ⟨"城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，", "本分句依上下文确定的适用主体", "", "由城市管理主管部门会同公安机关交通管理、自然资源和规划、住房和城乡建设等部门设置临时性停车泊位", .choice⟩
theorem rule_db33760e3529_17 (e : Evidence) :
    review check_db33760e3529_17 e = outcome check_db33760e3529_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_db33760e3529_17.context = .yes ∧ e.party check_db33760e3529_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db33760e3529_17.action = .yes ∧ qualification check_db33760e3529_17 e = .yes :=
  review_iff check_db33760e3529_17 e
example : tests check_db33760e3529_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
