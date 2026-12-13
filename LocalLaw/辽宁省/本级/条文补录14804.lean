import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第二条（节选）　省人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设各方面的重大事项，适用本规定。
直接适用与事项核对
-/
def check_0912efa70dc0_2 : Rule :=
  ⟨none, "省人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设各方面的重大事项", .direct, "本规定", false⟩
theorem rule_0912efa70dc0_2 (e : Evidence) :
    review check_0912efa70dc0_2 e = expected check_0912efa70dc0_2 ↔ applies check_0912efa70dc0_2 e :=
  conclusion_iff check_0912efa70dc0_2 e
example : tests check_0912efa70dc0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
