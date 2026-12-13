import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第十六条（节选）　上下级分成的政府非税收入，通过各级国库或者财政专户运作，执收单位上下级之间不得直接对政府非税收入实行集中、提取及分成，法律、法规另有规定的除外；
另有规定例外核对
-/
def check_020f70037f84_16 : Rule :=
  ⟨"上下级分成的政府非税收入，通过各级国库或者财政专户运作，执收单位上下级之间不得直接对政府非税收入实行集中、提取及分成，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_020f70037f84_16 (e : Evidence) :
    review check_020f70037f84_16 e = branch check_020f70037f84_16 ↔ matched check_020f70037f84_16 e :=
  branch_iff check_020f70037f84_16 e
example : tests check_020f70037f84_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
