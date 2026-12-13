import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十八条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_bae0cf870a55_18 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_bae0cf870a55_18 (e : Evidence) :
    review check_bae0cf870a55_18 e = branch check_bae0cf870a55_18 ↔ matched check_bae0cf870a55_18 e :=
  branch_iff check_bae0cf870a55_18 e
example : tests check_bae0cf870a55_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
