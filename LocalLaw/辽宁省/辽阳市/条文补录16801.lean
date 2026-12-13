import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4aa6790e2e10_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_4aa6790e2e10_2 (e : Evidence) :
    review check_4aa6790e2e10_2 e = expected check_4aa6790e2e10_2 ↔ applies check_4aa6790e2e10_2 e :=
  conclusion_iff check_4aa6790e2e10_2 e
example : tests check_4aa6790e2e10_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第四条（节选）　建筑垃圾、工业固体废物、农业固体废物、危险废物等固体废物的管理，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_83e6d764a761_4 : Rule :=
  ⟨none, "建筑垃圾、工业固体废物、农业固体废物、危险废物等固体废物的管理", .exclude, "本条例", false⟩
theorem rule_83e6d764a761_4 (e : Evidence) :
    review check_83e6d764a761_4 e = expected check_83e6d764a761_4 ↔ applies check_83e6d764a761_4 e :=
  conclusion_iff check_83e6d764a761_4 e
example : tests check_83e6d764a761_4 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
