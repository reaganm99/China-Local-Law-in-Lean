import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第三条（节选）　卡山自然保护区的规划、建设、保护、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_0741402ce39f_3 : Rule :=
  ⟨none, "卡山自然保护区的规划、建设、保护、管理等活动", .direct, "本条例", false⟩
theorem rule_0741402ce39f_3 (e : Evidence) :
    review check_0741402ce39f_3 e = expected check_0741402ce39f_3 ↔ applies check_0741402ce39f_3 e :=
  conclusion_iff check_0741402ce39f_3 e
example : tests check_0741402ce39f_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
