import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第二条（节选）　法律、法规对城市风貌保护另有规定的，依照其规定。
另有规定援引核对
-/
def check_aa6d0d64f364_2 : Rule :=
  ⟨"", "法律、法规对城市风貌保护另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_aa6d0d64f364_2 (e : Evidence) :
    review check_aa6d0d64f364_2 e = branch check_aa6d0d64f364_2 ↔ matched check_aa6d0d64f364_2 e :=
  branch_iff check_aa6d0d64f364_2 e
example : tests check_aa6d0d64f364_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
