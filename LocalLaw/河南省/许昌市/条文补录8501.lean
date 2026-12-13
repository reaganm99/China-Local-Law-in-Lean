import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第二条（节选）　本条例适用于本市市区建成区和各县（市）、区实行城市化管理的区域。
直接适用与事项核对
-/
def check_9835f3a0e0aa_2 : Rule :=
  ⟨none, "本市市区建成区和各县（市）、区实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_9835f3a0e0aa_2 (e : Evidence) :
    review check_9835f3a0e0aa_2 e = expected check_9835f3a0e0aa_2 ↔ applies check_9835f3a0e0aa_2 e :=
  conclusion_iff check_9835f3a0e0aa_2 e
example : tests check_9835f3a0e0aa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第二条（节选）　本市城市化管理区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_8a509f1694d2_2 : Rule :=
  ⟨none, "本市城市化管理区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理", .direct, "本条例", false⟩
theorem rule_8a509f1694d2_2 (e : Evidence) :
    review check_8a509f1694d2_2 e = expected check_8a509f1694d2_2 ↔ applies check_8a509f1694d2_2 e :=
  conclusion_iff check_8a509f1694d2_2 e
example : tests check_8a509f1694d2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第二条（节选）　本条例适用于本市城市规划区、县（市）人民政府所在地规划区内绿化的规划、建设、保护与管理。
直接适用与事项核对
-/
def check_a4212af67cb9_2 : Rule :=
  ⟨none, "本市城市规划区、县（市）人民政府所在地规划区内绿化的规划、建设、保护与管理", .direct, "本条例", false⟩
theorem rule_a4212af67cb9_2 (e : Evidence) :
    review check_a4212af67cb9_2 e = expected check_a4212af67cb9_2 ↔ applies check_a4212af67cb9_2 e :=
  conclusion_iff check_a4212af67cb9_2 e
example : tests check_a4212af67cb9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第二条（节选）　本市中心城区内餐厨垃圾的产生、投放、收集、运输、处理等活动及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_00fb21695229_2 : Rule :=
  ⟨some "本市中心城区内", "餐厨垃圾的产生、投放、收集、运输、处理等活动及其监督管理", .direct, "本条例", false⟩
theorem rule_00fb21695229_2 (e : Evidence) :
    review check_00fb21695229_2 e = expected check_00fb21695229_2 ↔ applies check_00fb21695229_2 e :=
  conclusion_iff check_00fb21695229_2 e
example : tests check_00fb21695229_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
