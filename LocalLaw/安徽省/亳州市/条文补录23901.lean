import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二条（节选）　本条例适用本市行政区域内促进旅游业的规划建设、业态发展、服务保障、监督管理活动。
本地文件明列的适用事项或地域
-/
def check_a488190405c7_2 : Rule :=
  ⟨some "本市行政区域内", "促进旅游业的规划建设、业态发展、服务保障、监督管理活动", .direct, "本条例", false⟩
theorem rule_a488190405c7_2 (e : Evidence) :
    review check_a488190405c7_2 e = expected check_a488190405c7_2 ↔ applies check_a488190405c7_2 e :=
  conclusion_iff check_a488190405c7_2 e
example : tests check_a488190405c7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
