import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二条（节选）　本市城市规划区范围内的市容和环境卫生监督管理工作，适用本条例。
直接适用与事项核对
-/
def check_049b5ff1637b_2 : Rule :=
  ⟨none, "本市城市规划区范围内的市容和环境卫生监督管理工作", .direct, "本条例", false⟩
theorem rule_049b5ff1637b_2 (e : Evidence) :
    review check_049b5ff1637b_2 e = expected check_049b5ff1637b_2 ↔ applies check_049b5ff1637b_2 e :=
  conclusion_iff check_049b5ff1637b_2 e
example : tests check_049b5ff1637b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第五十二条（节选）　市、县（区）人民政府确定的其他实行城市管理区域的市容和环境卫生管理活动可以参照本条例执行。
可选参照与事项核对
-/
def check_049b5ff1637b_52 : Rule :=
  ⟨none, "市、县（区）人民政府确定的其他实行城市管理区域的市容和环境卫生管理活动", .optional, "本条例执行", false⟩
theorem rule_049b5ff1637b_52 (e : Evidence) :
    review check_049b5ff1637b_52 e = expected check_049b5ff1637b_52 ↔ applies check_049b5ff1637b_52 e :=
  conclusion_iff check_049b5ff1637b_52 e
example : tests check_049b5ff1637b_52 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
