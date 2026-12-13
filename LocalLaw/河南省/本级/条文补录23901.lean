import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第五十六条（节选）　本条例关于智能快件箱的规定适用于智能信包箱。
本地文件明列的适用事项或地域
-/
def check_4bce119aadf3_56 : Rule :=
  ⟨none, "智能信包箱", .direct, "本条例关于智能快件箱的规定", false⟩
theorem rule_4bce119aadf3_56 (e : Evidence) :
    review check_4bce119aadf3_56 e = expected check_4bce119aadf3_56 ↔ applies check_4bce119aadf3_56 e :=
  conclusion_iff check_4bce119aadf3_56 e
example : tests check_4bce119aadf3_56 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
