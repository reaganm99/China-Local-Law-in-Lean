import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第二条（节选）　本条例适用于三岔湖区域的水环境、水资源和水生态的保护，水污染防治及其监督管理。
直接适用与事项核对
-/
def check_fd93cda3a578_2 : Rule :=
  ⟨none, "三岔湖区域的水环境、水资源和水生态的保护，水污染防治及其监督管理", .direct, "本条例", false⟩
theorem rule_fd93cda3a578_2 (e : Evidence) :
    review check_fd93cda3a578_2 e = expected check_fd93cda3a578_2 ↔ applies check_fd93cda3a578_2 e :=
  conclusion_iff check_fd93cda3a578_2 e
example : tests check_fd93cda3a578_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二条（节选）　本条例适用于本市城乡规划区范围内的园林绿化及其监督管理活动。
直接适用与事项核对
-/
def check_09c8087cfe6e_2 : Rule :=
  ⟨none, "本市城乡规划区范围内的园林绿化及其监督管理活动", .direct, "本条例", false⟩
theorem rule_09c8087cfe6e_2 (e : Evidence) :
    review check_09c8087cfe6e_2 e = expected check_09c8087cfe6e_2 ↔ applies check_09c8087cfe6e_2 e :=
  conclusion_iff check_09c8087cfe6e_2 e
example : tests check_09c8087cfe6e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
