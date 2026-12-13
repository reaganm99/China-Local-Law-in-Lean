import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二条（节选）　青海湖景区的规划、建设、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_ca7e241896f9_2 : Rule :=
  ⟨none, "青海湖景区的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_ca7e241896f9_2 (e : Evidence) :
    review check_ca7e241896f9_2 e = expected check_ca7e241896f9_2 ↔ applies check_ca7e241896f9_2 e :=
  conclusion_iff check_ca7e241896f9_2 e
example : tests check_ca7e241896f9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十九条（节选）　省人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_e847b4816944_69 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_e847b4816944_69 (e : Evidence) :
    review check_e847b4816944_69 e = expected check_e847b4816944_69 ↔ applies check_e847b4816944_69 e :=
  conclusion_iff check_e847b4816944_69 e
example : tests check_e847b4816944_69 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第十八条（节选）　省人大各专门委员会组成人员履行职责，参照本办法执行。
参照执行与事项核对
-/
def check_9617f1cc44be_18 : Rule :=
  ⟨none, "省人大各专门委员会组成人员履行职责", .byReference, "本办法执行", false⟩
theorem rule_9617f1cc44be_18 (e : Evidence) :
    review check_9617f1cc44be_18 e = expected check_9617f1cc44be_18 ↔ applies check_9617f1cc44be_18 e :=
  conclusion_iff check_9617f1cc44be_18 e
example : tests check_9617f1cc44be_18 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第二条（节选）　本规定适用于省人大常委会讨论、决定本省行政区域内经济、政治、文化、社会、生态文明建设中具有根本性、全局性、长远性，关系改革发展稳定大局和群众切身利益、社会普遍关注的重大事项。
直接适用与事项核对
-/
def check_cd7700c51e5c_2 : Rule :=
  ⟨none, "省人大常委会讨论、决定本省行政区域内经济、政治、文化、社会、生态文明建设中具有根本性、全局性、长远性，关系改革发展稳定大局和群众切身利益、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_cd7700c51e5c_2 (e : Evidence) :
    review check_cd7700c51e5c_2 e = expected check_cd7700c51e5c_2 ↔ applies check_cd7700c51e5c_2 e :=
  conclusion_iff check_cd7700c51e5c_2 e
example : tests check_cd7700c51e5c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第十五条（节选）　市（州）、县（市、区）人民代表大会常务委员会讨论、决定重大事项，可以参照本规定执行。
可选参照与事项核对
-/
def check_cd7700c51e5c_15 : Rule :=
  ⟨none, "市（州）、县（市、区）人民代表大会常务委员会讨论、决定重大事项", .optional, "本规定执行", false⟩
theorem rule_cd7700c51e5c_15 (e : Evidence) :
    review check_cd7700c51e5c_15 e = expected check_cd7700c51e5c_15 ↔ applies check_cd7700c51e5c_15 e :=
  conclusion_iff check_cd7700c51e5c_15 e
example : tests check_cd7700c51e5c_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第二条（节选）　本实施办法适用于青海省人民政府及其授权的国有资产监管部门向省人大常委会报告国有资产管理情况。
直接适用与事项核对
-/
def check_cf03917619ca_2 : Rule :=
  ⟨none, "青海省人民政府及其授权的国有资产监管部门向省人大常委会报告国有资产管理情况", .direct, "本实施办法", false⟩
theorem rule_cf03917619ca_2 (e : Evidence) :
    review check_cf03917619ca_2 e = expected check_cf03917619ca_2 ↔ applies check_cf03917619ca_2 e :=
  conclusion_iff check_cf03917619ca_2 e
example : tests check_cf03917619ca_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第四十五条（节选）　民办非企业单位和有雇工的个体经济组织及其他用人单位的工资集体协商，参照本条例执行。
参照执行与事项核对
-/
def check_2e4dd505878b_45 : Rule :=
  ⟨none, "民办非企业单位和有雇工的个体经济组织及其他用人单位的工资集体协商", .byReference, "本条例执行", false⟩
theorem rule_2e4dd505878b_45 (e : Evidence) :
    review check_2e4dd505878b_45 e = expected check_2e4dd505878b_45 ↔ applies check_2e4dd505878b_45 e :=
  conclusion_iff check_2e4dd505878b_45 e
example : tests check_2e4dd505878b_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第四十五条（节选）　事业单位、民办非企业单位的民主管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_33061315807e_45 : Rule :=
  ⟨none, "事业单位、民办非企业单位的民主管理", .byReference, "本条例的规定执行", false⟩
theorem rule_33061315807e_45 (e : Evidence) :
    review check_33061315807e_45 e = expected check_33061315807e_45 ↔ applies check_33061315807e_45 e :=
  conclusion_iff check_33061315807e_45 e
example : tests check_33061315807e_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十八条（节选）　公民、法人或者其他组织因涉及调解、仲裁、行政复议、公证、保险服务等需要委托鉴定的，参照本条例执行。
参照执行与事项核对
-/
def check_10e746c3e530_58 : Rule :=
  ⟨none, "公民、法人或者其他组织因涉及调解、仲裁、行政复议、公证、保险服务等需要委托鉴定的", .byReference, "本条例执行", false⟩
theorem rule_10e746c3e530_58 (e : Evidence) :
    review check_10e746c3e530_58 e = expected check_10e746c3e530_58 ↔ applies check_10e746c3e530_58 e :=
  conclusion_iff check_10e746c3e530_58 e
example : tests check_10e746c3e530_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第四十五条（节选）　在城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发、交易活动以及实施房地产管理，参照本条例执行。
参照执行与事项核对
-/
def check_fbe7b8f32a14_45 : Rule :=
  ⟨none, "在城市规划区外的国有土地范围内取得房地产开发用地的土地使用权，从事房地产开发、交易活动以及实施房地产管理", .byReference, "本条例执行", false⟩
theorem rule_fbe7b8f32a14_45 (e : Evidence) :
    review check_fbe7b8f32a14_45 e = expected check_fbe7b8f32a14_45 ↔ applies check_fbe7b8f32a14_45 e :=
  conclusion_iff check_fbe7b8f32a14_45 e
example : tests check_fbe7b8f32a14_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第三十九条（节选）　国有农（牧）场实行承包经营的，参照本办法的规定执行。
参照执行与事项核对
-/
def check_3f743455ffc4_39 : Rule :=
  ⟨none, "国有农（牧）场实行承包经营的", .byReference, "本办法的规定执行", false⟩
theorem rule_3f743455ffc4_39 (e : Evidence) :
    review check_3f743455ffc4_39 e = expected check_3f743455ffc4_39 ↔ applies check_3f743455ffc4_39 e :=
  conclusion_iff check_3f743455ffc4_39 e
example : tests check_3f743455ffc4_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第六十七条（节选）　未设镇建制的国有农场场部、国有林场场部、国有牧场场部和独立工矿区的规划建设管理，参照本办法执行。
参照执行与事项核对
-/
def check_06da40a84176_67 : Rule :=
  ⟨none, "未设镇建制的国有农场场部、国有林场场部、国有牧场场部和独立工矿区的规划建设管理", .byReference, "本办法执行", false⟩
theorem rule_06da40a84176_67 (e : Evidence) :
    review check_06da40a84176_67 e = expected check_06da40a84176_67 ↔ applies check_06da40a84176_67 e :=
  conclusion_iff check_06da40a84176_67 e
example : tests check_06da40a84176_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十六条（节选）　乡、民族乡、镇的人民政府所在地设立的居民委员会参照本办法执行。
参照执行与事项核对
-/
def check_2e3d8934cd13_26 : Rule :=
  ⟨none, "乡、民族乡、镇的人民政府所在地设立的居民委员会", .byReference, "本办法执行", false⟩
theorem rule_2e3d8934cd13_26 (e : Evidence) :
    review check_2e3d8934cd13_26 e = expected check_2e3d8934cd13_26 ↔ applies check_2e3d8934cd13_26 e :=
  conclusion_iff check_2e3d8934cd13_26 e
example : tests check_2e3d8934cd13_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第二十二条（节选）　外籍华人、港澳同胞在本省的眷属合法权益的保护，参照本办法执行。
参照执行与事项核对
-/
def check_34be0b939556_22 : Rule :=
  ⟨none, "外籍华人、港澳同胞在本省的眷属合法权益的保护", .byReference, "本办法执行", false⟩
theorem rule_34be0b939556_22 (e : Evidence) :
    review check_34be0b939556_22 e = expected check_34be0b939556_22 ↔ applies check_34be0b939556_22 e :=
  conclusion_iff check_34be0b939556_22 e
example : tests check_34be0b939556_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第四十三条（节选）　城市街道办事处所辖的村适用本办法。
直接适用与事项核对
-/
def check_655de84c6799_43 : Rule :=
  ⟨none, "城市街道办事处所辖的村", .direct, "本办法", false⟩
theorem rule_655de84c6799_43 (e : Evidence) :
    review check_655de84c6799_43 e = expected check_655de84c6799_43 ↔ applies check_655de84c6799_43 e :=
  conclusion_iff check_655de84c6799_43 e
example : tests check_655de84c6799_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第四十一条（节选）　专用通信网中的电信设施建设与保护参照本条例执行。
参照执行与事项核对
-/
def check_78c568db1442_41 : Rule :=
  ⟨none, "专用通信网中的电信设施建设与保护", .byReference, "本条例执行", false⟩
theorem rule_78c568db1442_41 (e : Evidence) :
    review check_78c568db1442_41 e = expected check_78c568db1442_41 ↔ applies check_78c568db1442_41 e :=
  conclusion_iff check_78c568db1442_41 e
example : tests check_78c568db1442_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第二十四条（节选）　本条例适用于本省各级科协组织。
直接适用与事项核对
-/
def check_9bed4676d564_24 : Rule :=
  ⟨none, "本省各级科协组织", .direct, "本条例", false⟩
theorem rule_9bed4676d564_24 (e : Evidence) :
    review check_9bed4676d564_24 e = expected check_9bed4676d564_24 ↔ applies check_9bed4676d564_24 e :=
  conclusion_iff check_9bed4676d564_24 e
example : tests check_9bed4676d564_24 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第六十三条（节选）　乡、民族乡、镇人民代表大会开展预算审查监督工作参照本条例执行。
参照执行与事项核对
-/
def check_0da8de37db15_63 : Rule :=
  ⟨none, "乡、民族乡、镇人民代表大会开展预算审查监督工作", .byReference, "本条例执行", false⟩
theorem rule_0da8de37db15_63 (e : Evidence) :
    review check_0da8de37db15_63 e = expected check_0da8de37db15_63 ↔ applies check_0da8de37db15_63 e :=
  conclusion_iff check_0da8de37db15_63 e
example : tests check_0da8de37db15_63 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第五十二条（节选）　一级公路的收费、养护和管理参照本条例的规定执行。
参照执行与事项核对
-/
def check_32250ed8d37c_52 : Rule :=
  ⟨none, "一级公路的收费、养护和管理", .byReference, "本条例的规定执行", false⟩
theorem rule_32250ed8d37c_52 (e : Evidence) :
    review check_32250ed8d37c_52 e = expected check_32250ed8d37c_52 ↔ applies check_32250ed8d37c_52 e :=
  conclusion_iff check_32250ed8d37c_52 e
example : tests check_32250ed8d37c_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
