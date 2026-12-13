import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第四十四条（节选）　带有绿地性质、供公众游憩娱乐、运动健身的广场参照本条例执行。
参照执行与事项核对
-/
def check_ad63e44c3c02_44 : Rule :=
  ⟨none, "带有绿地性质、供公众游憩娱乐、运动健身的广场", .byReference, "本条例执行", false⟩
theorem rule_ad63e44c3c02_44 (e : Evidence) :
    review check_ad63e44c3c02_44 e = expected check_ad63e44c3c02_44 ↔ applies check_ad63e44c3c02_44 e :=
  conclusion_iff check_ad63e44c3c02_44 e
example : tests check_ad63e44c3c02_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二条（节选）　本条例适用于本市城镇规划区内城镇绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_1f22c159645e_2 : Rule :=
  ⟨none, "本市城镇规划区内城镇绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_1f22c159645e_2 (e : Evidence) :
    review check_1f22c159645e_2 e = expected check_1f22c159645e_2 ↔ applies check_1f22c159645e_2 e :=
  conclusion_iff check_1f22c159645e_2 e
example : tests check_1f22c159645e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二条（节选）　本条例适用于市区建成区、县人民政府所在地镇建成区以及其他实行城市化管理区域的市容治理活动。
直接适用与事项核对
-/
def check_14f988fc7124_2 : Rule :=
  ⟨none, "市区建成区、县人民政府所在地镇建成区以及其他实行城市化管理区域的市容治理活动", .direct, "本条例", false⟩
theorem rule_14f988fc7124_2 (e : Evidence) :
    review check_14f988fc7124_2 e = expected check_14f988fc7124_2 ↔ applies check_14f988fc7124_2 e :=
  conclusion_iff check_14f988fc7124_2 e
example : tests check_14f988fc7124_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第四十三条（节选）　实行城市化管理区域之外的镇建成区的容貌治理活动可以参照本条例执行。
可选参照与事项核对
-/
def check_14f988fc7124_43 : Rule :=
  ⟨none, "实行城市化管理区域之外的镇建成区的容貌治理活动", .optional, "本条例执行", false⟩
theorem rule_14f988fc7124_43 (e : Evidence) :
    review check_14f988fc7124_43 e = expected check_14f988fc7124_43 ↔ applies check_14f988fc7124_43 e :=
  conclusion_iff check_14f988fc7124_43 e
example : tests check_14f988fc7124_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
