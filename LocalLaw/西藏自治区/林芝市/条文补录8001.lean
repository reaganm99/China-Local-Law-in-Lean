import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第三条（节选）　本市行政区域内生态公益林保护、管理、建设和利用适用本条例，法律法规另有规定的从其规定。
另有规定援引核对
-/
def check_f5e18b26812c_3 : Rule :=
  ⟨"本市行政区域内生态公益林保护、管理、建设和利用适用本条例，", "法律法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_f5e18b26812c_3 (e : Evidence) :
    review check_f5e18b26812c_3 e = branch check_f5e18b26812c_3 ↔ matched check_f5e18b26812c_3 e :=
  branch_iff check_f5e18b26812c_3 e
example : tests check_f5e18b26812c_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
