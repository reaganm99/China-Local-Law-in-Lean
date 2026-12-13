import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第五十条（节选）　妨碍非机动车停放点正常使用的，由市、县级人民政府城市管理行政执法部门责令改正；拒不改正的，可处一百元的罚款。
责令事项及前提核对
-/
def check_489506208185_50 : Rule :=
  ⟨"妨碍非机动车停放点正常使用的", "由市、县级人民政府城市管理行政执法部门责令改正", .rectify⟩
theorem rule_489506208185_50 (e : Evidence) :
    inspectCase check_489506208185_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_489506208185_50.situation = .yes ∧ e.responseScope check_489506208185_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_489506208185_50.branch e = .yes ∧
    e.record check_489506208185_50.branch check_489506208185_50.response = .yes :=
  documented_iff check_489506208185_50 e
example : tests check_489506208185_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
