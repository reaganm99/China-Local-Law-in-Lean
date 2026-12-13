import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三条（节选）　依法经工商行政管理部门核准登记从事生产、经营活动的非公有制经济组织及其从业人员，适用本条例。
直接适用与事项核对
-/
def check_00995239f6f3_3 : Rule :=
  ⟨none, "依法经工商行政管理部门核准登记从事生产、经营活动的非公有制经济组织及其从业人员", .direct, "本条例", false⟩
theorem rule_00995239f6f3_3 (e : Evidence) :
    review check_00995239f6f3_3 e = expected check_00995239f6f3_3 ↔ applies check_00995239f6f3_3 e :=
  conclusion_iff check_00995239f6f3_3 e
example : tests check_00995239f6f3_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第二十条（节选）　国家级（银川）经济技术开发区、宁东能源化工基地的公共消火栓的建设、维护和管理参照本条例执行。
参照执行与事项核对
-/
def check_4396f13557cf_20 : Rule :=
  ⟨none, "国家级（银川）经济技术开发区、宁东能源化工基地的公共消火栓的建设、维护和管理", .byReference, "本条例执行", false⟩
theorem rule_4396f13557cf_20 (e : Evidence) :
    review check_4396f13557cf_20 e = expected check_4396f13557cf_20 ↔ applies check_4396f13557cf_20 e :=
  conclusion_iff check_4396f13557cf_20 e
example : tests check_4396f13557cf_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二条（节选）　银川历史文化名城的规划、保护、利用等活动，适用本条例。
直接适用与事项核对
-/
def check_c0619fd4103b_2 : Rule :=
  ⟨none, "银川历史文化名城的规划、保护、利用等活动", .direct, "本条例", false⟩
theorem rule_c0619fd4103b_2 (e : Evidence) :
    review check_c0619fd4103b_2 e = expected check_c0619fd4103b_2 ↔ applies check_c0619fd4103b_2 e :=
  conclusion_iff check_c0619fd4103b_2 e
example : tests check_c0619fd4103b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第二条（节选）　本市地下管线的规划、建设、维护及其信息档案管理，适用本条例。
直接适用与事项核对
-/
def check_42b2fb308f78_2 : Rule :=
  ⟨none, "本市地下管线的规划、建设、维护及其信息档案管理", .direct, "本条例", false⟩
theorem rule_42b2fb308f78_2 (e : Evidence) :
    review check_42b2fb308f78_2 e = expected check_42b2fb308f78_2 ↔ applies check_42b2fb308f78_2 e :=
  conclusion_iff check_42b2fb308f78_2 e
example : tests check_42b2fb308f78_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第二条（节选）　从事城市供水和使用城市供水以及节水活动，适用本条例。
直接适用与事项核对
-/
def check_148f56f02fb0_2 : Rule :=
  ⟨none, "从事城市供水和使用城市供水以及节水活动", .direct, "本条例", false⟩
theorem rule_148f56f02fb0_2 (e : Evidence) :
    review check_148f56f02fb0_2 e = expected check_148f56f02fb0_2 ↔ applies check_148f56f02fb0_2 e :=
  conclusion_iff check_148f56f02fb0_2 e
example : tests check_148f56f02fb0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第三条（节选）　本条例适用于本市出租汽车的经营、营运服务、承租和行业管理。
直接适用与事项核对
-/
def check_c8cff48f3701_3 : Rule :=
  ⟨none, "本市出租汽车的经营、营运服务、承租和行业管理", .direct, "本条例", false⟩
theorem rule_c8cff48f3701_3 (e : Evidence) :
    review check_c8cff48f3701_3 e = expected check_c8cff48f3701_3 ↔ applies check_c8cff48f3701_3 e :=
  conclusion_iff check_c8cff48f3701_3 e
example : tests check_c8cff48f3701_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第四十五条（节选）　在本市规划区以外的国有土地上从事房地产开发经营活动的，参照本条例办理。
参照执行与事项核对
-/
def check_1b968d79ad37_45 : Rule :=
  ⟨none, "在本市规划区以外的国有土地上从事房地产开发经营活动的", .byReference, "本条例办理", false⟩
theorem rule_1b968d79ad37_45 (e : Evidence) :
    review check_1b968d79ad37_45 e = expected check_1b968d79ad37_45 ↔ applies check_1b968d79ad37_45 e :=
  conclusion_iff check_1b968d79ad37_45 e
example : tests check_1b968d79ad37_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第二条（节选）　本条例适用于户外广告设施设置的规划、管理以及相关活动。
直接适用与事项核对
-/
def check_eb1a1ed4a351_2 : Rule :=
  ⟨none, "户外广告设施设置的规划、管理以及相关活动", .direct, "本条例", false⟩
theorem rule_eb1a1ed4a351_2 (e : Evidence) :
    review check_eb1a1ed4a351_2 e = expected check_eb1a1ed4a351_2 ↔ applies check_eb1a1ed4a351_2 e :=
  conclusion_iff check_eb1a1ed4a351_2 e
example : tests check_eb1a1ed4a351_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第二条（节选）　公共租赁住房、直管公房、廉租住房，不适用本条例。
排除适用与事项核对
-/
def check_a5bef903a226_2 : Rule :=
  ⟨none, "公共租赁住房、直管公房、廉租住房", .exclude, "本条例", false⟩
theorem rule_a5bef903a226_2 (e : Evidence) :
    review check_a5bef903a226_2 e = expected check_a5bef903a226_2 ↔ applies check_a5bef903a226_2 e :=
  conclusion_iff check_a5bef903a226_2 e
example : tests check_a5bef903a226_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第二条（节选）　本条例适用于在本市行政区域内行驶、作业的机动车排气污染防治。
直接适用与事项核对
-/
def check_ea280a278b33_2 : Rule :=
  ⟨some "在本市行政区域内", "行驶、作业的机动车排气污染防治", .direct, "本条例", false⟩
theorem rule_ea280a278b33_2 (e : Evidence) :
    review check_ea280a278b33_2 e = expected check_ea280a278b33_2 ↔ applies check_ea280a278b33_2 e :=
  conclusion_iff check_ea280a278b33_2 e
example : tests check_ea280a278b33_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第二条（节选）　本条例适用于银川市行政区域内的物业管理活动。
直接适用与事项核对
-/
def check_c722dd296872_2 : Rule :=
  ⟨none, "银川市行政区域内的物业管理活动", .direct, "本条例", false⟩
theorem rule_c722dd296872_2 (e : Evidence) :
    review check_c722dd296872_2 e = expected check_c722dd296872_2 ↔ applies check_c722dd296872_2 e :=
  conclusion_iff check_c722dd296872_2 e
example : tests check_c722dd296872_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十八条（节选）　本市境内其他地区分布的岩画的保护，参照本条例执行。
参照执行与事项核对
-/
def check_00cc04e32c86_28 : Rule :=
  ⟨none, "本市境内其他地区分布的岩画的保护", .byReference, "本条例执行", false⟩
theorem rule_00cc04e32c86_28 (e : Evidence) :
    review check_00cc04e32c86_28 e = expected check_00cc04e32c86_28 ↔ applies check_00cc04e32c86_28 e :=
  conclusion_iff check_00cc04e32c86_28 e
example : tests check_00cc04e32c86_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第二条（节选）　本市范围内餐厨垃圾的收集、运输、处置及其相关的管理活动适用本条例。
直接适用与事项核对
-/
def check_9ae426393193_2 : Rule :=
  ⟨none, "本市范围内餐厨垃圾的收集、运输、处置及其相关的管理活动", .direct, "本条例", false⟩
theorem rule_9ae426393193_2 (e : Evidence) :
    review check_9ae426393193_2 e = expected check_9ae426393193_2 ↔ applies check_9ae426393193_2 e :=
  conclusion_iff check_9ae426393193_2 e
example : tests check_9ae426393193_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
