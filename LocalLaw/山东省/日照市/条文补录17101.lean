import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第五十二条（节选）　违反本条例第四十九条第二项规定，以拦截车辆和纠缠、围堵、追逐等方式向旅游者推销商品和服务的，由公安机关责令改正；
明列前提下的责令事项及前提核对
-/
def check_6d8022041311_52 : Rule :=
  ⟨"违反本条例第四十九条第二项规定，以拦截车辆和纠缠、围堵、追逐等方式向旅游者推销商品和服务的", "由公安机关责令改正", .rectify⟩
theorem rule_6d8022041311_52 (e : Evidence) :
    inspectCase check_6d8022041311_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d8022041311_52.situation = .yes ∧ e.responseScope check_6d8022041311_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d8022041311_52.branch e = .yes ∧
    e.record check_6d8022041311_52.branch check_6d8022041311_52.response = .yes :=
  documented_iff check_6d8022041311_52 e
example : tests check_6d8022041311_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
