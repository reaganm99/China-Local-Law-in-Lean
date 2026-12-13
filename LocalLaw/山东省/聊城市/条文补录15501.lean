import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第四十条（节选）　不按规定植入电子芯片、电子芯片损毁或者灭失未重新植入的，由农业农村部门责令改正，每只处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_9ff6b7dfdd39_40 : Rule :=
  ⟨"不按规定植入电子芯片、电子芯片损毁或者灭失未重新植入的", "由农业农村部门责令改正，每只处二百元罚款", .impose⟩
theorem rule_9ff6b7dfdd39_40 (e : Evidence) :
    inspectCase check_9ff6b7dfdd39_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ff6b7dfdd39_40.situation = .yes ∧ e.responseScope check_9ff6b7dfdd39_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ff6b7dfdd39_40.branch e = .yes ∧
    e.record check_9ff6b7dfdd39_40.branch check_9ff6b7dfdd39_40.response = .yes :=
  documented_iff check_9ff6b7dfdd39_40 e
example : tests check_9ff6b7dfdd39_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四十三条（节选）　违反本条例规定，从建筑物或者其他高空抛掷物品，有危害他人人身安全、公私财产安全或者公共安全危险的，由公安机关依法作出治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_fe26c23acc48_43 : Rule :=
  ⟨"违反本条例规定，从建筑物或者其他高空抛掷物品，有危害他人人身安全、公私财产安全或者公共安全危险的", "由公安机关依法作出治安处罚", .impose⟩
theorem rule_fe26c23acc48_43 (e : Evidence) :
    inspectCase check_fe26c23acc48_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fe26c23acc48_43.situation = .yes ∧ e.responseScope check_fe26c23acc48_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fe26c23acc48_43.branch e = .yes ∧
    e.record check_fe26c23acc48_43.branch check_fe26c23acc48_43.response = .yes :=
  documented_iff check_fe26c23acc48_43 e
example : tests check_fe26c23acc48_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第四十五条（节选）　物业服务人违反本条例第十七条第一款第一项规定，未履行相关消防安全职责的，由消防救援部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_3c46f8904565_45 : Rule :=
  ⟨"物业服务人违反本条例第十七条第一款第一项规定，未履行相关消防安全职责的", "由消防救援部门责令限期改正", .rectify⟩
theorem rule_3c46f8904565_45 (e : Evidence) :
    inspectCase check_3c46f8904565_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c46f8904565_45.situation = .yes ∧ e.responseScope check_3c46f8904565_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c46f8904565_45.branch e = .yes ∧
    e.record check_3c46f8904565_45.branch check_3c46f8904565_45.response = .yes :=
  documented_iff check_3c46f8904565_45 e
example : tests check_3c46f8904565_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十五条（节选）　违反本条例第九条第一款规定的，对机动车驾驶人处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c558358b5288_65 : Rule :=
  ⟨"违反本条例第九条第一款规定的", "对机动车驾驶人处二百元罚款", .impose⟩
theorem rule_c558358b5288_65 (e : Evidence) :
    inspectCase check_c558358b5288_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_65.situation = .yes ∧ e.responseScope check_c558358b5288_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_65.branch e = .yes ∧
    e.record check_c558358b5288_65.branch check_c558358b5288_65.response = .yes :=
  documented_iff check_c558358b5288_65 e
example : tests check_c558358b5288_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十七条（节选）　违反本条例第十三条规定的，由公安机关交通管理部门责令其限期改正，处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c558358b5288_67 : Rule :=
  ⟨"违反本条例第十三条规定的", "由公安机关交通管理部门责令其限期改正，处二百元罚款", .impose⟩
theorem rule_c558358b5288_67 (e : Evidence) :
    inspectCase check_c558358b5288_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_67.situation = .yes ∧ e.responseScope check_c558358b5288_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_67.branch e = .yes ∧
    e.record check_c558358b5288_67.branch check_c558358b5288_67.response = .yes :=
  documented_iff check_c558358b5288_67 e
example : tests check_c558358b5288_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七十六条（节选）　违反本条例第三十八条规定，拒绝驶离高速公路的，由公安机关高速公路交通管理部门对驾驶人处二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c558358b5288_76 : Rule :=
  ⟨"违反本条例第三十八条规定，拒绝驶离高速公路的", "由公安机关高速公路交通管理部门对驾驶人处二千元罚款", .impose⟩
theorem rule_c558358b5288_76 (e : Evidence) :
    inspectCase check_c558358b5288_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_76.situation = .yes ∧ e.responseScope check_c558358b5288_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_76.branch e = .yes ∧
    e.record check_c558358b5288_76.branch check_c558358b5288_76.response = .yes :=
  documented_iff check_c558358b5288_76 e
example : tests check_c558358b5288_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七十八条（节选）　违反本条例第四十四条第一项至第六项和第四十五条规定的，处警告或者二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c558358b5288_78 : Rule :=
  ⟨"违反本条例第四十四条第一项至第六项和第四十五条规定的", "处警告或者二十元罚款", .impose⟩
theorem rule_c558358b5288_78 (e : Evidence) :
    inspectCase check_c558358b5288_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_78.situation = .yes ∧ e.responseScope check_c558358b5288_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_78.branch e = .yes ∧
    e.record check_c558358b5288_78.branch check_c558358b5288_78.response = .yes :=
  documented_iff check_c558358b5288_78 e
example : tests check_c558358b5288_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第七十九条（节选）　违反本条例第四十八条第二款规定，未及时撤离现场妨碍道路通行的，由公安机关交通管理部门责令其撤离现场，恢复交通，并可以处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c558358b5288_79 : Rule :=
  ⟨"违反本条例第四十八条第二款规定，未及时撤离现场妨碍道路通行的", "由公安机关交通管理部门责令其撤离现场，恢复交通，并可以处二百元罚款", .impose⟩
theorem rule_c558358b5288_79 (e : Evidence) :
    inspectCase check_c558358b5288_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c558358b5288_79.situation = .yes ∧ e.responseScope check_c558358b5288_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c558358b5288_79.branch e = .yes ∧
    e.record check_c558358b5288_79.branch check_c558358b5288_79.response = .yes :=
  documented_iff check_c558358b5288_79 e
example : tests check_c558358b5288_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
