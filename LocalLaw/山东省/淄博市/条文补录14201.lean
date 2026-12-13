import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第四十四条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
处理依据转引核对
-/
def check_6b7c0005acd7_44 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .refer⟩
theorem rule_6b7c0005acd7_44 (e : Evidence) :
    inspectCase check_6b7c0005acd7_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b7c0005acd7_44.situation = .yes ∧ e.responseScope check_6b7c0005acd7_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b7c0005acd7_44.branch e = .yes ∧
    e.record check_6b7c0005acd7_44.branch check_6b7c0005acd7_44.response = .yes :=
  documented_iff check_6b7c0005acd7_44 e
example : tests check_6b7c0005acd7_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第四十八条（节选）　违反本条例第三十一条第一款第八项规定的，由城市管理部门责令改正，并处五十元以上二百元以下罚款。
责令事项及前提核对
-/
def check_6b7c0005acd7_48 : Rule :=
  ⟨"违反本条例第三十一条第一款第八项规定的", "由城市管理部门责令改正，并处五十元以上二百元以下罚款", .rectify⟩
theorem rule_6b7c0005acd7_48 (e : Evidence) :
    inspectCase check_6b7c0005acd7_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b7c0005acd7_48.situation = .yes ∧ e.responseScope check_6b7c0005acd7_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b7c0005acd7_48.branch e = .yes ∧
    e.record check_6b7c0005acd7_48.branch check_6b7c0005acd7_48.response = .yes :=
  documented_iff check_6b7c0005acd7_48 e
example : tests check_6b7c0005acd7_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
