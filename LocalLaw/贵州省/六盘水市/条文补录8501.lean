import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第二条（节选）　乌蒙大草原景区的保护、利用和管理适用本条例。
直接适用与事项核对
-/
def check_68ce973a0821_2 : Rule :=
  ⟨none, "乌蒙大草原景区的保护、利用和管理", .direct, "本条例", false⟩
theorem rule_68ce973a0821_2 (e : Evidence) :
    review check_68ce973a0821_2 e = expected check_68ce973a0821_2 ↔ applies check_68ce973a0821_2 e :=
  conclusion_iff check_68ce973a0821_2 e
example : tests check_68ce973a0821_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第二条（节选）　六枝河水资源保护、水污染防治和河道管理等活动适用本条例。
直接适用与事项核对
-/
def check_e150380bf383_2 : Rule :=
  ⟨none, "六枝河水资源保护、水污染防治和河道管理等活动", .direct, "本条例", false⟩
theorem rule_e150380bf383_2 (e : Evidence) :
    review check_e150380bf383_2 e = expected check_e150380bf383_2 ↔ applies check_e150380bf383_2 e :=
  conclusion_iff check_e150380bf383_2 e
example : tests check_e150380bf383_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_d653614b330a_55 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_d653614b330a_55 (e : Evidence) :
    review check_d653614b330a_55 e = expected check_d653614b330a_55 ↔ applies check_d653614b330a_55 e :=
  conclusion_iff check_d653614b330a_55 e
example : tests check_d653614b330a_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第二条（节选）　本条例适用于中心城区规划区内地下综合管廊的规划、建设、运营和维护等活动。
直接适用与事项核对
-/
def check_370a73ff2613_2 : Rule :=
  ⟨none, "中心城区规划区内地下综合管廊的规划、建设、运营和维护等活动", .direct, "本条例", false⟩
theorem rule_370a73ff2613_2 (e : Evidence) :
    review check_370a73ff2613_2 e = expected check_370a73ff2613_2 ↔ applies check_370a73ff2613_2 e :=
  conclusion_iff check_370a73ff2613_2 e
example : tests check_370a73ff2613_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第二条（节选）　本市城市山体保护活动，适用本条例。
直接适用与事项核对
-/
def check_32e302150251_2 : Rule :=
  ⟨none, "本市城市山体保护活动", .direct, "本条例", false⟩
theorem rule_32e302150251_2 (e : Evidence) :
    review check_32e302150251_2 e = expected check_32e302150251_2 ↔ applies check_32e302150251_2 e :=
  conclusion_iff check_32e302150251_2 e
example : tests check_32e302150251_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第二条（节选）　本条例适用于本市城镇区域内以及县级人民政府根据城乡一体化管理需要确定的区域内的生活垃圾源头减量和分类投放、分类收集、分类运输、分类处理以及相关监督管理活动。
直接适用与事项核对
-/
def check_df16c6745c49_2 : Rule :=
  ⟨none, "本市城镇区域内以及县级人民政府根据城乡一体化管理需要确定的区域内的生活垃圾源头减量和分类投放、分类收集、分类运输、分类处理以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_df16c6745c49_2 (e : Evidence) :
    review check_df16c6745c49_2 e = expected check_df16c6745c49_2 ↔ applies check_df16c6745c49_2 e :=
  conclusion_iff check_df16c6745c49_2 e
example : tests check_df16c6745c49_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第四十三条（节选）　街道办事处所辖行政村在城市规划区以外的，其村寨规划管理工作，参照本条例执行。
参照执行与事项核对
-/
def check_772b33a82ed0_43 : Rule :=
  ⟨none, "街道办事处所辖行政村在城市规划区以外的，其村寨规划管理工作", .byReference, "本条例执行", false⟩
theorem rule_772b33a82ed0_43 (e : Evidence) :
    review check_772b33a82ed0_43 e = expected check_772b33a82ed0_43 ↔ applies check_772b33a82ed0_43 e :=
  conclusion_iff check_772b33a82ed0_43 e
example : tests check_772b33a82ed0_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第二条（节选）　水城河水体、两岸绿线范围内滨河绿地及水源地的保护与管理适用本条例。
直接适用与事项核对
-/
def check_39885dfe01e3_2 : Rule :=
  ⟨none, "水城河水体、两岸绿线范围内滨河绿地及水源地的保护与管理", .direct, "本条例", false⟩
theorem rule_39885dfe01e3_2 (e : Evidence) :
    review check_39885dfe01e3_2 e = expected check_39885dfe01e3_2 ↔ applies check_39885dfe01e3_2 e :=
  conclusion_iff check_39885dfe01e3_2 e
example : tests check_39885dfe01e3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
