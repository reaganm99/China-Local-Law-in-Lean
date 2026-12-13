import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第二条（节选）　本市城市规划区内停车场的规划、建设、使用和管理活动，适用本条例。
直接适用与事项核对
-/
def check_ba7e7447f6be_2 : Rule :=
  ⟨some "本市城市规划区内", "停车场的规划、建设、使用和管理活动", .direct, "本条例", false⟩
theorem rule_ba7e7447f6be_2 (e : Evidence) :
    review check_ba7e7447f6be_2 e = expected check_ba7e7447f6be_2 ↔ applies check_ba7e7447f6be_2 e :=
  conclusion_iff check_ba7e7447f6be_2 e
example : tests check_ba7e7447f6be_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第五十一条（节选）　市人民政府划定并公布的其他实行城市化管理区域、本市所辖县人民政府所在地镇规划区以及旅游景区内停车场的建设和管理参照本条例执行。
参照执行与事项核对
-/
def check_ba7e7447f6be_51 : Rule :=
  ⟨none, "市人民政府划定并公布的其他实行城市化管理区域、本市所辖县人民政府所在地镇规划区以及旅游景区内停车场的建设和管理", .byReference, "本条例执行", false⟩
theorem rule_ba7e7447f6be_51 (e : Evidence) :
    review check_ba7e7447f6be_51 e = expected check_ba7e7447f6be_51 ↔ applies check_ba7e7447f6be_51 e :=
  conclusion_iff check_ba7e7447f6be_51 e
example : tests check_ba7e7447f6be_51 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第五十条（节选）　钟山县、富川瑶族自治县、昭平县县城所在镇规划区的地下管线管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_aff1c7d77bbf_50 : Rule :=
  ⟨none, "钟山县、富川瑶族自治县、昭平县县城所在镇规划区的地下管线管理", .optional, "本条例执行", false⟩
theorem rule_aff1c7d77bbf_50 (e : Evidence) :
    review check_aff1c7d77bbf_50 e = expected check_aff1c7d77bbf_50 ↔ applies check_aff1c7d77bbf_50 e :=
  conclusion_iff check_aff1c7d77bbf_50 e
example : tests check_aff1c7d77bbf_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第三十八条（节选）　本市各县（区）的建制镇规划区范围内城市绿化管理可以参照本条例执行。
可选参照与事项核对
-/
def check_0905b5692c5c_38 : Rule :=
  ⟨none, "本市各县（区）的建制镇规划区范围内城市绿化管理", .optional, "本条例执行", false⟩
theorem rule_0905b5692c5c_38 (e : Evidence) :
    review check_0905b5692c5c_38 e = expected check_0905b5692c5c_38 ↔ applies check_0905b5692c5c_38 e :=
  conclusion_iff check_0905b5692c5c_38 e
example : tests check_0905b5692c5c_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二条（节选）　古镇的规划、保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_ce885d2d1320_2 : Rule :=
  ⟨none, "古镇的规划、保护、管理和利用", .direct, "本条例", false⟩
theorem rule_ce885d2d1320_2 (e : Evidence) :
    review check_ce885d2d1320_2 e = expected check_ce885d2d1320_2 ↔ applies check_ce885d2d1320_2 e :=
  conclusion_iff check_ce885d2d1320_2 e
example : tests check_ce885d2d1320_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
