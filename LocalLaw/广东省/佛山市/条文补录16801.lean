import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二条（节选）　本条例适用于本市行政区域内犬只的饲养、经营以及相关管理活动。
独立分句的直接适用与事项核对
-/
def check_f5c7de060190_2 : Rule :=
  ⟨some "本市行政区域内", "犬只的饲养、经营以及相关管理活动", .direct, "本条例", false⟩
theorem rule_f5c7de060190_2 (e : Evidence) :
    review check_f5c7de060190_2 e = expected check_f5c7de060190_2 ↔ applies check_f5c7de060190_2 e :=
  conclusion_iff check_f5c7de060190_2 e
example : tests check_f5c7de060190_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第二条（节选）　本条例适用于本市地方性法规的制定、修改和废止及其相关活动。
独立分句的直接适用与事项核对
-/
def check_2dca31dee04a_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改和废止及其相关活动", .direct, "本条例", false⟩
theorem rule_2dca31dee04a_2 (e : Evidence) :
    review check_2dca31dee04a_2 e = expected check_2dca31dee04a_2 ↔ applies check_2dca31dee04a_2 e :=
  conclusion_iff check_2dca31dee04a_2 e
example : tests check_2dca31dee04a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第三十一条（节选）　符合《汽车、挂车及汽车列车外廓尺寸、轴荷及质量限值》（GB1589）规定的冷藏车、汽车列车、安装空气悬架的车辆，以及专用作业车，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_55ea5c3b1fac_31 : Rule :=
  ⟨none, "符合《汽车、挂车及汽车列车外廓尺寸、轴荷及质量限值》（GB1589）规定的冷藏车、汽车列车、安装空气悬架的车辆，以及专用作业车", .exclude, "本条例", false⟩
theorem rule_55ea5c3b1fac_31 (e : Evidence) :
    review check_55ea5c3b1fac_31 e = expected check_55ea5c3b1fac_31 ↔ applies check_55ea5c3b1fac_31 e :=
  conclusion_iff check_55ea5c3b1fac_31 e
example : tests check_55ea5c3b1fac_31 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
