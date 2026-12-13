import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第二条（节选）　本条例适用于州行政区域内城乡垃圾的清扫、收集、运输、处置以及监督管理等活动。
直接适用与事项核对
-/
def check_1710a407b6c0_2 : Rule :=
  ⟨none, "州行政区域内城乡垃圾的清扫、收集、运输、处置以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_1710a407b6c0_2 (e : Evidence) :
    review check_1710a407b6c0_2 e = expected check_1710a407b6c0_2 ↔ applies check_1710a407b6c0_2 e :=
  conclusion_iff check_1710a407b6c0_2 e
example : tests check_1710a407b6c0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
