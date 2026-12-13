import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第二十四条（节选）　违反本条例第十五条规定擅自举办大型劳动力、人才交流洽谈会的，由劳动和社会保障、人事行政主管部门没收违法所得。
明示条件分句·处罚条件及认定核对
-/
def check_114b03176ccc_24 : Rule :=
  ⟨"违反本条例第十五条规定擅自举办大型劳动力、人才交流洽谈会的", "由劳动和社会保障、人事行政主管部门没收违法所得", .impose⟩
theorem rule_114b03176ccc_24 (e : Evidence) :
    inspectCase check_114b03176ccc_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_114b03176ccc_24.situation = .yes ∧ e.responseScope check_114b03176ccc_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_114b03176ccc_24.branch e = .yes ∧
    e.record check_114b03176ccc_24.branch check_114b03176ccc_24.response = .yes :=
  documented_iff check_114b03176ccc_24 e
example : tests check_114b03176ccc_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第二十九条（节选）　违反本条例第二十一条规定，在办公场所和除犬类经营场所外的各类经营场所养犬的，由公安机关责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_b1f6bf4449de_29 : Rule :=
  ⟨"违反本条例第二十一条规定，在办公场所和除犬类经营场所外的各类经营场所养犬的", "由公安机关责令限期改正", .rectify⟩
theorem rule_b1f6bf4449de_29 (e : Evidence) :
    inspectCase check_b1f6bf4449de_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1f6bf4449de_29.situation = .yes ∧ e.responseScope check_b1f6bf4449de_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1f6bf4449de_29.branch e = .yes ∧
    e.record check_b1f6bf4449de_29.branch check_b1f6bf4449de_29.response = .yes :=
  documented_iff check_b1f6bf4449de_29 e
example : tests check_b1f6bf4449de_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第二十九条（节选）　违反本条例第二十三条第一款规定的，由环境保护行政主管部门或者公安机关按照有关法律、法规规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_16cacf10d39e_29 : Rule :=
  ⟨"违反本条例第二十三条第一款规定的", "由环境保护行政主管部门或者公安机关按照有关法律、法规规定处罚", .impose⟩
theorem rule_16cacf10d39e_29 (e : Evidence) :
    inspectCase check_16cacf10d39e_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16cacf10d39e_29.situation = .yes ∧ e.responseScope check_16cacf10d39e_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16cacf10d39e_29.branch e = .yes ∧
    e.record check_16cacf10d39e_29.branch check_16cacf10d39e_29.response = .yes :=
  documented_iff check_16cacf10d39e_29 e
example : tests check_16cacf10d39e_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十四条（节选）　对依法应当编制城乡规划而未组织编制，或者未按法定程序编制、审批、修改、调整城乡规划的，依法由上级人民政府责令改正，通报批评；
明示条件分句·责令事项及前提核对
-/
def check_4bcc27febdad_74 : Rule :=
  ⟨"对依法应当编制城乡规划而未组织编制，或者未按法定程序编制、审批、修改、调整城乡规划的", "依法由上级人民政府责令改正，通报批评", .rectify⟩
theorem rule_4bcc27febdad_74 (e : Evidence) :
    inspectCase check_4bcc27febdad_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bcc27febdad_74.situation = .yes ∧ e.responseScope check_4bcc27febdad_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bcc27febdad_74.branch e = .yes ∧
    e.record check_4bcc27febdad_74.branch check_4bcc27febdad_74.response = .yes :=
  documented_iff check_4bcc27febdad_74 e
example : tests check_4bcc27febdad_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三十三条（节选）　房地产开发企业不按期参加年审的，由原资质审批部门吊销其《房地产开发企业资质证书》。
明示条件分句·处罚条件及认定核对
-/
def check_8b7e46a3ca14_33 : Rule :=
  ⟨"房地产开发企业不按期参加年审的", "由原资质审批部门吊销其《房地产开发企业资质证书》", .impose⟩
theorem rule_8b7e46a3ca14_33 (e : Evidence) :
    inspectCase check_8b7e46a3ca14_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b7e46a3ca14_33.situation = .yes ∧ e.responseScope check_8b7e46a3ca14_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b7e46a3ca14_33.branch e = .yes ∧
    e.record check_8b7e46a3ca14_33.branch check_8b7e46a3ca14_33.response = .yes :=
  documented_iff check_8b7e46a3ca14_33 e
example : tests check_8b7e46a3ca14_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十七条（节选）　违反本条例规定的，由民政、工商行政管理、人力资源和社会保障、公安等相关部门按照各自职责依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_194f17f0e88d_37 : Rule :=
  ⟨"违反本条例规定的", "由民政、工商行政管理、人力资源和社会保障、公安等相关部门按照各自职责依法追究法律责任", .liability⟩
theorem rule_194f17f0e88d_37 (e : Evidence) :
    inspectCase check_194f17f0e88d_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_194f17f0e88d_37.situation = .yes ∧ e.responseScope check_194f17f0e88d_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_194f17f0e88d_37.branch e = .yes ∧
    e.record check_194f17f0e88d_37.branch check_194f17f0e88d_37.response = .yes :=
  documented_iff check_194f17f0e88d_37 e
example : tests check_194f17f0e88d_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十二条（节选）　违反本条例第十九条第二款、第二十二条、第二十三条第一款规定，学校未履行卫生和安全管理职责、未制定突发事件应急预案、未开展应急演练的，由有关主管部门责令其限期改正；
明示条件分句·责令事项及前提核对
-/
def check_99d6c6655cee_52 : Rule :=
  ⟨"违反本条例第十九条第二款、第二十二条、第二十三条第一款规定，学校未履行卫生和安全管理职责、未制定突发事件应急预案、未开展应急演练的", "由有关主管部门责令其限期改正", .rectify⟩
theorem rule_99d6c6655cee_52 (e : Evidence) :
    inspectCase check_99d6c6655cee_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99d6c6655cee_52.situation = .yes ∧ e.responseScope check_99d6c6655cee_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99d6c6655cee_52.branch e = .yes ∧
    e.record check_99d6c6655cee_52.branch check_99d6c6655cee_52.response = .yes :=
  documented_iff check_99d6c6655cee_52 e
example : tests check_99d6c6655cee_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十八条（节选）　社会团体、其他组织及其工作人员侵害未成年人合法权益或者不履行保护未成年人相关义务的，由相关主管部门或者其他有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_99d6c6655cee_58 : Rule :=
  ⟨"社会团体、其他组织及其工作人员侵害未成年人合法权益或者不履行保护未成年人相关义务的", "由相关主管部门或者其他有关部门责令改正", .rectify⟩
theorem rule_99d6c6655cee_58 (e : Evidence) :
    inspectCase check_99d6c6655cee_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99d6c6655cee_58.situation = .yes ∧ e.responseScope check_99d6c6655cee_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99d6c6655cee_58.branch e = .yes ∧
    e.record check_99d6c6655cee_58.branch check_99d6c6655cee_58.response = .yes :=
  documented_iff check_99d6c6655cee_58 e
example : tests check_99d6c6655cee_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十四条（节选）　违反本条例第十六条规定，在长城保护范围内修建坟墓的，由长城所在地旗县区人民政府会同其他有关部门按照各自职责，责令停止或者改正；
明示条件分句·责令事项及前提核对
-/
def check_ba4ec63e8bdc_24 : Rule :=
  ⟨"违反本条例第十六条规定，在长城保护范围内修建坟墓的", "由长城所在地旗县区人民政府会同其他有关部门按照各自职责，责令停止或者改正", .rectify⟩
theorem rule_ba4ec63e8bdc_24 (e : Evidence) :
    inspectCase check_ba4ec63e8bdc_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ba4ec63e8bdc_24.situation = .yes ∧ e.responseScope check_ba4ec63e8bdc_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ba4ec63e8bdc_24.branch e = .yes ∧
    e.record check_ba4ec63e8bdc_24.branch check_ba4ec63e8bdc_24.response = .yes :=
  documented_iff check_ba4ec63e8bdc_24 e
example : tests check_ba4ec63e8bdc_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
