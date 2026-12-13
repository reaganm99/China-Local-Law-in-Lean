import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第二条（节选）　本条例适用于本市城市规划区内的城市绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_5ac078019551_2 : Rule :=
  ⟨some "本市城市规划区内", "的城市绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_5ac078019551_2 (e : Evidence) :
    review check_5ac078019551_2 e = expected check_5ac078019551_2 ↔ applies check_5ac078019551_2 e :=
  conclusion_iff check_5ac078019551_2 e
example : tests check_5ac078019551_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文节选
第一条（节选）　本规定适用于本市建成区、县（市）人民政府所在地镇（街道）建成区的机动车停车设施规划、建设、管理活动。
直接适用与事项核对
-/
def check_64764830dd78_1 : Rule :=
  ⟨none, "本市建成区、县（市）人民政府所在地镇（街道）建成区的机动车停车设施规划、建设、管理活动", .direct, "本规定", false⟩
theorem rule_64764830dd78_1 (e : Evidence) :
    review check_64764830dd78_1 e = expected check_64764830dd78_1 ↔ applies check_64764830dd78_1 e :=
  conclusion_iff check_64764830dd78_1 e
example : tests check_64764830dd78_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
