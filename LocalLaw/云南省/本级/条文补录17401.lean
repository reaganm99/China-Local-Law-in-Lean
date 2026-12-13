import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第十条（节选）　主任委员因故出缺时，由副主任委员召集会议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_123ccfc81673_10 : Rule :=
  ⟨"主任委员因故出缺时", "由副主任委员召集会议", .assignment⟩
theorem rule_123ccfc81673_10 (e : Evidence) :
    applyRule check_123ccfc81673_10 e = result check_123ccfc81673_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_123ccfc81673_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_123ccfc81673_10.response = .yes :=
  triggered_iff check_123ccfc81673_10 e
example : tests check_123ccfc81673_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十一条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_82e591382a37_31 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_82e591382a37_31 (e : Evidence) :
    applyRule check_82e591382a37_31 e = result check_82e591382a37_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82e591382a37_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82e591382a37_31.response = .yes :=
  triggered_iff check_82e591382a37_31 e
example : tests check_82e591382a37_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第二十四条（节选）　失业人员在领取失业保险金期间死亡的，参照我省对在职职工的规定，一次性发给其家属丧葬补助金和抚恤金，其标准按照失业人员失业前的月缴费基数计算。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_5613db692789_24 : Rule :=
  ⟨"失业人员在领取失业保险金期间死亡的", "参照我省对在职职工的规定，一次性发给其家属丧葬补助金和抚恤金，其标准按照失业人员失业前的月缴费基数计算", .referral⟩
theorem rule_5613db692789_24 (e : Evidence) :
    applyRule check_5613db692789_24 e = result check_5613db692789_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5613db692789_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5613db692789_24.response = .yes :=
  triggered_iff check_5613db692789_24 e
example : tests check_5613db692789_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五十四条（节选）　构成违反治安管理行为的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_97b28c9ae061_54 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_97b28c9ae061_54 (e : Evidence) :
    applyRule check_97b28c9ae061_54 e = result check_97b28c9ae061_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97b28c9ae061_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97b28c9ae061_54.response = .yes :=
  triggered_iff check_97b28c9ae061_54 e
example : tests check_97b28c9ae061_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五十六条（节选）　构成违反治安管理行为的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_97b28c9ae061_56 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_97b28c9ae061_56 (e : Evidence) :
    applyRule check_97b28c9ae061_56 e = result check_97b28c9ae061_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97b28c9ae061_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97b28c9ae061_56.response = .yes :=
  triggered_iff check_97b28c9ae061_56 e
example : tests check_97b28c9ae061_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第十八条（节选）　没有用地的，由当地人民政府划拨或者采取租赁、承包等办法解决。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_793b1d32662b_18 : Rule :=
  ⟨"没有用地的", "由当地人民政府划拨或者采取租赁、承包等办法解决", .assignment⟩
theorem rule_793b1d32662b_18 (e : Evidence) :
    applyRule check_793b1d32662b_18 e = result check_793b1d32662b_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_793b1d32662b_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_793b1d32662b_18.response = .yes :=
  triggered_iff check_793b1d32662b_18 e
example : tests check_793b1d32662b_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第三十七条（节选）　违反本办法第二十一条第二款规定，在饮用水源区内弃置垃圾、废土、有毒有害物质或者排放废污水的，由县级以上人民政府环境保护行政主管部门依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_69744c08ff10_37 : Rule :=
  ⟨"违反本办法第二十一条第二款规定，在饮用水源区内弃置垃圾、废土、有毒有害物质或者排放废污水的", "由县级以上人民政府环境保护行政主管部门依法处理", .assignment⟩
theorem rule_69744c08ff10_37 (e : Evidence) :
    applyRule check_69744c08ff10_37 e = result check_69744c08ff10_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69744c08ff10_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69744c08ff10_37.response = .yes :=
  triggered_iff check_69744c08ff10_37 e
example : tests check_69744c08ff10_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第五条（节选）　国家尚未制定标准的，执行行业标准；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_401aef5601ea_5 : Rule :=
  ⟨"国家尚未制定标准的", "执行行业标准", .referral⟩
theorem rule_401aef5601ea_5 (e : Evidence) :
    applyRule check_401aef5601ea_5 e = result check_401aef5601ea_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_401aef5601ea_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_401aef5601ea_5.response = .yes :=
  triggered_iff check_401aef5601ea_5 e
example : tests check_401aef5601ea_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十三条（节选）　拒不改正的，由省建设行政主管部门降低资质等级直至吊销资质证书。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1822cd00a144_23 : Rule :=
  ⟨"拒不改正的", "由省建设行政主管部门降低资质等级直至吊销资质证书", .assignment⟩
theorem rule_1822cd00a144_23 (e : Evidence) :
    applyRule check_1822cd00a144_23 e = result check_1822cd00a144_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1822cd00a144_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1822cd00a144_23.response = .yes :=
  triggered_iff check_1822cd00a144_23 e
example : tests check_1822cd00a144_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十七条（节选）　复查不合格的，由省人民政府征兵办公室接收，并通知原征集的县级人民政府征兵办公室派人接回。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4cf538d97d2c_37 : Rule :=
  ⟨"复查不合格的", "由省人民政府征兵办公室接收，并通知原征集的县级人民政府征兵办公室派人接回", .assignment⟩
theorem rule_4cf538d97d2c_37 (e : Evidence) :
    applyRule check_4cf538d97d2c_37 e = result check_4cf538d97d2c_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf538d97d2c_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf538d97d2c_37.response = .yes :=
  triggered_iff check_4cf538d97d2c_37 e
example : tests check_4cf538d97d2c_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第七条（节选）　国家没有规定或者国家有规定但需要根据本省实际作出细化规定的，由省发展改革部门会同有关行政主管部门拟订，报省人民政府批准后实施。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9f542fa7761f_7 : Rule :=
  ⟨"国家没有规定或者国家有规定但需要根据本省实际作出细化规定的", "由省发展改革部门会同有关行政主管部门拟订，报省人民政府批准后实施", .assignment⟩
theorem rule_9f542fa7761f_7 (e : Evidence) :
    applyRule check_9f542fa7761f_7 e = result check_9f542fa7761f_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f542fa7761f_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f542fa7761f_7.response = .yes :=
  triggered_iff check_9f542fa7761f_7 e
example : tests check_9f542fa7761f_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第五十三条（节选）　情节严重的，由工商行政管理机关吊销营业执照。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9f542fa7761f_53 : Rule :=
  ⟨"情节严重的", "由工商行政管理机关吊销营业执照", .assignment⟩
theorem rule_9f542fa7761f_53 (e : Evidence) :
    applyRule check_9f542fa7761f_53 e = result check_9f542fa7761f_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f542fa7761f_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f542fa7761f_53.response = .yes :=
  triggered_iff check_9f542fa7761f_53 e
example : tests check_9f542fa7761f_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十八条（节选）　阻碍保护区管理执法人员依法执行公务的，侮辱、殴打执法人员的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_073a43434952_28 : Rule :=
  ⟨"阻碍保护区管理执法人员依法执行公务的，侮辱、殴打执法人员的", "由公安机关依法处理", .assignment⟩
theorem rule_073a43434952_28 (e : Evidence) :
    applyRule check_073a43434952_28 e = result check_073a43434952_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_073a43434952_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_073a43434952_28.response = .yes :=
  triggered_iff check_073a43434952_28 e
example : tests check_073a43434952_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第二十二条（节选）　阻碍水库防洪、蓄水、供水及发电等正常工作和执法人员依法执行公务的，侮辱、殴打执法人员的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bd7f344690f6_22 : Rule :=
  ⟨"阻碍水库防洪、蓄水、供水及发电等正常工作和执法人员依法执行公务的，侮辱、殴打执法人员的", "由公安机关依法处理", .assignment⟩
theorem rule_bd7f344690f6_22 (e : Evidence) :
    applyRule check_bd7f344690f6_22 e = result check_bd7f344690f6_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd7f344690f6_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd7f344690f6_22.response = .yes :=
  triggered_iff check_bd7f344690f6_22 e
example : tests check_bd7f344690f6_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第四十六条（节选）　造成损失的，由责任人依法承担赔偿责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b5cedd6ce132_46 : Rule :=
  ⟨"造成损失的", "由责任人依法承担赔偿责任", .assignment⟩
theorem rule_b5cedd6ce132_46 (e : Evidence) :
    applyRule check_b5cedd6ce132_46 e = result check_b5cedd6ce132_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5cedd6ce132_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5cedd6ce132_46.response = .yes :=
  triggered_iff check_b5cedd6ce132_46 e
example : tests check_b5cedd6ce132_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十三条（节选）　吸毒成瘾人员被依法决定强制隔离戒毒的，由作出决定的公安机关送交强制隔离戒毒所执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0b7bf317dc4a_43 : Rule :=
  ⟨"吸毒成瘾人员被依法决定强制隔离戒毒的", "由作出决定的公安机关送交强制隔离戒毒所执行", .assignment⟩
theorem rule_0b7bf317dc4a_43 (e : Evidence) :
    applyRule check_0b7bf317dc4a_43 e = result check_0b7bf317dc4a_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b7bf317dc4a_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b7bf317dc4a_43.response = .yes :=
  triggered_iff check_0b7bf317dc4a_43 e
example : tests check_0b7bf317dc4a_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十条（节选）　本人不告知的，医疗卫生机构有权告知。
条件或办理时点对应的完整前件与行权分支
-/
def check_e18947a3f914_20 : Rule :=
  ⟨"本人不告知的", "医疗卫生机构有权告知", .right⟩
theorem rule_e18947a3f914_20 (e : Evidence) :
    applyRule check_e18947a3f914_20 e = result check_e18947a3f914_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e18947a3f914_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e18947a3f914_20.response = .yes :=
  triggered_iff check_e18947a3f914_20 e
example : tests check_e18947a3f914_20 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第四十六条（节选）　延付用户汇款的，由邮政企业给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5332dcce0624_46 : Rule :=
  ⟨"延付用户汇款的", "由邮政企业给予处分", .assignment⟩
theorem rule_5332dcce0624_46 (e : Evidence) :
    applyRule check_5332dcce0624_46 e = result check_5332dcce0624_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5332dcce0624_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5332dcce0624_46.response = .yes :=
  triggered_iff check_5332dcce0624_46 e
example : tests check_5332dcce0624_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
