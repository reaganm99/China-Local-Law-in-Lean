import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二条（节选）　本条例适用于省人民代表大会及其常务委员会制定、修改、废止和解释法规，省人民代表大会常务委员会批准设区的市的法规等立法活动。
独立分句的直接适用与事项核对
-/
def check_f6f074ff7291_2 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会制定、修改、废止和解释法规，省人民代表大会常务委员会批准设区的市的法规等立法活动", .direct, "本条例", false⟩
theorem rule_f6f074ff7291_2 (e : Evidence) :
    review check_f6f074ff7291_2 e = expected check_f6f074ff7291_2 ↔ applies check_f6f074ff7291_2 e :=
  conclusion_iff check_f6f074ff7291_2 e
example : tests check_f6f074ff7291_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十九条（节选）　受理和保护公民对集体经济组织工作人员或者其他经手、管理公共财物的人员违纪、违法和犯罪行为的举报，适用本条例。
独立分句的直接适用与事项核对
-/
def check_16e73e429b23_19 : Rule :=
  ⟨none, "受理和保护公民对集体经济组织工作人员或者其他经手、管理公共财物的人员违纪、违法和犯罪行为的举报", .direct, "本条例", false⟩
theorem rule_16e73e429b23_19 (e : Evidence) :
    review check_16e73e429b23_19 e = expected check_16e73e429b23_19 ↔ applies check_16e73e429b23_19 e :=
  conclusion_iff check_16e73e429b23_19 e
example : tests check_16e73e429b23_19 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二条（节选）　本条例适用于本省行政区域内农产品生产、经营及管理活动。
独立分句的直接适用与事项核对
-/
def check_a962fe5dc407_2 : Rule :=
  ⟨some "本省行政区域内", "农产品生产、经营及管理活动", .direct, "本条例", false⟩
theorem rule_a962fe5dc407_2 (e : Evidence) :
    review check_a962fe5dc407_2 e = expected check_a962fe5dc407_2 ↔ applies check_a962fe5dc407_2 e :=
  conclusion_iff check_a962fe5dc407_2 e
example : tests check_a962fe5dc407_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第二条（节选）　本条例适用于本省行政区域内城镇燃气事业发展的规划建设与应急保障、经营服务、使用、安全事故预防与处理及其管理活动。
独立分句的直接适用与事项核对
-/
def check_5a97323663a8_2 : Rule :=
  ⟨some "本省行政区域内", "城镇燃气事业发展的规划建设与应急保障、经营服务、使用、安全事故预防与处理及其管理活动", .direct, "本条例", false⟩
theorem rule_5a97323663a8_2 (e : Evidence) :
    review check_5a97323663a8_2 e = expected check_5a97323663a8_2 ↔ applies check_5a97323663a8_2 e :=
  conclusion_iff check_5a97323663a8_2 e
example : tests check_5a97323663a8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第二条（节选）　本办法适用于本省行政区域内航道的规划、建设、养护、保护以及相关监督管理活动；
独立分句的直接适用与事项核对
-/
def check_b3248b2e4633_2 : Rule :=
  ⟨some "本省行政区域内", "航道的规划、建设、养护、保护以及相关监督管理活动", .direct, "本办法", false⟩
theorem rule_b3248b2e4633_2 (e : Evidence) :
    review check_b3248b2e4633_2 e = expected check_b3248b2e4633_2 ↔ applies check_b3248b2e4633_2 e :=
  conclusion_iff check_b3248b2e4633_2 e
example : tests check_b3248b2e4633_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二条（节选）　本办法适用于本省行政区域内野生动物保护、猎捕、人工繁育和利用及其监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_ef072dd92fd9_2 : Rule :=
  ⟨some "本省行政区域内", "野生动物保护、猎捕、人工繁育和利用及其监督管理等活动", .direct, "本办法", false⟩
theorem rule_ef072dd92fd9_2 (e : Evidence) :
    review check_ef072dd92fd9_2 e = expected check_ef072dd92fd9_2 ↔ applies check_ef072dd92fd9_2 e :=
  conclusion_iff check_ef072dd92fd9_2 e
example : tests check_ef072dd92fd9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第三十四条（节选）　国家没有规定的，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_49976b2cb930_34 : Rule :=
  ⟨none, "国家没有规定的", .byReference, "本条例执行", false⟩
theorem rule_49976b2cb930_34 (e : Evidence) :
    review check_49976b2cb930_34 e = expected check_49976b2cb930_34 ↔ applies check_49976b2cb930_34 e :=
  conclusion_iff check_49976b2cb930_34 e
example : tests check_49976b2cb930_34 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二条（节选）　本条例适用于本省行政区域内平时征兵工作。
独立分句的直接适用与事项核对
-/
def check_57076d6f3e8a_2 : Rule :=
  ⟨some "本省行政区域内", "平时征兵工作", .direct, "本条例", false⟩
theorem rule_57076d6f3e8a_2 (e : Evidence) :
    review check_57076d6f3e8a_2 e = expected check_57076d6f3e8a_2 ↔ applies check_57076d6f3e8a_2 e :=
  conclusion_iff check_57076d6f3e8a_2 e
example : tests check_57076d6f3e8a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二条（节选）　本条例适用于本省县级以上人民代表大会及其常务委员会，以及乡、民族乡、镇（以下简称乡镇）人民代表大会对预算的审查监督。
独立分句的直接适用与事项核对
-/
def check_b59635758246_2 : Rule :=
  ⟨none, "本省县级以上人民代表大会及其常务委员会，以及乡、民族乡、镇（以下简称乡镇）人民代表大会对预算的审查监督", .direct, "本条例", false⟩
theorem rule_b59635758246_2 (e : Evidence) :
    review check_b59635758246_2 e = expected check_b59635758246_2 ↔ applies check_b59635758246_2 e :=
  conclusion_iff check_b59635758246_2 e
example : tests check_b59635758246_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
