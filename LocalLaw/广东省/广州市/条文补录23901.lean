import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第五十三条（节选）　警用摩托车以及其他经批准执行公务的摩托车的管理不适用本规定。
本地文件明列的不适用事项
-/
def check_670724c0a563_53 : Rule :=
  ⟨none, "警用摩托车以及其他经批准执行公务的摩托车的管理", .exclude, "本规定", false⟩
theorem rule_670724c0a563_53 (e : Evidence) :
    review check_670724c0a563_53 e = expected check_670724c0a563_53 ↔ applies check_670724c0a563_53 e :=
  conclusion_iff check_670724c0a563_53 e
example : tests check_670724c0a563_53 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
