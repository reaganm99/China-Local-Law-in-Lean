import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_7ec78885903d_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_7ec78885903d_2 (e : Evidence) :
    review check_7ec78885903d_2 e = expected check_7ec78885903d_2 ↔ applies check_7ec78885903d_2 e :=
  conclusion_iff check_7ec78885903d_2 e
example : tests check_7ec78885903d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第二条（节选）　本市行政区域内农村生活垃圾的清扫、分类、投放、收集、运输、处置、设施维护及再利用、资源化的监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_50c6c4896d6c_2 : Rule :=
  ⟨some "本市行政区域内", "农村生活垃圾的清扫、分类、投放、收集、运输、处置、设施维护及再利用、资源化的监督管理等活动", .direct, "本条例", false⟩
theorem rule_50c6c4896d6c_2 (e : Evidence) :
    review check_50c6c4896d6c_2 e = expected check_50c6c4896d6c_2 ↔ applies check_50c6c4896d6c_2 e :=
  conclusion_iff check_50c6c4896d6c_2 e
example : tests check_50c6c4896d6c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
