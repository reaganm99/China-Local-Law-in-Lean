import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第七十一条（节选）　郑州航空港经济综合实验区、郑东新区、郑州经济技术开发区、郑州高新技术产业开发区等区域的物业管理及其监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_b41c2e8766ba_71 : Rule :=
  ⟨none, "郑州航空港经济综合实验区、郑东新区、郑州经济技术开发区、郑州高新技术产业开发区等区域的物业管理及其监督管理活动", .direct, "本条例", false⟩
theorem rule_b41c2e8766ba_71 (e : Evidence) :
    review check_b41c2e8766ba_71 e = expected check_b41c2e8766ba_71 ↔ applies check_b41c2e8766ba_71 e :=
  conclusion_iff check_b41c2e8766ba_71 e
example : tests check_b41c2e8766ba_71 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
