import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二条（节选）　福建省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会批准设区的市的地方性法规和审查报请备案的政府规章，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a8dc95d80edd_2 : Rule :=
  ⟨none, "福建省人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会批准设区的市的地方性法规和审查报请备案的政府规章", .direct, "本条例", false⟩
theorem rule_a8dc95d80edd_2 (e : Evidence) :
    review check_a8dc95d80edd_2 e = expected check_a8dc95d80edd_2 ↔ applies check_a8dc95d80edd_2 e :=
  conclusion_iff check_a8dc95d80edd_2 e
example : tests check_a8dc95d80edd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第三十条（节选）　机关、团体、中外合资经营企业、中外合作经营企业和外资企业的保卫工作，以及乡镇企业的保卫工作，应参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_cb1dedc137d1_30 : Rule :=
  ⟨none, "机关、团体、中外合资经营企业、中外合作经营企业和外资企业的保卫工作，以及乡镇企业的保卫工作", .byReference, "本条例执行", false⟩
theorem rule_cb1dedc137d1_30 (e : Evidence) :
    review check_cb1dedc137d1_30 e = expected check_cb1dedc137d1_30 ↔ applies check_cb1dedc137d1_30 e :=
  conclusion_iff check_cb1dedc137d1_30 e
example : tests check_cb1dedc137d1_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第二条（节选）　本省各级人民代表大会常务委员会（以下人民代表大会简称人大，人民代表大会常务委员会简称人大常委会）对规范性文件的备案审查适用本条例。
独立分句的直接适用与事项核对
-/
def check_74d45ed4ac3e_2 : Rule :=
  ⟨none, "本省各级人民代表大会常务委员会（以下人民代表大会简称人大，人民代表大会常务委员会简称人大常委会）对规范性文件的备案审查", .direct, "本条例", false⟩
theorem rule_74d45ed4ac3e_2 (e : Evidence) :
    review check_74d45ed4ac3e_2 e = expected check_74d45ed4ac3e_2 ↔ applies check_74d45ed4ac3e_2 e :=
  conclusion_iff check_74d45ed4ac3e_2 e
example : tests check_74d45ed4ac3e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第二条（节选）　本条例适用于本省行政区域内固体废物污染环境的防治及其监督管理。
独立分句的直接适用与事项核对
-/
def check_6ab292aad60d_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染环境的防治及其监督管理", .direct, "本条例", false⟩
theorem rule_6ab292aad60d_2 (e : Evidence) :
    review check_6ab292aad60d_2 e = expected check_6ab292aad60d_2 ↔ applies check_6ab292aad60d_2 e :=
  conclusion_iff check_6ab292aad60d_2 e
example : tests check_6ab292aad60d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二条（节选）　本办法适用于处理当事人之间对未经政府确权发证的土地所有权或使用权归属问题发生的纠纷。
独立分句的直接适用与事项核对
-/
def check_e799d3fb3980_2 : Rule :=
  ⟨none, "处理当事人之间对未经政府确权发证的土地所有权或使用权归属问题发生的纠纷", .direct, "本办法", false⟩
theorem rule_e799d3fb3980_2 (e : Evidence) :
    review check_e799d3fb3980_2 e = expected check_e799d3fb3980_2 ↔ applies check_e799d3fb3980_2 e :=
  conclusion_iff check_e799d3fb3980_2 e
example : tests check_e799d3fb3980_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第二条（节选）　在本省管辖的海域和内陆水域从事养殖和捕捞水生动物、水生植物等渔业生产以及渔业资源繁殖保护活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_8324ad2d5752_2 : Rule :=
  ⟨none, "在本省管辖的海域和内陆水域从事养殖和捕捞水生动物、水生植物等渔业生产以及渔业资源繁殖保护活动", .direct, "本办法", false⟩
theorem rule_8324ad2d5752_2 (e : Evidence) :
    review check_8324ad2d5752_2 e = expected check_8324ad2d5752_2 ↔ applies check_8324ad2d5752_2 e :=
  conclusion_iff check_8324ad2d5752_2 e
example : tests check_8324ad2d5752_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第三条（节选）　在城市规划区外的村镇建设，适用本条例。
独立分句的直接适用与事项核对
-/
def check_75a7ddc08d4e_3 : Rule :=
  ⟨none, "在城市规划区外的村镇建设", .direct, "本条例", false⟩
theorem rule_75a7ddc08d4e_3 (e : Evidence) :
    review check_75a7ddc08d4e_3 e = expected check_75a7ddc08d4e_3 ↔ applies check_75a7ddc08d4e_3 e :=
  conclusion_iff check_75a7ddc08d4e_3 e
example : tests check_75a7ddc08d4e_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二条（节选）　本省海岸范围内的治安管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_2a297d8fe7c6_2 : Rule :=
  ⟨none, "本省海岸范围内的治安管理", .direct, "本条例", false⟩
theorem rule_2a297d8fe7c6_2 (e : Evidence) :
    review check_2a297d8fe7c6_2 e = expected check_2a297d8fe7c6_2 ↔ applies check_2a297d8fe7c6_2 e :=
  conclusion_iff check_2a297d8fe7c6_2 e
example : tests check_2a297d8fe7c6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第二条（节选）　本省行政区域内燃气发展规划与建设、燃气经营与服务、燃气使用、燃气设施保护、燃气安全事故预防与处理、应急保障及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1289ae3a3fe4_2 : Rule :=
  ⟨some "本省行政区域内", "燃气发展规划与建设、燃气经营与服务、燃气使用、燃气设施保护、燃气安全事故预防与处理、应急保障及相关管理活动", .direct, "本条例", false⟩
theorem rule_1289ae3a3fe4_2 (e : Evidence) :
    review check_1289ae3a3fe4_2 e = expected check_1289ae3a3fe4_2 ↔ applies check_1289ae3a3fe4_2 e :=
  conclusion_iff check_1289ae3a3fe4_2 e
example : tests check_1289ae3a3fe4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二条（节选）　本省县级以上人民代表大会及其常务委员会（以下简称县级以上人大及其常委会）审查批准预算、预算调整、决算，监督预算执行以及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_d4eef2272051_2 : Rule :=
  ⟨none, "本省县级以上人民代表大会及其常务委员会（以下简称县级以上人大及其常委会）审查批准预算、预算调整、决算，监督预算执行以及相关活动", .direct, "本条例", false⟩
theorem rule_d4eef2272051_2 (e : Evidence) :
    review check_d4eef2272051_2 e = expected check_d4eef2272051_2 ↔ applies check_d4eef2272051_2 e :=
  conclusion_iff check_d4eef2272051_2 e
example : tests check_d4eef2272051_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
