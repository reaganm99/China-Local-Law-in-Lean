import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯，不适用本条例。
排除适用与事项核对
-/
def check_3c3275fb22f5_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_3c3275fb22f5_2 (e : Evidence) :
    review check_3c3275fb22f5_2 e = expected check_3c3275fb22f5_2 ↔ applies check_3c3275fb22f5_2 e :=
  conclusion_iff check_3c3275fb22f5_2 e
example : tests check_3c3275fb22f5_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第二条（节选）　本条例适用于河北衡水湖国家级自然保护区及入湖引水河道地表水体的水质保护。
直接适用与事项核对
-/
def check_d15d64d8fec7_2 : Rule :=
  ⟨none, "河北衡水湖国家级自然保护区及入湖引水河道地表水体的水质保护", .direct, "本条例", false⟩
theorem rule_d15d64d8fec7_2 (e : Evidence) :
    review check_d15d64d8fec7_2 e = expected check_d15d64d8fec7_2 ↔ applies check_d15d64d8fec7_2 e :=
  conclusion_iff check_d15d64d8fec7_2 e
example : tests check_d15d64d8fec7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
