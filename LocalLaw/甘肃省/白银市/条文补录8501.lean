import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第二条（节选）　本条例适用于本市城市绿地的规划、建设、养护和管理。
直接适用与事项核对
-/
def check_096385870b5a_2 : Rule :=
  ⟨none, "本市城市绿地的规划、建设、养护和管理", .direct, "本条例", false⟩
theorem rule_096385870b5a_2 (e : Evidence) :
    review check_096385870b5a_2 e = expected check_096385870b5a_2 ↔ applies check_096385870b5a_2 e :=
  conclusion_iff check_096385870b5a_2 e
example : tests check_096385870b5a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二条（节选）　本条例适用于永泰城址保护区划内的文物保护、考古发掘、科学研究、展示利用、生产生活、工程建设、参观游览等活动。
直接适用与事项核对
-/
def check_375f46d7720c_2 : Rule :=
  ⟨none, "永泰城址保护区划内的文物保护、考古发掘、科学研究、展示利用、生产生活、工程建设、参观游览等活动", .direct, "本条例", false⟩
theorem rule_375f46d7720c_2 (e : Evidence) :
    review check_375f46d7720c_2 e = expected check_375f46d7720c_2 ↔ applies check_375f46d7720c_2 e :=
  conclusion_iff check_375f46d7720c_2 e
example : tests check_375f46d7720c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
