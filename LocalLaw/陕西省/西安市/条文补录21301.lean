import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第七十三条（节选）　饮用水源的污染防治，适用《西安市城市饮用水源污染防治管理条例》。
文内指定范围与直接适用
-/
def check_13c7196527c7_73 : Rule :=
  ⟨none, "饮用水源的污染防治", .direct, "《西安市城市饮用水源污染防治管理条例》", false⟩
theorem rule_13c7196527c7_73 (e : Evidence) :
    review check_13c7196527c7_73 e = expected check_13c7196527c7_73 ↔ applies check_13c7196527c7_73 e :=
  conclusion_iff check_13c7196527c7_73 e
example : tests check_13c7196527c7_73 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
