import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第六十条（节选）　违反第三十二条第三项规定的，责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
责令事项及前提核对
-/
def check_e4f9fb83b21e_60 : Rule :=
  ⟨"违反第三十二条第三项规定的", "责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款", .rectify⟩
theorem rule_e4f9fb83b21e_60 (e : Evidence) :
    inspectCase check_e4f9fb83b21e_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4f9fb83b21e_60.situation = .yes ∧ e.responseScope check_e4f9fb83b21e_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4f9fb83b21e_60.branch e = .yes ∧
    e.record check_e4f9fb83b21e_60.branch check_e4f9fb83b21e_60.response = .yes :=
  documented_iff check_e4f9fb83b21e_60 e
example : tests check_e4f9fb83b21e_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
