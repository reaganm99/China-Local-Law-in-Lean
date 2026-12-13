import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第二条（节选）　本市行政区域内犬只饲养、繁殖、交易及对犬只的管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_4695495632b4_2 : Rule :=
  ⟨some "本市行政区域内", "犬只饲养、繁殖、交易及对犬只的管理活动", .direct, "本条例", false⟩
theorem rule_4695495632b4_2 (e : Evidence) :
    review check_4695495632b4_2 e = expected check_4695495632b4_2 ↔ applies check_4695495632b4_2 e :=
  conclusion_iff check_4695495632b4_2 e
example : tests check_4695495632b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第四十九条（节选）　其他教育机构、教学点的安全管理及安全事故处理，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_a968ed3179a0_49 : Rule :=
  ⟨none, "其他教育机构、教学点的安全管理及安全事故处理", .byReference, "本条例执行", false⟩
theorem rule_a968ed3179a0_49 (e : Evidence) :
    review check_a968ed3179a0_49 e = expected check_a968ed3179a0_49 ↔ applies check_a968ed3179a0_49 e :=
  conclusion_iff check_a968ed3179a0_49 e
example : tests check_a968ed3179a0_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第二条（节选）　本市行政区域内燃气规划、建设与应急保障，燃气经营与服务，燃气使用，燃气安全与事故预防、处理及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d2e797ab5d2c_2 : Rule :=
  ⟨some "本市行政区域内", "燃气规划、建设与应急保障，燃气经营与服务，燃气使用，燃气安全与事故预防、处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_d2e797ab5d2c_2 (e : Evidence) :
    review check_d2e797ab5d2c_2 e = expected check_d2e797ab5d2c_2 ↔ applies check_d2e797ab5d2c_2 e :=
  conclusion_iff check_d2e797ab5d2c_2 e
example : tests check_d2e797ab5d2c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
