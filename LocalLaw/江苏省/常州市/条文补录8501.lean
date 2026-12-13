import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二条（节选）　三星村遗址的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_2b711e4313dd_2 : Rule :=
  ⟨none, "三星村遗址的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_2b711e4313dd_2 (e : Evidence) :
    review check_2b711e4313dd_2 e = expected check_2b711e4313dd_2 ↔ applies check_2b711e4313dd_2 e :=
  conclusion_iff check_2b711e4313dd_2 e
example : tests check_2b711e4313dd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第二条（节选）　本市促进新能源产业发展的相关活动，适用本条例。
直接适用与事项核对
-/
def check_5e1a84009411_2 : Rule :=
  ⟨none, "本市促进新能源产业发展的相关活动", .direct, "本条例", false⟩
theorem rule_5e1a84009411_2 (e : Evidence) :
    review check_5e1a84009411_2 e = expected check_5e1a84009411_2 ↔ applies check_5e1a84009411_2 e :=
  conclusion_iff check_5e1a84009411_2 e
example : tests check_5e1a84009411_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二条（节选）　本条例适用于本市行政区域的水生态环境保护。
直接适用与事项核对
-/
def check_16696d088346_2 : Rule :=
  ⟨none, "本市行政区域的水生态环境保护", .direct, "本条例", false⟩
theorem rule_16696d088346_2 (e : Evidence) :
    review check_16696d088346_2 e = expected check_16696d088346_2 ↔ applies check_16696d088346_2 e :=
  conclusion_iff check_16696d088346_2 e
example : tests check_16696d088346_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第二条（节选）　焦溪古镇的保护和管理，适用本条例。
直接适用与事项核对
-/
def check_26eddc1a7457_2 : Rule :=
  ⟨none, "焦溪古镇的保护和管理", .direct, "本条例", false⟩
theorem rule_26eddc1a7457_2 (e : Evidence) :
    review check_26eddc1a7457_2 e = expected check_26eddc1a7457_2 ↔ applies check_26eddc1a7457_2 e :=
  conclusion_iff check_26eddc1a7457_2 e
example : tests check_26eddc1a7457_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二条（节选）　本市科技创新促进活动适用本条例。
直接适用与事项核对
-/
def check_b13862ed2e0b_2 : Rule :=
  ⟨none, "本市科技创新促进活动", .direct, "本条例", false⟩
theorem rule_b13862ed2e0b_2 (e : Evidence) :
    review check_b13862ed2e0b_2 e = expected check_b13862ed2e0b_2 ↔ applies check_b13862ed2e0b_2 e :=
  conclusion_iff check_b13862ed2e0b_2 e
example : tests check_b13862ed2e0b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第五十七条（节选）　有轨电车的运营服务和管理参照本条例执行。
参照执行与事项核对
-/
def check_29712bb6cde3_57 : Rule :=
  ⟨none, "有轨电车的运营服务和管理", .byReference, "本条例执行", false⟩
theorem rule_29712bb6cde3_57 (e : Evidence) :
    review check_29712bb6cde3_57 e = expected check_29712bb6cde3_57 ↔ applies check_29712bb6cde3_57 e :=
  conclusion_iff check_29712bb6cde3_57 e
example : tests check_29712bb6cde3_57 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
