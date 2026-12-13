import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第二条（节选）　城市公共汽车、道路客货运输车辆等停车场的规划、建设、使用和管理，不适用本条例。
排除适用与事项核对
-/
def check_f50eb2e5cae2_2 : Rule :=
  ⟨none, "城市公共汽车、道路客货运输车辆等停车场的规划、建设、使用和管理", .exclude, "本条例", false⟩
theorem rule_f50eb2e5cae2_2 (e : Evidence) :
    review check_f50eb2e5cae2_2 e = expected check_f50eb2e5cae2_2 ↔ applies check_f50eb2e5cae2_2 e :=
  conclusion_iff check_f50eb2e5cae2_2 e
example : tests check_f50eb2e5cae2_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
