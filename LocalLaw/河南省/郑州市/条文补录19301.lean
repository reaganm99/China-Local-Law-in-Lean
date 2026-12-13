import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第四十四条（节选）　客运出租汽车驾驶员不按行业服务标准提供服务的，不归还或不上交乘客遗失物品的，责令改正，给予警告；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_ab3eb89e0c19_44 : Rule :=
  ⟨"客运出租汽车驾驶员不按行业服务标准提供服务的，不归还或不上交乘客遗失物品的", "责令改正，给予警告", .impose⟩
theorem rule_ab3eb89e0c19_44 (e : Evidence) :
    inspectCase check_ab3eb89e0c19_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab3eb89e0c19_44.situation = .yes ∧ e.responseScope check_ab3eb89e0c19_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab3eb89e0c19_44.branch e = .yes ∧
    e.record check_ab3eb89e0c19_44.branch check_ab3eb89e0c19_44.response = .yes :=
  documented_iff check_ab3eb89e0c19_44 e
example : tests check_ab3eb89e0c19_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十八条（节选）　政府有关部门及其工作人员有下列行为之一的，责令限期改正，对主管人员及直接责任人给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_e6eb2030c465_38 : Rule :=
  ⟨"政府有关部门及其工作人员有下列行为之一的", "责令限期改正，对主管人员及直接责任人给予行政处分", .discipline⟩
theorem rule_e6eb2030c465_38 (e : Evidence) :
    inspectCase check_e6eb2030c465_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e6eb2030c465_38.situation = .yes ∧ e.responseScope check_e6eb2030c465_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e6eb2030c465_38.branch e = .yes ∧
    e.record check_e6eb2030c465_38.branch check_e6eb2030c465_38.response = .yes :=
  documented_iff check_e6eb2030c465_38 e
example : tests check_e6eb2030c465_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
