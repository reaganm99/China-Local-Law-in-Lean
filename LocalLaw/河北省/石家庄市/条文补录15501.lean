import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第六十五条（节选）　公用企业、中介机构和行业协会商会损害营商环境的，除依照有关法律法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入国家企业信用信息公示系统或者信用信息共享平台。
明示条件分句·追责前提及认定核对
-/
def check_cc0a9c3d7703_65 : Rule :=
  ⟨"公用企业、中介机构和行业协会商会损害营商环境的", "除依照有关法律法规承担法律责任外，有关部门应当按照国家和省有关规定将违法情况纳入国家企业信用信息公示系统或者信用信息共享平台", .liability⟩
theorem rule_cc0a9c3d7703_65 (e : Evidence) :
    inspectCase check_cc0a9c3d7703_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc0a9c3d7703_65.situation = .yes ∧ e.responseScope check_cc0a9c3d7703_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc0a9c3d7703_65.branch e = .yes ∧
    e.record check_cc0a9c3d7703_65.branch check_cc0a9c3d7703_65.response = .yes :=
  documented_iff check_cc0a9c3d7703_65 e
example : tests check_cc0a9c3d7703_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第二十三条（节选）　驾驶人不在现场，妨碍其他车辆、行人通行的，处以一百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c660a187536d_23 : Rule :=
  ⟨"驾驶人不在现场，妨碍其他车辆、行人通行的", "处以一百元罚款", .impose⟩
theorem rule_c660a187536d_23 (e : Evidence) :
    inspectCase check_c660a187536d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c660a187536d_23.situation = .yes ∧ e.responseScope check_c660a187536d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c660a187536d_23.branch e = .yes ∧
    e.record check_c660a187536d_23.branch check_c660a187536d_23.response = .yes :=
  documented_iff check_c660a187536d_23 e
example : tests check_c660a187536d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第二十四条（节选）　违反本条例第十条第十一项规定，占用消防通道停放车辆的，由消防部门对个人处以警告或者五百元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c660a187536d_24 : Rule :=
  ⟨"违反本条例第十条第十一项规定，占用消防通道停放车辆的", "由消防部门对个人处以警告或者五百元以下罚款", .impose⟩
theorem rule_c660a187536d_24 (e : Evidence) :
    inspectCase check_c660a187536d_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c660a187536d_24.situation = .yes ∧ e.responseScope check_c660a187536d_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c660a187536d_24.branch e = .yes ∧
    e.record check_c660a187536d_24.branch check_c660a187536d_24.response = .yes :=
  documented_iff check_c660a187536d_24 e
example : tests check_c660a187536d_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_6b8c23510926_61 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_6b8c23510926_61 (e : Evidence) :
    inspectCase check_6b8c23510926_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b8c23510926_61.situation = .yes ∧ e.responseScope check_6b8c23510926_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b8c23510926_61.branch e = .yes ∧
    e.record check_6b8c23510926_61.branch check_6b8c23510926_61.response = .yes :=
  documented_iff check_6b8c23510926_61 e
example : tests check_6b8c23510926_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第七十条（节选）　单位燃用不符合国家和省、市规定标准的煤炭及其制品的，由县级以上环境保护主管部门责令改正，处货值一倍以上三倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_685506ab50f3_70 : Rule :=
  ⟨"单位燃用不符合国家和省、市规定标准的煤炭及其制品的", "由县级以上环境保护主管部门责令改正，处货值一倍以上三倍以下的罚款", .impose⟩
theorem rule_685506ab50f3_70 (e : Evidence) :
    inspectCase check_685506ab50f3_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_685506ab50f3_70.situation = .yes ∧ e.responseScope check_685506ab50f3_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_685506ab50f3_70.branch e = .yes ∧
    e.record check_685506ab50f3_70.branch check_685506ab50f3_70.response = .yes :=
  documented_iff check_685506ab50f3_70 e
example : tests check_685506ab50f3_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三十四条（节选）　违反本条例第二十七条第二款规定，扰乱公共秩序，损害公共利益，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_529e4f948d9e_34 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，扰乱公共秩序，损害公共利益，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_529e4f948d9e_34 (e : Evidence) :
    inspectCase check_529e4f948d9e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_529e4f948d9e_34.situation = .yes ∧ e.responseScope check_529e4f948d9e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_529e4f948d9e_34.branch e = .yes ∧
    e.record check_529e4f948d9e_34.branch check_529e4f948d9e_34.response = .yes :=
  documented_iff check_529e4f948d9e_34 e
example : tests check_529e4f948d9e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
