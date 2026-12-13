import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第二条（节选）　本市城市地下综合管廊的规划、建设、运营、维护以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_b49acdd4bc7e_2 : Rule :=
  ⟨none, "本市城市地下综合管廊的规划、建设、运营、维护以及相关管理活动", .direct, "本条例", false⟩
theorem rule_b49acdd4bc7e_2 (e : Evidence) :
    review check_b49acdd4bc7e_2 e = expected check_b49acdd4bc7e_2 ↔ applies check_b49acdd4bc7e_2 e :=
  conclusion_iff check_b49acdd4bc7e_2 e
example : tests check_b49acdd4bc7e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二条（节选）　本市其他各县绿色宜居城市建设可以参照本条例执行。
可选参照与事项核对
-/
def check_bb8826a2bb84_2 : Rule :=
  ⟨none, "本市其他各县绿色宜居城市建设", .optional, "本条例执行", false⟩
theorem rule_bb8826a2bb84_2 (e : Evidence) :
    review check_bb8826a2bb84_2 e = expected check_bb8826a2bb84_2 ↔ applies check_bb8826a2bb84_2 e :=
  conclusion_iff check_bb8826a2bb84_2 e
example : tests check_bb8826a2bb84_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
