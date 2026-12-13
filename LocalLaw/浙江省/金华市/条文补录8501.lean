import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第二条（节选）　本条例适用于金华双龙风景名胜区的规划、建设、保护、利用和管理等活动。
直接适用与事项核对
-/
def check_acbe2022b5f8_2 : Rule :=
  ⟨none, "金华双龙风景名胜区的规划、建设、保护、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_acbe2022b5f8_2 (e : Evidence) :
    review check_acbe2022b5f8_2 e = expected check_acbe2022b5f8_2 ↔ applies check_acbe2022b5f8_2 e :=
  conclusion_iff check_acbe2022b5f8_2 e
example : tests check_acbe2022b5f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第五十条（节选）　业主决定不选聘物业服务人，实行自行管理的，参照本条例相关规定执行。
参照执行与事项核对
-/
def check_9d30557dfcb1_50 : Rule :=
  ⟨none, "业主决定不选聘物业服务人，实行自行管理的", .byReference, "本条例相关规定执行", true⟩
theorem rule_9d30557dfcb1_50 (e : Evidence) :
    review check_9d30557dfcb1_50 e = expected check_9d30557dfcb1_50 ↔ applies check_9d30557dfcb1_50 e :=
  conclusion_iff check_9d30557dfcb1_50 e
example : tests check_9d30557dfcb1_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
