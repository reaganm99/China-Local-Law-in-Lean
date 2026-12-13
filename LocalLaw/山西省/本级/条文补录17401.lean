import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十七条（节选）　情节严重的，由有关部门对责任人给予行政处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ba35a0ef2261_37 : Rule :=
  ⟨"情节严重的", "由有关部门对责任人给予行政处分", .assignment⟩
theorem rule_ba35a0ef2261_37 (e : Evidence) :
    applyRule check_ba35a0ef2261_37 e = result check_ba35a0ef2261_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba35a0ef2261_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba35a0ef2261_37.response = .yes :=
  triggered_iff check_ba35a0ef2261_37 e
example : tests check_ba35a0ef2261_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第七条（节选）　用非货币财产出资的，由全体成员评估作价。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ea300d78147b_7 : Rule :=
  ⟨"用非货币财产出资的", "由全体成员评估作价", .assignment⟩
theorem rule_ea300d78147b_7 (e : Evidence) :
    applyRule check_ea300d78147b_7 e = result check_ea300d78147b_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea300d78147b_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea300d78147b_7.response = .yes :=
  triggered_iff check_ea300d78147b_7 e
example : tests check_ea300d78147b_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十九条（节选）　逾期未改正的，不列入财政扶持范围。
条件或办理时点对应的完整前件与排除分支
-/
def check_ea300d78147b_29 : Rule :=
  ⟨"逾期未改正的", "不列入财政扶持范围", .exclusion⟩
theorem rule_ea300d78147b_29 (e : Evidence) :
    applyRule check_ea300d78147b_29 e = result check_ea300d78147b_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea300d78147b_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea300d78147b_29.response = .yes :=
  triggered_iff check_ea300d78147b_29 e
example : tests check_ea300d78147b_29 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第四十一条（节选）　拒不改正的，按照劳动保障监察条例第三十条的规定予以处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7eb5d47f2ead_41 : Rule :=
  ⟨"拒不改正的", "按照劳动保障监察条例第三十条的规定予以处罚", .referral⟩
theorem rule_7eb5d47f2ead_41 (e : Evidence) :
    applyRule check_7eb5d47f2ead_41 e = result check_7eb5d47f2ead_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7eb5d47f2ead_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7eb5d47f2ead_41.response = .yes :=
  triggered_iff check_7eb5d47f2ead_41 e
example : tests check_7eb5d47f2ead_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第三十三条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_53cb005f1437_33 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_53cb005f1437_33 (e : Evidence) :
    applyRule check_53cb005f1437_33 e = result check_53cb005f1437_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53cb005f1437_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53cb005f1437_33.response = .yes :=
  triggered_iff check_53cb005f1437_33 e
example : tests check_53cb005f1437_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第二十条（节选）　有关单位或者个人明示或者暗示地方志编纂人员在地方志中作虚假记述的，由县级以上人民政府对直接责任人员给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9b2b97be4d2e_20 : Rule :=
  ⟨"有关单位或者个人明示或者暗示地方志编纂人员在地方志中作虚假记述的", "由县级以上人民政府对直接责任人员给予处分", .assignment⟩
theorem rule_9b2b97be4d2e_20 (e : Evidence) :
    applyRule check_9b2b97be4d2e_20 e = result check_9b2b97be4d2e_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b2b97be4d2e_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b2b97be4d2e_20.response = .yes :=
  triggered_iff check_9b2b97be4d2e_20 e
example : tests check_9b2b97be4d2e_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第二十一条（节选）　逾期不改正的，由本级人民政府责令其采取相应措施予以纠正，并对相关责任人追究责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9b2b97be4d2e_21 : Rule :=
  ⟨"逾期不改正的", "由本级人民政府责令其采取相应措施予以纠正，并对相关责任人追究责任", .assignment⟩
theorem rule_9b2b97be4d2e_21 (e : Evidence) :
    applyRule check_9b2b97be4d2e_21 e = result check_9b2b97be4d2e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b2b97be4d2e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b2b97be4d2e_21.response = .yes :=
  triggered_iff check_9b2b97be4d2e_21 e
example : tests check_9b2b97be4d2e_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第十八条（节选）　发生小型地质灾害险情或者灾情时，由县级人民政府启动应急预案。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_97375abc40cf_18 : Rule :=
  ⟨"发生小型地质灾害险情或者灾情时", "由县级人民政府启动应急预案", .assignment⟩
theorem rule_97375abc40cf_18 (e : Evidence) :
    applyRule check_97375abc40cf_18 e = result check_97375abc40cf_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97375abc40cf_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97375abc40cf_18.response = .yes :=
  triggered_iff check_97375abc40cf_18 e
example : tests check_97375abc40cf_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第三十一条（节选）　逾期不缴存的，不予办理采矿权转让、变更登记、延续登记等有关手续。
条件或办理时点对应的完整前件与排除分支
-/
def check_97375abc40cf_31 : Rule :=
  ⟨"逾期不缴存的", "不予办理采矿权转让、变更登记、延续登记等有关手续", .exclusion⟩
theorem rule_97375abc40cf_31 (e : Evidence) :
    applyRule check_97375abc40cf_31 e = result check_97375abc40cf_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97375abc40cf_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97375abc40cf_31.response = .yes :=
  triggered_iff check_97375abc40cf_31 e
example : tests check_97375abc40cf_31 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第二十七条（节选）　拒不改正的，由教育行政部门按照省人民政府有关规定予以处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5f6d882f3b18_27 : Rule :=
  ⟨"拒不改正的", "由教育行政部门按照省人民政府有关规定予以处理", .assignment⟩
theorem rule_5f6d882f3b18_27 (e : Evidence) :
    applyRule check_5f6d882f3b18_27 e = result check_5f6d882f3b18_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f6d882f3b18_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f6d882f3b18_27.response = .yes :=
  triggered_iff check_5f6d882f3b18_27 e
example : tests check_5f6d882f3b18_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第十条（节选）　赡养人委托他人或者养老机构等照料老年人，所需费用老年人无力承担的，由赡养人承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d192356ce639_10 : Rule :=
  ⟨"赡养人委托他人或者养老机构等照料老年人，所需费用老年人无力承担的", "由赡养人承担", .assignment⟩
theorem rule_d192356ce639_10 (e : Evidence) :
    applyRule check_d192356ce639_10 e = result check_d192356ce639_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d192356ce639_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d192356ce639_10.response = .yes :=
  triggered_iff check_d192356ce639_10 e
example : tests check_d192356ce639_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第七十八条（节选）　拒不改正的，由交通运输管理部门处一万元罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4729a5747ba5_78 : Rule :=
  ⟨"拒不改正的", "由交通运输管理部门处一万元罚款", .assignment⟩
theorem rule_4729a5747ba5_78 (e : Evidence) :
    applyRule check_4729a5747ba5_78 e = result check_4729a5747ba5_78.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4729a5747ba5_78.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4729a5747ba5_78.response = .yes :=
  triggered_iff check_4729a5747ba5_78 e
example : tests check_4729a5747ba5_78 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第五十四条（节选）　资质证书由国家或者其他省、自治区、直辖市有关主管部门颁发的，由省人民政府建设主管部门建议其依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fe8bf1208709_54 : Rule :=
  ⟨"资质证书由国家或者其他省、自治区、直辖市有关主管部门颁发的", "由省人民政府建设主管部门建议其依法处理", .assignment⟩
theorem rule_fe8bf1208709_54 (e : Evidence) :
    applyRule check_fe8bf1208709_54 e = result check_fe8bf1208709_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe8bf1208709_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe8bf1208709_54.response = .yes :=
  triggered_iff check_fe8bf1208709_54 e
example : tests check_fe8bf1208709_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十七条（节选）　保修期满后，按照国家和省有关规定，在专项维修资金或者相关物业收入中支出。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_926a84e4ae54_27 : Rule :=
  ⟨"保修期满后", "按照国家和省有关规定，在专项维修资金或者相关物业收入中支出", .referral⟩
theorem rule_926a84e4ae54_27 (e : Evidence) :
    applyRule check_926a84e4ae54_27 e = result check_926a84e4ae54_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_926a84e4ae54_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_926a84e4ae54_27.response = .yes :=
  triggered_iff check_926a84e4ae54_27 e
example : tests check_926a84e4ae54_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第三十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8ebf19f43179_31 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_8ebf19f43179_31 (e : Evidence) :
    applyRule check_8ebf19f43179_31 e = result check_8ebf19f43179_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ebf19f43179_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ebf19f43179_31.response = .yes :=
  triggered_iff check_8ebf19f43179_31 e
example : tests check_8ebf19f43179_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfe9e4b97431f
原文节选
第一条（节选）　根据行政处罚法第十四条关于在没有相应法律、行政法规和地方性法规的情况下，地方政府规章可以对违反行政管理秩序的行为设定一定数量的罚款，罚款限额由省级人民代表大会常务委员会规定的立法精神，结合本省实际，制定本规定。
条件或办理时点对应的完整前件与可选分支
-/
def check_e369b65992a2_1 : Rule :=
  ⟨"根据行政处罚法第十四条关于在没有相应法律、行政法规和地方性法规的情况下", "地方政府规章可以对违反行政管理秩序的行为设定一定数量的罚款，罚款限额由省级人民代表大会常务委员会规定的立法精神，结合本省实际，制定本规定", .option⟩
theorem rule_e369b65992a2_1 (e : Evidence) :
    applyRule check_e369b65992a2_1 e = result check_e369b65992a2_1.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e369b65992a2_1.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e369b65992a2_1.response = .yes :=
  triggered_iff check_e369b65992a2_1 e
example : tests check_e369b65992a2_1 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
