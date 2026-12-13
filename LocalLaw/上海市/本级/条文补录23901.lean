import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二条（节选）　本市行政区域内突发事件的应急准备、值守与预警、应急联动与处置、善后与恢复重建等活动，适用本办法。
本地文件明列的适用事项或地域
-/
def check_65cd11a7a5ee_2 : Rule :=
  ⟨some "本市行政区域内", "突发事件的应急准备、值守与预警、应急联动与处置、善后与恢复重建等活动", .direct, "本办法", false⟩
theorem rule_65cd11a7a5ee_2 (e : Evidence) :
    review check_65cd11a7a5ee_2 e = expected check_65cd11a7a5ee_2 ↔ applies check_65cd11a7a5ee_2 e :=
  conclusion_iff check_65cd11a7a5ee_2 e
example : tests check_65cd11a7a5ee_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第二条（节选）　本规定适用于本市行政区域内除乡、村庄规划区外未依法取得建设工程规划许可证的违法建筑的拆除。
本地文件明列的适用事项或地域
-/
def check_074fa8033073_2 : Rule :=
  ⟨none, "本市行政区域内除乡、村庄规划区外未依法取得建设工程规划许可证的违法建筑的拆除", .direct, "本规定", false⟩
theorem rule_074fa8033073_2 (e : Evidence) :
    review check_074fa8033073_2 e = expected check_074fa8033073_2 ↔ applies check_074fa8033073_2 e :=
  conclusion_iff check_074fa8033073_2 e
example : tests check_074fa8033073_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《上海市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee6144950310
原文节选
第二条（节选）　本条例适用于本市行政区域内除现代国民教育体系以外的各级各类有组织的教育培训活动。
本地文件明列的适用事项或地域
-/
def check_8d9c19d30985_2 : Rule :=
  ⟨none, "本市行政区域内除现代国民教育体系以外的各级各类有组织的教育培训活动", .direct, "本条例", false⟩
theorem rule_8d9c19d30985_2 (e : Evidence) :
    review check_8d9c19d30985_2 e = expected check_8d9c19d30985_2 ↔ applies check_8d9c19d30985_2 e :=
  conclusion_iff check_8d9c19d30985_2 e
example : tests check_8d9c19d30985_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二条（节选）　本条例适用于经国家批准设立的中国（上海）自由贸易试验区及临港新片区（以下统称“自贸试验区”）。
本地文件明列的适用事项或地域
-/
def check_61edc11408c6_2 : Rule :=
  ⟨none, "经国家批准设立的中国（上海）自由贸易试验区及临港新片区（以下统称“自贸试验区”）", .direct, "本条例", false⟩
theorem rule_61edc11408c6_2 (e : Evidence) :
    review check_61edc11408c6_2 e = expected check_61edc11408c6_2 ↔ applies check_61edc11408c6_2 e :=
  conclusion_iff check_61edc11408c6_2 e
example : tests check_61edc11408c6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
