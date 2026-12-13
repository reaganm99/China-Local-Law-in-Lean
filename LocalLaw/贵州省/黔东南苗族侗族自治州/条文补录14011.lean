import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律法规有规定的，从其规定；
另有规定援引核对
-/
def check_1b92b0c33d88_38 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律法规有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_1b92b0c33d88_38 (e : Evidence) :
    review check_1b92b0c33d88_38 e = branch check_1b92b0c33d88_38 ↔ matched check_1b92b0c33d88_38 e :=
  branch_iff check_1b92b0c33d88_38 e
example : tests check_1b92b0c33d88_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
