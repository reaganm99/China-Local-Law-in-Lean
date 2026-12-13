import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第二十二条（节选）　负责端砚石资源勘查、开采监督管理工作的各级人民政府及其有关部门工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由其所在单位、主管部门、上级机关或者监察机关责令改正，依法给予处理。
责令事项及前提核对
-/
def check_a743344a668c_22 : Rule :=
  ⟨"负责端砚石资源勘查、开采监督管理工作的各级人民政府及其有关部门工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "由其所在单位、主管部门、上级机关或者监察机关责令改正，依法给予处理", .rectify⟩
theorem rule_a743344a668c_22 (e : Evidence) :
    inspectCase check_a743344a668c_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a743344a668c_22.situation = .yes ∧ e.responseScope check_a743344a668c_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a743344a668c_22.branch e = .yes ∧
    e.record check_a743344a668c_22.branch check_a743344a668c_22.response = .yes :=
  documented_iff check_a743344a668c_22 e
example : tests check_a743344a668c_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
