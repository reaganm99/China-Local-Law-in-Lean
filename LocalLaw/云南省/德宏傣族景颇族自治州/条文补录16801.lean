import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第二条（节选）　在自治州城市建成区以外的绿化规划、植树造林、种草栽花、育苗养护等绿化活动及其监督检查管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_86d9aa2f4eb2_2 : Rule :=
  ⟨none, "在自治州城市建成区以外的绿化规划、植树造林、种草栽花、育苗养护等绿化活动及其监督检查管理", .direct, "本条例", false⟩
theorem rule_86d9aa2f4eb2_2 (e : Evidence) :
    review check_86d9aa2f4eb2_2 e = expected check_86d9aa2f4eb2_2 ↔ applies check_86d9aa2f4eb2_2 e :=
  conclusion_iff check_86d9aa2f4eb2_2 e
example : tests check_86d9aa2f4eb2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第二条（节选）　自治州行政区域内犬只的免疫、登记、饲养、经营等管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a0f84fdbd3e2_2 : Rule :=
  ⟨some "自治州行政区域内", "犬只的免疫、登记、饲养、经营等管理活动", .direct, "本条例", false⟩
theorem rule_a0f84fdbd3e2_2 (e : Evidence) :
    review check_a0f84fdbd3e2_2 e = expected check_a0f84fdbd3e2_2 ↔ applies check_a0f84fdbd3e2_2 e :=
  conclusion_iff check_a0f84fdbd3e2_2 e
example : tests check_a0f84fdbd3e2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
