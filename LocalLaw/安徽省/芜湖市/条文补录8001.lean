import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第二十四条（节选）　法律、法规对河道内的航道、湿地、饮用水水源地、自然保护区、风景名胜区以及属于长江流域、巢湖流域、引江济淮工程的河道已有规定的，从其规定。
另有规定援引核对
-/
def check_f9994dfa1545_24 : Rule :=
  ⟨"", "法律、法规对河道内的航道、湿地、饮用水水源地、自然保护区、风景名胜区以及属于长江流域、巢湖流域、引江济淮工程的河道已有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_f9994dfa1545_24 (e : Evidence) :
    review check_f9994dfa1545_24 e = branch check_f9994dfa1545_24 ↔ matched check_f9994dfa1545_24 e :=
  branch_iff check_f9994dfa1545_24 e
example : tests check_f9994dfa1545_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
