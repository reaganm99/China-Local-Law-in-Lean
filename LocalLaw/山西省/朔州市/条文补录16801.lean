import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二条（节选）　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_764cad82d8c7_2 : Rule :=
  ⟨some "本市行政区域内", "犬只的饲养、经营以及相关管理活动", .direct, "本条例", false⟩
theorem rule_764cad82d8c7_2 (e : Evidence) :
    review check_764cad82d8c7_2 e = expected check_764cad82d8c7_2 ↔ applies check_764cad82d8c7_2 e :=
  conclusion_iff check_764cad82d8c7_2 e
example : tests check_764cad82d8c7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第二条（节选）　本市行政区域内森林资源的保护、培育、利用、经营及其监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_dc6d3b0dbf17_2 : Rule :=
  ⟨some "本市行政区域内", "森林资源的保护、培育、利用、经营及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_dc6d3b0dbf17_2 (e : Evidence) :
    review check_dc6d3b0dbf17_2 e = expected check_dc6d3b0dbf17_2 ↔ applies check_dc6d3b0dbf17_2 e :=
  conclusion_iff check_dc6d3b0dbf17_2 e
example : tests check_dc6d3b0dbf17_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
