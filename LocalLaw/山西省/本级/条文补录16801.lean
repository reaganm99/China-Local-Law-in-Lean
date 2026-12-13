import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二条（节选）　本办法适用于省人民代表大会常务委员会（以下简称常务委员会）决定任免、任免、批准任免地方国家机关工作人员，接受地方国家机关工作人员的辞职，以及决定撤销、撤换、批准罢免地方国家机关工作人员的职务。
独立分句的直接适用与事项核对
-/
def check_8e9e37f1adf5_2 : Rule :=
  ⟨none, "省人民代表大会常务委员会（以下简称常务委员会）决定任免、任免、批准任免地方国家机关工作人员，接受地方国家机关工作人员的辞职，以及决定撤销、撤换、批准罢免地方国家机关工作人员的职务", .direct, "本办法", false⟩
theorem rule_8e9e37f1adf5_2 (e : Evidence) :
    review check_8e9e37f1adf5_2 e = expected check_8e9e37f1adf5_2 ↔ applies check_8e9e37f1adf5_2 e :=
  conclusion_iff check_8e9e37f1adf5_2 e
example : tests check_8e9e37f1adf5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第二条（节选）　本省县域医疗卫生一体化过程中的整合优化、服务提升、支持保障、监督管理等活动，适用本办法。
独立分句的直接适用与事项核对
-/
def check_1f56b77b9fd0_2 : Rule :=
  ⟨none, "本省县域医疗卫生一体化过程中的整合优化、服务提升、支持保障、监督管理等活动", .direct, "本办法", false⟩
theorem rule_1f56b77b9fd0_2 (e : Evidence) :
    review check_1f56b77b9fd0_2 e = expected check_1f56b77b9fd0_2 ↔ applies check_1f56b77b9fd0_2 e :=
  conclusion_iff check_1f56b77b9fd0_2 e
example : tests check_1f56b77b9fd0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第二条（节选）　本办法适用于常务委员会对人民法院、人民检察院以及人民政府公安、国家安全、司法行政等机关（以下统称司法机关）司法工作的监督。
独立分句的直接适用与事项核对
-/
def check_2645c4bd67ee_2 : Rule :=
  ⟨none, "常务委员会对人民法院、人民检察院以及人民政府公安、国家安全、司法行政等机关（以下统称司法机关）司法工作的监督", .direct, "本办法", false⟩
theorem rule_2645c4bd67ee_2 (e : Evidence) :
    review check_2645c4bd67ee_2 e = expected check_2645c4bd67ee_2 ↔ applies check_2645c4bd67ee_2 e :=
  conclusion_iff check_2645c4bd67ee_2 e
example : tests check_2645c4bd67ee_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第二条（节选）　本条例适用于本省行政区域内的气象灾害防御活动。
独立分句的直接适用与事项核对
-/
def check_19e7972f0834_2 : Rule :=
  ⟨some "本省行政区域内", "的气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_19e7972f0834_2 (e : Evidence) :
    review check_19e7972f0834_2 e = expected check_19e7972f0834_2 ↔ applies check_19e7972f0834_2 e :=
  conclusion_iff check_19e7972f0834_2 e
example : tests check_19e7972f0834_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第二条（节选）　本省行政区域内警务辅助人员招聘使用、权益保障、监督管理等适用本条例。
独立分句的直接适用与事项核对
-/
def check_ffd170fc038b_2 : Rule :=
  ⟨some "本省行政区域内", "警务辅助人员招聘使用、权益保障、监督管理等", .direct, "本条例", false⟩
theorem rule_ffd170fc038b_2 (e : Evidence) :
    review check_ffd170fc038b_2 e = expected check_ffd170fc038b_2 ↔ applies check_ffd170fc038b_2 e :=
  conclusion_iff check_ffd170fc038b_2 e
example : tests check_ffd170fc038b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第三十二条（节选）　审判机关、检察机关、司法行政部门警务辅助人员的招聘、保障、管理和监督，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_ffd170fc038b_32 : Rule :=
  ⟨none, "审判机关、检察机关、司法行政部门警务辅助人员的招聘、保障、管理和监督", .byReference, "本条例执行", false⟩
theorem rule_ffd170fc038b_32 (e : Evidence) :
    review check_ffd170fc038b_32 e = expected check_ffd170fc038b_32 ↔ applies check_ffd170fc038b_32 e :=
  conclusion_iff check_ffd170fc038b_32 e
example : tests check_ffd170fc038b_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
