import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十八条（节选）　调查委员会进行调查时，有关国家机关、社会团体、企业事业单位和公民有义务如实提供必要的材料，对材料来源要求保密的，调查委员会应当予以保密。
分句明示条件·完整前件与应办分支
-/
def check_89354d4785b3_58 : Rule :=
  ⟨"调查委员会进行调查时，有关国家机关、社会团体、企业事业单位和公民有义务如实提供必要的材料，对材料来源要求保密的", "调查委员会应当予以保密", .duty⟩
theorem rule_89354d4785b3_58 (e : Evidence) :
    applyRule check_89354d4785b3_58 e = result check_89354d4785b3_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89354d4785b3_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89354d4785b3_58.response = .yes :=
  triggered_iff check_89354d4785b3_58 e
example : tests check_89354d4785b3_58 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十八条（节选）　为阻止火灾蔓延，避免重大损失，而采取相关措施造成有关单位和个人合法权益受到损害的，由所在地县（市、区）人民政府按照规定予以补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_31bbeea1599a_38 : Rule :=
  ⟨"为阻止火灾蔓延，避免重大损失，而采取相关措施造成有关单位和个人合法权益受到损害的", "由所在地县（市、区）人民政府按照规定予以补偿", .assignment⟩
theorem rule_31bbeea1599a_38 (e : Evidence) :
    applyRule check_31bbeea1599a_38 e = result check_31bbeea1599a_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31bbeea1599a_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31bbeea1599a_38.response = .yes :=
  triggered_iff check_31bbeea1599a_38 e
example : tests check_31bbeea1599a_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第三十七条（节选）　盗用燃气的，由公安、司法机关依法惩处。
分句明示条件·完整前件与指定办理分支
-/
def check_101afdfa5aa6_37 : Rule :=
  ⟨"盗用燃气的", "由公安、司法机关依法惩处", .assignment⟩
theorem rule_101afdfa5aa6_37 (e : Evidence) :
    applyRule check_101afdfa5aa6_37 e = result check_101afdfa5aa6_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_101afdfa5aa6_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_101afdfa5aa6_37.response = .yes :=
  triggered_iff check_101afdfa5aa6_37 e
example : tests check_101afdfa5aa6_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第二十一条（节选）　开发区内内联企业的投资项目，凡符合《当前国家重点鼓励发展的产业、产品和技术目录》的，在投资总额内进口的自用设备，及随设备进口的技术、配套件、备件，除内联企业投资项目不予免税的进口商品目录的所列商品外，免征关税和进口环节增值税。
分句明示条件·完整前件与排除分支
-/
def check_de5e858c9b1f_21 : Rule :=
  ⟨"开发区内内联企业的投资项目，凡符合《当前国家重点鼓励发展的产业、产品和技术目录》的", "在投资总额内进口的自用设备，及随设备进口的技术、配套件、备件，除内联企业投资项目不予免税的进口商品目录的所列商品外，免征关税和进口环节增值税", .exclusion⟩
theorem rule_de5e858c9b1f_21 (e : Evidence) :
    applyRule check_de5e858c9b1f_21 e = result check_de5e858c9b1f_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de5e858c9b1f_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de5e858c9b1f_21.response = .yes :=
  triggered_iff check_de5e858c9b1f_21 e
example : tests check_de5e858c9b1f_21 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十六条（节选）　违反本条例第二十条的规定，将蔬菜基地连续抛荒六个月以上的，由县(市)、区人民政府蔬菜行政管理部门或其委托的单位按规定收取抛荒费；
分句明示条件·完整前件与指定办理分支
-/
def check_32a5609c54be_26 : Rule :=
  ⟨"违反本条例第二十条的规定，将蔬菜基地连续抛荒六个月以上的", "由县(市)、区人民政府蔬菜行政管理部门或其委托的单位按规定收取抛荒费", .assignment⟩
theorem rule_32a5609c54be_26 (e : Evidence) :
    applyRule check_32a5609c54be_26 e = result check_32a5609c54be_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32a5609c54be_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32a5609c54be_26.response = .yes :=
  triggered_iff check_32a5609c54be_26 e
example : tests check_32a5609c54be_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十八条（节选）　当事人对行政处理决定不服的，可依法申请复议或提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_32a5609c54be_28 : Rule :=
  ⟨"当事人对行政处理决定不服的", "可依法申请复议或提起诉讼", .option⟩
theorem rule_32a5609c54be_28 (e : Evidence) :
    applyRule check_32a5609c54be_28 e = result check_32a5609c54be_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32a5609c54be_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32a5609c54be_28.response = .yes :=
  triggered_iff check_32a5609c54be_28 e
example : tests check_32a5609c54be_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第五十一条（节选）　违反本条例第三十六条规定，擅自在轨道交通控制保护区和特别保护区范围内进行建设的，由市城乡规划、城乡建设、城市管理等主管部门依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_c1c8ed7b74ac_51 : Rule :=
  ⟨"违反本条例第三十六条规定，擅自在轨道交通控制保护区和特别保护区范围内进行建设的", "由市城乡规划、城乡建设、城市管理等主管部门依法处理", .assignment⟩
theorem rule_c1c8ed7b74ac_51 (e : Evidence) :
    applyRule check_c1c8ed7b74ac_51 e = result check_c1c8ed7b74ac_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1c8ed7b74ac_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1c8ed7b74ac_51.response = .yes :=
  triggered_iff check_c1c8ed7b74ac_51 e
example : tests check_c1c8ed7b74ac_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十九条（节选）　闽菜技艺项目代表性传承人提供虚假材料骗取资格或者因犯罪被追究刑事责任的，由市商务行政主管部门报市人民政府批准取消其传承人资格。
分句明示条件·完整前件与指定办理分支
-/
def check_00618cc66b09_19 : Rule :=
  ⟨"闽菜技艺项目代表性传承人提供虚假材料骗取资格或者因犯罪被追究刑事责任的", "由市商务行政主管部门报市人民政府批准取消其传承人资格", .assignment⟩
theorem rule_00618cc66b09_19 (e : Evidence) :
    applyRule check_00618cc66b09_19 e = result check_00618cc66b09_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00618cc66b09_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00618cc66b09_19.response = .yes :=
  triggered_iff check_00618cc66b09_19 e
example : tests check_00618cc66b09_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
