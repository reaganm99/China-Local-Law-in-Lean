import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二条（节选）　本条例适用于经国务院批准设立的中国（云南）自由贸易试验区（以下简称自贸试验区），包括昆明片区、红河片区和德宏片区以及根据发展需要报经国务院批准的自贸试验区扩展区域。
本地文件明列的适用事项或地域
-/
def check_91637a509686_2 : Rule :=
  ⟨none, "经国务院批准设立的中国（云南）自由贸易试验区（以下简称自贸试验区），包括昆明片区、红河片区和德宏片区以及根据发展需要报经国务院批准的自贸试验区扩展区域", .direct, "本条例", false⟩
theorem rule_91637a509686_2 (e : Evidence) :
    review check_91637a509686_2 e = expected check_91637a509686_2 ↔ applies check_91637a509686_2 e :=
  conclusion_iff check_91637a509686_2 e
example : tests check_91637a509686_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第十九条（节选）　自治县和有少数民族聚居的乡、民族乡、镇，对于聚居在境内的其他少数民族和汉族代表的选举，适用本实施细则第十八条的规定。
本地文件明列的适用事项或地域
-/
def check_dbd3652ddcc7_19 : Rule :=
  ⟨none, "自治县和有少数民族聚居的乡、民族乡、镇，对于聚居在境内的其他少数民族和汉族代表的选举", .direct, "本实施细则第十八条的规定", false⟩
theorem rule_dbd3652ddcc7_19 (e : Evidence) :
    review check_dbd3652ddcc7_19 e = expected check_dbd3652ddcc7_19 ↔ applies check_dbd3652ddcc7_19 e :=
  conclusion_iff check_dbd3652ddcc7_19 e
example : tests check_dbd3652ddcc7_19 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二条（节选）　本条例适用于本省按照国家行政建制设立的市。
本地文件明列的适用事项或地域
-/
def check_68a1d5296313_2 : Rule :=
  ⟨none, "本省按照国家行政建制设立的市", .direct, "本条例", false⟩
theorem rule_68a1d5296313_2 (e : Evidence) :
    review check_68a1d5296313_2 e = expected check_68a1d5296313_2 ↔ applies check_68a1d5296313_2 e :=
  conclusion_iff check_68a1d5296313_2 e
example : tests check_68a1d5296313_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
