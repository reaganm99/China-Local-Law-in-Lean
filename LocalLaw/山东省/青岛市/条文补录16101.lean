import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第六条（节选）　代表建议、批评和意见涉及国家秘密的，在提出、交办、办理和答复过程中，代表和相关单位应当依照有关法律法规做好保密工作。
分句明示条件·完整前件与应办分支
-/
def check_7c242b95790f_6 : Rule :=
  ⟨"代表建议、批评和意见涉及国家秘密的", "在提出、交办、办理和答复过程中，代表和相关单位应当依照有关法律法规做好保密工作", .duty⟩
theorem rule_7c242b95790f_6 (e : Evidence) :
    applyRule check_7c242b95790f_6 e = result check_7c242b95790f_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c242b95790f_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c242b95790f_6.response = .yes :=
  triggered_iff check_7c242b95790f_6 e
example : tests check_7c242b95790f_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第五十条（节选）　对名人故居建筑的保护，属于文物保护单位、登记不可移动文物的，按照有关文物保护的法律、法规执行；
分句明示条件·完整前件与适用依据分支
-/
def check_f8e0212388ad_50 : Rule :=
  ⟨"对名人故居建筑的保护，属于文物保护单位、登记不可移动文物的", "按照有关文物保护的法律、法规执行", .referral⟩
theorem rule_f8e0212388ad_50 (e : Evidence) :
    applyRule check_f8e0212388ad_50 e = result check_f8e0212388ad_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8e0212388ad_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8e0212388ad_50.response = .yes :=
  triggered_iff check_f8e0212388ad_50 e
example : tests check_f8e0212388ad_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第六十四条（节选）　发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的，不予追究相关责任。
分句明示条件·完整前件与排除分支
-/
def check_95956739203e_64 : Rule :=
  ⟨"发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的", "不予追究相关责任", .exclusion⟩
theorem rule_95956739203e_64 (e : Evidence) :
    applyRule check_95956739203e_64 e = result check_95956739203e_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95956739203e_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95956739203e_64.response = .yes :=
  triggered_iff check_95956739203e_64 e
example : tests check_95956739203e_64 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第四十四条（节选）　出租汽车驾驶员侮辱、殴打乘客或者以其他方式侵害乘客合法权益，受到行政拘留处罚或者刑事处罚的，由交通运输主管部门吊销驾驶员从业资格证。
分句明示条件·完整前件与指定办理分支
-/
def check_ad6801cd932a_44 : Rule :=
  ⟨"出租汽车驾驶员侮辱、殴打乘客或者以其他方式侵害乘客合法权益，受到行政拘留处罚或者刑事处罚的", "由交通运输主管部门吊销驾驶员从业资格证", .assignment⟩
theorem rule_ad6801cd932a_44 (e : Evidence) :
    applyRule check_ad6801cd932a_44 e = result check_ad6801cd932a_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad6801cd932a_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad6801cd932a_44.response = .yes :=
  triggered_iff check_ad6801cd932a_44 e
example : tests check_ad6801cd932a_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第十三条（节选）　国家另有规定的，按国家有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_d24206c59446_13 : Rule :=
  ⟨"国家另有规定的", "按国家有关规定办理", .referral⟩
theorem rule_d24206c59446_13 (e : Evidence) :
    applyRule check_d24206c59446_13 e = result check_d24206c59446_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d24206c59446_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d24206c59446_13.response = .yes :=
  triggered_iff check_d24206c59446_13 e
example : tests check_d24206c59446_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第九条（节选）　吸烟者不听劝阻或者禁止吸烟场所的经营者、管理者不履行劝阻职责的，任何人有权向有关部门投诉举报。
分句明示条件·完整前件与行权分支
-/
def check_21266bedeb7d_9 : Rule :=
  ⟨"吸烟者不听劝阻或者禁止吸烟场所的经营者、管理者不履行劝阻职责的", "任何人有权向有关部门投诉举报", .right⟩
theorem rule_21266bedeb7d_9 (e : Evidence) :
    applyRule check_21266bedeb7d_9 e = result check_21266bedeb7d_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21266bedeb7d_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21266bedeb7d_9.response = .yes :=
  triggered_iff check_21266bedeb7d_9 e
example : tests check_21266bedeb7d_9 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十条（节选）　浮山和太平山公园内现有建（构）筑物不符合浮山和太平山公园总体规划的，市南区、市北区、崂山区人民政府应当依法予以整治、拆除或者搬迁。
分句明示条件·完整前件与应办分支
-/
def check_a10912f5ae98_10 : Rule :=
  ⟨"浮山和太平山公园内现有建（构）筑物不符合浮山和太平山公园总体规划的", "市南区、市北区、崂山区人民政府应当依法予以整治、拆除或者搬迁", .duty⟩
theorem rule_a10912f5ae98_10 (e : Evidence) :
    applyRule check_a10912f5ae98_10 e = result check_a10912f5ae98_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a10912f5ae98_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a10912f5ae98_10.response = .yes :=
  triggered_iff check_a10912f5ae98_10 e
example : tests check_a10912f5ae98_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第四十四条（节选）　违反本条例规定，在浮山和太平山公园内升放孔明灯的，由浮山和太平山公园管理机构予以劝阻；
分句明示条件·完整前件与指定办理分支
-/
def check_a10912f5ae98_44 : Rule :=
  ⟨"违反本条例规定，在浮山和太平山公园内升放孔明灯的", "由浮山和太平山公园管理机构予以劝阻", .assignment⟩
theorem rule_a10912f5ae98_44 (e : Evidence) :
    applyRule check_a10912f5ae98_44 e = result check_a10912f5ae98_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a10912f5ae98_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a10912f5ae98_44.response = .yes :=
  triggered_iff check_a10912f5ae98_44 e
example : tests check_a10912f5ae98_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十一条（节选）　前期物业管理中的物业服务事项，本章未作规定的，适用本条例第五章的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_8eaa158c8689_51 : Rule :=
  ⟨"前期物业管理中的物业服务事项，本章未作规定的", "适用本条例第五章的规定", .referral⟩
theorem rule_8eaa158c8689_51 (e : Evidence) :
    applyRule check_8eaa158c8689_51 e = result check_8eaa158c8689_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8eaa158c8689_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8eaa158c8689_51.response = .yes :=
  triggered_iff check_8eaa158c8689_51 e
example : tests check_8eaa158c8689_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文节选
第六条（节选）　因重大公共节日、庆典需要举办大型焰火燃放活动的，承办者应当向公安机关提出申请，经批准后在指定时间、地点燃放。
分句明示条件·完整前件与应办分支
-/
def check_927fb20ea6c5_6 : Rule :=
  ⟨"因重大公共节日、庆典需要举办大型焰火燃放活动的", "承办者应当向公安机关提出申请，经批准后在指定时间、地点燃放", .duty⟩
theorem rule_927fb20ea6c5_6 (e : Evidence) :
    applyRule check_927fb20ea6c5_6 e = result check_927fb20ea6c5_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_927fb20ea6c5_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_927fb20ea6c5_6.response = .yes :=
  triggered_iff check_927fb20ea6c5_6 e
example : tests check_927fb20ea6c5_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十七条（节选）　单位或者个人不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，构成违反治安管理行为的，由公安机关依法给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_4cd48f082797_47 : Rule :=
  ⟨"单位或者个人不服从所在地人民政府及其有关部门发布的决定、命令或者不配合其依法采取的措施，构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_4cd48f082797_47 (e : Evidence) :
    applyRule check_4cd48f082797_47 e = result check_4cd48f082797_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cd48f082797_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cd48f082797_47.response = .yes :=
  triggered_iff check_4cd48f082797_47 e
example : tests check_4cd48f082797_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第十一条（节选）　医疗费用的承担，有工作单位的，按工伤的有关规定办理；
分句明示条件·完整前件与适用依据分支
-/
def check_e96743a807c9_11 : Rule :=
  ⟨"医疗费用的承担，有工作单位的", "按工伤的有关规定办理", .referral⟩
theorem rule_e96743a807c9_11 (e : Evidence) :
    applyRule check_e96743a807c9_11 e = result check_e96743a807c9_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e96743a807c9_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e96743a807c9_11.response = .yes :=
  triggered_iff check_e96743a807c9_11 e
example : tests check_e96743a807c9_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
