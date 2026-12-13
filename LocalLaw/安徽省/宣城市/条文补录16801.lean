import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第二条（节选）　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。
独立分句的直接适用与事项核对
-/
def check_abeffa6fad7c_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动", .direct, "本规定", false⟩
theorem rule_abeffa6fad7c_2 (e : Evidence) :
    review check_abeffa6fad7c_2 e = expected check_abeffa6fad7c_2 ↔ applies check_abeffa6fad7c_2 e :=
  conclusion_iff check_abeffa6fad7c_2 e
example : tests check_abeffa6fad7c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二条（节选）　本条例适用于敬亭山风景名胜区（以下简称风景区）的规划、建设、保护、利用和管理等活动。
独立分句的直接适用与事项核对
-/
def check_44669932dc69_2 : Rule :=
  ⟨none, "敬亭山风景名胜区（以下简称风景区）的规划、建设、保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_44669932dc69_2 (e : Evidence) :
    review check_44669932dc69_2 e = expected check_44669932dc69_2 ↔ applies check_44669932dc69_2 e :=
  conclusion_iff check_44669932dc69_2 e
example : tests check_44669932dc69_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
