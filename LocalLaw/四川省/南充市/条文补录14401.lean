import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十九条（节选）　违反本条例第二十七条第四项规定，在山体景观风貌保护范围内进行开矿、采石、取土、开垦等活动破坏山体完整性和原貌的，由市、市辖区人民政府自然资源和规划部门责令停止开采、生态修复或者赔偿损失，没收开采的物品和违法所得。
责令事项及前提核对
-/
def check_cff42ec3936d_59 : Rule :=
  ⟨"违反本条例第二十七条第四项规定，在山体景观风貌保护范围内进行开矿、采石、取土、开垦等活动破坏山体完整性和原貌的", "由市、市辖区人民政府自然资源和规划部门责令停止开采、生态修复或者赔偿损失，没收开采的物品和违法所得", .rectify⟩
theorem rule_cff42ec3936d_59 (e : Evidence) :
    inspectCase check_cff42ec3936d_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cff42ec3936d_59.situation = .yes ∧ e.responseScope check_cff42ec3936d_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cff42ec3936d_59.branch e = .yes ∧
    e.record check_cff42ec3936d_59.branch check_cff42ec3936d_59.response = .yes :=
  documented_iff check_cff42ec3936d_59 e
example : tests check_cff42ec3936d_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
