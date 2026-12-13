import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二条（节选）　浑江流域内的自然保护区、饮用水水源保护区等重点区域水环境保护，有关法律法规已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_d69535dbb2d1_2 : Rule :=
  ⟨"浑江流域内的自然保护区、饮用水水源保护区等重点区域水环境保护，", "有关法律法规已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_d69535dbb2d1_2 (e : Evidence) :
    review check_d69535dbb2d1_2 e = branch check_d69535dbb2d1_2 ↔ matched check_d69535dbb2d1_2 e :=
  branch_iff check_d69535dbb2d1_2 e
example : tests check_d69535dbb2d1_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
