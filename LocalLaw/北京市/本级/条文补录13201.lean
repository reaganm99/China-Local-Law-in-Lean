import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十三条（节选）　市人民政府组成部门经国务院批准新设立和改变名称的，按本条例的有关规定决定任命该部门的局长或者主任，改变名称的部门需免去原局长或者主任的职务。
完整前件与适用依据分支
-/
def check_95b0e28bf0f0_23 : Rule :=
  ⟨"市人民政府组成部门经国务院批准新设立和改变名称的", "按本条例的有关规定决定任命该部门的局长或者主任，改变名称的部门需免去原局长或者主任的职务", .referral⟩
theorem rule_95b0e28bf0f0_23 (e : Evidence) :
    applyRule check_95b0e28bf0f0_23 e = result check_95b0e28bf0f0_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95b0e28bf0f0_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95b0e28bf0f0_23.response = .yes :=
  triggered_iff check_95b0e28bf0f0_23 e
example : tests check_95b0e28bf0f0_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第七十三条（节选）　违反本条例规定，法律法规规定有法律责任的，按照法律法规的规定予以处理。
完整前件与适用依据分支
-/
def check_22d355d9b812_73 : Rule :=
  ⟨"违反本条例规定，法律法规规定有法律责任的", "按照法律法规的规定予以处理", .referral⟩
theorem rule_22d355d9b812_73 (e : Evidence) :
    applyRule check_22d355d9b812_73 e = result check_22d355d9b812_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22d355d9b812_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22d355d9b812_73.response = .yes :=
  triggered_iff check_22d355d9b812_73 e
example : tests check_22d355d9b812_73 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第七十四条（节选）　国家和本市对保障性租赁住房、共有产权住房等保障性住房的租赁活动及其监督管理另有规定的，按照有关规定执行。
完整前件与适用依据分支
-/
def check_22d355d9b812_74 : Rule :=
  ⟨"国家和本市对保障性租赁住房、共有产权住房等保障性住房的租赁活动及其监督管理另有规定的", "按照有关规定执行", .referral⟩
theorem rule_22d355d9b812_74 (e : Evidence) :
    applyRule check_22d355d9b812_74 e = result check_22d355d9b812_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22d355d9b812_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22d355d9b812_74.response = .yes :=
  triggered_iff check_22d355d9b812_74 e
example : tests check_22d355d9b812_74 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三条（节选）　国家机关处理信访请求，法律、行政法规另有规定的，依照法律、行政法规的规定执行。
完整前件与适用依据分支
-/
def check_dc11849470fc_3 : Rule :=
  ⟨"国家机关处理信访请求，法律、行政法规另有规定的", "依照法律、行政法规的规定执行", .referral⟩
theorem rule_dc11849470fc_3 (e : Evidence) :
    applyRule check_dc11849470fc_3 e = result check_dc11849470fc_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc11849470fc_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc11849470fc_3.response = .yes :=
  triggered_iff check_dc11849470fc_3 e
example : tests check_dc11849470fc_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第五十一条（节选）　信访人对复核意见不服，仍然以同一事实和理由提出信访请求的，人民政府信访工作机构和相关工作部门不再受理。
完整前件与排除分支
-/
def check_dc11849470fc_51 : Rule :=
  ⟨"信访人对复核意见不服，仍然以同一事实和理由提出信访请求的", "人民政府信访工作机构和相关工作部门不再受理", .exclusion⟩
theorem rule_dc11849470fc_51 (e : Evidence) :
    applyRule check_dc11849470fc_51 e = result check_dc11849470fc_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc11849470fc_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc11849470fc_51.response = .yes :=
  triggered_iff check_dc11849470fc_51 e
example : tests check_dc11849470fc_51 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第六十条（节选）　违反本条例第四十一条、第四十二条规定的，由企业所在地乡、镇或者区人民政府予以纠正。
完整前件与指定办理分支
-/
def check_60370634f57d_60 : Rule :=
  ⟨"违反本条例第四十一条、第四十二条规定的", "由企业所在地乡、镇或者区人民政府予以纠正", .assignment⟩
theorem rule_60370634f57d_60 (e : Evidence) :
    applyRule check_60370634f57d_60 e = result check_60370634f57d_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60370634f57d_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60370634f57d_60.response = .yes :=
  triggered_iff check_60370634f57d_60 e
example : tests check_60370634f57d_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六十五条（节选）　补选出缺的代表时，本章没有规定的，适用本实施细则的其他有关规定。
完整前件与适用依据分支
-/
def check_ca5e1d356da0_65 : Rule :=
  ⟨"补选出缺的代表时，本章没有规定的", "适用本实施细则的其他有关规定", .referral⟩
theorem rule_ca5e1d356da0_65 (e : Evidence) :
    applyRule check_ca5e1d356da0_65 e = result check_ca5e1d356da0_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5e1d356da0_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5e1d356da0_65.response = .yes :=
  triggered_iff check_ca5e1d356da0_65 e
example : tests check_ca5e1d356da0_65 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第六十一条（节选）　常务委员会发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神的，由市人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求。
完整前件与指定办理分支
-/
def check_40a96db71e92_61 : Rule :=
  ⟨"常务委员会发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神的", "由市人民代表大会常务委员会向全国人民代表大会常务委员会书面提出合宪性审查请求", .assignment⟩
theorem rule_40a96db71e92_61 (e : Evidence) :
    applyRule check_40a96db71e92_61 e = result check_40a96db71e92_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40a96db71e92_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40a96db71e92_61.response = .yes :=
  triggered_iff check_40a96db71e92_61 e
example : tests check_40a96db71e92_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第六十四条（节选）　依申请审查的，备案审查工作机构应当在审查工作结束后，向审查要求或者审查建议提起人、制定机关反馈审查结果。
完整前件与应办分支
-/
def check_40a96db71e92_64 : Rule :=
  ⟨"依申请审查的", "备案审查工作机构应当在审查工作结束后，向审查要求或者审查建议提起人、制定机关反馈审查结果", .duty⟩
theorem rule_40a96db71e92_64 (e : Evidence) :
    applyRule check_40a96db71e92_64 e = result check_40a96db71e92_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40a96db71e92_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40a96db71e92_64.response = .yes :=
  triggered_iff check_40a96db71e92_64 e
example : tests check_40a96db71e92_64 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十一条（节选）　在规划村庄以外的现状村庄，在规划实施前确需进行建设的，由规划自然资源主管部门根据城市发展进程和规划实施的需要核发临时乡村建设规划许可证。
完整前件与指定办理分支
-/
def check_6265f046b122_41 : Rule :=
  ⟨"在规划村庄以外的现状村庄，在规划实施前确需进行建设的", "由规划自然资源主管部门根据城市发展进程和规划实施的需要核发临时乡村建设规划许可证", .assignment⟩
theorem rule_6265f046b122_41 (e : Evidence) :
    applyRule check_6265f046b122_41 e = result check_6265f046b122_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6265f046b122_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6265f046b122_41.response = .yes :=
  triggered_iff check_6265f046b122_41 e
example : tests check_6265f046b122_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七十二条（节选）　对违反本条例规定的行为，法律、行政法规已有规定的，依照相关规定处理。
完整前件与适用依据分支
-/
def check_6265f046b122_72 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已有规定的", "依照相关规定处理", .referral⟩
theorem rule_6265f046b122_72 (e : Evidence) :
    applyRule check_6265f046b122_72 e = result check_6265f046b122_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6265f046b122_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6265f046b122_72.response = .yes :=
  triggered_iff check_6265f046b122_72 e
example : tests check_6265f046b122_72 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七十九条（节选）　执法机关查处违法建设，符合法定代履行情形的，依照《中华人民共和国行政强制法》的规定执行。
完整前件与适用依据分支
-/
def check_6265f046b122_79 : Rule :=
  ⟨"执法机关查处违法建设，符合法定代履行情形的", "依照《中华人民共和国行政强制法》的规定执行", .referral⟩
theorem rule_6265f046b122_79 (e : Evidence) :
    applyRule check_6265f046b122_79 e = result check_6265f046b122_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6265f046b122_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6265f046b122_79.response = .yes :=
  triggered_iff check_6265f046b122_79 e
example : tests check_6265f046b122_79 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十七条（节选）　违反本条例规定，排放污染物质，致使基本农田遭受污染并造成实际经济损失的，依照《中华人民共和国环境保护法》的规定处理。
完整前件与适用依据分支
-/
def check_afff081e271e_27 : Rule :=
  ⟨"违反本条例规定，排放污染物质，致使基本农田遭受污染并造成实际经济损失的", "依照《中华人民共和国环境保护法》的规定处理", .referral⟩
theorem rule_afff081e271e_27 (e : Evidence) :
    applyRule check_afff081e271e_27 e = result check_afff081e271e_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_afff081e271e_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_afff081e271e_27.response = .yes :=
  triggered_iff check_afff081e271e_27 e
example : tests check_afff081e271e_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第一百零二条（节选）　违反本条例第五十二条第一款、第二款规定的，由经济信息化行政主管部门报同级人民政府关停违法项目。
完整前件与指定办理分支
-/
def check_070b03337fb1_102 : Rule :=
  ⟨"违反本条例第五十二条第一款、第二款规定的", "由经济信息化行政主管部门报同级人民政府关停违法项目", .assignment⟩
theorem rule_070b03337fb1_102 (e : Evidence) :
    applyRule check_070b03337fb1_102 e = result check_070b03337fb1_102.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_070b03337fb1_102.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_070b03337fb1_102.response = .yes :=
  triggered_iff check_070b03337fb1_102 e
example : tests check_070b03337fb1_102 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十四条（节选）　对违反本条例的行为，法律、法规已有规定的，依照法律、法规的规定予以处理。
完整前件与适用依据分支
-/
def check_6d5ae69b36cc_24 : Rule :=
  ⟨"对违反本条例的行为，法律、法规已有规定的", "依照法律、法规的规定予以处理", .referral⟩
theorem rule_6d5ae69b36cc_24 (e : Evidence) :
    applyRule check_6d5ae69b36cc_24 e = result check_6d5ae69b36cc_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d5ae69b36cc_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d5ae69b36cc_24.response = .yes :=
  triggered_iff check_6d5ae69b36cc_24 e
example : tests check_6d5ae69b36cc_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五十六条（节选）　市人民政府有关部门、区县人民政府及其有关部门、乡镇人民政府、学校和教师在义务教育工作中违反《中华人民共和国义务教育法》及其他有关法律法规规定的，依照其规定进行处理。
完整前件与适用依据分支
-/
def check_92bcc0147d61_56 : Rule :=
  ⟨"市人民政府有关部门、区县人民政府及其有关部门、乡镇人民政府、学校和教师在义务教育工作中违反《中华人民共和国义务教育法》及其他有关法律法规规定的", "依照其规定进行处理", .referral⟩
theorem rule_92bcc0147d61_56 (e : Evidence) :
    applyRule check_92bcc0147d61_56 e = result check_92bcc0147d61_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92bcc0147d61_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92bcc0147d61_56.response = .yes :=
  triggered_iff check_92bcc0147d61_56 e
example : tests check_92bcc0147d61_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十八条（节选）　对侵害妇女权益的其他行为，有关法律、法规已规定法律责任的，依照其规定。
完整前件与适用依据分支
-/
def check_608c67bfe4b5_48 : Rule :=
  ⟨"对侵害妇女权益的其他行为，有关法律、法规已规定法律责任的", "依照其规定", .referral⟩
theorem rule_608c67bfe4b5_48 (e : Evidence) :
    applyRule check_608c67bfe4b5_48 e = result check_608c67bfe4b5_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_608c67bfe4b5_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_608c67bfe4b5_48.response = .yes :=
  triggered_iff check_608c67bfe4b5_48 e
example : tests check_608c67bfe4b5_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第十七条（节选）　未按照规定提取或者使用安全技术措施专项费用的，按照《矿山安全法》第四十条的规定处理。
完整前件与适用依据分支
-/
def check_290ebfbcc630_17 : Rule :=
  ⟨"未按照规定提取或者使用安全技术措施专项费用的", "按照《矿山安全法》第四十条的规定处理", .referral⟩
theorem rule_290ebfbcc630_17 (e : Evidence) :
    applyRule check_290ebfbcc630_17 e = result check_290ebfbcc630_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_290ebfbcc630_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_290ebfbcc630_17.response = .yes :=
  triggered_iff check_290ebfbcc630_17 e
example : tests check_290ebfbcc630_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二条（节选）　法律、行政法规或者国务院另有规定的，依照其规定执行。
完整前件与适用依据分支
-/
def check_c747a087ce4a_2 : Rule :=
  ⟨"法律、行政法规或者国务院另有规定的", "依照其规定执行", .referral⟩
theorem rule_c747a087ce4a_2 (e : Evidence) :
    applyRule check_c747a087ce4a_2 e = result check_c747a087ce4a_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c747a087ce4a_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c747a087ce4a_2.response = .yes :=
  triggered_iff check_c747a087ce4a_2 e
example : tests check_c747a087ce4a_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第三十条（节选）　职业学校和职业培训机构违反本办法第二十四条规定，超过标准向受教育者收取费用的，由教育行政部门、劳动行政部门或者物价管理部门依照《中华人民共和国教育法》和《北京市行政性事业性收费管理条例》处理。
完整前件与指定办理分支
-/
def check_27499f068498_30 : Rule :=
  ⟨"职业学校和职业培训机构违反本办法第二十四条规定，超过标准向受教育者收取费用的", "由教育行政部门、劳动行政部门或者物价管理部门依照《中华人民共和国教育法》和《北京市行政性事业性收费管理条例》处理", .assignment⟩
theorem rule_27499f068498_30 (e : Evidence) :
    applyRule check_27499f068498_30 e = result check_27499f068498_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27499f068498_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27499f068498_30.response = .yes :=
  triggered_iff check_27499f068498_30 e
example : tests check_27499f068498_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第二十一条（节选）　单位和个人违反本规定，其他法律、法规、规章规定有法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_41920b4784ac_21 : Rule :=
  ⟨"单位和个人违反本规定，其他法律、法规、规章规定有法律责任的", "从其规定", .referral⟩
theorem rule_41920b4784ac_21 (e : Evidence) :
    applyRule check_41920b4784ac_21 e = result check_41920b4784ac_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41920b4784ac_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41920b4784ac_21.response = .yes :=
  triggered_iff check_41920b4784ac_21 e
example : tests check_41920b4784ac_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第四十八条（节选）　违反本条例第四十条规定，所有权人或者管理人未履行本条例规定的职责，致使建筑物、构筑物和其他设施的搁置物、悬挂物脱落、坠落或者树木折断，造成人员伤亡或者财产损失的，应当依法承担民事责任。
完整前件与应办分支
-/
def check_3672cad15814_48 : Rule :=
  ⟨"违反本条例第四十条规定，所有权人或者管理人未履行本条例规定的职责，致使建筑物、构筑物和其他设施的搁置物、悬挂物脱落、坠落或者树木折断，造成人员伤亡或者财产损失的", "应当依法承担民事责任", .duty⟩
theorem rule_3672cad15814_48 (e : Evidence) :
    applyRule check_3672cad15814_48 e = result check_3672cad15814_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3672cad15814_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3672cad15814_48.response = .yes :=
  triggered_iff check_3672cad15814_48 e
example : tests check_3672cad15814_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第二十四条（节选）　对违反本规定的行为，有关法律、法规已经规定法律责任的，按照其规定处理。
完整前件与适用依据分支
-/
def check_5f1c931419f0_24 : Rule :=
  ⟨"对违反本规定的行为，有关法律、法规已经规定法律责任的", "按照其规定处理", .referral⟩
theorem rule_5f1c931419f0_24 (e : Evidence) :
    applyRule check_5f1c931419f0_24 e = result check_5f1c931419f0_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f1c931419f0_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f1c931419f0_24.response = .yes :=
  triggered_iff check_5f1c931419f0_24 e
example : tests check_5f1c931419f0_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第七十六条（节选）　违反本条例的行为，《北京市市容环境卫生条例》已有处理规定，本条例未作规定的，由城市管理综合执法部门依据《北京市市容环境卫生条例》的规定予以处理。
完整前件与指定办理分支
-/
def check_1cbc7a1b3f49_76 : Rule :=
  ⟨"违反本条例的行为，《北京市市容环境卫生条例》已有处理规定，本条例未作规定的", "由城市管理综合执法部门依据《北京市市容环境卫生条例》的规定予以处理", .assignment⟩
theorem rule_1cbc7a1b3f49_76 (e : Evidence) :
    applyRule check_1cbc7a1b3f49_76 e = result check_1cbc7a1b3f49_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1cbc7a1b3f49_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1cbc7a1b3f49_76.response = .yes :=
  triggered_iff check_1cbc7a1b3f49_76 e
example : tests check_1cbc7a1b3f49_76 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第二条（节选）　凡在本市行政区域内进行赌博活动的，依照国家有关法律、法规和本条例处理。
完整前件与适用依据分支
-/
def check_2b21dabd7d8d_2 : Rule :=
  ⟨"凡在本市行政区域内进行赌博活动的", "依照国家有关法律、法规和本条例处理", .referral⟩
theorem rule_2b21dabd7d8d_2 (e : Evidence) :
    applyRule check_2b21dabd7d8d_2 e = result check_2b21dabd7d8d_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b21dabd7d8d_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b21dabd7d8d_2.response = .yes :=
  triggered_iff check_2b21dabd7d8d_2 e
example : tests check_2b21dabd7d8d_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十六条（节选）　违反本条例规定，符合代履行条件的，园林绿化部门可以依法委托专业单位代履行，所需费用由当事人承担。
完整前件与可选分支
-/
def check_0073d439641f_76 : Rule :=
  ⟨"违反本条例规定，符合代履行条件的", "园林绿化部门可以依法委托专业单位代履行，所需费用由当事人承担", .option⟩
theorem rule_0073d439641f_76 (e : Evidence) :
    applyRule check_0073d439641f_76 e = result check_0073d439641f_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0073d439641f_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0073d439641f_76.response = .yes :=
  triggered_iff check_0073d439641f_76 e
example : tests check_0073d439641f_76 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第二十二条（节选）　为履行法定职责或者义务实施了本条例第二条规定的行为的，按照其他有关规定予以奖励和保护。
完整前件与适用依据分支
-/
def check_3a47361a5cba_22 : Rule :=
  ⟨"为履行法定职责或者义务实施了本条例第二条规定的行为的", "按照其他有关规定予以奖励和保护", .referral⟩
theorem rule_3a47361a5cba_22 (e : Evidence) :
    applyRule check_3a47361a5cba_22 e = result check_3a47361a5cba_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a47361a5cba_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a47361a5cba_22.response = .yes :=
  triggered_iff check_3a47361a5cba_22 e
example : tests check_3a47361a5cba_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第六十八条（节选）　从事机动车驾驶员培训的，适用国家和本市有关的规定。
完整前件与适用依据分支
-/
def check_80728dd05c7f_68 : Rule :=
  ⟨"从事机动车驾驶员培训的", "适用国家和本市有关的规定", .referral⟩
theorem rule_80728dd05c7f_68 (e : Evidence) :
    applyRule check_80728dd05c7f_68 e = result check_80728dd05c7f_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80728dd05c7f_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80728dd05c7f_68.response = .yes :=
  triggered_iff check_80728dd05c7f_68 e
example : tests check_80728dd05c7f_68 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
