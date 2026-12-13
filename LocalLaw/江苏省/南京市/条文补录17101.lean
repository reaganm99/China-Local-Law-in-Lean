import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第二十七条（节选）　发现养殖生物被污染的，应当及时处置，病死的应当按照规定及时进行无害化处理。
明列前提下的处理依据转引核对
-/
def check_1e05d82c6c55_27 : Rule :=
  ⟨"发现养殖生物被污染的", "应当及时处置，病死的应当按照规定及时进行无害化处理", .refer⟩
theorem rule_1e05d82c6c55_27 (e : Evidence) :
    inspectCase check_1e05d82c6c55_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1e05d82c6c55_27.situation = .yes ∧ e.responseScope check_1e05d82c6c55_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1e05d82c6c55_27.branch e = .yes ∧
    e.record check_1e05d82c6c55_27.branch check_1e05d82c6c55_27.response = .yes :=
  documented_iff check_1e05d82c6c55_27 e
example : tests check_1e05d82c6c55_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
