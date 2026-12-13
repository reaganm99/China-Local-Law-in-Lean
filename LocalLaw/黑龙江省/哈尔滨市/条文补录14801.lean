import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第二条（节选）　本市行政区域内城市、镇的建成区，建成区以外的开发区、园区、旅游风景区，以及其他实行城市化管理区域的生活垃圾的分类投放、收集、运输、处理及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_c24cfc0948b1_2 : Rule :=
  ⟨some "本市行政区域内", "城市、镇的建成区，建成区以外的开发区、园区、旅游风景区，以及其他实行城市化管理区域的生活垃圾的分类投放、收集、运输、处理及其监督管理活动", .direct, "本条例", false⟩
theorem rule_c24cfc0948b1_2 (e : Evidence) :
    review check_c24cfc0948b1_2 e = expected check_c24cfc0948b1_2 ↔ applies check_c24cfc0948b1_2 e :=
  conclusion_iff check_c24cfc0948b1_2 e
example : tests check_c24cfc0948b1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
