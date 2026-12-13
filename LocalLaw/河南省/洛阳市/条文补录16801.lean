import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第三条（节选）　地方性法规的制定、修改和废止，适用本规定。
独立分句的直接适用与事项核对
-/
def check_16dfab14d359_3 : Rule :=
  ⟨none, "地方性法规的制定、修改和废止", .direct, "本规定", false⟩
theorem rule_16dfab14d359_3 (e : Evidence) :
    review check_16dfab14d359_3 e = expected check_16dfab14d359_3 ↔ applies check_16dfab14d359_3 e :=
  conclusion_iff check_16dfab14d359_3 e
example : tests check_16dfab14d359_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第二条（节选）　本市实行城市化管理区域内的停车设施规划、建设以及停车管理与服务等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_baf0b35fe86c_2 : Rule :=
  ⟨none, "本市实行城市化管理区域内的停车设施规划、建设以及停车管理与服务等活动", .direct, "本条例", false⟩
theorem rule_baf0b35fe86c_2 (e : Evidence) :
    review check_baf0b35fe86c_2 e = expected check_baf0b35fe86c_2 ↔ applies check_baf0b35fe86c_2 e :=
  conclusion_iff check_baf0b35fe86c_2 e
example : tests check_baf0b35fe86c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
