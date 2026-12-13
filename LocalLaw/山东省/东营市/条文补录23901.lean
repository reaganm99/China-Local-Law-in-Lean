import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二条（节选）　本市行政区域内犬只的饲养、经营、诊疗以及相关管理活动，适用本条例。
本地文件明列的适用事项或地域
-/
def check_9ef7b94ca5c5_2 : Rule :=
  ⟨some "本市行政区域内", "犬只的饲养、经营、诊疗以及相关管理活动", .direct, "本条例", false⟩
theorem rule_9ef7b94ca5c5_2 (e : Evidence) :
    review check_9ef7b94ca5c5_2 e = expected check_9ef7b94ca5c5_2 ↔ applies check_9ef7b94ca5c5_2 e :=
  conclusion_iff check_9ef7b94ca5c5_2 e
example : tests check_9ef7b94ca5c5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
