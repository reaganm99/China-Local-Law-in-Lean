import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第十七条（节选）　违反本条例规定，擅自占用、围垦、填埋或者排干湿地的，由怀来县人民政府有关湿地保护管理部门责令限期改正、恢复原状，并处每平方米一百五十元以上三百元以下罚款。
责令事项及前提核对
-/
def check_9c9a72f5d49e_17 : Rule :=
  ⟨"违反本条例规定，擅自占用、围垦、填埋或者排干湿地的", "由怀来县人民政府有关湿地保护管理部门责令限期改正、恢复原状，并处每平方米一百五十元以上三百元以下罚款", .rectify⟩
theorem rule_9c9a72f5d49e_17 (e : Evidence) :
    inspectCase check_9c9a72f5d49e_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c9a72f5d49e_17.situation = .yes ∧ e.responseScope check_9c9a72f5d49e_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c9a72f5d49e_17.branch e = .yes ∧
    e.record check_9c9a72f5d49e_17.branch check_9c9a72f5d49e_17.response = .yes :=
  documented_iff check_9c9a72f5d49e_17 e
example : tests check_9c9a72f5d49e_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第二十条（节选）　违反本条例规定，向湿地违法排污的，由怀来县人民政府生态环境行政主管部门责令限期治理，并由相关部门依法予以处罚。
责令事项及前提核对
-/
def check_9c9a72f5d49e_20 : Rule :=
  ⟨"违反本条例规定，向湿地违法排污的", "由怀来县人民政府生态环境行政主管部门责令限期治理，并由相关部门依法予以处罚", .rectify⟩
theorem rule_9c9a72f5d49e_20 (e : Evidence) :
    inspectCase check_9c9a72f5d49e_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c9a72f5d49e_20.situation = .yes ∧ e.responseScope check_9c9a72f5d49e_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c9a72f5d49e_20.branch e = .yes ∧
    e.record check_9c9a72f5d49e_20.branch check_9c9a72f5d49e_20.response = .yes :=
  documented_iff check_9c9a72f5d49e_20 e
example : tests check_9c9a72f5d49e_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
