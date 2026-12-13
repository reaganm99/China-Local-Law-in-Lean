import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_3ff67212623f_63 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_3ff67212623f_63 (e : Evidence) :
    review check_3ff67212623f_63 e = expected check_3ff67212623f_63 ↔ applies check_3ff67212623f_63 e :=
  conclusion_iff check_3ff67212623f_63 e
example : tests check_3ff67212623f_63 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二条（节选）　本条例适用于达州市行政区域内优化营商环境工作。
直接适用与事项核对
-/
def check_3940ffaaecd4_2 : Rule :=
  ⟨none, "达州市行政区域内优化营商环境工作", .direct, "本条例", false⟩
theorem rule_3940ffaaecd4_2 (e : Evidence) :
    review check_3940ffaaecd4_2 e = expected check_3940ffaaecd4_2 ↔ applies check_3940ffaaecd4_2 e :=
  conclusion_iff check_3940ffaaecd4_2 e
example : tests check_3940ffaaecd4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二条（节选）　达州市行政区域内市级传统村落的申报、认定、规划、管理、保护与利用，适用本条例。
直接适用与事项核对
-/
def check_d2db3588535e_2 : Rule :=
  ⟨none, "达州市行政区域内市级传统村落的申报、认定、规划、管理、保护与利用", .direct, "本条例", false⟩
theorem rule_d2db3588535e_2 (e : Evidence) :
    review check_d2db3588535e_2 e = expected check_d2db3588535e_2 ↔ applies check_d2db3588535e_2 e :=
  conclusion_iff check_d2db3588535e_2 e
example : tests check_d2db3588535e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二条（节选）　达州市行政区域内农贸市场的规划建设、经营规范、监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_f239a5ad7142_2 : Rule :=
  ⟨none, "达州市行政区域内农贸市场的规划建设、经营规范、监督管理等活动", .direct, "本条例", false⟩
theorem rule_f239a5ad7142_2 (e : Evidence) :
    review check_f239a5ad7142_2 e = expected check_f239a5ad7142_2 ↔ applies check_f239a5ad7142_2 e :=
  conclusion_iff check_f239a5ad7142_2 e
example : tests check_f239a5ad7142_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第二条（节选）　公共交通、道路客货运输等特殊车辆停车场的规划、建设和管理，不适用本条例。
排除适用与事项核对
-/
def check_845971afebf1_2 : Rule :=
  ⟨none, "公共交通、道路客货运输等特殊车辆停车场的规划、建设和管理", .exclude, "本条例", false⟩
theorem rule_845971afebf1_2 (e : Evidence) :
    review check_845971afebf1_2 e = expected check_845971afebf1_2 ↔ applies check_845971afebf1_2 e :=
  conclusion_iff check_845971afebf1_2 e
example : tests check_845971afebf1_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第二条（节选）　达州市行政区域内巴遗址遗迹的保护、管理和利用适用本条例。
直接适用与事项核对
-/
def check_0938bb995836_2 : Rule :=
  ⟨none, "达州市行政区域内巴遗址遗迹的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_0938bb995836_2 (e : Evidence) :
    review check_0938bb995836_2 e = expected check_0938bb995836_2 ↔ applies check_0938bb995836_2 e :=
  conclusion_iff check_0938bb995836_2 e
example : tests check_0938bb995836_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二条（节选）　达州市行政区域内城市、镇（乡）建成区以及市、县级人民政府划定并公布的实行城市化管理的区域适用本条例。
直接适用与事项核对
-/
def check_efa1d446a626_2 : Rule :=
  ⟨none, "达州市行政区域内城市、镇（乡）建成区以及市、县级人民政府划定并公布的实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_efa1d446a626_2 (e : Evidence) :
    review check_efa1d446a626_2 e = expected check_efa1d446a626_2 ↔ applies check_efa1d446a626_2 e :=
  conclusion_iff check_efa1d446a626_2 e
example : tests check_efa1d446a626_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第二条（节选）　本条例适用于达州市行政区域内的物业管理活动及其监督管理。
直接适用与事项核对
-/
def check_098003c0081d_2 : Rule :=
  ⟨none, "达州市行政区域内的物业管理活动及其监督管理", .direct, "本条例", false⟩
theorem rule_098003c0081d_2 (e : Evidence) :
    review check_098003c0081d_2 e = expected check_098003c0081d_2 ↔ applies check_098003c0081d_2 e :=
  conclusion_iff check_098003c0081d_2 e
example : tests check_098003c0081d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第二条（节选）　本条例适用于莲花湖湿地的规划、保护、利用、管理等活动。
直接适用与事项核对
-/
def check_720f7a871de1_2 : Rule :=
  ⟨none, "莲花湖湿地的规划、保护、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_720f7a871de1_2 (e : Evidence) :
    review check_720f7a871de1_2 e = expected check_720f7a871de1_2 ↔ applies check_720f7a871de1_2 e :=
  conclusion_iff check_720f7a871de1_2 e
example : tests check_720f7a871de1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二条（节选）　本条例适用于达州市国土空间规划区域内违法建设的防控和查处等治理活动。
直接适用与事项核对
-/
def check_6ac9d1651f08_2 : Rule :=
  ⟨none, "达州市国土空间规划区域内违法建设的防控和查处等治理活动", .direct, "本条例", false⟩
theorem rule_6ac9d1651f08_2 (e : Evidence) :
    review check_6ac9d1651f08_2 e = expected check_6ac9d1651f08_2 ↔ applies check_6ac9d1651f08_2 e :=
  conclusion_iff check_6ac9d1651f08_2 e
example : tests check_6ac9d1651f08_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第二条（节选）　本条例适用于达州市行政区域内集中式饮用水水源的保护、管理等相关活动。
直接适用与事项核对
-/
def check_2e4ec1da35e5_2 : Rule :=
  ⟨none, "达州市行政区域内集中式饮用水水源的保护、管理等相关活动", .direct, "本条例", false⟩
theorem rule_2e4ec1da35e5_2 (e : Evidence) :
    review check_2e4ec1da35e5_2 e = expected check_2e4ec1da35e5_2 ↔ applies check_2e4ec1da35e5_2 e :=
  conclusion_iff check_2e4ec1da35e5_2 e
example : tests check_2e4ec1da35e5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
