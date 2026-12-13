import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第十九条（节选）　国家、省未有规定的，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_469875f9e9c1_19 : Rule :=
  ⟨none, "国家、省未有规定的", .byReference, "本条例有关规定执行", true⟩
theorem rule_469875f9e9c1_19 (e : Evidence) :
    review check_469875f9e9c1_19 e = expected check_469875f9e9c1_19 ↔ applies check_469875f9e9c1_19 e :=
  conclusion_iff check_469875f9e9c1_19 e
example : tests check_469875f9e9c1_19 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第二条（节选）　本条例适用于花亭湖风景名胜区的规划、保护、利用和管理。
直接适用与事项核对
-/
def check_d08131d3167d_2 : Rule :=
  ⟨none, "花亭湖风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_d08131d3167d_2 (e : Evidence) :
    review check_d08131d3167d_2 e = expected check_d08131d3167d_2 ↔ applies check_d08131d3167d_2 e :=
  conclusion_iff check_d08131d3167d_2 e
example : tests check_d08131d3167d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
