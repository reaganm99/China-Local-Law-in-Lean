import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第六十七条（节选）　高速公路的养护、使用和管理适用《山西省高速公路管理条例》。
文内指定范围与直接适用
-/
def check_42190a381f1e_67 : Rule :=
  ⟨none, "高速公路的养护、使用和管理", .direct, "《山西省高速公路管理条例》", false⟩
theorem rule_42190a381f1e_67 (e : Evidence) :
    review check_42190a381f1e_67 e = expected check_42190a381f1e_67 ↔ applies check_42190a381f1e_67 e :=
  conclusion_iff check_42190a381f1e_67 e
example : tests check_42190a381f1e_67 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
