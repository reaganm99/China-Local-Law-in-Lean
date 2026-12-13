import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第四十四条（节选）　违反本条例规定，在水库水质保护区范围内建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他排放含磷、氮、重金属等严重污染水环境的生产项目的，由所在地县（市、区）人民政府责令关闭。
明示条件分句·责令事项及前提核对
-/
def check_63b72d68c5c6_44 : Rule :=
  ⟨"违反本条例规定，在水库水质保护区范围内建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他排放含磷、氮、重金属等严重污染水环境的生产项目的", "由所在地县（市、区）人民政府责令关闭", .rectify⟩
theorem rule_63b72d68c5c6_44 (e : Evidence) :
    inspectCase check_63b72d68c5c6_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63b72d68c5c6_44.situation = .yes ∧ e.responseScope check_63b72d68c5c6_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63b72d68c5c6_44.branch e = .yes ∧
    e.record check_63b72d68c5c6_44.branch check_63b72d68c5c6_44.response = .yes :=
  documented_iff check_63b72d68c5c6_44 e
example : tests check_63b72d68c5c6_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
