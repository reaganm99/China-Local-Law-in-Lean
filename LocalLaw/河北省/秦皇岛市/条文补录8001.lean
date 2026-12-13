import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_cc8a510eee99_5 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_cc8a510eee99_5 (e : Evidence) :
    review check_cc8a510eee99_5 e = branch check_cc8a510eee99_5 ↔ matched check_cc8a510eee99_5 e :=
  branch_iff check_cc8a510eee99_5 e
example : tests check_cc8a510eee99_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第三十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_0b9e448314bf_30 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_0b9e448314bf_30 (e : Evidence) :
    review check_0b9e448314bf_30 e = branch check_0b9e448314bf_30 ↔ matched check_0b9e448314bf_30 e :=
  branch_iff check_0b9e448314bf_30 e
example : tests check_0b9e448314bf_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_52659eff2075_37 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_52659eff2075_37 (e : Evidence) :
    review check_52659eff2075_37 e = branch check_52659eff2075_37 ↔ matched check_52659eff2075_37 e :=
  branch_iff check_52659eff2075_37 e
example : tests check_52659eff2075_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
