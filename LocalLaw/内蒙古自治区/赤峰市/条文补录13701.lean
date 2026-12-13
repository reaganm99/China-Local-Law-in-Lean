import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三十八条（节选）　违反本条例规定的行为，《中华人民共和国农产品质量安全法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_d2e50ce4c58f_38 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国农产品质量安全法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_d2e50ce4c58f_38 (e : Evidence) :
    inspectCase check_d2e50ce4c58f_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2e50ce4c58f_38.situation = .yes ∧ e.responseScope check_d2e50ce4c58f_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2e50ce4c58f_38.branch e = .yes ∧
    e.record check_d2e50ce4c58f_38.branch check_d2e50ce4c58f_38.response = .yes :=
  documented_iff check_d2e50ce4c58f_38 e
example : tests check_d2e50ce4c58f_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第四十条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_8447f03c27c9_40 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_8447f03c27c9_40 (e : Evidence) :
    inspectCase check_8447f03c27c9_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8447f03c27c9_40.situation = .yes ∧ e.responseScope check_8447f03c27c9_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8447f03c27c9_40.branch e = .yes ∧
    e.record check_8447f03c27c9_40.branch check_8447f03c27c9_40.response = .yes :=
  documented_iff check_8447f03c27c9_40 e
example : tests check_8447f03c27c9_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第二十六条（节选）　违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_793c0398bb33_26 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_793c0398bb33_26 (e : Evidence) :
    inspectCase check_793c0398bb33_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_793c0398bb33_26.situation = .yes ∧ e.responseScope check_793c0398bb33_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_793c0398bb33_26.branch e = .yes ∧
    e.record check_793c0398bb33_26.branch check_793c0398bb33_26.response = .yes :=
  documented_iff check_793c0398bb33_26 e
example : tests check_793c0398bb33_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第二十七条（节选）　市、旗县区人民政府有关领导人员，违反以水定城、以水定地、以水定人、以水定产，统筹规划、节水优先、高效利用、系统治理的原则决定涉及地下水事项，或者未执行本条例规定的保护管理措施，致使本行政区域地下水水位低于控制水位的，按照有关规定追究责任。
处理依据转引核对
-/
def check_793c0398bb33_27 : Rule :=
  ⟨"市、旗县区人民政府有关领导人员，违反以水定城、以水定地、以水定人、以水定产，统筹规划、节水优先、高效利用、系统治理的原则决定涉及地下水事项，或者未执行本条例规定的保护管理措施，致使本行政区域地下水水位低于控制水位的", "按照有关规定追究责任", .refer⟩
theorem rule_793c0398bb33_27 (e : Evidence) :
    inspectCase check_793c0398bb33_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_793c0398bb33_27.situation = .yes ∧ e.responseScope check_793c0398bb33_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_793c0398bb33_27.branch e = .yes ∧
    e.record check_793c0398bb33_27.branch check_793c0398bb33_27.response = .yes :=
  documented_iff check_793c0398bb33_27 e
example : tests check_793c0398bb33_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第三十三条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_ae57c8ed8677_33 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_ae57c8ed8677_33 (e : Evidence) :
    inspectCase check_ae57c8ed8677_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ae57c8ed8677_33.situation = .yes ∧ e.responseScope check_ae57c8ed8677_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ae57c8ed8677_33.branch e = .yes ∧
    e.record check_ae57c8ed8677_33.branch check_ae57c8ed8677_33.response = .yes :=
  documented_iff check_ae57c8ed8677_33 e
example : tests check_ae57c8ed8677_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第三十三条（节选）　违反本条例规定的行为，《中华人民共和国旅游法》、《内蒙古自治区旅游条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_d778c271d5ab_33 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国旅游法》、《内蒙古自治区旅游条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_d778c271d5ab_33 (e : Evidence) :
    inspectCase check_d778c271d5ab_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d778c271d5ab_33.situation = .yes ∧ e.responseScope check_d778c271d5ab_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d778c271d5ab_33.branch e = .yes ∧
    e.record check_d778c271d5ab_33.branch check_d778c271d5ab_33.response = .yes :=
  documented_iff check_d778c271d5ab_33 e
example : tests check_d778c271d5ab_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第三十七条（节选）　市、旗县区人民政府文化和旅游主管部门及其他有关部门的工作人员在履行监督管理职责中，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_d778c271d5ab_37 : Rule :=
  ⟨"市、旗县区人民政府文化和旅游主管部门及其他有关部门的工作人员在履行监督管理职责中，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_d778c271d5ab_37 (e : Evidence) :
    inspectCase check_d778c271d5ab_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d778c271d5ab_37.situation = .yes ∧ e.responseScope check_d778c271d5ab_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d778c271d5ab_37.branch e = .yes ∧
    e.record check_d778c271d5ab_37.branch check_d778c271d5ab_37.response = .yes :=
  documented_iff check_d778c271d5ab_37 e
example : tests check_d778c271d5ab_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第二十四条（节选）　违反本条例规定的行为，《中华人民共和国道路交通安全法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_0519e3739ad1_24 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国道路交通安全法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_0519e3739ad1_24 (e : Evidence) :
    inspectCase check_0519e3739ad1_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0519e3739ad1_24.situation = .yes ∧ e.responseScope check_0519e3739ad1_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0519e3739ad1_24.branch e = .yes ∧
    e.record check_0519e3739ad1_24.branch check_0519e3739ad1_24.response = .yes :=
  documented_iff check_0519e3739ad1_24 e
example : tests check_0519e3739ad1_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第二十七条（节选）　违反本条例规定的行为，《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_5bf3dd6a2f04_27 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_5bf3dd6a2f04_27 (e : Evidence) :
    inspectCase check_5bf3dd6a2f04_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5bf3dd6a2f04_27.situation = .yes ∧ e.responseScope check_5bf3dd6a2f04_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5bf3dd6a2f04_27.branch e = .yes ∧
    e.record check_5bf3dd6a2f04_27.branch check_5bf3dd6a2f04_27.response = .yes :=
  documented_iff check_5bf3dd6a2f04_27 e
example : tests check_5bf3dd6a2f04_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第二十七条（节选）　对违反本条例规定的行为，《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_f4b4f5e90d3d_27 : Rule :=
  ⟨"对违反本条例规定的行为，《中华人民共和国文物保护法》《内蒙古自治区文物保护条例》等有关法律法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_f4b4f5e90d3d_27 (e : Evidence) :
    inspectCase check_f4b4f5e90d3d_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f4b4f5e90d3d_27.situation = .yes ∧ e.responseScope check_f4b4f5e90d3d_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f4b4f5e90d3d_27.branch e = .yes ∧
    e.record check_f4b4f5e90d3d_27.branch check_f4b4f5e90d3d_27.response = .yes :=
  documented_iff check_f4b4f5e90d3d_27 e
example : tests check_f4b4f5e90d3d_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十九条（节选）　违反本条例规定的行为，国务院《森林草原防灭火条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_467676a4929c_19 : Rule :=
  ⟨"违反本条例规定的行为，国务院《森林草原防灭火条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_467676a4929c_19 (e : Evidence) :
    inspectCase check_467676a4929c_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_467676a4929c_19.situation = .yes ∧ e.responseScope check_467676a4929c_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_467676a4929c_19.branch e = .yes ∧
    e.record check_467676a4929c_19.branch check_467676a4929c_19.response = .yes :=
  documented_iff check_467676a4929c_19 e
example : tests check_467676a4929c_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
