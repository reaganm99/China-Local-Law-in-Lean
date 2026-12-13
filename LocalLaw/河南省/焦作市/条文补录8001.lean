import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第十五条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_1083206f7556_15 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_1083206f7556_15 (e : Evidence) :
    review check_1083206f7556_15 e = branch check_1083206f7556_15 ↔ matched check_1083206f7556_15 e :=
  branch_iff check_1083206f7556_15 e
example : tests check_1083206f7556_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第八条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_2171a2ca3155_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_2171a2ca3155_8 (e : Evidence) :
    review check_2171a2ca3155_8 e = branch check_2171a2ca3155_8 ↔ matched check_2171a2ca3155_8 e :=
  branch_iff check_2171a2ca3155_8 e
example : tests check_2171a2ca3155_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
