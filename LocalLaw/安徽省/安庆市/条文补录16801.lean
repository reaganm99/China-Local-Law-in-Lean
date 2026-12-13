import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第二条（节选）　本条例适用于本市行政区域内犬只的免疫、登记、饲养、收留、经营等活动。
独立分句的直接适用与事项核对
-/
def check_0c9fa7fb8606_2 : Rule :=
  ⟨some "本市行政区域内", "犬只的免疫、登记、饲养、收留、经营等活动", .direct, "本条例", false⟩
theorem rule_0c9fa7fb8606_2 (e : Evidence) :
    review check_0c9fa7fb8606_2 e = expected check_0c9fa7fb8606_2 ↔ applies check_0c9fa7fb8606_2 e :=
  conclusion_iff check_0c9fa7fb8606_2 e
example : tests check_0c9fa7fb8606_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二条（节选）　本条例适用于天柱山风景名胜区（以下简称风景名胜区）的规划、保护、利用和管理等活动。
独立分句的直接适用与事项核对
-/
def check_1477b432ceba_2 : Rule :=
  ⟨none, "天柱山风景名胜区（以下简称风景名胜区）的规划、保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_1477b432ceba_2 (e : Evidence) :
    review check_1477b432ceba_2 e = expected check_1477b432ceba_2 ↔ applies check_1477b432ceba_2 e :=
  conclusion_iff check_1477b432ceba_2 e
example : tests check_1477b432ceba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
