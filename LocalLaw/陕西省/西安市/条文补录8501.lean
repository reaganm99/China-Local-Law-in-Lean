import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第三条（节选）　本条例适用于西安城墙的保护和管理活动。
直接适用与事项核对
-/
def check_277ff1d04d15_3 : Rule :=
  ⟨none, "西安城墙的保护和管理活动", .direct, "本条例", false⟩
theorem rule_277ff1d04d15_3 (e : Evidence) :
    review check_277ff1d04d15_3 e = expected check_277ff1d04d15_3 ↔ applies check_277ff1d04d15_3 e :=
  conclusion_iff check_277ff1d04d15_3 e
example : tests check_277ff1d04d15_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第五十四条（节选）　本市行政区域内事业单位和民办非企业单位的民主管理活动，参照本条例执行。
参照执行与事项核对
-/
def check_fbb1087d55a0_54 : Rule :=
  ⟨some "本市行政区域内", "事业单位和民办非企业单位的民主管理活动", .byReference, "本条例执行", false⟩
theorem rule_fbb1087d55a0_54 (e : Evidence) :
    review check_fbb1087d55a0_54 e = expected check_fbb1087d55a0_54 ↔ applies check_fbb1087d55a0_54 e :=
  conclusion_iff check_fbb1087d55a0_54 e
example : tests check_fbb1087d55a0_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第四十四条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本条例执行。
参照执行与事项核对
-/
def check_7193f0a2cdcc_44 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本条例执行", false⟩
theorem rule_7193f0a2cdcc_44 (e : Evidence) :
    review check_7193f0a2cdcc_44 e = expected check_7193f0a2cdcc_44 ↔ applies check_7193f0a2cdcc_44 e :=
  conclusion_iff check_7193f0a2cdcc_44 e
example : tests check_7193f0a2cdcc_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二条（节选）　本条例适用于本市市区、县城、镇、工矿区、风景名胜区、文物旅游区的城市市容和环境卫生管理。
直接适用与事项核对
-/
def check_1ea097c8c981_2 : Rule :=
  ⟨none, "本市市区、县城、镇、工矿区、风景名胜区、文物旅游区的城市市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_1ea097c8c981_2 (e : Evidence) :
    review check_1ea097c8c981_2 e = expected check_1ea097c8c981_2 ↔ applies check_1ea097c8c981_2 e :=
  conclusion_iff check_1ea097c8c981_2 e
example : tests check_1ea097c8c981_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二条（节选）　本条例适用于本市城镇规划区内的房屋租赁。
直接适用与事项核对
-/
def check_43c3ff0b4ddb_2 : Rule :=
  ⟨none, "本市城镇规划区内的房屋租赁", .direct, "本条例", false⟩
theorem rule_43c3ff0b4ddb_2 (e : Evidence) :
    review check_43c3ff0b4ddb_2 e = expected check_43c3ff0b4ddb_2 ↔ applies check_43c3ff0b4ddb_2 e :=
  conclusion_iff check_43c3ff0b4ddb_2 e
example : tests check_43c3ff0b4ddb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十八条（节选）　香港、澳门、台湾同胞以及华侨在本市投资兴办的企业参照本条例执行。
参照执行与事项核对
-/
def check_8c883f548e4a_38 : Rule :=
  ⟨none, "香港、澳门、台湾同胞以及华侨在本市投资兴办的企业", .byReference, "本条例执行", false⟩
theorem rule_8c883f548e4a_38 (e : Evidence) :
    review check_8c883f548e4a_38 e = expected check_8c883f548e4a_38 ↔ applies check_8c883f548e4a_38 e :=
  conclusion_iff check_8c883f548e4a_38 e
example : tests check_8c883f548e4a_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第四十三条（节选）　抢险救灾及其他临时性建筑的勘察、设计活动，不适用本条例。
排除适用与事项核对
-/
def check_09679902a487_43 : Rule :=
  ⟨none, "抢险救灾及其他临时性建筑的勘察、设计活动", .exclude, "本条例", false⟩
theorem rule_09679902a487_43 (e : Evidence) :
    review check_09679902a487_43 e = expected check_09679902a487_43 ↔ applies check_09679902a487_43 e :=
  conclusion_iff check_09679902a487_43 e
example : tests check_09679902a487_43 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第三条（节选）　本条例适用于开发区及其所属园区。
直接适用与事项核对
-/
def check_55d766e71e23_3 : Rule :=
  ⟨none, "开发区及其所属园区", .direct, "本条例", false⟩
theorem rule_55d766e71e23_3 (e : Evidence) :
    review check_55d766e71e23_3 e = expected check_55d766e71e23_3 ↔ applies check_55d766e71e23_3 e :=
  conclusion_iff check_55d766e71e23_3 e
example : tests check_55d766e71e23_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文节选
第二条（节选）　本规定适用于授予外国人、华侨和其他市外人士西安市荣誉市民称号。
直接适用与事项核对
-/
def check_890ec2f34624_2 : Rule :=
  ⟨none, "授予外国人、华侨和其他市外人士西安市荣誉市民称号", .direct, "本规定", false⟩
theorem rule_890ec2f34624_2 (e : Evidence) :
    review check_890ec2f34624_2 e = expected check_890ec2f34624_2 ↔ applies check_890ec2f34624_2 e :=
  conclusion_iff check_890ec2f34624_2 e
example : tests check_890ec2f34624_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第三条（节选）　本市流动人口计划生育管理和服务工作适用本条例。
直接适用与事项核对
-/
def check_4c967de3368c_3 : Rule :=
  ⟨none, "本市流动人口计划生育管理和服务工作", .direct, "本条例", false⟩
theorem rule_4c967de3368c_3 (e : Evidence) :
    review check_4c967de3368c_3 e = expected check_4c967de3368c_3 ↔ applies check_4c967de3368c_3 e :=
  conclusion_iff check_4c967de3368c_3 e
example : tests check_4c967de3368c_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第二条（节选）　本条例适用于灞河重点区域内风貌的规划、建设及相关管理活动。
直接适用与事项核对
-/
def check_fb8aa0af7602_2 : Rule :=
  ⟨none, "灞河重点区域内风貌的规划、建设及相关管理活动", .direct, "本条例", false⟩
theorem rule_fb8aa0af7602_2 (e : Evidence) :
    review check_fb8aa0af7602_2 e = expected check_fb8aa0af7602_2 ↔ applies check_fb8aa0af7602_2 e :=
  conclusion_iff check_fb8aa0af7602_2 e
example : tests check_fb8aa0af7602_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第二条（节选）　本市行政区域内燃气的发展规划、设施建设、经营、使用、安全管理等活动，适用本条例。
直接适用与事项核对
-/
def check_4e370f67cd8c_2 : Rule :=
  ⟨some "本市行政区域内", "燃气的发展规划、设施建设、经营、使用、安全管理等活动", .direct, "本条例", false⟩
theorem rule_4e370f67cd8c_2 (e : Evidence) :
    review check_4e370f67cd8c_2 e = expected check_4e370f67cd8c_2 ↔ applies check_4e370f67cd8c_2 e :=
  conclusion_iff check_4e370f67cd8c_2 e
example : tests check_4e370f67cd8c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百一十五条（节选）　业主自行管理或者委托其他管理人管理物业的，参照本条例执行。
参照执行与事项核对
-/
def check_299bd6a0a564_115 : Rule :=
  ⟨none, "业主自行管理或者委托其他管理人管理物业的", .byReference, "本条例执行", false⟩
theorem rule_299bd6a0a564_115 (e : Evidence) :
    review check_299bd6a0a564_115 e = expected check_299bd6a0a564_115 ↔ applies check_299bd6a0a564_115 e :=
  conclusion_iff check_299bd6a0a564_115 e
example : tests check_299bd6a0a564_115 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二条（节选）　本条例适用于本市预算、决算的编制、审查、批准、监督，以及预算的执行和调整。
直接适用与事项核对
-/
def check_e4794d8d1fb3_2 : Rule :=
  ⟨none, "本市预算、决算的编制、审查、批准、监督，以及预算的执行和调整", .direct, "本条例", false⟩
theorem rule_e4794d8d1fb3_2 (e : Evidence) :
    review check_e4794d8d1fb3_2 e = expected check_e4794d8d1fb3_2 ↔ applies check_e4794d8d1fb3_2 e :=
  conclusion_iff check_e4794d8d1fb3_2 e
example : tests check_e4794d8d1fb3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第三十四条（节选）　市属各区、县预算审查监督工作，参照本条例执行。
参照执行与事项核对
-/
def check_e4794d8d1fb3_34 : Rule :=
  ⟨none, "市属各区、县预算审查监督工作", .byReference, "本条例执行", false⟩
theorem rule_e4794d8d1fb3_34 (e : Evidence) :
    review check_e4794d8d1fb3_34 e = expected check_e4794d8d1fb3_34 ↔ applies check_e4794d8d1fb3_34 e :=
  conclusion_iff check_e4794d8d1fb3_34 e
example : tests check_e4794d8d1fb3_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第三条（节选）　黑河引水系统的保护与管理适用本条例。
直接适用与事项核对
-/
def check_f1c3fa3435d7_3 : Rule :=
  ⟨none, "黑河引水系统的保护与管理", .direct, "本条例", false⟩
theorem rule_f1c3fa3435d7_3 (e : Evidence) :
    review check_f1c3fa3435d7_3 e = expected check_f1c3fa3435d7_3 ↔ applies check_f1c3fa3435d7_3 e :=
  conclusion_iff check_f1c3fa3435d7_3 e
example : tests check_f1c3fa3435d7_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
