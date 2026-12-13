import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第二十条（节选）　供水、供电、供暖、供气、公共交通等公用事业单位的预付卡经营活动及其监督管理不适用本条例。
排除适用与事项核对
-/
def check_e7de2534f5a9_20 : Rule :=
  ⟨none, "供水、供电、供暖、供气、公共交通等公用事业单位的预付卡经营活动及其监督管理", .exclude, "本条例", false⟩
theorem rule_e7de2534f5a9_20 (e : Evidence) :
    review check_e7de2534f5a9_20 e = expected check_e7de2534f5a9_20 ↔ applies check_e7de2534f5a9_20 e :=
  conclusion_iff check_e7de2534f5a9_20 e
example : tests check_e7de2534f5a9_20 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
