import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二条（节选）　自治州直属县（市）、塔城、阿勒泰地区的乡村、国营农牧场（村队）等适用本条例。
直接适用与事项核对
-/
def check_d069bc92b48a_2 : Rule :=
  ⟨none, "自治州直属县（市）、塔城、阿勒泰地区的乡村、国营农牧场（村队）等", .direct, "本条例", false⟩
theorem rule_d069bc92b48a_2 (e : Evidence) :
    review check_d069bc92b48a_2 e = expected check_d069bc92b48a_2 ↔ applies check_d069bc92b48a_2 e :=
  conclusion_iff check_d069bc92b48a_2 e
example : tests check_d069bc92b48a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第二条（节选）　伊犁哈萨克自治州行政区域内民宿的管理和促进适用本条例。
直接适用与事项核对
-/
def check_524ed0691548_2 : Rule :=
  ⟨none, "伊犁哈萨克自治州行政区域内民宿的管理和促进", .direct, "本条例", false⟩
theorem rule_524ed0691548_2 (e : Evidence) :
    review check_524ed0691548_2 e = expected check_524ed0691548_2 ↔ applies check_524ed0691548_2 e :=
  conclusion_iff check_524ed0691548_2 e
example : tests check_524ed0691548_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二条（节选）　本条例适用于河谷内的生态环境保护、治理与监督工作。
直接适用与事项核对
-/
def check_b9019dab9155_2 : Rule :=
  ⟨none, "河谷内的生态环境保护、治理与监督工作", .direct, "本条例", false⟩
theorem rule_b9019dab9155_2 (e : Evidence) :
    review check_b9019dab9155_2 e = expected check_b9019dab9155_2 ↔ applies check_b9019dab9155_2 e :=
  conclusion_iff check_b9019dab9155_2 e
example : tests check_b9019dab9155_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
