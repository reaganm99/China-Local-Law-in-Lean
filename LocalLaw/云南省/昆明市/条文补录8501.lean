import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二条（节选）　本市历史文化名城的规划、保护、管理和利用适用本条例。
直接适用与事项核对
-/
def check_1fb030bb8a9d_2 : Rule :=
  ⟨none, "本市历史文化名城的规划、保护、管理和利用", .direct, "本条例", false⟩
theorem rule_1fb030bb8a9d_2 (e : Evidence) :
    review check_1fb030bb8a9d_2 e = expected check_1fb030bb8a9d_2 ↔ applies check_1fb030bb8a9d_2 e :=
  conclusion_iff check_1fb030bb8a9d_2 e
example : tests check_1fb030bb8a9d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二条（节选）　本市发展规划的编制、实施和相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_849a9b82c6da_2 : Rule :=
  ⟨none, "本市发展规划的编制、实施和相关管理活动", .direct, "本条例", false⟩
theorem rule_849a9b82c6da_2 (e : Evidence) :
    review check_849a9b82c6da_2 e = expected check_849a9b82c6da_2 ↔ applies check_849a9b82c6da_2 e :=
  conclusion_iff check_849a9b82c6da_2 e
example : tests check_849a9b82c6da_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第二条（节选）　本市城市地下管线的规划、建设、维护和信息的管理，适用本条例。
直接适用与事项核对
-/
def check_7ada2b8e38d2_2 : Rule :=
  ⟨none, "本市城市地下管线的规划、建设、维护和信息的管理", .direct, "本条例", false⟩
theorem rule_7ada2b8e38d2_2 (e : Evidence) :
    review check_7ada2b8e38d2_2 e = expected check_7ada2b8e38d2_2 ↔ applies check_7ada2b8e38d2_2 e :=
  conclusion_iff check_7ada2b8e38d2_2 e
example : tests check_7ada2b8e38d2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第二条（节选）　本条例适用于本市城市规划建成区和市人民政府确定实行城市化管理的其他区域。
直接适用与事项核对
-/
def check_b2c1eed80d09_2 : Rule :=
  ⟨none, "本市城市规划建成区和市人民政府确定实行城市化管理的其他区域", .direct, "本条例", false⟩
theorem rule_b2c1eed80d09_2 (e : Evidence) :
    review check_b2c1eed80d09_2 e = expected check_b2c1eed80d09_2 ↔ applies check_b2c1eed80d09_2 e :=
  conclusion_iff check_b2c1eed80d09_2 e
example : tests check_b2c1eed80d09_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第二条（节选）　本市城市规划区范围内的城市公共供水企业，使用城市公共供水和自建设施供水的单位和个人，适用本条例。
直接适用与事项核对
-/
def check_07a174633bef_2 : Rule :=
  ⟨none, "本市城市规划区范围内的城市公共供水企业，使用城市公共供水和自建设施供水的单位和个人", .direct, "本条例", false⟩
theorem rule_07a174633bef_2 (e : Evidence) :
    review check_07a174633bef_2 e = expected check_07a174633bef_2 ↔ applies check_07a174633bef_2 e :=
  conclusion_iff check_07a174633bef_2 e
example : tests check_07a174633bef_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第三条（节选）　本市城市道路的规划、建设、维护和路政管理适用本条例。
直接适用与事项核对
-/
def check_683f3652a228_3 : Rule :=
  ⟨none, "本市城市道路的规划、建设、维护和路政管理", .direct, "本条例", false⟩
theorem rule_683f3652a228_3 (e : Evidence) :
    review check_683f3652a228_3 e = expected check_683f3652a228_3 ↔ applies check_683f3652a228_3 e :=
  conclusion_iff check_683f3652a228_3 e
example : tests check_683f3652a228_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二条（节选）　本条例适用于本市城市、镇规划区范围内的绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_9068056a7dfd_2 : Rule :=
  ⟨none, "本市城市、镇规划区范围内的绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_9068056a7dfd_2 (e : Evidence) :
    review check_9068056a7dfd_2 e = expected check_9068056a7dfd_2 ↔ applies check_9068056a7dfd_2 e :=
  conclusion_iff check_9068056a7dfd_2 e
example : tests check_9068056a7dfd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二十五条（节选）　本市产业工会劳动法律监督工作，参照本条例执行。
参照执行与事项核对
-/
def check_34dc228e38ec_25 : Rule :=
  ⟨none, "本市产业工会劳动法律监督工作", .byReference, "本条例执行", false⟩
theorem rule_34dc228e38ec_25 (e : Evidence) :
    review check_34dc228e38ec_25 e = expected check_34dc228e38ec_25 ↔ applies check_34dc228e38ec_25 e :=
  conclusion_iff check_34dc228e38ec_25 e
example : tests check_34dc228e38ec_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第二条（节选）　本市区域性国际中心城市建设的工作，适用本条例。
直接适用与事项核对
-/
def check_fde551179e24_2 : Rule :=
  ⟨none, "本市区域性国际中心城市建设的工作", .direct, "本条例", false⟩
theorem rule_fde551179e24_2 (e : Evidence) :
    review check_fde551179e24_2 e = expected check_fde551179e24_2 ↔ applies check_fde551179e24_2 e :=
  conclusion_iff check_fde551179e24_2 e
example : tests check_fde551179e24_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第二十三条（节选）　未完成农村集体产权改制的社区居民委员会、居民小组的政务、财务、事务等事项公开，参照本条例执行。
参照执行与事项核对
-/
def check_b486ba50a4e7_23 : Rule :=
  ⟨none, "未完成农村集体产权改制的社区居民委员会、居民小组的政务、财务、事务等事项公开", .byReference, "本条例执行", false⟩
theorem rule_b486ba50a4e7_23 (e : Evidence) :
    review check_b486ba50a4e7_23 e = expected check_b486ba50a4e7_23 ↔ applies check_b486ba50a4e7_23 e :=
  conclusion_iff check_b486ba50a4e7_23 e
example : tests check_b486ba50a4e7_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第三十八条（节选）　宝象河水库、大河水库、柴河水库水源的保护，可参照本条例执行。
可选参照与事项核对
-/
def check_846d07661d62_38 : Rule :=
  ⟨none, "宝象河水库、大河水库、柴河水库水源的保护", .optional, "本条例执行", false⟩
theorem rule_846d07661d62_38 (e : Evidence) :
    review check_846d07661d62_38 e = expected check_846d07661d62_38 ↔ applies check_846d07661d62_38 e :=
  conclusion_iff check_846d07661d62_38 e
example : tests check_846d07661d62_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二条（节选）　本市民营经济发展促进工作适用本条例。
直接适用与事项核对
-/
def check_f4e1f81339bd_2 : Rule :=
  ⟨none, "本市民营经济发展促进工作", .direct, "本条例", false⟩
theorem rule_f4e1f81339bd_2 (e : Evidence) :
    review check_f4e1f81339bd_2 e = expected check_f4e1f81339bd_2 ↔ applies check_f4e1f81339bd_2 e :=
  conclusion_iff check_f4e1f81339bd_2 e
example : tests check_f4e1f81339bd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第二条（节选）　本条例适用于石寨山大遗址考古发掘、文物保护、科学研究、传承利用、环境保护等活动。
直接适用与事项核对
-/
def check_f78206499c73_2 : Rule :=
  ⟨none, "石寨山大遗址考古发掘、文物保护、科学研究、传承利用、环境保护等活动", .direct, "本条例", false⟩
theorem rule_f78206499c73_2 (e : Evidence) :
    review check_f78206499c73_2 e = expected check_f78206499c73_2 ↔ applies check_f78206499c73_2 e :=
  conclusion_iff check_f78206499c73_2 e
example : tests check_f78206499c73_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
