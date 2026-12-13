import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第三十五条（节选）　违反本条例第二十一条第一款第四项规定，未即时清理犬只粪便的，由城市管理主管部门责令清理，可以处50元以上200元以下罚款。
责令事项及前提核对
-/
def check_10b47653f684_35 : Rule :=
  ⟨"违反本条例第二十一条第一款第四项规定，未即时清理犬只粪便的", "由城市管理主管部门责令清理，可以处50元以上200元以下罚款", .rectify⟩
theorem rule_10b47653f684_35 (e : Evidence) :
    inspectCase check_10b47653f684_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10b47653f684_35.situation = .yes ∧ e.responseScope check_10b47653f684_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10b47653f684_35.branch e = .yes ∧
    e.record check_10b47653f684_35.branch check_10b47653f684_35.response = .yes :=
  documented_iff check_10b47653f684_35 e
example : tests check_10b47653f684_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
