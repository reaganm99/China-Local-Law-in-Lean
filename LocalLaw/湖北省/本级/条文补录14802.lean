import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第二条（节选）　本规定适用于本省各级人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项。
直接适用与事项核对
-/
def check_0944aa481ec4_2 : Rule :=
  ⟨none, "本省各级人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中，关系改革发展稳定大局和人民群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_0944aa481ec4_2 (e : Evidence) :
    review check_0944aa481ec4_2 e = expected check_0944aa481ec4_2 ↔ applies check_0944aa481ec4_2 e :=
  conclusion_iff check_0944aa481ec4_2 e
example : tests check_0944aa481ec4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
