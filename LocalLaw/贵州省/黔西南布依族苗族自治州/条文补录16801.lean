import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第二条（节选）　自治州自治条例、单行条例、地方性法规的制定、修改、废止和解释，自治州人民政府制定的规章的备案审查等活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_236d998a8ac7_2 : Rule :=
  ⟨none, "自治州自治条例、单行条例、地方性法规的制定、修改、废止和解释，自治州人民政府制定的规章的备案审查等活动", .direct, "本条例", false⟩
theorem rule_236d998a8ac7_2 (e : Evidence) :
    review check_236d998a8ac7_2 e = expected check_236d998a8ac7_2 ↔ applies check_236d998a8ac7_2 e :=
  conclusion_iff check_236d998a8ac7_2 e
example : tests check_236d998a8ac7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
