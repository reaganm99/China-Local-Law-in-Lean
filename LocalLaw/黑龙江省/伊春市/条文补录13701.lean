import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第三十八条（节选）　违反本条例第二十五条、第二十六条规定，未经批准擅自砍伐、迁移和违规修剪树木的，由城市绿化行政主管部门责令停止侵害、限期补植、赔偿损失，并按照赔偿额的二至三倍处以罚款。
责令事项及前提核对
-/
def check_e84057daca7b_38 : Rule :=
  ⟨"违反本条例第二十五条、第二十六条规定，未经批准擅自砍伐、迁移和违规修剪树木的", "由城市绿化行政主管部门责令停止侵害、限期补植、赔偿损失，并按照赔偿额的二至三倍处以罚款", .rectify⟩
theorem rule_e84057daca7b_38 (e : Evidence) :
    inspectCase check_e84057daca7b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e84057daca7b_38.situation = .yes ∧ e.responseScope check_e84057daca7b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e84057daca7b_38.branch e = .yes ∧
    e.record check_e84057daca7b_38.branch check_e84057daca7b_38.response = .yes :=
  documented_iff check_e84057daca7b_38 e
example : tests check_e84057daca7b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
