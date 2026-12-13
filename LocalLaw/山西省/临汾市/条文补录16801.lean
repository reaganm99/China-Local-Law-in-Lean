import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三条（节选）　本市行政区域内，具有火灾危险性的文物建筑消防安全管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_ba257292c685_3 : Rule :=
  ⟨some "本市行政区域内", "，具有火灾危险性的文物建筑消防安全管理", .direct, "本条例", false⟩
theorem rule_ba257292c685_3 (e : Evidence) :
    review check_ba257292c685_3 e = expected check_ba257292c685_3 ↔ applies check_ba257292c685_3 e :=
  conclusion_iff check_ba257292c685_3 e
example : tests check_ba257292c685_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二条（节选）　本市行政区域内红色文化资源的保护和传承适用本条例。
独立分句的直接适用与事项核对
-/
def check_91d93685b12e_2 : Rule :=
  ⟨some "本市行政区域内", "红色文化资源的保护和传承", .direct, "本条例", false⟩
theorem rule_91d93685b12e_2 (e : Evidence) :
    review check_91d93685b12e_2 e = expected check_91d93685b12e_2 ↔ applies check_91d93685b12e_2 e :=
  conclusion_iff check_91d93685b12e_2 e
example : tests check_91d93685b12e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
