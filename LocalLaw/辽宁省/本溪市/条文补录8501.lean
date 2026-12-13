import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第二条（节选）　市人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设各方面的重大事项，适用本规定。
直接适用与事项核对
-/
def check_e38eebb4a9e8_2 : Rule :=
  ⟨none, "市人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设各方面的重大事项", .direct, "本规定", false⟩
theorem rule_e38eebb4a9e8_2 (e : Evidence) :
    review check_e38eebb4a9e8_2 e = expected check_e38eebb4a9e8_2 ↔ applies check_e38eebb4a9e8_2 e :=
  conclusion_iff check_e38eebb4a9e8_2 e
example : tests check_e38eebb4a9e8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第三十五条（节选）　本溪满族自治县、桓仁满族自治县可参照本条例执行。
可选参照与事项核对
-/
def check_d01c37a854c2_35 : Rule :=
  ⟨none, "本溪满族自治县、桓仁满族自治县", .optional, "本条例执行", false⟩
theorem rule_d01c37a854c2_35 (e : Evidence) :
    review check_d01c37a854c2_35 e = expected check_d01c37a854c2_35 ↔ applies check_d01c37a854c2_35 e :=
  conclusion_iff check_d01c37a854c2_35 e
example : tests check_d01c37a854c2_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第二条（节选）　市城市规划区国有土地范围内，房产占有、使用、交易、经营及其相关管理活动适用本条例。
直接适用与事项核对
-/
def check_20d1ccc376ad_2 : Rule :=
  ⟨none, "市城市规划区国有土地范围内，房产占有、使用、交易、经营及其相关管理活动", .direct, "本条例", false⟩
theorem rule_20d1ccc376ad_2 (e : Evidence) :
    review check_20d1ccc376ad_2 e = expected check_20d1ccc376ad_2 ↔ applies check_20d1ccc376ad_2 e :=
  conclusion_iff check_20d1ccc376ad_2 e
example : tests check_20d1ccc376ad_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第四十四条（节选）　集体土地范围内，房屋室内装饰装修活动，参照本条例执行。
参照执行与事项核对
-/
def check_41179af19f2f_44 : Rule :=
  ⟨none, "集体土地范围内，房屋室内装饰装修活动", .byReference, "本条例执行", false⟩
theorem rule_41179af19f2f_44 (e : Evidence) :
    review check_41179af19f2f_44 e = expected check_41179af19f2f_44 ↔ applies check_41179af19f2f_44 e :=
  conclusion_iff check_41179af19f2f_44 e
example : tests check_41179af19f2f_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第二条（节选）　本市城市规划区内机动车停车场规划建设和机动车停放管理适用本条例。
直接适用与事项核对
-/
def check_e342a16ff523_2 : Rule :=
  ⟨some "本市城市规划区内", "机动车停车场规划建设和机动车停放管理", .direct, "本条例", false⟩
theorem rule_e342a16ff523_2 (e : Evidence) :
    review check_e342a16ff523_2 e = expected check_e342a16ff523_2 ↔ applies check_e342a16ff523_2 e :=
  conclusion_iff check_e342a16ff523_2 e
example : tests check_e342a16ff523_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第四十三条（节选）　本溪满族自治县、桓仁满族自治县可以参照本条例执行。
可选参照与事项核对
-/
def check_e342a16ff523_43 : Rule :=
  ⟨none, "本溪满族自治县、桓仁满族自治县", .optional, "本条例执行", false⟩
theorem rule_e342a16ff523_43 (e : Evidence) :
    review check_e342a16ff523_43 e = expected check_e342a16ff523_43 ↔ applies check_e342a16ff523_43 e :=
  conclusion_iff check_e342a16ff523_43 e
example : tests check_e342a16ff523_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第二条（节选）　本条例适用于本市城市规划区内绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_ccc165c7283c_2 : Rule :=
  ⟨some "本市城市规划区内", "绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_ccc165c7283c_2 (e : Evidence) :
    review check_ccc165c7283c_2 e = expected check_ccc165c7283c_2 ↔ applies check_ccc165c7283c_2 e :=
  conclusion_iff check_ccc165c7283c_2 e
example : tests check_ccc165c7283c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第三十二条（节选）　本溪满族自治县、桓仁满族自治县，可以参照本条例执行。
可选参照与事项核对
-/
def check_ccc165c7283c_32 : Rule :=
  ⟨none, "本溪满族自治县、桓仁满族自治县", .optional, "本条例执行", false⟩
theorem rule_ccc165c7283c_32 (e : Evidence) :
    review check_ccc165c7283c_32 e = expected check_ccc165c7283c_32 ↔ applies check_ccc165c7283c_32 e :=
  conclusion_iff check_ccc165c7283c_32 e
example : tests check_ccc165c7283c_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第二条（节选）　太子河景区的规划、建设、保护和管理适用本条例。
直接适用与事项核对
-/
def check_a96037fe70b4_2 : Rule :=
  ⟨none, "太子河景区的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_a96037fe70b4_2 (e : Evidence) :
    review check_a96037fe70b4_2 e = expected check_a96037fe70b4_2 ↔ applies check_a96037fe70b4_2 e :=
  conclusion_iff check_a96037fe70b4_2 e
example : tests check_a96037fe70b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第二条（节选）　本行政区域内枫树保护管理和开发利用等活动，适用本条例。
直接适用与事项核对
-/
def check_3a9ad7149e42_2 : Rule :=
  ⟨none, "本行政区域内枫树保护管理和开发利用等活动", .direct, "本条例", false⟩
theorem rule_3a9ad7149e42_2 (e : Evidence) :
    review check_3a9ad7149e42_2 e = expected check_3a9ad7149e42_2 ↔ applies check_3a9ad7149e42_2 e :=
  conclusion_iff check_3a9ad7149e42_2 e
example : tests check_3a9ad7149e42_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第三条（节选）　依法征收、征用或者占用林地致使林地所有权、使用权转移的，不适用本条例。
排除适用与事项核对
-/
def check_f68e13a011d1_3 : Rule :=
  ⟨none, "依法征收、征用或者占用林地致使林地所有权、使用权转移的", .exclude, "本条例", false⟩
theorem rule_f68e13a011d1_3 (e : Evidence) :
    review check_f68e13a011d1_3 e = expected check_f68e13a011d1_3 ↔ applies check_f68e13a011d1_3 e :=
  conclusion_iff check_f68e13a011d1_3 e
example : tests check_f68e13a011d1_3 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二条（节选）　本条例适用于我市行政区域内的机关、团体、企事业单位、其他组织和个人。
直接适用与事项核对
-/
def check_01507dc4aa16_2 : Rule :=
  ⟨none, "我市行政区域内的机关、团体、企事业单位、其他组织和个人", .direct, "本条例", false⟩
theorem rule_01507dc4aa16_2 (e : Evidence) :
    review check_01507dc4aa16_2 e = expected check_01507dc4aa16_2 ↔ applies check_01507dc4aa16_2 e :=
  conclusion_iff check_01507dc4aa16_2 e
example : tests check_01507dc4aa16_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
