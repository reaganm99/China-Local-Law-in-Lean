import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二条（节选）　流域内自然保护区、自然公园、饮用水水源保护区、风景名胜区等重要区域和森林、草原、湿地等特殊区域的生态保护，有关法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_48e279dddc45_2 : Rule :=
  ⟨"流域内自然保护区、自然公园、饮用水水源保护区、风景名胜区等重要区域和森林、草原、湿地等特殊区域的生态保护，", "有关法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_48e279dddc45_2 (e : Evidence) :
    review check_48e279dddc45_2 e = branch check_48e279dddc45_2 ↔ matched check_48e279dddc45_2 e :=
  branch_iff check_48e279dddc45_2 e
example : tests check_48e279dddc45_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
