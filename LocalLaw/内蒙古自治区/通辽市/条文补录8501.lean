import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第二条（节选）　本条例适用于本市行政区域住宅小区建设用地范围边界内公共休闲场地的用电设施规划、建设、使用、维护及用电安全应急处置、监督管理等活动。
直接适用与事项核对
-/
def check_e446fce4b36b_2 : Rule :=
  ⟨none, "本市行政区域住宅小区建设用地范围边界内公共休闲场地的用电设施规划、建设、使用、维护及用电安全应急处置、监督管理等活动", .direct, "本条例", false⟩
theorem rule_e446fce4b36b_2 (e : Evidence) :
    review check_e446fce4b36b_2 e = expected check_e446fce4b36b_2 ↔ applies check_e446fce4b36b_2 e :=
  conclusion_iff check_e446fce4b36b_2 e
example : tests check_e446fce4b36b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
