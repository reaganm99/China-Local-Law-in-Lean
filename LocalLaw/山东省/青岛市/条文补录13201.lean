import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第五十五条（节选）　对违反本条例规定的其他行为，法律法规已规定法律责任的，依照其规定执行。
完整前件与适用依据分支
-/
def check_b9ee649dd88f_55 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律法规已规定法律责任的", "依照其规定执行", .referral⟩
theorem rule_b9ee649dd88f_55 (e : Evidence) :
    applyRule check_b9ee649dd88f_55 e = result check_b9ee649dd88f_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b9ee649dd88f_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b9ee649dd88f_55.response = .yes :=
  triggered_iff check_b9ee649dd88f_55 e
example : tests check_b9ee649dd88f_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第三十五条（节选）　对违反本条例规定的其他行为，法律、法规有处理规定的，从其规定。
完整前件与适用依据分支
-/
def check_6334d38d8d0a_35 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规有处理规定的", "从其规定", .referral⟩
theorem rule_6334d38d8d0a_35 (e : Evidence) :
    applyRule check_6334d38d8d0a_35 e = result check_6334d38d8d0a_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6334d38d8d0a_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6334d38d8d0a_35.response = .yes :=
  triggered_iff check_6334d38d8d0a_35 e
example : tests check_6334d38d8d0a_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四十七条（节选）　对违反本条例规定的行为，法律、法规已有规定的，按照法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_a5073362bb07_47 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已有规定的", "按照法律、法规的规定处理", .referral⟩
theorem rule_a5073362bb07_47 (e : Evidence) :
    applyRule check_a5073362bb07_47 e = result check_a5073362bb07_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5073362bb07_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5073362bb07_47.response = .yes :=
  triggered_iff check_a5073362bb07_47 e
example : tests check_a5073362bb07_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、法规已有规定的，依照相关规定处理。
完整前件与适用依据分支
-/
def check_f8e0212388ad_51 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已有规定的", "依照相关规定处理", .referral⟩
theorem rule_f8e0212388ad_51 (e : Evidence) :
    applyRule check_f8e0212388ad_51 e = result check_f8e0212388ad_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8e0212388ad_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8e0212388ad_51.response = .yes :=
  triggered_iff check_f8e0212388ad_51 e
example : tests check_f8e0212388ad_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第五十条（节选）　违反本办法侵犯妇女合法权益的，依照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_aecad8dee743_50 : Rule :=
  ⟨"违反本办法侵犯妇女合法权益的", "依照有关法律、法规的规定处理", .referral⟩
theorem rule_aecad8dee743_50 (e : Evidence) :
    applyRule check_aecad8dee743_50 e = result check_aecad8dee743_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aecad8dee743_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aecad8dee743_50.response = .yes :=
  triggered_iff check_aecad8dee743_50 e
example : tests check_aecad8dee743_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第三十条（节选）　民办学校违反本条例规定的，依照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_05729b110018_30 : Rule :=
  ⟨"民办学校违反本条例规定的", "依照有关法律、法规的规定处理", .referral⟩
theorem rule_05729b110018_30 (e : Evidence) :
    applyRule check_05729b110018_30 e = result check_05729b110018_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_05729b110018_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_05729b110018_30.response = .yes :=
  triggered_iff check_05729b110018_30 e
example : tests check_05729b110018_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第五十条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_2825c2053589_50 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已规定法律责任的", "适用其规定", .referral⟩
theorem rule_2825c2053589_50 (e : Evidence) :
    applyRule check_2825c2053589_50 e = result check_2825c2053589_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2825c2053589_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2825c2053589_50.response = .yes :=
  triggered_iff check_2825c2053589_50 e
example : tests check_2825c2053589_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第四十条（节选）　对违反本条例规定的行为，法律、法规已有规定的，依照相关规定处理。
完整前件与适用依据分支
-/
def check_9b9ed1827e16_40 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已有规定的", "依照相关规定处理", .referral⟩
theorem rule_9b9ed1827e16_40 (e : Evidence) :
    applyRule check_9b9ed1827e16_40 e = result check_9b9ed1827e16_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b9ed1827e16_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b9ed1827e16_40.response = .yes :=
  triggered_iff check_9b9ed1827e16_40 e
example : tests check_9b9ed1827e16_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第二条（节选）　涉及浮山和太平山公园的规划建设和保护，有关生态环境、风景名胜区、森林防火、文物保护、历史城区保护等法律、法规有更严格管控规定的，适用其规定。
完整前件与适用依据分支
-/
def check_a10912f5ae98_2 : Rule :=
  ⟨"涉及浮山和太平山公园的规划建设和保护，有关生态环境、风景名胜区、森林防火、文物保护、历史城区保护等法律、法规有更严格管控规定的", "适用其规定", .referral⟩
theorem rule_a10912f5ae98_2 (e : Evidence) :
    applyRule check_a10912f5ae98_2 e = result check_a10912f5ae98_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a10912f5ae98_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a10912f5ae98_2.response = .yes :=
  triggered_iff check_a10912f5ae98_2 e
example : tests check_a10912f5ae98_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二条（节选）　胶州湾海岸带的保护与利用管理，《青岛市胶州湾保护条例》另有规定的，适用其规定。
完整前件与适用依据分支
-/
def check_c4af96de9cfd_2 : Rule :=
  ⟨"胶州湾海岸带的保护与利用管理，《青岛市胶州湾保护条例》另有规定的", "适用其规定", .referral⟩
theorem rule_c4af96de9cfd_2 (e : Evidence) :
    applyRule check_c4af96de9cfd_2 e = result check_c4af96de9cfd_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4af96de9cfd_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4af96de9cfd_2.response = .yes :=
  triggered_iff check_c4af96de9cfd_2 e
example : tests check_c4af96de9cfd_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_c4af96de9cfd_53 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已规定法律责任的", "适用其规定", .referral⟩
theorem rule_c4af96de9cfd_53 (e : Evidence) :
    applyRule check_c4af96de9cfd_53 e = result check_c4af96de9cfd_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4af96de9cfd_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4af96de9cfd_53.response = .yes :=
  triggered_iff check_c4af96de9cfd_53 e
example : tests check_c4af96de9cfd_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第四十八条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_802428894222_48 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已规定法律责任的", "适用其规定", .referral⟩
theorem rule_802428894222_48 (e : Evidence) :
    applyRule check_802428894222_48 e = result check_802428894222_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_802428894222_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_802428894222_48.response = .yes :=
  triggered_iff check_802428894222_48 e
example : tests check_802428894222_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青岛市表彰与保护见义勇为公民条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ffe0c0fca
原文节选
第九条（节选）　因见义勇为而牺牲的公民，符合革命烈士条件的，按《革命烈士褒扬条例》的规定，报批革命烈士。
完整前件与适用依据分支
-/
def check_e96743a807c9_9 : Rule :=
  ⟨"因见义勇为而牺牲的公民，符合革命烈士条件的", "按《革命烈士褒扬条例》的规定，报批革命烈士", .referral⟩
theorem rule_e96743a807c9_9 (e : Evidence) :
    applyRule check_e96743a807c9_9 e = result check_e96743a807c9_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e96743a807c9_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e96743a807c9_9.response = .yes :=
  triggered_iff check_e96743a807c9_9 e
example : tests check_e96743a807c9_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
