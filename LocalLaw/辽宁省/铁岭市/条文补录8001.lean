import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第十一条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_7ec78885903d_11 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_7ec78885903d_11 (e : Evidence) :
    review check_7ec78885903d_11 e = branch check_7ec78885903d_11 ↔ matched check_7ec78885903d_11 e :=
  branch_iff check_7ec78885903d_11 e
example : tests check_7ec78885903d_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第三十条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_fb081004fcea_30 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_fb081004fcea_30 (e : Evidence) :
    review check_fb081004fcea_30 e = branch check_fb081004fcea_30 ↔ matched check_fb081004fcea_30 e :=
  branch_iff check_fb081004fcea_30 e
example : tests check_fb081004fcea_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
