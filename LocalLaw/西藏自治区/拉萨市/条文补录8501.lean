import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二条（节选）　本条例适用于本市中心城区水系的保护。
直接适用与事项核对
-/
def check_235a1e614333_2 : Rule :=
  ⟨none, "本市中心城区水系的保护", .direct, "本条例", false⟩
theorem rule_235a1e614333_2 (e : Evidence) :
    review check_235a1e614333_2 e = expected check_235a1e614333_2 ↔ applies check_235a1e614333_2 e :=
  conclusion_iff check_235a1e614333_2 e
example : tests check_235a1e614333_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二十六条（节选）　本市新建中心城区水系的管理和保护，参照本条例执行。
参照执行与事项核对
-/
def check_235a1e614333_26 : Rule :=
  ⟨none, "本市新建中心城区水系的管理和保护", .byReference, "本条例执行", false⟩
theorem rule_235a1e614333_26 (e : Evidence) :
    review check_235a1e614333_26 e = expected check_235a1e614333_26 ↔ applies check_235a1e614333_26 e :=
  conclusion_iff check_235a1e614333_26 e
example : tests check_235a1e614333_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二条（节选）　本条例适用于拉萨市人民代表大会代表工作。
直接适用与事项核对
-/
def check_fc288d91b5cd_2 : Rule :=
  ⟨none, "拉萨市人民代表大会代表工作", .direct, "本条例", false⟩
theorem rule_fc288d91b5cd_2 (e : Evidence) :
    review check_fc288d91b5cd_2 e = expected check_fc288d91b5cd_2 ↔ applies check_fc288d91b5cd_2 e :=
  conclusion_iff check_fc288d91b5cd_2 e
example : tests check_fc288d91b5cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第三条（节选）　市人大常委会任免、决定任免和批准任免国家机关工作人员，决定代理人选，适用本条例。
直接适用与事项核对
-/
def check_bf5276af94bf_3 : Rule :=
  ⟨none, "市人大常委会任免、决定任免和批准任免国家机关工作人员，决定代理人选", .direct, "本条例", false⟩
theorem rule_bf5276af94bf_3 (e : Evidence) :
    review check_bf5276af94bf_3 e = expected check_bf5276af94bf_3 ↔ applies check_bf5276af94bf_3 e :=
  conclusion_iff check_bf5276af94bf_3 e
example : tests check_bf5276af94bf_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第二条（节选）　本条例适用于南北山绿化的建设、保护和管理。
直接适用与事项核对
-/
def check_3a6084630615_2 : Rule :=
  ⟨none, "南北山绿化的建设、保护和管理", .direct, "本条例", false⟩
theorem rule_3a6084630615_2 (e : Evidence) :
    review check_3a6084630615_2 e = expected check_3a6084630615_2 ↔ applies check_3a6084630615_2 e :=
  conclusion_iff check_3a6084630615_2 e
example : tests check_3a6084630615_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二条（节选）　本条例适用于本市行政区域内城市建成区和城市建成区以外其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_4cba56d63f79_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区和城市建成区以外其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_4cba56d63f79_2 (e : Evidence) :
    review check_4cba56d63f79_2 e = expected check_4cba56d63f79_2 ↔ applies check_4cba56d63f79_2 e :=
  conclusion_iff check_4cba56d63f79_2 e
example : tests check_4cba56d63f79_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二条（节选）　本条例适用于本市城市建成区，县（区）人民政府所在镇以及实行城镇化管理的其它区域。
直接适用与事项核对
-/
def check_bd5b83cfad63_2 : Rule :=
  ⟨none, "本市城市建成区，县（区）人民政府所在镇以及实行城镇化管理的其它区域", .direct, "本条例", false⟩
theorem rule_bd5b83cfad63_2 (e : Evidence) :
    review check_bd5b83cfad63_2 e = expected check_bd5b83cfad63_2 ↔ applies check_bd5b83cfad63_2 e :=
  conclusion_iff check_bd5b83cfad63_2 e
example : tests check_bd5b83cfad63_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
