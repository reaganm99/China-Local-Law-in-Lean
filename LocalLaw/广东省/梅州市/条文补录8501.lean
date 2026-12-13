import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第二条（节选）　本条例适用于本市优化要素配置、促进创新创业活动及其相关服务管理工作。
直接适用与事项核对
-/
def check_ca920355f6b8_2 : Rule :=
  ⟨none, "本市优化要素配置、促进创新创业活动及其相关服务管理工作", .direct, "本条例", false⟩
theorem rule_ca920355f6b8_2 (e : Evidence) :
    review check_ca920355f6b8_2 e = expected check_ca920355f6b8_2 ↔ applies check_ca920355f6b8_2 e :=
  conclusion_iff check_ca920355f6b8_2 e
example : tests check_ca920355f6b8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会作出的有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_91a94061c1d1_73 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_91a94061c1d1_73 (e : Evidence) :
    review check_91a94061c1d1_73 e = expected check_91a94061c1d1_73 ↔ applies check_91a94061c1d1_73 e :=
  conclusion_iff check_91a94061c1d1_73 e
example : tests check_91a94061c1d1_73 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
