import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第八条（节选）　（二）对不履行本规定第六条第（二）项规定职责的，处以五百元至一千元罚款。
处罚条件及认定核对
-/
def check_42b3b55a88c7_8 : Rule :=
  ⟨"（二）对不履行本规定第六条第（二）项规定职责的", "处以五百元至一千元罚款", .impose⟩
theorem rule_42b3b55a88c7_8 (e : Evidence) :
    inspectCase check_42b3b55a88c7_8 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_42b3b55a88c7_8.situation = .yes ∧ e.responseScope check_42b3b55a88c7_8.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_42b3b55a88c7_8.branch e = .yes ∧
    e.record check_42b3b55a88c7_8.branch check_42b3b55a88c7_8.response = .yes :=
  documented_iff check_42b3b55a88c7_8 e
example : tests check_42b3b55a88c7_8 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第三十一条（节选）　对侵占、私分、挪用志愿服务财产和经费的，依照相关法律、法规的规定追究相关人员的责任。
处理依据转引核对
-/
def check_f9c9473f78d8_31 : Rule :=
  ⟨"对侵占、私分、挪用志愿服务财产和经费的", "依照相关法律、法规的规定追究相关人员的责任", .refer⟩
theorem rule_f9c9473f78d8_31 (e : Evidence) :
    inspectCase check_f9c9473f78d8_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f9c9473f78d8_31.situation = .yes ∧ e.responseScope check_f9c9473f78d8_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f9c9473f78d8_31.branch e = .yes ∧
    e.record check_f9c9473f78d8_31.branch check_f9c9473f78d8_31.response = .yes :=
  documented_iff check_f9c9473f78d8_31 e
example : tests check_f9c9473f78d8_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第六十二条（节选）　违反本条例第三十九条规定，规避招标的，责令限期改正，可以处项目合同金额千分之五以上千分之十以下的罚款；对全部或者部分使用政府资金的项目，可以暂停项目执行或者暂停资金拨付；对单位直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_c4f65ec0abb4_62 : Rule :=
  ⟨"违反本条例第三十九条规定，规避招标的", "责令限期改正，可以处项目合同金额千分之五以上千分之十以下的罚款", .rectify⟩
theorem rule_c4f65ec0abb4_62 (e : Evidence) :
    inspectCase check_c4f65ec0abb4_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c4f65ec0abb4_62.situation = .yes ∧ e.responseScope check_c4f65ec0abb4_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c4f65ec0abb4_62.branch e = .yes ∧
    e.record check_c4f65ec0abb4_62.branch check_c4f65ec0abb4_62.response = .yes :=
  documented_iff check_c4f65ec0abb4_62 e
example : tests check_c4f65ec0abb4_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第二十三条（节选）　违反本规定第十条第（六）项、第（八）项、第十一条规定，造成林木毁坏的，依法赔偿损失；由区、县以上林业行政主管部门责令补种毁坏株数一倍以上三倍以下的树木。
赔偿和致损归属核对
-/
def check_bba5986f57b5_23 : Rule :=
  ⟨"违反本规定第十条第（六）项、第（八）项、第十一条规定，造成林木毁坏的", "依法赔偿损失", .compensate⟩
theorem rule_bba5986f57b5_23 (e : Evidence) :
    inspectCase check_bba5986f57b5_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bba5986f57b5_23.situation = .yes ∧ e.responseScope check_bba5986f57b5_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bba5986f57b5_23.branch e = .yes ∧
    e.record check_bba5986f57b5_23.branch check_bba5986f57b5_23.response = .yes :=
  documented_iff check_bba5986f57b5_23 e
example : tests check_bba5986f57b5_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第四十九条（节选）　违反本条例第十八条第五项、第十九条第一款规定的，依照国家有关气瓶安全监督管理的规定进行处罚。
处理依据转引核对
-/
def check_01e3bef050d1_49 : Rule :=
  ⟨"违反本条例第十八条第五项、第十九条第一款规定的", "依照国家有关气瓶安全监督管理的规定进行处罚", .refer⟩
theorem rule_01e3bef050d1_49 (e : Evidence) :
    inspectCase check_01e3bef050d1_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_01e3bef050d1_49.situation = .yes ∧ e.responseScope check_01e3bef050d1_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_01e3bef050d1_49.branch e = .yes ∧
    e.record check_01e3bef050d1_49.branch check_01e3bef050d1_49.response = .yes :=
  documented_iff check_01e3bef050d1_49 e
example : tests check_01e3bef050d1_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第二十六条（节选）　违反本办法规定，不依法缴纳税费的，由税务、工商行政管理等部门按照各自的职责和有关规定处罚。
处罚条件及认定核对
-/
def check_6c90f1998add_26 : Rule :=
  ⟨"违反本办法规定，不依法缴纳税费的", "由税务、工商行政管理等部门按照各自的职责和有关规定处罚", .impose⟩
theorem rule_6c90f1998add_26 (e : Evidence) :
    inspectCase check_6c90f1998add_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6c90f1998add_26.situation = .yes ∧ e.responseScope check_6c90f1998add_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6c90f1998add_26.branch e = .yes ∧
    e.record check_6c90f1998add_26.branch check_6c90f1998add_26.response = .yes :=
  documented_iff check_6c90f1998add_26 e
example : tests check_6c90f1998add_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
