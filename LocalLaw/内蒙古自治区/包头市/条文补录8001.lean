import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十二条（节选）　法律另有规定的除外。
另有规定例外核对
-/
def check_99d6c6655cee_32 : Rule :=
  ⟨"", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_99d6c6655cee_32 (e : Evidence) :
    review check_99d6c6655cee_32 e = branch check_99d6c6655cee_32 ↔ matched check_99d6c6655cee_32 e :=
  branch_iff check_99d6c6655cee_32 e
example : tests check_99d6c6655cee_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
