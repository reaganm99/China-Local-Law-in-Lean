import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文节选
第二条（节选）　会仙湿地公园的保护、利用和相关管理活动，适用本规定。
直接适用与事项核对
-/
def check_1cfadcd1bf7d_2 : Rule :=
  ⟨none, "会仙湿地公园的保护、利用和相关管理活动", .direct, "本规定", false⟩
theorem rule_1cfadcd1bf7d_2 (e : Evidence) :
    review check_1cfadcd1bf7d_2 e = expected check_1cfadcd1bf7d_2 ↔ applies check_1cfadcd1bf7d_2 e :=
  conclusion_iff check_1cfadcd1bf7d_2 e
example : tests check_1cfadcd1bf7d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十九条（节选）　地方性法规的修改和废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_fdd75db03942_59 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_fdd75db03942_59 (e : Evidence) :
    review check_fdd75db03942_59 e = expected check_fdd75db03942_59 ↔ applies check_fdd75db03942_59 e :=
  conclusion_iff check_fdd75db03942_59 e
example : tests check_fdd75db03942_59 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第二条（节选）　本条例适用于本市城市规划区和县级人民政府所在地的镇规划区范围内种植和保护树木花草等城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_745aa61d92a0_2 : Rule :=
  ⟨none, "本市城市规划区和县级人民政府所在地的镇规划区范围内种植和保护树木花草等城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_745aa61d92a0_2 (e : Evidence) :
    review check_745aa61d92a0_2 e = expected check_745aa61d92a0_2 ↔ applies check_745aa61d92a0_2 e :=
  conclusion_iff check_745aa61d92a0_2 e
example : tests check_745aa61d92a0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第二条（节选）　本市城乡规划区内违法建设的防控和查处适用本条例。
直接适用与事项核对
-/
def check_7dd1fb7a5705_2 : Rule :=
  ⟨none, "本市城乡规划区内违法建设的防控和查处", .direct, "本条例", false⟩
theorem rule_7dd1fb7a5705_2 (e : Evidence) :
    review check_7dd1fb7a5705_2 e = expected check_7dd1fb7a5705_2 ↔ applies check_7dd1fb7a5705_2 e :=
  conclusion_iff check_7dd1fb7a5705_2 e
example : tests check_7dd1fb7a5705_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第二条（节选）　青狮潭水库饮用水水源的保护和管理活动，适用本规定。
直接适用与事项核对
-/
def check_d6a1c16629ae_2 : Rule :=
  ⟨none, "青狮潭水库饮用水水源的保护和管理活动", .direct, "本规定", false⟩
theorem rule_d6a1c16629ae_2 (e : Evidence) :
    review check_d6a1c16629ae_2 e = expected check_d6a1c16629ae_2 ↔ applies check_d6a1c16629ae_2 e :=
  conclusion_iff check_d6a1c16629ae_2 e
example : tests check_d6a1c16629ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
