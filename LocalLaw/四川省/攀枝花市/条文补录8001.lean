import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二条（节选）　法律、法规对噪声污染的防治另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_c131f019448e_2 : Rule :=
  ⟨"", "法律、法规对噪声污染的防治另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_c131f019448e_2 (e : Evidence) :
    review check_c131f019448e_2 e = branch check_c131f019448e_2 ↔ matched check_c131f019448e_2 e :=
  branch_iff check_c131f019448e_2 e
example : tests check_c131f019448e_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第二条（节选）　有关法律、法规对饮用水水源保护区、自然保护地等特殊区域另有规定的，适用其规定。
另有规定援引核对
-/
def check_bfeb50896226_2 : Rule :=
  ⟨"", "有关法律、法规对饮用水水源保护区、自然保护地等特殊区域另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_bfeb50896226_2 (e : Evidence) :
    review check_bfeb50896226_2 e = branch check_bfeb50896226_2 ↔ matched check_bfeb50896226_2 e :=
  branch_iff check_bfeb50896226_2 e
example : tests check_bfeb50896226_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
