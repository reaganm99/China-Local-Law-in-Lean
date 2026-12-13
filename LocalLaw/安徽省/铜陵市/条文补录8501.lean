import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第三十七条（节选）　其他公共场所的电梯安全管理，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_4863eca0bb04_37 : Rule :=
  ⟨none, "其他公共场所的电梯安全管理", .byReference, "本条例有关规定执行", true⟩
theorem rule_4863eca0bb04_37 (e : Evidence) :
    review check_4863eca0bb04_37 e = expected check_4863eca0bb04_37 ↔ applies check_4863eca0bb04_37 e :=
  conclusion_iff check_4863eca0bb04_37 e
example : tests check_4863eca0bb04_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第二条（节选）　本条例适用于本市城市规划区、枞阳县县城规划区城市建设用地范围内的生活污水排放管理活动。
直接适用与事项核对
-/
def check_0ab94f3eed60_2 : Rule :=
  ⟨none, "本市城市规划区、枞阳县县城规划区城市建设用地范围内的生活污水排放管理活动", .direct, "本条例", false⟩
theorem rule_0ab94f3eed60_2 (e : Evidence) :
    review check_0ab94f3eed60_2 e = expected check_0ab94f3eed60_2 ↔ applies check_0ab94f3eed60_2 e :=
  conclusion_iff check_0ab94f3eed60_2 e
example : tests check_0ab94f3eed60_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第二条（节选）　本条例适用于本市城市建成区餐厨垃圾的投放、收集、运输、处置以及相关监督管理活动。
直接适用与事项核对
-/
def check_0a50ec50996c_2 : Rule :=
  ⟨none, "本市城市建成区餐厨垃圾的投放、收集、运输、处置以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_0a50ec50996c_2 (e : Evidence) :
    review check_0a50ec50996c_2 e = expected check_0a50ec50996c_2 ↔ applies check_0a50ec50996c_2 e :=
  conclusion_iff check_0a50ec50996c_2 e
example : tests check_0a50ec50996c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
