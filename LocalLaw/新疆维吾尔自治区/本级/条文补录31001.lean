import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二条（节选）　在自治区行政区域内从事防震减灾活动，适用本办法。
本地文件明列的适用事项或地域
-/
def check_314815dd714e_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事防震减灾活动", .direct, "本办法", false⟩
theorem rule_314815dd714e_2 (e : Evidence) :
    review check_314815dd714e_2 e = expected check_314815dd714e_2 ↔ applies check_314815dd714e_2 e :=
  conclusion_iff check_314815dd714e_2 e
example : tests check_314815dd714e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
