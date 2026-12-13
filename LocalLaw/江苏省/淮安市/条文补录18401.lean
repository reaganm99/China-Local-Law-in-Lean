import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十九条（节选）　报请批准的地方性法规，省人民代表大会常务委员会要求修改后另行报请批准的，法制委员会应当根据修改意见进行审议、修改，
首项明确行为的履行义务
-/
def check_979ba8366144_49 : Rule :=
  ⟨"报请批准的地方性法规，省人民代表大会常务委员会要求修改后另行报请批准的", "法制委员会", "", "根据修改意见进行审议、修改", .duty⟩
theorem rule_979ba8366144_49 (e : Evidence) :
    review check_979ba8366144_49 e = outcome check_979ba8366144_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_979ba8366144_49.context = .yes ∧ e.party check_979ba8366144_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_979ba8366144_49.action = .yes ∧ qualification check_979ba8366144_49 e = .yes :=
  review_iff check_979ba8366144_49 e
example : tests check_979ba8366144_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第四十一条（节选）　行政执法人员在依法查处违法的不文明行为时，有权要求行为人提供姓名、地址以及联络电话号码等信息，
首项明确行为的行使权利
-/
def check_da58e444018b_41 : Rule :=
  ⟨"行政执法人员在依法查处违法的不文明行为时，", "本分句依上下文确定的适用主体", "", "要求行为人提供姓名、地址以及联络电话号码等信息", .right⟩
theorem rule_da58e444018b_41 (e : Evidence) :
    review check_da58e444018b_41 e = outcome check_da58e444018b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_da58e444018b_41.context = .yes ∧ e.party check_da58e444018b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da58e444018b_41.action = .yes ∧ qualification check_da58e444018b_41 e = .yes :=
  review_iff check_da58e444018b_41 e
example : tests check_da58e444018b_41 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
