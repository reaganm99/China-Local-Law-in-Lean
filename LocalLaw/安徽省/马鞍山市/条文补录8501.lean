import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二条（节选）　本条例适用于本市行政区域内生活垃圾源头减量，分类投放、收集、运输、处理，资源化利用以及相关管理活动。
直接适用与事项核对
-/
def check_4bf8addc7eae_2 : Rule :=
  ⟨some "本市行政区域内", "生活垃圾源头减量，分类投放、收集、运输、处理，资源化利用以及相关管理活动", .direct, "本条例", false⟩
theorem rule_4bf8addc7eae_2 (e : Evidence) :
    review check_4bf8addc7eae_2 e = expected check_4bf8addc7eae_2 ↔ applies check_4bf8addc7eae_2 e :=
  conclusion_iff check_4bf8addc7eae_2 e
example : tests check_4bf8addc7eae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭自用电梯不适用本条例。
排除适用与事项核对
-/
def check_65c545c4f346_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭自用电梯", .exclude, "本条例", false⟩
theorem rule_65c545c4f346_2 (e : Evidence) :
    review check_65c545c4f346_2 e = expected check_65c545c4f346_2 ↔ applies check_65c545c4f346_2 e :=
  conclusion_iff check_65c545c4f346_2 e
example : tests check_65c545c4f346_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
