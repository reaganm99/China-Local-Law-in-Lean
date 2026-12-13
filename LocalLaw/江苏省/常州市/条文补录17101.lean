import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第五十三条（节选）　违反本条例第四十四条第一款规定，以拦截车辆和纠缠、围堵、追逐等方式向旅游者推销商品和服务的，由公安机关责令改正；
明列前提下的责令事项及前提核对
-/
def check_e3a47bcb1548_53 : Rule :=
  ⟨"违反本条例第四十四条第一款规定，以拦截车辆和纠缠、围堵、追逐等方式向旅游者推销商品和服务的", "由公安机关责令改正", .rectify⟩
theorem rule_e3a47bcb1548_53 (e : Evidence) :
    inspectCase check_e3a47bcb1548_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3a47bcb1548_53.situation = .yes ∧ e.responseScope check_e3a47bcb1548_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3a47bcb1548_53.branch e = .yes ∧
    e.record check_e3a47bcb1548_53.branch check_e3a47bcb1548_53.response = .yes :=
  documented_iff check_e3a47bcb1548_53 e
example : tests check_e3a47bcb1548_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
