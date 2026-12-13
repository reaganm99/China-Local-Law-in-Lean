import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第二条（节选）　城区引洮供水工程设施的保护与管理，适用本条例。
直接适用与事项核对
-/
def check_404384988d46_2 : Rule :=
  ⟨none, "城区引洮供水工程设施的保护与管理", .direct, "本条例", false⟩
theorem rule_404384988d46_2 (e : Evidence) :
    review check_404384988d46_2 e = expected check_404384988d46_2 ↔ applies check_404384988d46_2 e :=
  conclusion_iff check_404384988d46_2 e
example : tests check_404384988d46_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第二条（节选）　大地湾遗址的文物保护、考古发掘、展示利用及其监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_a1631e0166f2_2 : Rule :=
  ⟨none, "大地湾遗址的文物保护、考古发掘、展示利用及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_a1631e0166f2_2 (e : Evidence) :
    review check_a1631e0166f2_2 e = expected check_a1631e0166f2_2 ↔ applies check_a1631e0166f2_2 e :=
  conclusion_iff check_a1631e0166f2_2 e
example : tests check_a1631e0166f2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
