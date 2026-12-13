import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第二条（节选）　本市农村地区的生活垃圾、农业生产废弃物和建筑垃圾等农村垃圾的治理活动，适用本条例。
直接适用与事项核对
-/
def check_d37c537ce573_2 : Rule :=
  ⟨none, "本市农村地区的生活垃圾、农业生产废弃物和建筑垃圾等农村垃圾的治理活动", .direct, "本条例", false⟩
theorem rule_d37c537ce573_2 (e : Evidence) :
    review check_d37c537ce573_2 e = expected check_d37c537ce573_2 ↔ applies check_d37c537ce573_2 e :=
  conclusion_iff check_d37c537ce573_2 e
example : tests check_d37c537ce573_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
