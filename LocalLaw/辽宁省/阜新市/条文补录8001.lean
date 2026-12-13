import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_d7aad9c26b2b_3 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_d7aad9c26b2b_3 (e : Evidence) :
    review check_d7aad9c26b2b_3 e = branch check_d7aad9c26b2b_3 ↔ matched check_d7aad9c26b2b_3 e :=
  branch_iff check_d7aad9c26b2b_3 e
example : tests check_d7aad9c26b2b_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十条（节选）　细河流域城镇公共供水管网覆盖的区域，不得建设地下水取水设施，有关法律法规另有规定的除外。
另有规定例外核对
-/
def check_99b2301e1739_20 : Rule :=
  ⟨"细河流域城镇公共供水管网覆盖的区域，不得建设地下水取水设施，", "有关法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_99b2301e1739_20 (e : Evidence) :
    review check_99b2301e1739_20 e = branch check_99b2301e1739_20 ↔ matched check_99b2301e1739_20 e :=
  branch_iff check_99b2301e1739_20 e
example : tests check_99b2301e1739_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
