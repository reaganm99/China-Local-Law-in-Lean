import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第二十三条（节选）　犬只伤人的,养犬人应当立即将伤者送医疗机构诊治，先行垫付医疗费用，造成他人人身损害或者财产损失的，依法承担责任。
明示条件分句·追责前提及认定核对
-/
def check_997e8192ec38_23 : Rule :=
  ⟨"犬只伤人的,养犬人应当立即将伤者送医疗机构诊治，先行垫付医疗费用，造成他人人身损害或者财产损失的", "依法承担责任", .liability⟩
theorem rule_997e8192ec38_23 (e : Evidence) :
    inspectCase check_997e8192ec38_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_997e8192ec38_23.situation = .yes ∧ e.responseScope check_997e8192ec38_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_997e8192ec38_23.branch e = .yes ∧
    e.record check_997e8192ec38_23.branch check_997e8192ec38_23.response = .yes :=
  documented_iff check_997e8192ec38_23 e
example : tests check_997e8192ec38_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第二十七条（节选）　违反本条例第十二条第四项规定，机动车不按停车泊位的标识方向停放的，由公安机关交通管理部门或者综合行政执法部门按照规定职责处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_32d176ff7408_27 : Rule :=
  ⟨"违反本条例第十二条第四项规定，机动车不按停车泊位的标识方向停放的", "由公安机关交通管理部门或者综合行政执法部门按照规定职责处五十元罚款", .impose⟩
theorem rule_32d176ff7408_27 (e : Evidence) :
    inspectCase check_32d176ff7408_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32d176ff7408_27.situation = .yes ∧ e.responseScope check_32d176ff7408_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32d176ff7408_27.branch e = .yes ∧
    e.record check_32d176ff7408_27.branch check_32d176ff7408_27.response = .yes :=
  documented_iff check_32d176ff7408_27 e
example : tests check_32d176ff7408_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
