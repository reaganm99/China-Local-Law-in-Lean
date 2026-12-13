import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五十四条（节选）　对一线养老服务人员依服务年限等按规定给予相应补贴，符合本市入户条件的，其户口按照本市户籍政策规定的入户地址顺序登记入户，随迁入户子女入学按本市招生政策有关规定执行。
明列前提下的处理依据转引核对
-/
def check_cb2e96c044b7_54 : Rule :=
  ⟨"对一线养老服务人员依服务年限等按规定给予相应补贴，符合本市入户条件的", "其户口按照本市户籍政策规定的入户地址顺序登记入户，随迁入户子女入学按本市招生政策有关规定执行", .refer⟩
theorem rule_cb2e96c044b7_54 (e : Evidence) :
    inspectCase check_cb2e96c044b7_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb2e96c044b7_54.situation = .yes ∧ e.responseScope check_cb2e96c044b7_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb2e96c044b7_54.branch e = .yes ∧
    e.record check_cb2e96c044b7_54.branch check_cb2e96c044b7_54.response = .yes :=
  documented_iff check_cb2e96c044b7_54 e
example : tests check_cb2e96c044b7_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
