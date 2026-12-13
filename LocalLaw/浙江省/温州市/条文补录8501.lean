import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市绿化的规划、建设、保护和管理活动。
直接适用与事项核对
-/
def check_ef31bf28e3d3_2 : Rule :=
  ⟨some "本市城市规划区内", "城市绿化的规划、建设、保护和管理活动", .direct, "本条例", false⟩
theorem rule_ef31bf28e3d3_2 (e : Evidence) :
    review check_ef31bf28e3d3_2 e = expected check_ef31bf28e3d3_2 ↔ applies check_ef31bf28e3d3_2 e :=
  conclusion_iff check_ef31bf28e3d3_2 e
example : tests check_ef31bf28e3d3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第二条（节选）　泰顺廊桥及其木拱桥传统营造技艺的保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_b8aa228f2dde_2 : Rule :=
  ⟨none, "泰顺廊桥及其木拱桥传统营造技艺的保护、利用和管理", .direct, "本条例", false⟩
theorem rule_b8aa228f2dde_2 (e : Evidence) :
    review check_b8aa228f2dde_2 e = expected check_b8aa228f2dde_2 ↔ applies check_b8aa228f2dde_2 e :=
  conclusion_iff check_b8aa228f2dde_2 e
example : tests check_b8aa228f2dde_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第二条（节选）　生态环境服务机构在本市行政区域内提供生态环境服务及其监督管理的活动，适用本条例。
直接适用与事项核对
-/
def check_ab14418ded0d_2 : Rule :=
  ⟨none, "生态环境服务机构在本市行政区域内提供生态环境服务及其监督管理的活动", .direct, "本条例", false⟩
theorem rule_ab14418ded0d_2 (e : Evidence) :
    review check_ab14418ded0d_2 e = expected check_ab14418ded0d_2 ↔ applies check_ab14418ded0d_2 e :=
  conclusion_iff check_ab14418ded0d_2 e
example : tests check_ab14418ded0d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第二条（节选）　本条例适用于本市荣誉市民的称号授予、服务保障以及其他相关工作。
直接适用与事项核对
-/
def check_3539a86ca16b_2 : Rule :=
  ⟨none, "本市荣誉市民的称号授予、服务保障以及其他相关工作", .direct, "本条例", false⟩
theorem rule_3539a86ca16b_2 (e : Evidence) :
    review check_3539a86ca16b_2 e = expected check_3539a86ca16b_2 ↔ applies check_3539a86ca16b_2 e :=
  conclusion_iff check_3539a86ca16b_2 e
example : tests check_3539a86ca16b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
