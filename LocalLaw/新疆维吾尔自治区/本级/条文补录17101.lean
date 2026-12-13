import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十二条（节选）　建筑工程的承建方或者建设方，采购、安装、使用本条例第十六条所列产品的，承担销售者的责任。
明列前提下的追责前提及认定核对
-/
def check_8cdc854803cc_22 : Rule :=
  ⟨"建筑工程的承建方或者建设方，采购、安装、使用本条例第十六条所列产品的", "承担销售者的责任", .liability⟩
theorem rule_8cdc854803cc_22 (e : Evidence) :
    inspectCase check_8cdc854803cc_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8cdc854803cc_22.situation = .yes ∧ e.responseScope check_8cdc854803cc_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8cdc854803cc_22.branch e = .yes ∧
    e.record check_8cdc854803cc_22.branch check_8cdc854803cc_22.response = .yes :=
  documented_iff check_8cdc854803cc_22 e
example : tests check_8cdc854803cc_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十五条（节选）　违反本条例规定，应当给予行政处罚的其他行为，依照有关法律、法规的规定处罚，构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_1ac8ba9c4060_45 : Rule :=
  ⟨"违反本条例规定，应当给予行政处罚的其他行为，依照有关法律、法规的规定处罚，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1ac8ba9c4060_45 (e : Evidence) :
    inspectCase check_1ac8ba9c4060_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ac8ba9c4060_45.situation = .yes ∧ e.responseScope check_1ac8ba9c4060_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ac8ba9c4060_45.branch e = .yes ∧
    e.record check_1ac8ba9c4060_45.branch check_1ac8ba9c4060_45.response = .yes :=
  documented_iff check_1ac8ba9c4060_45 e
example : tests check_1ac8ba9c4060_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十四条（节选）　被申请人违反人身安全保护令，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_52977c5b15ff_34 : Rule :=
  ⟨"被申请人违反人身安全保护令，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_52977c5b15ff_34 (e : Evidence) :
    inspectCase check_52977c5b15ff_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_52977c5b15ff_34.situation = .yes ∧ e.responseScope check_52977c5b15ff_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_52977c5b15ff_34.branch e = .yes ∧
    e.record check_52977c5b15ff_34.branch check_52977c5b15ff_34.response = .yes :=
  documented_iff check_52977c5b15ff_34 e
example : tests check_52977c5b15ff_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第五十八条（节选）　违反本条例规定，应当追究法律责任的其他行为，依照有关法律、法规处罚，构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_2a37d639f7de_58 : Rule :=
  ⟨"违反本条例规定，应当追究法律责任的其他行为，依照有关法律、法规处罚，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2a37d639f7de_58 (e : Evidence) :
    inspectCase check_2a37d639f7de_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a37d639f7de_58.situation = .yes ∧ e.responseScope check_2a37d639f7de_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a37d639f7de_58.branch e = .yes ∧
    e.record check_2a37d639f7de_58.branch check_2a37d639f7de_58.response = .yes :=
  documented_iff check_2a37d639f7de_58 e
example : tests check_2a37d639f7de_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十九条（节选）　网信、通信、公安等主管部门负责人及其工作人员在防范和惩治网络虚假信息工作中，玩忽职守、滥用职权、徇私舞弊或者利用职务上的便利索取、收受他人财物构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_9f36dea8153e_19 : Rule :=
  ⟨"网信、通信、公安等主管部门负责人及其工作人员在防范和惩治网络虚假信息工作中，玩忽职守、滥用职权、徇私舞弊或者利用职务上的便利索取、收受他人财物构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9f36dea8153e_19 (e : Evidence) :
    inspectCase check_9f36dea8153e_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f36dea8153e_19.situation = .yes ∧ e.responseScope check_9f36dea8153e_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f36dea8153e_19.branch e = .yes ∧
    e.record check_9f36dea8153e_19.branch check_9f36dea8153e_19.response = .yes :=
  documented_iff check_9f36dea8153e_19 e
example : tests check_9f36dea8153e_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
