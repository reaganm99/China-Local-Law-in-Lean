import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第三十二条（节选）　对拒绝、阻挠行政执法人员依法执行公务，违反社会治安管理有关规定的，由公安机关依法给予行政处罚。
明示条件分句·处罚条件及认定核对
-/
def check_b1c99735ff53_32 : Rule :=
  ⟨"对拒绝、阻挠行政执法人员依法执行公务，违反社会治安管理有关规定的", "由公安机关依法给予行政处罚", .impose⟩
theorem rule_b1c99735ff53_32 (e : Evidence) :
    inspectCase check_b1c99735ff53_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1c99735ff53_32.situation = .yes ∧ e.responseScope check_b1c99735ff53_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1c99735ff53_32.branch e = .yes ∧
    e.record check_b1c99735ff53_32.branch check_b1c99735ff53_32.response = .yes :=
  documented_iff check_b1c99735ff53_32 e
example : tests check_b1c99735ff53_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
