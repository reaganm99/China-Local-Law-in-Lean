import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第二条（节选）　城市范围外企业、个体经济组织的节约用水及其监督管理活动参照本条例执行。
参照执行与事项核对
-/
def check_6a007f76af87_2 : Rule :=
  ⟨none, "城市范围外企业、个体经济组织的节约用水及其监督管理活动", .byReference, "本条例执行", false⟩
theorem rule_6a007f76af87_2 (e : Evidence) :
    review check_6a007f76af87_2 e = expected check_6a007f76af87_2 ↔ applies check_6a007f76af87_2 e :=
  conclusion_iff check_6a007f76af87_2 e
example : tests check_6a007f76af87_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第二条（节选）　虹山湖公园的规划、建设、保护和管理活动，适用本条例。
直接适用与事项核对
-/
def check_5948e66cd92b_2 : Rule :=
  ⟨none, "虹山湖公园的规划、建设、保护和管理活动", .direct, "本条例", false⟩
theorem rule_5948e66cd92b_2 (e : Evidence) :
    review check_5948e66cd92b_2 e = expected check_5948e66cd92b_2 ↔ applies check_5948e66cd92b_2 e :=
  conclusion_iff check_5948e66cd92b_2 e
example : tests check_5948e66cd92b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
