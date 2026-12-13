import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第三十七条（节选）　违反本条例规定，遗弃饲养犬只或者犬只死亡、失踪未办理养犬注销登记的，由公安机关责令改正；
明列前提下的责令事项及前提核对
-/
def check_3d12b3eb342e_37 : Rule :=
  ⟨"违反本条例规定，遗弃饲养犬只或者犬只死亡、失踪未办理养犬注销登记的", "由公安机关责令改正", .rectify⟩
theorem rule_3d12b3eb342e_37 (e : Evidence) :
    inspectCase check_3d12b3eb342e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d12b3eb342e_37.situation = .yes ∧ e.responseScope check_3d12b3eb342e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d12b3eb342e_37.branch e = .yes ∧
    e.record check_3d12b3eb342e_37.branch check_3d12b3eb342e_37.response = .yes :=
  documented_iff check_3d12b3eb342e_37 e
example : tests check_3d12b3eb342e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
