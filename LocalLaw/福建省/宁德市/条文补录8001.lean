import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二十五条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_a22f20a4fa58_25 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_a22f20a4fa58_25 (e : Evidence) :
    review check_a22f20a4fa58_25 e = branch check_a22f20a4fa58_25 ↔ matched check_a22f20a4fa58_25 e :=
  branch_iff check_a22f20a4fa58_25 e
example : tests check_a22f20a4fa58_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第五条（节选）　法律另有规定的，从其规定。
另有规定援引核对
-/
def check_be098a8d2e5b_5 : Rule :=
  ⟨"", "法律另有规定", "的，从其规定", .law, [], true⟩
theorem rule_be098a8d2e5b_5 (e : Evidence) :
    review check_be098a8d2e5b_5 e = branch check_be098a8d2e5b_5 ↔ matched check_be098a8d2e5b_5 e :=
  branch_iff check_be098a8d2e5b_5 e
example : tests check_be098a8d2e5b_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
