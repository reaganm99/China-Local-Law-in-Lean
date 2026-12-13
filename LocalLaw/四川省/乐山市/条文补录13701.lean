import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第十九条（节选）　负有东风堰遗产保护职责的有关部门及其工作人员在东风堰遗产保护工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_62cc8d957b21_19 : Rule :=
  ⟨"负有东风堰遗产保护职责的有关部门及其工作人员在东风堰遗产保护工作中玩忽职守、滥用职权、徇私舞弊的", "由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_62cc8d957b21_19 (e : Evidence) :
    inspectCase check_62cc8d957b21_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62cc8d957b21_19.situation = .yes ∧ e.responseScope check_62cc8d957b21_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62cc8d957b21_19.branch e = .yes ∧
    e.record check_62cc8d957b21_19.branch check_62cc8d957b21_19.response = .yes :=
  documented_iff check_62cc8d957b21_19 e
example : tests check_62cc8d957b21_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
