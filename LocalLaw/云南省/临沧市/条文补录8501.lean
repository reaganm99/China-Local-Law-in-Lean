import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第二条（节选）　城市规划区以外的乡镇规划区和各类园区的绿化工作参照本条例执行。
参照执行与事项核对
-/
def check_977cd93c1be2_2 : Rule :=
  ⟨none, "城市规划区以外的乡镇规划区和各类园区的绿化工作", .byReference, "本条例执行", false⟩
theorem rule_977cd93c1be2_2 (e : Evidence) :
    review check_977cd93c1be2_2 e = expected check_977cd93c1be2_2 ↔ applies check_977cd93c1be2_2 e :=
  conclusion_iff check_977cd93c1be2_2 e
example : tests check_977cd93c1be2_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第二条（节选）　本条例适用于鲁史古镇的保护、规划、建设、利用、管理等活动。
直接适用与事项核对
-/
def check_eee20221e20c_2 : Rule :=
  ⟨none, "鲁史古镇的保护、规划、建设、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_eee20221e20c_2 (e : Evidence) :
    review check_eee20221e20c_2 e = expected check_eee20221e20c_2 ↔ applies check_eee20221e20c_2 e :=
  conclusion_iff check_eee20221e20c_2 e
example : tests check_eee20221e20c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
