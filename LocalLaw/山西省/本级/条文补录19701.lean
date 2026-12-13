import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十九条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，不得越权执法，不得拖延履行职责，不得擅自改变处罚的种类和幅度。
分句前提与独立义务核查
-/
def check_4729a5747ba5_59 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "依法", "履行职责", .duty⟩
theorem rule_4729a5747ba5_59 (e : Evidence) :
    review check_4729a5747ba5_59 e = outcome check_4729a5747ba5_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_59.context = .yes ∧ e.party check_4729a5747ba5_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_59.action = .yes ∧ qualification check_4729a5747ba5_59 e = .yes :=
  review_iff check_4729a5747ba5_59 e
example : tests check_4729a5747ba5_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第十九条（节选）　古城区内禁止开采地下水，现有自备井应当限期封闭。
分句前提与独立禁止事项核查
-/
def check_5b7b12dccc7e_19 : Rule :=
  ⟨"古城区内", "本分句依上下文确定的适用主体", "", "开采地下水", .ban⟩
theorem rule_5b7b12dccc7e_19 (e : Evidence) :
    review check_5b7b12dccc7e_19 e = outcome check_5b7b12dccc7e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b7b12dccc7e_19.context = .yes ∧ e.party check_5b7b12dccc7e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b7b12dccc7e_19.action = .yes ∧ qualification check_5b7b12dccc7e_19 e = .yes :=
  review_iff check_5b7b12dccc7e_19 e
example : tests check_5b7b12dccc7e_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第六条（节选）　律师事务所应当建立完善的内部管理制度，实行民主管理。
分句前提与独立义务核查
-/
def check_772230c88c82_6 : Rule :=
  ⟨"律师事务所", "本分句依上下文确定的适用主体", "", "建立完善的内部管理制度", .duty⟩
theorem rule_772230c88c82_6 (e : Evidence) :
    review check_772230c88c82_6 e = outcome check_772230c88c82_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_772230c88c82_6.context = .yes ∧ e.party check_772230c88c82_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_772230c88c82_6.action = .yes ∧ qualification check_772230c88c82_6 e = .yes :=
  review_iff check_772230c88c82_6 e
example : tests check_772230c88c82_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十六条（节选）　对解除强制隔离戒毒的人员，强制隔离戒毒场所应当通知其家属、所在单位、住所地或者经常居所地乡（镇）人民政府或者街道办事处、公安派出所将其接回，做好戒毒措施衔接。
分句前提与独立义务核查
-/
def check_71629d58bdc4_36 : Rule :=
  ⟨"对解除强制隔离戒毒的人员", "强制隔离戒毒场所", "", "通知其家属、所在单位、住所地或者经常居所地乡（镇）人民政府或者街道办事处、公安派出所将其接回", .duty⟩
theorem rule_71629d58bdc4_36 (e : Evidence) :
    review check_71629d58bdc4_36 e = outcome check_71629d58bdc4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_71629d58bdc4_36.context = .yes ∧ e.party check_71629d58bdc4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71629d58bdc4_36.action = .yes ∧ qualification check_71629d58bdc4_36 e = .yes :=
  review_iff check_71629d58bdc4_36 e
example : tests check_71629d58bdc4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
