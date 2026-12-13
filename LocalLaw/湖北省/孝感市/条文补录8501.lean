import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二条（节选）　本条例适用于本市城市规划区内停车场的规划、建设、使用和管理。
直接适用与事项核对
-/
def check_eda5b6702c72_2 : Rule :=
  ⟨some "本市城市规划区内", "停车场的规划、建设、使用和管理", .direct, "本条例", false⟩
theorem rule_eda5b6702c72_2 (e : Evidence) :
    review check_eda5b6702c72_2 e = expected check_eda5b6702c72_2 ↔ applies check_eda5b6702c72_2 e :=
  conclusion_iff check_eda5b6702c72_2 e
example : tests check_eda5b6702c72_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二条（节选）　本条例适用于本市城市规划区内的城市综合管理。
直接适用与事项核对
-/
def check_43dd72750018_2 : Rule :=
  ⟨some "本市城市规划区内", "的城市综合管理", .direct, "本条例", false⟩
theorem rule_43dd72750018_2 (e : Evidence) :
    review check_43dd72750018_2 e = expected check_43dd72750018_2 ↔ applies check_43dd72750018_2 e :=
  conclusion_iff check_43dd72750018_2 e
example : tests check_43dd72750018_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_9a0586dae762_2 : Rule :=
  ⟨some "本市城市规划区内", "城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_9a0586dae762_2 (e : Evidence) :
    review check_9a0586dae762_2 e = expected check_9a0586dae762_2 ↔ applies check_9a0586dae762_2 e :=
  conclusion_iff check_9a0586dae762_2 e
example : tests check_9a0586dae762_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
