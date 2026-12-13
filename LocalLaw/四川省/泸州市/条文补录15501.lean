import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第五十条（节选）　违反本条例第十二条规定，安装空调外箱、信箱、牛奶箱、遮阳（雨）棚等各类吊装物不符合市容标准的，责令限期改正或者清除；
明示条件分句·责令事项及前提核对
-/
def check_e4c724de63d9_50 : Rule :=
  ⟨"违反本条例第十二条规定，安装空调外箱、信箱、牛奶箱、遮阳（雨）棚等各类吊装物不符合市容标准的", "责令限期改正或者清除", .rectify⟩
theorem rule_e4c724de63d9_50 (e : Evidence) :
    inspectCase check_e4c724de63d9_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c724de63d9_50.situation = .yes ∧ e.responseScope check_e4c724de63d9_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c724de63d9_50.branch e = .yes ∧
    e.record check_e4c724de63d9_50.branch check_e4c724de63d9_50.response = .yes :=
  documented_iff check_e4c724de63d9_50 e
example : tests check_e4c724de63d9_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第六十九条（节选）　违反本条例第三十六条第二款规定，运输建筑垃圾的车辆未按照确定的时间和路线行驶的，由公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e4c724de63d9_69 : Rule :=
  ⟨"违反本条例第三十六条第二款规定，运输建筑垃圾的车辆未按照确定的时间和路线行驶的", "由公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_e4c724de63d9_69 (e : Evidence) :
    inspectCase check_e4c724de63d9_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e4c724de63d9_69.situation = .yes ∧ e.responseScope check_e4c724de63d9_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e4c724de63d9_69.branch e = .yes ∧
    e.record check_e4c724de63d9_69.branch check_e4c724de63d9_69.response = .yes :=
  documented_iff check_e4c724de63d9_69 e
example : tests check_e4c724de63d9_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
