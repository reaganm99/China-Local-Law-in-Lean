import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第二条（节选）　本条例适用于自治州行政区域内的森林、林木、林地、草原火灾的预防、扑救和处置。
独立分句的直接适用与事项核对
-/
def check_e735523eaed2_2 : Rule :=
  ⟨some "自治州行政区域内", "的森林、林木、林地、草原火灾的预防、扑救和处置", .direct, "本条例", false⟩
theorem rule_e735523eaed2_2 (e : Evidence) :
    review check_e735523eaed2_2 e = expected check_e735523eaed2_2 ↔ applies check_e735523eaed2_2 e :=
  conclusion_iff check_e735523eaed2_2 e
example : tests check_e735523eaed2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
