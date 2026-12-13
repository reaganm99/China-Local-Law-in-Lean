import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第五十六条（节选）　违反本条例，法律法规另有规定的从其规定。
另有规定援引核对
-/
def check_b376b9c9558a_56 : Rule :=
  ⟨"违反本条例，", "法律法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_b376b9c9558a_56 (e : Evidence) :
    review check_b376b9c9558a_56 e = branch check_b376b9c9558a_56 ↔ matched check_b376b9c9558a_56 e :=
  branch_iff check_b376b9c9558a_56 e
example : tests check_b376b9c9558a_56 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_1eeca84e8c15_3 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_1eeca84e8c15_3 (e : Evidence) :
    review check_1eeca84e8c15_3 e = branch check_1eeca84e8c15_3 ↔ matched check_1eeca84e8c15_3 e :=
  branch_iff check_1eeca84e8c15_3 e
example : tests check_1eeca84e8c15_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
