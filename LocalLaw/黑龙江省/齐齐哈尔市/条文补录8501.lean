import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第二条（节选）　本条例适用于本市城市规划区内的中小学校用地的保护管理。
直接适用与事项核对
-/
def check_926f2a0c6d85_2 : Rule :=
  ⟨some "本市城市规划区内", "的中小学校用地的保护管理", .direct, "本条例", false⟩
theorem rule_926f2a0c6d85_2 (e : Evidence) :
    review check_926f2a0c6d85_2 e = expected check_926f2a0c6d85_2 ↔ applies check_926f2a0c6d85_2 e :=
  conclusion_iff check_926f2a0c6d85_2 e
example : tests check_926f2a0c6d85_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三十六条（节选）　县（市）、区人民代表大会常务委员会议事程序，参照本规则执行。
参照执行与事项核对
-/
def check_1d64eb3027bf_36 : Rule :=
  ⟨none, "县（市）、区人民代表大会常务委员会议事程序", .byReference, "本规则执行", false⟩
theorem rule_1d64eb3027bf_36 (e : Evidence) :
    review check_1d64eb3027bf_36 e = expected check_1d64eb3027bf_36 ↔ applies check_1d64eb3027bf_36 e :=
  conclusion_iff check_1d64eb3027bf_36 e
example : tests check_1d64eb3027bf_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第三十二条（节选）　业主依法决定对物业管理区域实施自行管理、社区服务机构代行管理或者企业事业单位自行管理，以及非住宅物业管理，参照本条例执行。
参照执行与事项核对
-/
def check_03e880ae9453_32 : Rule :=
  ⟨none, "业主依法决定对物业管理区域实施自行管理、社区服务机构代行管理或者企业事业单位自行管理，以及非住宅物业管理", .byReference, "本条例执行", false⟩
theorem rule_03e880ae9453_32 (e : Evidence) :
    review check_03e880ae9453_32 e = expected check_03e880ae9453_32 ↔ applies check_03e880ae9453_32 e :=
  conclusion_iff check_03e880ae9453_32 e
example : tests check_03e880ae9453_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第二十三条（节选）　乡村实行集中供热的，参照本规定执行。
参照执行与事项核对
-/
def check_8f69590cdc44_23 : Rule :=
  ⟨none, "乡村实行集中供热的", .byReference, "本规定执行", false⟩
theorem rule_8f69590cdc44_23 (e : Evidence) :
    review check_8f69590cdc44_23 e = expected check_8f69590cdc44_23 ↔ applies check_8f69590cdc44_23 e :=
  conclusion_iff check_8f69590cdc44_23 e
example : tests check_8f69590cdc44_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第二条（节选）　本条例适用于本市城镇开发边界内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_cfa8b89b2fd6_2 : Rule :=
  ⟨none, "本市城镇开发边界内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_cfa8b89b2fd6_2 (e : Evidence) :
    review check_cfa8b89b2fd6_2 e = expected check_cfa8b89b2fd6_2 ↔ applies check_cfa8b89b2fd6_2 e :=
  conclusion_iff check_cfa8b89b2fd6_2 e
example : tests check_cfa8b89b2fd6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第二条（节选）　本条例适用于本市城市的道路规划、建设、养护、维修和路政管理。
直接适用与事项核对
-/
def check_a8236ae3b22d_2 : Rule :=
  ⟨none, "本市城市的道路规划、建设、养护、维修和路政管理", .direct, "本条例", false⟩
theorem rule_a8236ae3b22d_2 (e : Evidence) :
    review check_a8236ae3b22d_2 e = expected check_a8236ae3b22d_2 ↔ applies check_a8236ae3b22d_2 e :=
  conclusion_iff check_a8236ae3b22d_2 e
example : tests check_a8236ae3b22d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第二十四条（节选）　沼气、秸秆气用于城镇燃气经营，以及农村的燃气管理，参照本条例执行。
参照执行与事项核对
-/
def check_4cbf957d3e1e_24 : Rule :=
  ⟨none, "沼气、秸秆气用于城镇燃气经营，以及农村的燃气管理", .byReference, "本条例执行", false⟩
theorem rule_4cbf957d3e1e_24 (e : Evidence) :
    review check_4cbf957d3e1e_24 e = expected check_4cbf957d3e1e_24 ↔ applies check_4cbf957d3e1e_24 e :=
  conclusion_iff check_4cbf957d3e1e_24 e
example : tests check_4cbf957d3e1e_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十九条（节选）　乡人民政府所在地容貌和环境卫生管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_6677b34f8a8a_39 : Rule :=
  ⟨none, "乡人民政府所在地容貌和环境卫生管理", .optional, "本条例执行", false⟩
theorem rule_6677b34f8a8a_39 (e : Evidence) :
    review check_6677b34f8a8a_39 e = expected check_6677b34f8a8a_39 ↔ applies check_6677b34f8a8a_39 e :=
  conclusion_iff check_6677b34f8a8a_39 e
example : tests check_6677b34f8a8a_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
