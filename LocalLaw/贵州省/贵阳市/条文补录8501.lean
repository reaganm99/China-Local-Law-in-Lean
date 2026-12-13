import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第二条（节选）　本规定适用于本行政区域内行政划拨给中学、小学的现有教育用地和规划预留教育用地。
直接适用与事项核对
-/
def check_787828abf0e3_2 : Rule :=
  ⟨none, "本行政区域内行政划拨给中学、小学的现有教育用地和规划预留教育用地", .direct, "本规定", false⟩
theorem rule_787828abf0e3_2 (e : Evidence) :
    review check_787828abf0e3_2 e = expected check_787828abf0e3_2 ↔ applies check_787828abf0e3_2 e :=
  conclusion_iff check_787828abf0e3_2 e
example : tests check_787828abf0e3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第十二条（节选）　行政划拨给幼儿园、中等职业学校的教育用地，参照本规定执行。
参照执行与事项核对
-/
def check_787828abf0e3_12 : Rule :=
  ⟨none, "行政划拨给幼儿园、中等职业学校的教育用地", .byReference, "本规定执行", false⟩
theorem rule_787828abf0e3_12 (e : Evidence) :
    review check_787828abf0e3_12 e = expected check_787828abf0e3_12 ↔ applies check_787828abf0e3_12 e :=
  conclusion_iff check_787828abf0e3_12 e
example : tests check_787828abf0e3_12 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_01f462d4213f_50 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_01f462d4213f_50 (e : Evidence) :
    review check_01f462d4213f_50 e = expected check_01f462d4213f_50 ↔ applies check_01f462d4213f_50 e :=
  conclusion_iff check_01f462d4213f_50 e
example : tests check_01f462d4213f_50 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第二条（节选）　乡村、集镇供水用水，可以参照本规定执行。
可选参照与事项核对
-/
def check_22bbf3183a68_2 : Rule :=
  ⟨none, "乡村、集镇供水用水", .optional, "本规定执行", false⟩
theorem rule_22bbf3183a68_2 (e : Evidence) :
    review check_22bbf3183a68_2 e = expected check_22bbf3183a68_2 ↔ applies check_22bbf3183a68_2 e :=
  conclusion_iff check_22bbf3183a68_2 e
example : tests check_22bbf3183a68_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第三条（节选）　本市云岩、南明、观山湖区和其他县级人民政府所在地的城镇，以及市人民政府确定区域内城市公共客运的规划、建设、经营、管理适用本条例。
直接适用与事项核对
-/
def check_77ce5fab741e_3 : Rule :=
  ⟨none, "本市云岩、南明、观山湖区和其他县级人民政府所在地的城镇，以及市人民政府确定区域内城市公共客运的规划、建设、经营、管理", .direct, "本条例", false⟩
theorem rule_77ce5fab741e_3 (e : Evidence) :
    review check_77ce5fab741e_3 e = expected check_77ce5fab741e_3 ↔ applies check_77ce5fab741e_3 e :=
  conclusion_iff check_77ce5fab741e_3 e
example : tests check_77ce5fab741e_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二条（节选）　本条例适用于本市城镇区域内，以及县级人民政府根据城乡一体化管理需要确定的区域内的，生活垃圾源头减量和分类投放、分类收集、分类运输、分类处理以及相关监督管理活动。
直接适用与事项核对
-/
def check_2e9920133357_2 : Rule :=
  ⟨none, "本市城镇区域内，以及县级人民政府根据城乡一体化管理需要确定的区域内的，生活垃圾源头减量和分类投放、分类收集、分类运输、分类处理以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_2e9920133357_2 (e : Evidence) :
    review check_2e9920133357_2 e = expected check_2e9920133357_2 ↔ applies check_2e9920133357_2 e :=
  conclusion_iff check_2e9920133357_2 e
example : tests check_2e9920133357_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二条（节选）　本办法适用于本市城市规划区内城市道路、桥涵、排水、照明等市政设施的建设、养护、维修和管理。
直接适用与事项核对
-/
def check_4af20b95db40_2 : Rule :=
  ⟨some "本市城市规划区内", "城市道路、桥涵、排水、照明等市政设施的建设、养护、维修和管理", .direct, "本办法", false⟩
theorem rule_4af20b95db40_2 (e : Evidence) :
    review check_4af20b95db40_2 e = expected check_4af20b95db40_2 ↔ applies check_4af20b95db40_2 e :=
  conclusion_iff check_4af20b95db40_2 e
example : tests check_4af20b95db40_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第三十条（节选）　抢险救灾用房和农村村民自建住房的安全生产管理，不适用本规定。
排除适用与事项核对
-/
def check_922c6e07c633_30 : Rule :=
  ⟨none, "抢险救灾用房和农村村民自建住房的安全生产管理", .exclude, "本规定", false⟩
theorem rule_922c6e07c633_30 (e : Evidence) :
    review check_922c6e07c633_30 e = expected check_922c6e07c633_30 ↔ applies check_922c6e07c633_30 e :=
  conclusion_iff check_922c6e07c633_30 e
example : tests check_922c6e07c633_30 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第三十二条（节选）　供水、供电、供气、通信、民航、铁路、道路客运等公共服务企业数据的共享开放，可以参照本条例执行。
可选参照与事项核对
-/
def check_d1a988b059d1_32 : Rule :=
  ⟨none, "供水、供电、供气、通信、民航、铁路、道路客运等公共服务企业数据的共享开放", .optional, "本条例执行", false⟩
theorem rule_d1a988b059d1_32 (e : Evidence) :
    review check_d1a988b059d1_32 e = expected check_d1a988b059d1_32 ↔ applies check_d1a988b059d1_32 e :=
  conclusion_iff check_d1a988b059d1_32 e
example : tests check_d1a988b059d1_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第二条（节选）　本市水库的建设、管理和保护适用本办法。
直接适用与事项核对
-/
def check_b13b2f2ff1ec_2 : Rule :=
  ⟨none, "本市水库的建设、管理和保护", .direct, "本办法", false⟩
theorem rule_b13b2f2ff1ec_2 (e : Evidence) :
    review check_b13b2f2ff1ec_2 e = expected check_b13b2f2ff1ec_2 ↔ applies check_b13b2f2ff1ec_2 e :=
  conclusion_iff check_b13b2f2ff1ec_2 e
example : tests check_b13b2f2ff1ec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第二条（节选）　本规定适用于本行政区域内的物业管理活动。
直接适用与事项核对
-/
def check_749d199b07f2_2 : Rule :=
  ⟨none, "本行政区域内的物业管理活动", .direct, "本规定", false⟩
theorem rule_749d199b07f2_2 (e : Evidence) :
    review check_749d199b07f2_2 e = expected check_749d199b07f2_2 ↔ applies check_749d199b07f2_2 e :=
  conclusion_iff check_749d199b07f2_2 e
example : tests check_749d199b07f2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第二条（节选）　本规定适用于本市行政区域城乡规划区内违法建设的制止、查处等相关管理活动。
直接适用与事项核对
-/
def check_00a22f5ba829_2 : Rule :=
  ⟨none, "本市行政区域城乡规划区内违法建设的制止、查处等相关管理活动", .direct, "本规定", false⟩
theorem rule_00a22f5ba829_2 (e : Evidence) :
    review check_00a22f5ba829_2 e = expected check_00a22f5ba829_2 ↔ applies check_00a22f5ba829_2 e :=
  conclusion_iff check_00a22f5ba829_2 e
example : tests check_00a22f5ba829_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第二条（节选）　本条例适用于阿哈水库流域水资源环境的保护、管理和污染防治。
直接适用与事项核对
-/
def check_97601d8be6a2_2 : Rule :=
  ⟨none, "阿哈水库流域水资源环境的保护、管理和污染防治", .direct, "本条例", false⟩
theorem rule_97601d8be6a2_2 (e : Evidence) :
    review check_97601d8be6a2_2 e = expected check_97601d8be6a2_2 ↔ applies check_97601d8be6a2_2 e :=
  conclusion_iff check_97601d8be6a2_2 e
example : tests check_97601d8be6a2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二条（节选）　综保区及其配套区域的规划、建设、服务和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_61a23c41406f_2 : Rule :=
  ⟨none, "综保区及其配套区域的规划、建设、服务和管理等活动", .direct, "本条例", false⟩
theorem rule_61a23c41406f_2 (e : Evidence) :
    review check_61a23c41406f_2 e = expected check_61a23c41406f_2 ↔ applies check_61a23c41406f_2 e :=
  conclusion_iff check_61a23c41406f_2 e
example : tests check_61a23c41406f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
