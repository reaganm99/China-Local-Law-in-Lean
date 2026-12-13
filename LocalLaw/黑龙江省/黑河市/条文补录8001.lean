import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第九条（节选）　有关部门（单位）应当依托已划分的网格开展工作，不得另行划分网格，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0b076f2f1946_9 : Rule :=
  ⟨"有关部门（单位）应当依托已划分的网格开展工作，不得另行划分网格，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0b076f2f1946_9 (e : Evidence) :
    review check_0b076f2f1946_9 e = branch check_0b076f2f1946_9 ↔ matched check_0b076f2f1946_9 e :=
  branch_iff check_0b076f2f1946_9 e
example : tests check_0b076f2f1946_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
