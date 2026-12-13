import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第五十条（节选）　企业化管理的事业单位、民办非企业单位的工资集体协商可以参照本条例执行。
可选参照与事项核对
-/
def check_6678eb062d16_50 : Rule :=
  ⟨none, "企业化管理的事业单位、民办非企业单位的工资集体协商", .optional, "本条例执行", false⟩
theorem rule_6678eb062d16_50 (e : Evidence) :
    review check_6678eb062d16_50 e = expected check_6678eb062d16_50 ↔ applies check_6678eb062d16_50 e :=
  conclusion_iff check_6678eb062d16_50 e
example : tests check_6678eb062d16_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二条（节选）　本条例适用于本市城市规划区内的城市绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_de93a6ce8d7a_2 : Rule :=
  ⟨some "本市城市规划区内", "的城市绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_de93a6ce8d7a_2 (e : Evidence) :
    review check_de93a6ce8d7a_2 e = expected check_de93a6ce8d7a_2 ↔ applies check_de93a6ce8d7a_2 e :=
  conclusion_iff check_de93a6ce8d7a_2 e
example : tests check_de93a6ce8d7a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第四十四条（节选）　公路及其附属设施的管理不适用本条例。
排除适用与事项核对
-/
def check_c208b48f7dc5_44 : Rule :=
  ⟨none, "公路及其附属设施的管理", .exclude, "本条例", false⟩
theorem rule_c208b48f7dc5_44 (e : Evidence) :
    review check_c208b48f7dc5_44 e = expected check_c208b48f7dc5_44 ↔ applies check_c208b48f7dc5_44 e :=
  conclusion_iff check_c208b48f7dc5_44 e
example : tests check_c208b48f7dc5_44 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二条（节选）　两河滨水公共空间规划、建设、开放、保护和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_411d801f030f_2 : Rule :=
  ⟨none, "两河滨水公共空间规划、建设、开放、保护和管理等活动", .direct, "本条例", false⟩
theorem rule_411d801f030f_2 (e : Evidence) :
    review check_411d801f030f_2 e = expected check_411d801f030f_2 ↔ applies check_411d801f030f_2 e :=
  conclusion_iff check_411d801f030f_2 e
example : tests check_411d801f030f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第七十二条（节选）　抢险救灾建设工程、临时性建设工程和农民自建低层住宅工程，不适用本条例。
排除适用与事项核对
-/
def check_baea46f1855e_72 : Rule :=
  ⟨none, "抢险救灾建设工程、临时性建设工程和农民自建低层住宅工程", .exclude, "本条例", false⟩
theorem rule_baea46f1855e_72 (e : Evidence) :
    review check_baea46f1855e_72 e = expected check_baea46f1855e_72 ↔ applies check_baea46f1855e_72 e :=
  conclusion_iff check_baea46f1855e_72 e
example : tests check_baea46f1855e_72 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第三十一条（节选）　港澳台同胞、华侨、外国人的举报，适用本条例。
直接适用与事项核对
-/
def check_814abf84965b_31 : Rule :=
  ⟨none, "港澳台同胞、华侨、外国人的举报", .direct, "本条例", false⟩
theorem rule_814abf84965b_31 (e : Evidence) :
    review check_814abf84965b_31 e = expected check_814abf84965b_31 ↔ applies check_814abf84965b_31 e :=
  conclusion_iff check_814abf84965b_31 e
example : tests check_814abf84965b_31 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第二条（节选）　本市科技创新促进活动适用本条例。
直接适用与事项核对
-/
def check_89eadd110cc4_2 : Rule :=
  ⟨none, "本市科技创新促进活动", .direct, "本条例", false⟩
theorem rule_89eadd110cc4_2 (e : Evidence) :
    review check_89eadd110cc4_2 e = expected check_89eadd110cc4_2 ↔ applies check_89eadd110cc4_2 e :=
  conclusion_iff check_89eadd110cc4_2 e
example : tests check_89eadd110cc4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第三十六条（节选）　纳入景区管理机构管理的十八湾开放式景区参照本条例执行。
参照执行与事项核对
-/
def check_1c39d13e45bf_36 : Rule :=
  ⟨none, "纳入景区管理机构管理的十八湾开放式景区", .byReference, "本条例执行", false⟩
theorem rule_1c39d13e45bf_36 (e : Evidence) :
    review check_1c39d13e45bf_36 e = expected check_1c39d13e45bf_36 ↔ applies check_1c39d13e45bf_36 e :=
  conclusion_iff check_1c39d13e45bf_36 e
example : tests check_1c39d13e45bf_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
