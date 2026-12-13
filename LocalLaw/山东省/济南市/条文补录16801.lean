import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止地方性法规以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_c6e29f0666d5_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止地方性法规以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_c6e29f0666d5_2 (e : Evidence) :
    review check_c6e29f0666d5_2 e = expected check_c6e29f0666d5_2 ↔ applies check_c6e29f0666d5_2 e :=
  conclusion_iff check_c6e29f0666d5_2 e
example : tests check_c6e29f0666d5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三十五条（节选）　因国防需要、应急救援等公共利益需要使用的机动车和非道路移动机械，以及农忙和灌溉时节需要使用的农业机械，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_e93ddb2ef599_35 : Rule :=
  ⟨none, "因国防需要、应急救援等公共利益需要使用的机动车和非道路移动机械，以及农忙和灌溉时节需要使用的农业机械", .exclude, "本条例", false⟩
theorem rule_e93ddb2ef599_35 (e : Evidence) :
    review check_e93ddb2ef599_35 e = expected check_e93ddb2ef599_35 ↔ applies check_e93ddb2ef599_35 e :=
  conclusion_iff check_e93ddb2ef599_35 e
example : tests check_e93ddb2ef599_35 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
