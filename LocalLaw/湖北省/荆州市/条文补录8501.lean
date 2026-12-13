import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第二条（节选）　中心城区机动车停车设施的规划、建设、管理和机动车停放，适用本条例。
直接适用与事项核对
-/
def check_e7e4a3396f0b_2 : Rule :=
  ⟨none, "中心城区机动车停车设施的规划、建设、管理和机动车停放", .direct, "本条例", false⟩
theorem rule_e7e4a3396f0b_2 (e : Evidence) :
    review check_e7e4a3396f0b_2 e = expected check_e7e4a3396f0b_2 ↔ applies check_e7e4a3396f0b_2 e :=
  conclusion_iff check_e7e4a3396f0b_2 e
example : tests check_e7e4a3396f0b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第三十五条（节选）　本市行政区域内其他时期革命遗存的保护和利用，参照本条例的规定执行。
参照执行与事项核对
-/
def check_cf7f1cc76ff7_35 : Rule :=
  ⟨some "本市行政区域内", "其他时期革命遗存的保护和利用", .byReference, "本条例的规定执行", false⟩
theorem rule_cf7f1cc76ff7_35 (e : Evidence) :
    review check_cf7f1cc76ff7_35 e = expected check_cf7f1cc76ff7_35 ↔ applies check_cf7f1cc76ff7_35 e :=
  conclusion_iff check_cf7f1cc76ff7_35 e
example : tests check_cf7f1cc76ff7_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
