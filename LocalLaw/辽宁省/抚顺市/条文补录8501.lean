import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第三十八条（节选）　本市行政区域内建制镇可参照本条例执行。
可选参照与事项核对
-/
def check_f03b27fc5762_38 : Rule :=
  ⟨some "本市行政区域内", "建制镇", .optional, "本条例执行", false⟩
theorem rule_f03b27fc5762_38 (e : Evidence) :
    review check_f03b27fc5762_38 e = expected check_f03b27fc5762_38 ↔ applies check_f03b27fc5762_38 e :=
  conclusion_iff check_f03b27fc5762_38 e
example : tests check_f03b27fc5762_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第三十五条（节选）　本行政区域内建制镇参照本条例执行。
参照执行与事项核对
-/
def check_06e405dce61d_35 : Rule :=
  ⟨none, "本行政区域内建制镇", .byReference, "本条例执行", false⟩
theorem rule_06e405dce61d_35 (e : Evidence) :
    review check_06e405dce61d_35 e = expected check_06e405dce61d_35 ↔ applies check_06e405dce61d_35 e :=
  conclusion_iff check_06e405dce61d_35 e
example : tests check_06e405dce61d_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市绿化的规划、建设和管理。
直接适用与事项核对
-/
def check_f6ee7d367eff_2 : Rule :=
  ⟨some "本市城市规划区内", "城市绿化的规划、建设和管理", .direct, "本条例", false⟩
theorem rule_f6ee7d367eff_2 (e : Evidence) :
    review check_f6ee7d367eff_2 e = expected check_f6ee7d367eff_2 ↔ applies check_f6ee7d367eff_2 e :=
  conclusion_iff check_f6ee7d367eff_2 e
example : tests check_f6ee7d367eff_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第二条（节选）　自然人、法人和其他组织在本行政区域内从事技术交易和技术交易服务，适用本条例。
直接适用与事项核对
-/
def check_c890c1d4b3fe_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本行政区域内从事技术交易和技术交易服务", .direct, "本条例", false⟩
theorem rule_c890c1d4b3fe_2 (e : Evidence) :
    review check_c890c1d4b3fe_2 e = expected check_c890c1d4b3fe_2 ↔ applies check_c890c1d4b3fe_2 e :=
  conclusion_iff check_c890c1d4b3fe_2 e
example : tests check_c890c1d4b3fe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第二条（节选）　本市政务数据资源的共享开放及其相关管理活动适用本条例。
直接适用与事项核对
-/
def check_8ba5de0378f8_2 : Rule :=
  ⟨none, "本市政务数据资源的共享开放及其相关管理活动", .direct, "本条例", false⟩
theorem rule_8ba5de0378f8_2 (e : Evidence) :
    review check_8ba5de0378f8_2 e = expected check_8ba5de0378f8_2 ↔ applies check_8ba5de0378f8_2 e :=
  conclusion_iff check_8ba5de0378f8_2 e
example : tests check_8ba5de0378f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第二条（节选）　本市行政规划区内机动车停放行为管理和停车场（位）的规划、建设、设置、使用管理适用本条例。
直接适用与事项核对
-/
def check_6ed75a1ca7b4_2 : Rule :=
  ⟨none, "本市行政规划区内机动车停放行为管理和停车场（位）的规划、建设、设置、使用管理", .direct, "本条例", false⟩
theorem rule_6ed75a1ca7b4_2 (e : Evidence) :
    review check_6ed75a1ca7b4_2 e = expected check_6ed75a1ca7b4_2 ↔ applies check_6ed75a1ca7b4_2 e :=
  conclusion_iff check_6ed75a1ca7b4_2 e
example : tests check_6ed75a1ca7b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第七十一条（节选）　业主共同决定自行管理物业管理区域的，参照本条例执行。
参照执行与事项核对
-/
def check_59f22f234ef8_71 : Rule :=
  ⟨none, "业主共同决定自行管理物业管理区域的", .byReference, "本条例执行", false⟩
theorem rule_59f22f234ef8_71 (e : Evidence) :
    review check_59f22f234ef8_71 e = expected check_59f22f234ef8_71 ↔ applies check_59f22f234ef8_71 e :=
  conclusion_iff check_59f22f234ef8_71 e
example : tests check_59f22f234ef8_71 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第二条（节选）　本条例适用于在本市行政区域内从事矿产资源开发利用、工程建设等影响矿山地质环境的活动。
直接适用与事项核对
-/
def check_c77d50ab62f6_2 : Rule :=
  ⟨some "在本市行政区域内", "从事矿产资源开发利用、工程建设等影响矿山地质环境的活动", .direct, "本条例", false⟩
theorem rule_c77d50ab62f6_2 (e : Evidence) :
    review check_c77d50ab62f6_2 e = expected check_c77d50ab62f6_2 ↔ applies check_c77d50ab62f6_2 e :=
  conclusion_iff check_c77d50ab62f6_2 e
example : tests check_c77d50ab62f6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二条（节选）　凡在本行政区域内的国家机关、社会团体、企业事业单位及个人，均适用本条例。
直接适用与事项核对
-/
def check_1d737ae02982_2 : Rule :=
  ⟨none, "凡在本行政区域内的国家机关、社会团体、企业事业单位及个人", .direct, "本条例", false⟩
theorem rule_1d737ae02982_2 (e : Evidence) :
    review check_1d737ae02982_2 e = expected check_1d737ae02982_2 ↔ applies check_1d737ae02982_2 e :=
  conclusion_iff check_1d737ae02982_2 e
example : tests check_1d737ae02982_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
