import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第三十四条（节选）　违反本条例第二十八条规定，以威胁、侮辱、殴打等方式打击报复不文明行为劝阻人、举报人的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_abfb1bdaf2ed_34 : Rule :=
  ⟨"违反本条例第二十八条规定，以威胁、侮辱、殴打等方式打击报复不文明行为劝阻人、举报人的", "由公安机关依法处罚", .impose⟩
theorem rule_abfb1bdaf2ed_34 (e : Evidence) :
    inspectCase check_abfb1bdaf2ed_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_abfb1bdaf2ed_34.situation = .yes ∧ e.responseScope check_abfb1bdaf2ed_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_abfb1bdaf2ed_34.branch e = .yes ∧
    e.record check_abfb1bdaf2ed_34.branch check_abfb1bdaf2ed_34.response = .yes :=
  documented_iff check_abfb1bdaf2ed_34 e
example : tests check_abfb1bdaf2ed_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
