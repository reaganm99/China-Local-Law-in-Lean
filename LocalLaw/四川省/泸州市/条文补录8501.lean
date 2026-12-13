import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二条（节选）　泸州市中心城区内开展山体保护活动，适用本条例。
直接适用与事项核对
-/
def check_351d3dfb8959_2 : Rule :=
  ⟨none, "泸州市中心城区内开展山体保护活动", .direct, "本条例", false⟩
theorem rule_351d3dfb8959_2 (e : Evidence) :
    review check_351d3dfb8959_2 e = expected check_351d3dfb8959_2 ↔ applies check_351d3dfb8959_2 e :=
  conclusion_iff check_351d3dfb8959_2 e
example : tests check_351d3dfb8959_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第八十二条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_27c17fb32b75_82 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_27c17fb32b75_82 (e : Evidence) :
    review check_27c17fb32b75_82 e = expected check_27c17fb32b75_82 ↔ applies check_27c17fb32b75_82 e :=
  conclusion_iff check_27c17fb32b75_82 e
example : tests check_27c17fb32b75_82 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第二条（节选）　泸州市行政区域内基层社会治理网格化服务管理及其相关活动，适用本条例。
直接适用与事项核对
-/
def check_d6dd2227706e_2 : Rule :=
  ⟨none, "泸州市行政区域内基层社会治理网格化服务管理及其相关活动", .direct, "本条例", false⟩
theorem rule_d6dd2227706e_2 (e : Evidence) :
    review check_d6dd2227706e_2 e = expected check_d6dd2227706e_2 ↔ applies check_d6dd2227706e_2 e :=
  conclusion_iff check_d6dd2227706e_2 e
example : tests check_d6dd2227706e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第二条（节选）　泸州市城市建成区以及市、县（区）人民政府划定实行城市化管理的其他区域内，农贸市场的规划与建设、经营与管理等活动，适用本条例。
直接适用与事项核对
-/
def check_1ad7fd2212c1_2 : Rule :=
  ⟨none, "泸州市城市建成区以及市、县（区）人民政府划定实行城市化管理的其他区域内，农贸市场的规划与建设、经营与管理等活动", .direct, "本条例", false⟩
theorem rule_1ad7fd2212c1_2 (e : Evidence) :
    review check_1ad7fd2212c1_2 e = expected check_1ad7fd2212c1_2 ↔ applies check_1ad7fd2212c1_2 e :=
  conclusion_iff check_1ad7fd2212c1_2 e
example : tests check_1ad7fd2212c1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二条（节选）　本条例适用于泸州市行政区域内城市建成区以及城市建成区以外实行城市化管理的区域。
直接适用与事项核对
-/
def check_e4c724de63d9_2 : Rule :=
  ⟨none, "泸州市行政区域内城市建成区以及城市建成区以外实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_e4c724de63d9_2 (e : Evidence) :
    review check_e4c724de63d9_2 e = expected check_e4c724de63d9_2 ↔ applies check_e4c724de63d9_2 e :=
  conclusion_iff check_e4c724de63d9_2 e
example : tests check_e4c724de63d9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第二条（节选）　泸州市行政区域内有关文化旅游发展的规划建设、开发培育、服务保障、监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_7794bf47bbd3_2 : Rule :=
  ⟨none, "泸州市行政区域内有关文化旅游发展的规划建设、开发培育、服务保障、监督管理等活动", .direct, "本条例", false⟩
theorem rule_7794bf47bbd3_2 (e : Evidence) :
    review check_7794bf47bbd3_2 e = expected check_7794bf47bbd3_2 ↔ applies check_7794bf47bbd3_2 e :=
  conclusion_iff check_7794bf47bbd3_2 e
example : tests check_7794bf47bbd3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二条（节选）　泸州市行政区域内的文明行为促进工作，适用本条例。
直接适用与事项核对
-/
def check_7271edafc76c_2 : Rule :=
  ⟨none, "泸州市行政区域内的文明行为促进工作", .direct, "本条例", false⟩
theorem rule_7271edafc76c_2 (e : Evidence) :
    review check_7271edafc76c_2 e = expected check_7271edafc76c_2 ↔ applies check_7271edafc76c_2 e :=
  conclusion_iff check_7271edafc76c_2 e
example : tests check_7271edafc76c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二条（节选）　本条例适用于泸州市行政区域内的物业管理活动及其监督管理。
直接适用与事项核对
-/
def check_a28ed77b1bf1_2 : Rule :=
  ⟨none, "泸州市行政区域内的物业管理活动及其监督管理", .direct, "本条例", false⟩
theorem rule_a28ed77b1bf1_2 (e : Evidence) :
    review check_a28ed77b1bf1_2 e = expected check_a28ed77b1bf1_2 ↔ applies check_a28ed77b1bf1_2 e :=
  conclusion_iff check_a28ed77b1bf1_2 e
example : tests check_a28ed77b1bf1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二条（节选）　泸州市行政区域内白酒历史文化遗产保护和发展适用本条例。
直接适用与事项核对
-/
def check_98c468a8704c_2 : Rule :=
  ⟨none, "泸州市行政区域内白酒历史文化遗产保护和发展", .direct, "本条例", false⟩
theorem rule_98c468a8704c_2 (e : Evidence) :
    review check_98c468a8704c_2 e = expected check_98c468a8704c_2 ↔ applies check_98c468a8704c_2 e :=
  conclusion_iff check_98c468a8704c_2 e
example : tests check_98c468a8704c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第二条（节选）　泸州市行政区域内治理城市、镇、乡、村规划区内的违法建设，适用本条例。
直接适用与事项核对
-/
def check_c33ddbb2cd12_2 : Rule :=
  ⟨none, "泸州市行政区域内治理城市、镇、乡、村规划区内的违法建设", .direct, "本条例", false⟩
theorem rule_c33ddbb2cd12_2 (e : Evidence) :
    review check_c33ddbb2cd12_2 e = expected check_c33ddbb2cd12_2 ↔ applies check_c33ddbb2cd12_2 e :=
  conclusion_iff check_c33ddbb2cd12_2 e
example : tests check_c33ddbb2cd12_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
