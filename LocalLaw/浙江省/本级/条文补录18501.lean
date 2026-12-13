import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十二条（节选）　国内外身份信息不一致的华侨，申请在本省落户，经核实符合规定条件的，按照前款规定办理。
按条内指引核对完整前件与适用依据分支
-/
def check_eeb3a9097f59_12 : Rule :=
  ⟨"国内外身份信息不一致的华侨，申请在本省落户，经核实符合规定条件的", "按照前款规定办理", .referral⟩
theorem rule_eeb3a9097f59_12 (e : Evidence) :
    applyRule check_eeb3a9097f59_12 e = result check_eeb3a9097f59_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eeb3a9097f59_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eeb3a9097f59_12.response = .yes :=
  triggered_iff check_eeb3a9097f59_12 e
example : tests check_eeb3a9097f59_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第六十条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_9ec180083ac7_60 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_9ec180083ac7_60 (e : Evidence) :
    applyRule check_9ec180083ac7_60 e = result check_9ec180083ac7_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ec180083ac7_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ec180083ac7_60.response = .yes :=
  triggered_iff check_9ec180083ac7_60 e
example : tests check_9ec180083ac7_60 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十六条（节选）　归侨、侨眷在国外的亲属去世后，符合国家和省有关规定，可以回原籍安葬的，当地人民政府有关部门应当给予妥善安排。
按条内指引核对完整前件与应办分支
-/
def check_964c4b0f9b44_16 : Rule :=
  ⟨"归侨、侨眷在国外的亲属去世后，符合国家和省有关规定，可以回原籍安葬的", "当地人民政府有关部门应当给予妥善安排", .duty⟩
theorem rule_964c4b0f9b44_16 (e : Evidence) :
    applyRule check_964c4b0f9b44_16 e = result check_964c4b0f9b44_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_964c4b0f9b44_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_964c4b0f9b44_16.response = .yes :=
  triggered_iff check_964c4b0f9b44_16 e
example : tests check_964c4b0f9b44_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十二条（节选）　矿山企业必须按照矿山安全规程对作业场所中的有毒有害物质和井下空气含氧量进行检测，不符合矿山安全规程规定的，应当及时查明原因，并采取有效措施，保证符合安全要求。
按条内指引核对完整前件与应办分支
-/
def check_faaa796157c7_22 : Rule :=
  ⟨"矿山企业必须按照矿山安全规程对作业场所中的有毒有害物质和井下空气含氧量进行检测，不符合矿山安全规程规定的", "应当及时查明原因，并采取有效措施，保证符合安全要求", .duty⟩
theorem rule_faaa796157c7_22 (e : Evidence) :
    applyRule check_faaa796157c7_22 e = result check_faaa796157c7_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_faaa796157c7_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_faaa796157c7_22.response = .yes :=
  triggered_iff check_faaa796157c7_22 e
example : tests check_faaa796157c7_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十九条（节选）　矿长必须按照国家有关规定经过安全培训和考核，未经考核合格的，不得担任矿长。
按条内指引核对完整前件与禁止分支
-/
def check_faaa796157c7_29 : Rule :=
  ⟨"矿长必须按照国家有关规定经过安全培训和考核，未经考核合格的", "不得担任矿长", .ban⟩
theorem rule_faaa796157c7_29 (e : Evidence) :
    applyRule check_faaa796157c7_29 e = result check_faaa796157c7_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_faaa796157c7_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_faaa796157c7_29.response = .yes :=
  triggered_iff check_faaa796157c7_29 e
example : tests check_faaa796157c7_29 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第九十二条（节选）　应当设置或者应当及时变更交通信号灯、交通标志、标线而没有设置或者没有及时变更或者交通信号灯、交通标志、标线设置错误，致使通行的人员、车辆及其他财产遭受损失的，负有相关职责的单位应当依法承担赔偿责任。
按条内指引核对完整前件与应办分支
-/
def check_8466f6c8c5a3_92 : Rule :=
  ⟨"应当设置或者应当及时变更交通信号灯、交通标志、标线而没有设置或者没有及时变更或者交通信号灯、交通标志、标线设置错误，致使通行的人员、车辆及其他财产遭受损失的", "负有相关职责的单位应当依法承担赔偿责任", .duty⟩
theorem rule_8466f6c8c5a3_92 (e : Evidence) :
    applyRule check_8466f6c8c5a3_92 e = result check_8466f6c8c5a3_92.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8466f6c8c5a3_92.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8466f6c8c5a3_92.response = .yes :=
  triggered_iff check_8466f6c8c5a3_92 e
example : tests check_8466f6c8c5a3_92 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
