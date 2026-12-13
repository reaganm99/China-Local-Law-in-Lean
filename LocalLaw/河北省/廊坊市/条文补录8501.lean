import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第四十一条（节选）　志愿服务组织以外的其他组织和个人开展志愿服务的，参照本条例执行。
参照执行与事项核对
-/
def check_17ad3fe628fc_41 : Rule :=
  ⟨none, "志愿服务组织以外的其他组织和个人开展志愿服务的", .byReference, "本条例执行", false⟩
theorem rule_17ad3fe628fc_41 (e : Evidence) :
    review check_17ad3fe628fc_41 e = expected check_17ad3fe628fc_41 ↔ applies check_17ad3fe628fc_41 e :=
  conclusion_iff check_17ad3fe628fc_41 e
example : tests check_17ad3fe628fc_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
