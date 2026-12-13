import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二条（节选）　本市城市规划区内海绵城市规划、设计、建设、运营维护和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_472b7fc01d59_2 : Rule :=
  ⟨some "本市城市规划区内", "海绵城市规划、设计、建设、运营维护和管理等活动", .direct, "本条例", false⟩
theorem rule_472b7fc01d59_2 (e : Evidence) :
    review check_472b7fc01d59_2 e = expected check_472b7fc01d59_2 ↔ applies check_472b7fc01d59_2 e :=
  conclusion_iff check_472b7fc01d59_2 e
example : tests check_472b7fc01d59_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
