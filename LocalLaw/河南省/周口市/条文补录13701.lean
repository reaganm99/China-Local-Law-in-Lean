import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第五十二条（节选）　违反本条例第二十四条第一款规定，经营单位未及时纠正共享单车随意停放，影响市容市貌的，责令立即改正；拒不改正的，处一千元罚款。
责令事项及前提核对
-/
def check_36b59f62c8a6_52 : Rule :=
  ⟨"违反本条例第二十四条第一款规定，经营单位未及时纠正共享单车随意停放，影响市容市貌的", "责令立即改正", .rectify⟩
theorem rule_36b59f62c8a6_52 (e : Evidence) :
    inspectCase check_36b59f62c8a6_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36b59f62c8a6_52.situation = .yes ∧ e.responseScope check_36b59f62c8a6_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36b59f62c8a6_52.branch e = .yes ∧
    e.record check_36b59f62c8a6_52.branch check_36b59f62c8a6_52.response = .yes :=
  documented_iff check_36b59f62c8a6_52 e
example : tests check_36b59f62c8a6_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
