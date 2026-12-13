import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第四十七条（节选）　违反本条例规定，不遵守公园游览秩序，不听从公园管理单位的劝阻、制止，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_d3134a3c0314_47 : Rule :=
  ⟨"违反本条例规定，不遵守公园游览秩序，不听从公园管理单位的劝阻、制止，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》进行处罚", .impose⟩
theorem rule_d3134a3c0314_47 (e : Evidence) :
    inspectCase check_d3134a3c0314_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3134a3c0314_47.situation = .yes ∧ e.responseScope check_d3134a3c0314_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3134a3c0314_47.branch e = .yes ∧
    e.record check_d3134a3c0314_47.branch check_d3134a3c0314_47.response = .yes :=
  documented_iff check_d3134a3c0314_47 e
example : tests check_d3134a3c0314_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第三十条（节选）　行人、非机动车不按照交通信号通行，或者非机动车逆向行驶的，由公安机关交通管理部门对行人予以警告，对非机动车驾驶人处二十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_bae0ef3174bd_30 : Rule :=
  ⟨"行人、非机动车不按照交通信号通行，或者非机动车逆向行驶的", "由公安机关交通管理部门对行人予以警告，对非机动车驾驶人处二十元罚款", .impose⟩
theorem rule_bae0ef3174bd_30 (e : Evidence) :
    inspectCase check_bae0ef3174bd_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bae0ef3174bd_30.situation = .yes ∧ e.responseScope check_bae0ef3174bd_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bae0ef3174bd_30.branch e = .yes ∧
    e.record check_bae0ef3174bd_30.branch check_bae0ef3174bd_30.response = .yes :=
  documented_iff check_bae0ef3174bd_30 e
example : tests check_bae0ef3174bd_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四十六条（节选）　违反本条例第三十六条第三款规定，擅自挪移、破坏或者拆除道路停车设备，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处理。
明示条件分句·处罚条件及认定核对
-/
def check_59751a7ced43_46 : Rule :=
  ⟨"违反本条例第三十六条第三款规定，擅自挪移、破坏或者拆除道路停车设备，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处理", .impose⟩
theorem rule_59751a7ced43_46 (e : Evidence) :
    inspectCase check_59751a7ced43_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59751a7ced43_46.situation = .yes ∧ e.responseScope check_59751a7ced43_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59751a7ced43_46.branch e = .yes ∧
    e.record check_59751a7ced43_46.branch check_59751a7ced43_46.response = .yes :=
  documented_iff check_59751a7ced43_46 e
example : tests check_59751a7ced43_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四十七条（节选）　违反本条例第三十九条第二款规定，机动车在道路两侧公共停车区域内未按照停车指示标志、标线停放的，由公安机关交通管理部门按照机动车在道路上违反规定停放进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_59751a7ced43_47 : Rule :=
  ⟨"违反本条例第三十九条第二款规定，机动车在道路两侧公共停车区域内未按照停车指示标志、标线停放的", "由公安机关交通管理部门按照机动车在道路上违反规定停放进行处罚", .impose⟩
theorem rule_59751a7ced43_47 (e : Evidence) :
    inspectCase check_59751a7ced43_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_59751a7ced43_47.situation = .yes ∧ e.responseScope check_59751a7ced43_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_59751a7ced43_47.branch e = .yes ∧
    e.record check_59751a7ced43_47.branch check_59751a7ced43_47.response = .yes :=
  documented_iff check_59751a7ced43_47 e
example : tests check_59751a7ced43_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第四十五条（节选）　违反本条例第三十一条第一款规定，游艇用于从事捕捞、养殖辅助等活动的，由海事、海洋发展、公安、海警等部门和机构依照相关法律、法规的规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_7d936bc43c44_45 : Rule :=
  ⟨"违反本条例第三十一条第一款规定，游艇用于从事捕捞、养殖辅助等活动的", "由海事、海洋发展、公安、海警等部门和机构依照相关法律、法规的规定处罚", .impose⟩
theorem rule_7d936bc43c44_45 (e : Evidence) :
    inspectCase check_7d936bc43c44_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d936bc43c44_45.situation = .yes ∧ e.responseScope check_7d936bc43c44_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d936bc43c44_45.branch e = .yes ∧
    e.record check_7d936bc43c44_45.branch check_7d936bc43c44_45.response = .yes :=
  documented_iff check_7d936bc43c44_45 e
example : tests check_7d936bc43c44_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
