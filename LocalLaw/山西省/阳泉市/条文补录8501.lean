import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十九条（节选）　业主自行管理物业的，可以参照本条例执行。
可选参照与事项核对
-/
def check_464a96bedbd1_59 : Rule :=
  ⟨none, "业主自行管理物业的", .optional, "本条例执行", false⟩
theorem rule_464a96bedbd1_59 (e : Evidence) :
    review check_464a96bedbd1_59 e = expected check_464a96bedbd1_59 ↔ applies check_464a96bedbd1_59 e :=
  conclusion_iff check_464a96bedbd1_59 e
example : tests check_464a96bedbd1_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
