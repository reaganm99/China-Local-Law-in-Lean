import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯，不适用本规定。
排除适用与事项核对
-/
def check_7de882cb0b8e_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本规定", false⟩
theorem rule_7de882cb0b8e_2 (e : Evidence) :
    review check_7de882cb0b8e_2 e = expected check_7de882cb0b8e_2 ↔ applies check_7de882cb0b8e_2 e :=
  conclusion_iff check_7de882cb0b8e_2 e
example : tests check_7de882cb0b8e_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第二条（节选）　本市市、县（区）城市规划区范围内地下管线的规划、建设、运行维护和档案信息管理等活动，适用本条例。
直接适用与事项核对
-/
def check_d8dcdb765c55_2 : Rule :=
  ⟨none, "本市市、县（区）城市规划区范围内地下管线的规划、建设、运行维护和档案信息管理等活动", .direct, "本条例", false⟩
theorem rule_d8dcdb765c55_2 (e : Evidence) :
    review check_d8dcdb765c55_2 e = expected check_d8dcdb765c55_2 ↔ applies check_d8dcdb765c55_2 e :=
  conclusion_iff check_d8dcdb765c55_2 e
example : tests check_d8dcdb765c55_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第二条（节选）　本市城市建成区内市、县（区）人民政府规定的街道临街建（构）筑物或者临街其他场所、设施的门前三包管理，适用本规定。
直接适用与事项核对
-/
def check_8a5e562fd23f_2 : Rule :=
  ⟨some "本市城市建成区内", "市、县（区）人民政府规定的街道临街建（构）筑物或者临街其他场所、设施的门前三包管理", .direct, "本规定", false⟩
theorem rule_8a5e562fd23f_2 (e : Evidence) :
    review check_8a5e562fd23f_2 e = expected check_8a5e562fd23f_2 ↔ applies check_8a5e562fd23f_2 e :=
  conclusion_iff check_8a5e562fd23f_2 e
example : tests check_8a5e562fd23f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
