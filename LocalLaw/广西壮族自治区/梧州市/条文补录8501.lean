import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二条（节选）　本条例适用于本市中心城区城镇开发边界（市本级）范围内城市绿化的规划、建设、保护和管理活动。
直接适用与事项核对
-/
def check_2f3a3e84ee96_2 : Rule :=
  ⟨none, "本市中心城区城镇开发边界（市本级）范围内城市绿化的规划、建设、保护和管理活动", .direct, "本条例", false⟩
theorem rule_2f3a3e84ee96_2 (e : Evidence) :
    review check_2f3a3e84ee96_2 e = expected check_2f3a3e84ee96_2 ↔ applies check_2f3a3e84ee96_2 e :=
  conclusion_iff check_2f3a3e84ee96_2 e
example : tests check_2f3a3e84ee96_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四十八条（节选）　本市城区中不纳入中心城区城镇开发边界（市本级）范围的区域和各县（市）的建制镇规划区范围内城市绿化管理可以参照本条例执行。
可选参照与事项核对
-/
def check_2f3a3e84ee96_48 : Rule :=
  ⟨none, "本市城区中不纳入中心城区城镇开发边界（市本级）范围的区域和各县（市）的建制镇规划区范围内城市绿化管理", .optional, "本条例执行", false⟩
theorem rule_2f3a3e84ee96_48 (e : Evidence) :
    review check_2f3a3e84ee96_48 e = expected check_2f3a3e84ee96_48 ↔ applies check_2f3a3e84ee96_48 e :=
  conclusion_iff check_2f3a3e84ee96_48 e
example : tests check_2f3a3e84ee96_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第二条（节选）　本市城市规划区内停车场的规划、建设、使用和管理适用本条例。
直接适用与事项核对
-/
def check_7425016024ba_2 : Rule :=
  ⟨some "本市城市规划区内", "停车场的规划、建设、使用和管理", .direct, "本条例", false⟩
theorem rule_7425016024ba_2 (e : Evidence) :
    review check_7425016024ba_2 e = expected check_7425016024ba_2 ↔ applies check_7425016024ba_2 e :=
  conclusion_iff check_7425016024ba_2 e
example : tests check_7425016024ba_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《梧州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01665371ea1903f9
原文节选
第三十一条（节选）　本市所辖县（市）人民政府所在地镇规划区内停车场建设和管理可以参照本条例执行。
可选参照与事项核对
-/
def check_7425016024ba_31 : Rule :=
  ⟨none, "本市所辖县（市）人民政府所在地镇规划区内停车场建设和管理", .optional, "本条例执行", false⟩
theorem rule_7425016024ba_31 (e : Evidence) :
    review check_7425016024ba_31 e = expected check_7425016024ba_31 ↔ applies check_7425016024ba_31 e :=
  conclusion_iff check_7425016024ba_31 e
example : tests check_7425016024ba_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
