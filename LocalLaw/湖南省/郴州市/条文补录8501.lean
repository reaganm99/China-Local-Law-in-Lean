import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四十七条（节选）　地方性法规的修改、废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_a4f0c10d137c_47 : Rule :=
  ⟨none, "地方性法规的修改、废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_a4f0c10d137c_47 (e : Evidence) :
    review check_a4f0c10d137c_47 e = expected check_a4f0c10d137c_47 ↔ applies check_a4f0c10d137c_47 e :=
  conclusion_iff check_a4f0c10d137c_47 e
example : tests check_a4f0c10d137c_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第二条（节选）　本市行政区域城市规划建设用地范围以外的集体土地上，农村村民住房的新建、改建和扩建及其监督、管理和服务，适用本条例。
直接适用与事项核对
-/
def check_52d8074c8eb8_2 : Rule :=
  ⟨none, "本市行政区域城市规划建设用地范围以外的集体土地上，农村村民住房的新建、改建和扩建及其监督、管理和服务", .direct, "本条例", false⟩
theorem rule_52d8074c8eb8_2 (e : Evidence) :
    review check_52d8074c8eb8_2 e = expected check_52d8074c8eb8_2 ↔ applies check_52d8074c8eb8_2 e :=
  conclusion_iff check_52d8074c8eb8_2 e
example : tests check_52d8074c8eb8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第三十九条（节选）　本市行政区域城市规划建设区之外的农贸市场可以参照本条例执行。
可选参照与事项核对
-/
def check_c4557adc36ee_39 : Rule :=
  ⟨none, "本市行政区域城市规划建设区之外的农贸市场", .optional, "本条例执行", false⟩
theorem rule_c4557adc36ee_39 (e : Evidence) :
    review check_c4557adc36ee_39 e = expected check_c4557adc36ee_39 ↔ applies check_c4557adc36ee_39 e :=
  conclusion_iff check_c4557adc36ee_39 e
example : tests check_c4557adc36ee_39 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第二条（节选）　本条例适用于本市行政区域的城市建成区以及其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_0b8f22303edb_2 : Rule :=
  ⟨none, "本市行政区域的城市建成区以及其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_0b8f22303edb_2 (e : Evidence) :
    review check_0b8f22303edb_2 e = expected check_0b8f22303edb_2 ↔ applies check_0b8f22303edb_2 e :=
  conclusion_iff check_0b8f22303edb_2 e
example : tests check_0b8f22303edb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第五十三条（节选）　集体土地上合法建造并投入使用房屋的安全管理参照本条例执行。
参照执行与事项核对
-/
def check_f75dcba1fc6f_53 : Rule :=
  ⟨none, "集体土地上合法建造并投入使用房屋的安全管理", .byReference, "本条例执行", false⟩
theorem rule_f75dcba1fc6f_53 (e : Evidence) :
    review check_f75dcba1fc6f_53 e = expected check_f75dcba1fc6f_53 ↔ applies check_f75dcba1fc6f_53 e :=
  conclusion_iff check_f75dcba1fc6f_53 e
example : tests check_f75dcba1fc6f_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文节选
第二条（节选）　翠江保护范围内的规划、建设、保护、利用和监督管理等活动，适用本规定。
直接适用与事项核对
-/
def check_9e0419f1ab68_2 : Rule :=
  ⟨none, "翠江保护范围内的规划、建设、保护、利用和监督管理等活动", .direct, "本规定", false⟩
theorem rule_9e0419f1ab68_2 (e : Evidence) :
    review check_9e0419f1ab68_2 e = expected check_9e0419f1ab68_2 ↔ applies check_9e0419f1ab68_2 e :=
  conclusion_iff check_9e0419f1ab68_2 e
example : tests check_9e0419f1ab68_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第二条（节选）　苏仙岭―万华岩风景名胜区和外围保护地带的规划、保护、建设和管理，适用本条例。
直接适用与事项核对
-/
def check_2e11101802d3_2 : Rule :=
  ⟨none, "苏仙岭―万华岩风景名胜区和外围保护地带的规划、保护、建设和管理", .direct, "本条例", false⟩
theorem rule_2e11101802d3_2 (e : Evidence) :
    review check_2e11101802d3_2 e = expected check_2e11101802d3_2 ↔ applies check_2e11101802d3_2 e :=
  conclusion_iff check_2e11101802d3_2 e
example : tests check_2e11101802d3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
