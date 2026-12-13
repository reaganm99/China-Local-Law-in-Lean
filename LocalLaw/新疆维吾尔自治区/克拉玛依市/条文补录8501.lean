import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_cfaec50ad22c_52 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_cfaec50ad22c_52 (e : Evidence) :
    review check_cfaec50ad22c_52 e = expected check_cfaec50ad22c_52 ↔ applies check_cfaec50ad22c_52 e :=
  conclusion_iff check_cfaec50ad22c_52 e
example : tests check_cfaec50ad22c_52 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第二条（节选）　本市城市规划区内政府投资建设的城市公园广场的管理工作及相关活动，适用本条例。
直接适用与事项核对
-/
def check_1ef173631a3d_2 : Rule :=
  ⟨some "本市城市规划区内", "政府投资建设的城市公园广场的管理工作及相关活动", .direct, "本条例", false⟩
theorem rule_1ef173631a3d_2 (e : Evidence) :
    review check_1ef173631a3d_2 e = expected check_1ef173631a3d_2 ↔ applies check_1ef173631a3d_2 e :=
  conclusion_iff check_1ef173631a3d_2 e
example : tests check_1ef173631a3d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第二条（节选）　本条例适用于本市城市规划区域内绿地、绿化设施、种植和养护树木花草等城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_bf6d1108ee5d_2 : Rule :=
  ⟨none, "本市城市规划区域内绿地、绿化设施、种植和养护树木花草等城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_bf6d1108ee5d_2 (e : Evidence) :
    review check_bf6d1108ee5d_2 e = expected check_bf6d1108ee5d_2 ↔ applies check_bf6d1108ee5d_2 e :=
  conclusion_iff check_bf6d1108ee5d_2 e
example : tests check_bf6d1108ee5d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
