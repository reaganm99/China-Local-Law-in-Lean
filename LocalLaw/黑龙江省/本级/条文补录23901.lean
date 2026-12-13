import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十一条（节选）　临时召集的省人民代表大会会议不适用本规则第八条、第九条、第十条的规定。
本地文件明列的不适用事项
-/
def check_812790524f39_11 : Rule :=
  ⟨none, "临时召集的省人民代表大会会议", .exclude, "本规则第八条、第九条、第十条的规定", false⟩
theorem rule_812790524f39_11 (e : Evidence) :
    review check_812790524f39_11 e = expected check_812790524f39_11 ↔ applies check_812790524f39_11 e :=
  conclusion_iff check_812790524f39_11 e
example : tests check_812790524f39_11 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
