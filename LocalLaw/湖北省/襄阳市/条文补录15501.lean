import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三十七条（节选）　违反本条例第十一条第九项规定，驾乘电动自行车未佩戴安全头盔的，由公安机关交通管理部门给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_67eb48eeb82e_37 : Rule :=
  ⟨"违反本条例第十一条第九项规定，驾乘电动自行车未佩戴安全头盔的", "由公安机关交通管理部门给予警告，责令改正", .impose⟩
theorem rule_67eb48eeb82e_37 (e : Evidence) :
    inspectCase check_67eb48eeb82e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67eb48eeb82e_37.situation = .yes ∧ e.responseScope check_67eb48eeb82e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67eb48eeb82e_37.branch e = .yes ∧
    e.record check_67eb48eeb82e_37.branch check_67eb48eeb82e_37.response = .yes :=
  documented_iff check_67eb48eeb82e_37 e
example : tests check_67eb48eeb82e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第二十六条（节选）　违反本条例第十条第二款规定，驾驶过渡期限届满的电动自行车上道路行驶的，由公安机关责令改正，并处三百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_21b60e3b6c96_26 : Rule :=
  ⟨"违反本条例第十条第二款规定，驾驶过渡期限届满的电动自行车上道路行驶的", "由公安机关责令改正，并处三百元罚款", .impose⟩
theorem rule_21b60e3b6c96_26 (e : Evidence) :
    inspectCase check_21b60e3b6c96_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21b60e3b6c96_26.situation = .yes ∧ e.responseScope check_21b60e3b6c96_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21b60e3b6c96_26.branch e = .yes ∧
    e.record check_21b60e3b6c96_26.branch check_21b60e3b6c96_26.response = .yes :=
  documented_iff check_21b60e3b6c96_26 e
example : tests check_21b60e3b6c96_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第二十八条（节选）　违反本条例第十七条第一款规定，驾驶未经登记的电动自行车上道路行驶的，由公安机关责令改正，并处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_21b60e3b6c96_28 : Rule :=
  ⟨"违反本条例第十七条第一款规定，驾驶未经登记的电动自行车上道路行驶的", "由公安机关责令改正，并处警告或者五十元罚款", .impose⟩
theorem rule_21b60e3b6c96_28 (e : Evidence) :
    inspectCase check_21b60e3b6c96_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21b60e3b6c96_28.situation = .yes ∧ e.responseScope check_21b60e3b6c96_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21b60e3b6c96_28.branch e = .yes ∧
    e.record check_21b60e3b6c96_28.branch check_21b60e3b6c96_28.response = .yes :=
  documented_iff check_21b60e3b6c96_28 e
example : tests check_21b60e3b6c96_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第三十一条（节选）　违反本条例第二十一条规定，未规范停放车辆，占用、堵塞、封闭盲道或者妨碍其他车辆、行人通行的，由公安机关、城市管理部门依照职责分工处警告或者五十元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_21b60e3b6c96_31 : Rule :=
  ⟨"违反本条例第二十一条规定，未规范停放车辆，占用、堵塞、封闭盲道或者妨碍其他车辆、行人通行的", "由公安机关、城市管理部门依照职责分工处警告或者五十元以下罚款", .impose⟩
theorem rule_21b60e3b6c96_31 (e : Evidence) :
    inspectCase check_21b60e3b6c96_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21b60e3b6c96_31.situation = .yes ∧ e.responseScope check_21b60e3b6c96_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21b60e3b6c96_31.branch e = .yes ∧
    e.record check_21b60e3b6c96_31.branch check_21b60e3b6c96_31.response = .yes :=
  documented_iff check_21b60e3b6c96_31 e
example : tests check_21b60e3b6c96_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第三十二条（节选）　违反本条例第二十二条规定，违反安全用电要求私拉电线、安装插座给电动自行车充电的，由消防救援机构、公安机关依照职责分工处警告或者五百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_21b60e3b6c96_32 : Rule :=
  ⟨"违反本条例第二十二条规定，违反安全用电要求私拉电线、安装插座给电动自行车充电的", "由消防救援机构、公安机关依照职责分工处警告或者五百元以下罚款", .impose⟩
theorem rule_21b60e3b6c96_32 (e : Evidence) :
    inspectCase check_21b60e3b6c96_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21b60e3b6c96_32.situation = .yes ∧ e.responseScope check_21b60e3b6c96_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21b60e3b6c96_32.branch e = .yes ∧
    e.record check_21b60e3b6c96_32.branch check_21b60e3b6c96_32.response = .yes :=
  documented_iff check_21b60e3b6c96_32 e
example : tests check_21b60e3b6c96_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第三十三条（节选）　违反本条例第二十五条规定，互联网租赁电动自行车经营企业未做好车辆停放秩序管理，未及时回收损坏、废弃车辆，未及时对禁停区域车辆进行清理的，由公安机关、城市管理部门依照职责分工责令改正，并按照每辆车二十元的标准对经营企业进行罚款。
明示条件分句·处罚条件及认定核对
-/
def check_21b60e3b6c96_33 : Rule :=
  ⟨"违反本条例第二十五条规定，互联网租赁电动自行车经营企业未做好车辆停放秩序管理，未及时回收损坏、废弃车辆，未及时对禁停区域车辆进行清理的", "由公安机关、城市管理部门依照职责分工责令改正，并按照每辆车二十元的标准对经营企业进行罚款", .impose⟩
theorem rule_21b60e3b6c96_33 (e : Evidence) :
    inspectCase check_21b60e3b6c96_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21b60e3b6c96_33.situation = .yes ∧ e.responseScope check_21b60e3b6c96_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21b60e3b6c96_33.branch e = .yes ∧
    e.record check_21b60e3b6c96_33.branch check_21b60e3b6c96_33.response = .yes :=
  documented_iff check_21b60e3b6c96_33 e
example : tests check_21b60e3b6c96_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
