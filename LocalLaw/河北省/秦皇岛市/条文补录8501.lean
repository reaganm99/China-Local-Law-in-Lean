import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第二条（节选）　本市行政区域内的旅游活动和为旅游者提供游览、娱乐、住宿、餐饮、购物、交通等方面服务的经营活动，以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_c815a808ddc9_2 : Rule :=
  ⟨some "本市行政区域内", "的旅游活动和为旅游者提供游览、娱乐、住宿、餐饮、购物、交通等方面服务的经营活动，以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_c815a808ddc9_2 (e : Evidence) :
    review check_c815a808ddc9_2 e = expected check_c815a808ddc9_2 ↔ applies check_c815a808ddc9_2 e :=
  conclusion_iff check_c815a808ddc9_2 e
example : tests check_c815a808ddc9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第八十一条（节选）　业主自行管理或者委托其他管理人管理物业的，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_a896823fe225_81 : Rule :=
  ⟨none, "业主自行管理或者委托其他管理人管理物业的", .byReference, "本条例的有关规定执行", true⟩
theorem rule_a896823fe225_81 (e : Evidence) :
    review check_a896823fe225_81 e = expected check_a896823fe225_81 ↔ applies check_a896823fe225_81 e :=
  conclusion_iff check_a896823fe225_81 e
example : tests check_a896823fe225_81 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
