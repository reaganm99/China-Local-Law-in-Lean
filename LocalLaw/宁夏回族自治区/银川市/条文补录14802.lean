import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第三条（节选）　市人大常委会讨论、决定本行政区域的重大事项适用本条例。
直接适用与事项核对
-/
def check_65b9e3a65d68_3 : Rule :=
  ⟨none, "市人大常委会讨论、决定本行政区域的重大事项", .direct, "本条例", false⟩
theorem rule_65b9e3a65d68_3 (e : Evidence) :
    review check_65b9e3a65d68_3 e = expected check_65b9e3a65d68_3 ↔ applies check_65b9e3a65d68_3 e :=
  conclusion_iff check_65b9e3a65d68_3 e
example : tests check_65b9e3a65d68_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
