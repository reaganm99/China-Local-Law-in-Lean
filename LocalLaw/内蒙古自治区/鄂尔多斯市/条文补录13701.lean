import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第三十一条（节选）　违反本条例规定的行为，《中华人民共和国文物保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_d45f46b5e009_31 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国文物保护法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_d45f46b5e009_31 (e : Evidence) :
    inspectCase check_d45f46b5e009_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d45f46b5e009_31.situation = .yes ∧ e.responseScope check_d45f46b5e009_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d45f46b5e009_31.branch e = .yes ∧
    e.record check_d45f46b5e009_31.branch check_d45f46b5e009_31.response = .yes :=
  documented_iff check_d45f46b5e009_31 e
example : tests check_d45f46b5e009_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第三十五条（节选）　违反本条例规定的行为，《中华人民共和国道路交通安全法》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_445459cded0a_35 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国道路交通安全法》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_445459cded0a_35 (e : Evidence) :
    inspectCase check_445459cded0a_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_445459cded0a_35.situation = .yes ∧ e.responseScope check_445459cded0a_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_445459cded0a_35.branch e = .yes ∧
    e.record check_445459cded0a_35.branch check_445459cded0a_35.response = .yes :=
  documented_iff check_445459cded0a_35 e
example : tests check_445459cded0a_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
原文节选
第五十三条（节选）　违反本条例规定的行为，《中华人民共和国安全生产法》等有关法律、法规已作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_7a0f5ab5fc11_53 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国安全生产法》等有关法律、法规已作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_7a0f5ab5fc11_53 (e : Evidence) :
    inspectCase check_7a0f5ab5fc11_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a0f5ab5fc11_53.situation = .yes ∧ e.responseScope check_7a0f5ab5fc11_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a0f5ab5fc11_53.branch e = .yes ∧
    e.record check_7a0f5ab5fc11_53.branch check_7a0f5ab5fc11_53.response = .yes :=
  documented_iff check_7a0f5ab5fc11_53 e
example : tests check_7a0f5ab5fc11_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第五十四条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_b092dfed780c_54 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》、《内蒙古自治区大气污染防治条例》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_b092dfed780c_54 (e : Evidence) :
    inspectCase check_b092dfed780c_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b092dfed780c_54.situation = .yes ∧ e.responseScope check_b092dfed780c_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b092dfed780c_54.branch e = .yes ∧
    e.record check_b092dfed780c_54.branch check_b092dfed780c_54.response = .yes :=
  documented_iff check_b092dfed780c_54 e
example : tests check_b092dfed780c_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第二十九条（节选）　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_f22cbfba19cb_29 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_f22cbfba19cb_29 (e : Evidence) :
    inspectCase check_f22cbfba19cb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f22cbfba19cb_29.situation = .yes ∧ e.responseScope check_f22cbfba19cb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f22cbfba19cb_29.branch e = .yes ∧
    e.record check_f22cbfba19cb_29.branch check_f22cbfba19cb_29.response = .yes :=
  documented_iff check_f22cbfba19cb_29 e
example : tests check_f22cbfba19cb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第五十条（节选）　违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_50b22565abb8_50 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国水法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_50b22565abb8_50 (e : Evidence) :
    inspectCase check_50b22565abb8_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_50b22565abb8_50.situation = .yes ∧ e.responseScope check_50b22565abb8_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_50b22565abb8_50.branch e = .yes ∧
    e.record check_50b22565abb8_50.branch check_50b22565abb8_50.response = .yes :=
  documented_iff check_50b22565abb8_50 e
example : tests check_50b22565abb8_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
原文节选
第二十九条（节选）　违反本条例规定的行为，《中华人民共和国畜牧法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_64b1d751ff19_29 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国畜牧法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_64b1d751ff19_29 (e : Evidence) :
    inspectCase check_64b1d751ff19_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64b1d751ff19_29.situation = .yes ∧ e.responseScope check_64b1d751ff19_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64b1d751ff19_29.branch e = .yes ∧
    e.record check_64b1d751ff19_29.branch check_64b1d751ff19_29.response = .yes :=
  documented_iff check_64b1d751ff19_29 e
example : tests check_64b1d751ff19_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第三十七条（节选）　违反本条例规定的行为，《中华人民共和国黄河保护法》等有关法律、法规已经作出具体处罚规定的，从其规定。
处理依据转引核对
-/
def check_149fc2916d13_37 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国黄河保护法》等有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_149fc2916d13_37 (e : Evidence) :
    inspectCase check_149fc2916d13_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_149fc2916d13_37.situation = .yes ∧ e.responseScope check_149fc2916d13_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_149fc2916d13_37.branch e = .yes ∧
    e.record check_149fc2916d13_37.branch check_149fc2916d13_37.response = .yes :=
  documented_iff check_149fc2916d13_37 e
example : tests check_149fc2916d13_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
