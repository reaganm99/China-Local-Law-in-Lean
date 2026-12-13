import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二条（节选）　本条例适用于本市主城区、县（市、区）、镇（乡）人民政府所在地城区和开发区、工业园区及其他实行城市化管理的地区。
直接适用与事项核对
-/
def check_2b7615f24642_2 : Rule :=
  ⟨none, "本市主城区、县（市、区）、镇（乡）人民政府所在地城区和开发区、工业园区及其他实行城市化管理的地区", .direct, "本条例", false⟩
theorem rule_2b7615f24642_2 (e : Evidence) :
    review check_2b7615f24642_2 e = expected check_2b7615f24642_2 ↔ applies check_2b7615f24642_2 e :=
  conclusion_iff check_2b7615f24642_2 e
example : tests check_2b7615f24642_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第二条（节选）　本条例适用于城市规划区内的树木、花草、绿地、园林小品及绿化设施等城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_1639ddf492bc_2 : Rule :=
  ⟨none, "城市规划区内的树木、花草、绿地、园林小品及绿化设施等城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_1639ddf492bc_2 (e : Evidence) :
    review check_1639ddf492bc_2 e = expected check_1639ddf492bc_2 ↔ applies check_1639ddf492bc_2 e :=
  conclusion_iff check_1639ddf492bc_2 e
example : tests check_1639ddf492bc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第二条（节选）　本条例适用于城市规划区内市政设施的规划、建设、养护、维修和管理。
直接适用与事项核对
-/
def check_5357dddde63f_2 : Rule :=
  ⟨none, "城市规划区内市政设施的规划、建设、养护、维修和管理", .direct, "本条例", false⟩
theorem rule_5357dddde63f_2 (e : Evidence) :
    review check_5357dddde63f_2 e = expected check_5357dddde63f_2 ↔ applies check_5357dddde63f_2 e :=
  conclusion_iff check_5357dddde63f_2 e
example : tests check_5357dddde63f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《邯郸市建筑垃圾处置条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679
原文节选
第二条（节选）　本市城市规划区内建筑垃圾的产生、运输、消纳、利用等处置及其管理活动，适用本条例。
直接适用与事项核对
-/
def check_72e9a35c3025_2 : Rule :=
  ⟨some "本市城市规划区内", "建筑垃圾的产生、运输、消纳、利用等处置及其管理活动", .direct, "本条例", false⟩
theorem rule_72e9a35c3025_2 (e : Evidence) :
    review check_72e9a35c3025_2 e = expected check_72e9a35c3025_2 ↔ applies check_72e9a35c3025_2 e :=
  conclusion_iff check_72e9a35c3025_2 e
example : tests check_72e9a35c3025_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第二条（节选）　本条例适用于本市管辖的河道、灌区、水库、蓄滞洪区、渠道、堤坝、供水站、输排水管路、闸涵、闸桥、泵站、水电站、机井、塘坝、水池、水柜、水窖等水利工程及其附属设施的管理。
直接适用与事项核对
-/
def check_5c1e708df34f_2 : Rule :=
  ⟨none, "本市管辖的河道、灌区、水库、蓄滞洪区、渠道、堤坝、供水站、输排水管路、闸涵、闸桥、泵站、水电站、机井、塘坝、水池、水柜、水窖等水利工程及其附属设施的管理", .direct, "本条例", false⟩
theorem rule_5c1e708df34f_2 (e : Evidence) :
    review check_5c1e708df34f_2 e = expected check_5c1e708df34f_2 ↔ applies check_5c1e708df34f_2 e :=
  conclusion_iff check_5c1e708df34f_2 e
example : tests check_5c1e708df34f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第三条（节选）　水网区域内的水源调配、供用水管理、工程建设、管理养护、水污染防治等活动适用本条例。
直接适用与事项核对
-/
def check_f6018a5a9fe2_3 : Rule :=
  ⟨none, "水网区域内的水源调配、供用水管理、工程建设、管理养护、水污染防治等活动", .direct, "本条例", false⟩
theorem rule_f6018a5a9fe2_3 (e : Evidence) :
    review check_f6018a5a9fe2_3 e = expected check_f6018a5a9fe2_3 ↔ applies check_f6018a5a9fe2_3 e :=
  conclusion_iff check_f6018a5a9fe2_3 e
example : tests check_f6018a5a9fe2_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第二十三条（节选）　非职业教育院校与企业、行业组织开展校企合作的，参照本条例执行。
参照执行与事项核对
-/
def check_68c7473b2872_23 : Rule :=
  ⟨none, "非职业教育院校与企业、行业组织开展校企合作的", .byReference, "本条例执行", false⟩
theorem rule_68c7473b2872_23 (e : Evidence) :
    review check_68c7473b2872_23 e = expected check_68c7473b2872_23 ↔ applies check_68c7473b2872_23 e :=
  conclusion_iff check_68c7473b2872_23 e
example : tests check_68c7473b2872_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十九条（节选）　见义勇为群体的确认、奖励和保障适用本条例。
直接适用与事项核对
-/
def check_4c1e339b97ca_39 : Rule :=
  ⟨none, "见义勇为群体的确认、奖励和保障", .direct, "本条例", false⟩
theorem rule_4c1e339b97ca_39 (e : Evidence) :
    review check_4c1e339b97ca_39 e = expected check_4c1e339b97ca_39 ↔ applies check_4c1e339b97ca_39 e :=
  conclusion_iff check_4c1e339b97ca_39 e
example : tests check_4c1e339b97ca_39 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
