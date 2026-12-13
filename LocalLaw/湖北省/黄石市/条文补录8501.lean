import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二条（节选）　本条例适用于本市城市建成区、县人民政府所在地镇建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的其他区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_87aa5a181f3a_2 : Rule :=
  ⟨none, "本市城市建成区、县人民政府所在地镇建成区以及市、县（市、区）人民政府划定并公布实行城市化管理的其他区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_87aa5a181f3a_2 (e : Evidence) :
    review check_87aa5a181f3a_2 e = expected check_87aa5a181f3a_2 ↔ applies check_87aa5a181f3a_2 e :=
  conclusion_iff check_87aa5a181f3a_2 e
example : tests check_87aa5a181f3a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
