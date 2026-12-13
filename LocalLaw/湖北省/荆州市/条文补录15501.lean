import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第二十九条（节选）　违反本条例第十九条第一款规定，不按照规定安装、故意遮挡、污损电动自行车号牌的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_158a42322335_29 : Rule :=
  ⟨"违反本条例第十九条第一款规定，不按照规定安装、故意遮挡、污损电动自行车号牌的", "由公安机关交通管理部门责令改正，处警告或者五十元罚款", .impose⟩
theorem rule_158a42322335_29 (e : Evidence) :
    inspectCase check_158a42322335_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_158a42322335_29.situation = .yes ∧ e.responseScope check_158a42322335_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_158a42322335_29.branch e = .yes ∧
    e.record check_158a42322335_29.branch check_158a42322335_29.response = .yes :=
  documented_iff check_158a42322335_29 e
example : tests check_158a42322335_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第三十三条（节选）　违反本条例第二十五条第一款、第二款规定，在建筑物公共门厅、疏散走道、楼梯间、安全出口、消防车通道等区域停放电动自行车或者为电动自行车充电，电动自行车进入载人电梯，违反安全用电要求私拉电线、安装插座给电动自行车充电的，由消防救援机构、公安派出所依照职责分工处警告或者五百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_158a42322335_33 : Rule :=
  ⟨"违反本条例第二十五条第一款、第二款规定，在建筑物公共门厅、疏散走道、楼梯间、安全出口、消防车通道等区域停放电动自行车或者为电动自行车充电，电动自行车进入载人电梯，违反安全用电要求私拉电线、安装插座给电动自行车充电的", "由消防救援机构、公安派出所依照职责分工处警告或者五百元以下罚款", .impose⟩
theorem rule_158a42322335_33 (e : Evidence) :
    inspectCase check_158a42322335_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_158a42322335_33.situation = .yes ∧ e.responseScope check_158a42322335_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_158a42322335_33.branch e = .yes ∧
    e.record check_158a42322335_33.branch check_158a42322335_33.response = .yes :=
  documented_iff check_158a42322335_33 e
example : tests check_158a42322335_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
