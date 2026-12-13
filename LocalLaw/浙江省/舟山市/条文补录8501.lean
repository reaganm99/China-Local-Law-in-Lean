import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第二条（节选）　本条例适用于风景区的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_c9b5e131215f_2 : Rule :=
  ⟨none, "风景区的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_c9b5e131215f_2 (e : Evidence) :
    review check_c9b5e131215f_2 e = expected check_c9b5e131215f_2 ↔ applies check_c9b5e131215f_2 e :=
  conclusion_iff check_c9b5e131215f_2 e
example : tests check_c9b5e131215f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二条（节选）　船舶污染物在本市所辖港口内的排放、接收、运输、贮存、处置等活动及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_490b523c692c_2 : Rule :=
  ⟨none, "船舶污染物在本市所辖港口内的排放、接收、运输、贮存、处置等活动及其监督管理", .direct, "本条例", false⟩
theorem rule_490b523c692c_2 (e : Evidence) :
    review check_490b523c692c_2 e = expected check_490b523c692c_2 ↔ applies check_490b523c692c_2 e :=
  conclusion_iff check_490b523c692c_2 e
example : tests check_490b523c692c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
