import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十一条（节选）　信访人提出的请求，依法应当通过行政许可、行政确认、行政裁决、行政给付、行政处罚、行政强制等途径解决的，有关行政机关应当依照有关法律、法规规定的程序处理。
明列前提下的处理依据转引核对
-/
def check_b6b5b679d27a_31 : Rule :=
  ⟨"信访人提出的请求，依法应当通过行政许可、行政确认、行政裁决、行政给付、行政处罚、行政强制等途径解决的", "有关行政机关应当依照有关法律、法规规定的程序处理", .refer⟩
theorem rule_b6b5b679d27a_31 (e : Evidence) :
    inspectCase check_b6b5b679d27a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b6b5b679d27a_31.situation = .yes ∧ e.responseScope check_b6b5b679d27a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b6b5b679d27a_31.branch e = .yes ∧
    e.record check_b6b5b679d27a_31.branch check_b6b5b679d27a_31.response = .yes :=
  documented_iff check_b6b5b679d27a_31 e
example : tests check_b6b5b679d27a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十八条（节选）　造成重大农业环境污染或者农业资源破坏事故，导致国家、集体和个人财产重大损失或者人身伤亡，构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_65d92ce3a959_38 : Rule :=
  ⟨"造成重大农业环境污染或者农业资源破坏事故，导致国家、集体和个人财产重大损失或者人身伤亡，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_65d92ce3a959_38 (e : Evidence) :
    inspectCase check_65d92ce3a959_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65d92ce3a959_38.situation = .yes ∧ e.responseScope check_65d92ce3a959_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65d92ce3a959_38.branch e = .yes ∧
    e.record check_65d92ce3a959_38.branch check_65d92ce3a959_38.response = .yes :=
  documented_iff check_65d92ce3a959_38 e
example : tests check_65d92ce3a959_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十二条（节选）　将本条例第六条第一项至第四项所列假冒伪劣商品用于经营性服务或者作为经营活动的奖品、赠品的，责令停止使用；
明列前提下的责令事项及前提核对
-/
def check_afb0a8326d07_22 : Rule :=
  ⟨"将本条例第六条第一项至第四项所列假冒伪劣商品用于经营性服务或者作为经营活动的奖品、赠品的", "责令停止使用", .rectify⟩
theorem rule_afb0a8326d07_22 (e : Evidence) :
    inspectCase check_afb0a8326d07_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_afb0a8326d07_22.situation = .yes ∧ e.responseScope check_afb0a8326d07_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_afb0a8326d07_22.branch e = .yes ∧
    e.record check_afb0a8326d07_22.branch check_afb0a8326d07_22.response = .yes :=
  documented_iff check_afb0a8326d07_22 e
example : tests check_afb0a8326d07_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第九十二条（节选）　县级以上地方人民政府物业管理行政主管部门、街道办事处（乡镇人民政府）以及其他有关主管部门的工作人员滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的，依法给予处分；
明列前提下的处分对象及认定核对
-/
def check_4ba1afce5484_92 : Rule :=
  ⟨"县级以上地方人民政府物业管理行政主管部门、街道办事处（乡镇人民政府）以及其他有关主管部门的工作人员滥用职权、玩忽职守、徇私舞弊，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_4ba1afce5484_92 (e : Evidence) :
    inspectCase check_4ba1afce5484_92 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ba1afce5484_92.situation = .yes ∧ e.responseScope check_4ba1afce5484_92.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ba1afce5484_92.branch e = .yes ∧
    e.record check_4ba1afce5484_92.branch check_4ba1afce5484_92.response = .yes :=
  documented_iff check_4ba1afce5484_92 e
example : tests check_4ba1afce5484_92 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第五十四条（节选）　邮政、物流、快递企业违反本条例规定，未要求寄件人完整准确地填写并如实记录或者保存寄件人和收件人信息、收寄物品信息，或者信息保存期限少于一年，发生涉毒案件的，由县（市、区）公安机关处以五千元以上五万元以下罚款。
明列前提下的处罚条件及认定核对
-/
def check_e3534dd3b7ce_54 : Rule :=
  ⟨"邮政、物流、快递企业违反本条例规定，未要求寄件人完整准确地填写并如实记录或者保存寄件人和收件人信息、收寄物品信息，或者信息保存期限少于一年，发生涉毒案件的", "由县（市、区）公安机关处以五千元以上五万元以下罚款", .impose⟩
theorem rule_e3534dd3b7ce_54 (e : Evidence) :
    inspectCase check_e3534dd3b7ce_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3534dd3b7ce_54.situation = .yes ∧ e.responseScope check_e3534dd3b7ce_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3534dd3b7ce_54.branch e = .yes ∧
    e.record check_e3534dd3b7ce_54.branch check_e3534dd3b7ce_54.response = .yes :=
  documented_iff check_e3534dd3b7ce_54 e
example : tests check_e3534dd3b7ce_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第五十九条（节选）　有关部门的工作人员在禁毒工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_e3534dd3b7ce_59 : Rule :=
  ⟨"有关部门的工作人员在禁毒工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e3534dd3b7ce_59 (e : Evidence) :
    inspectCase check_e3534dd3b7ce_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3534dd3b7ce_59.situation = .yes ∧ e.responseScope check_e3534dd3b7ce_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3534dd3b7ce_59.branch e = .yes ∧
    e.record check_e3534dd3b7ce_59.branch check_e3534dd3b7ce_59.response = .yes :=
  documented_iff check_e3534dd3b7ce_59 e
example : tests check_e3534dd3b7ce_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十六条（节选）　违反本条例规定，故意传播艾滋病，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_bad29c58b597_36 : Rule :=
  ⟨"违反本条例规定，故意传播艾滋病，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bad29c58b597_36 (e : Evidence) :
    inspectCase check_bad29c58b597_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bad29c58b597_36.situation = .yes ∧ e.responseScope check_bad29c58b597_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bad29c58b597_36.branch e = .yes ∧
    e.record check_bad29c58b597_36.branch check_bad29c58b597_36.response = .yes :=
  documented_iff check_bad29c58b597_36 e
example : tests check_bad29c58b597_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第六十四条（节选）　交通运输部门、公安机关的工作人员玩忽职守、徇私舞弊、滥用职权，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_c88e4faede7c_64 : Rule :=
  ⟨"交通运输部门、公安机关的工作人员玩忽职守、徇私舞弊、滥用职权，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c88e4faede7c_64 (e : Evidence) :
    inspectCase check_c88e4faede7c_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c88e4faede7c_64.situation = .yes ∧ e.responseScope check_c88e4faede7c_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c88e4faede7c_64.branch e = .yes ∧
    e.record check_c88e4faede7c_64.branch check_c88e4faede7c_64.response = .yes :=
  documented_iff check_c88e4faede7c_64 e
example : tests check_c88e4faede7c_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
