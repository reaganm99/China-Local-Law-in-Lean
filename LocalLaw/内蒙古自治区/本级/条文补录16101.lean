import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第八条（节选）　代表建议、批评和意见涉及国家秘密的，在提出、交办、办理和答复过程中，代表和有关机关、组织应当严格遵守相关法律和规定，做好保密工作。
分句明示条件·完整前件与应办分支
-/
def check_9fc243516b90_8 : Rule :=
  ⟨"代表建议、批评和意见涉及国家秘密的", "在提出、交办、办理和答复过程中，代表和有关机关、组织应当严格遵守相关法律和规定，做好保密工作", .duty⟩
theorem rule_9fc243516b90_8 (e : Evidence) :
    applyRule check_9fc243516b90_8 e = result check_9fc243516b90_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fc243516b90_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fc243516b90_8.response = .yes :=
  triggered_iff check_9fc243516b90_8 e
example : tests check_9fc243516b90_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第四十二条（节选）　承办单位对交办的代表建议、批评和意见，不办理、拖延办理或者敷衍塞责的，由自治区人民代表大会常务委员会或者其他督办部门给予通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_9fc243516b90_42 : Rule :=
  ⟨"承办单位对交办的代表建议、批评和意见，不办理、拖延办理或者敷衍塞责的", "由自治区人民代表大会常务委员会或者其他督办部门给予通报批评", .assignment⟩
theorem rule_9fc243516b90_42 (e : Evidence) :
    applyRule check_9fc243516b90_42 e = result check_9fc243516b90_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fc243516b90_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fc243516b90_42.response = .yes :=
  triggered_iff check_9fc243516b90_42 e
example : tests check_9fc243516b90_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第四十条（节选）　被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内不予搬迁且经依法书面催告仍不搬迁的，由作出房屋征收决定的设区的市人民政府、旗县级人民政府依法申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_ffa789dfe62e_40 : Rule :=
  ⟨"被征收人在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内不予搬迁且经依法书面催告仍不搬迁的", "由作出房屋征收决定的设区的市人民政府、旗县级人民政府依法申请人民法院强制执行", .assignment⟩
theorem rule_ffa789dfe62e_40 (e : Evidence) :
    applyRule check_ffa789dfe62e_40 e = result check_ffa789dfe62e_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ffa789dfe62e_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ffa789dfe62e_40.response = .yes :=
  triggered_iff check_ffa789dfe62e_40 e
example : tests check_ffa789dfe62e_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第五十一条（节选）　有违反本条例规定的行为，地方金融组织主动及时赔偿消费者和投资者损失的，应当依法从轻或者减轻行政处罚。
分句明示条件·完整前件与应办分支
-/
def check_a9879d8c88d0_51 : Rule :=
  ⟨"有违反本条例规定的行为，地方金融组织主动及时赔偿消费者和投资者损失的", "应当依法从轻或者减轻行政处罚", .duty⟩
theorem rule_a9879d8c88d0_51 (e : Evidence) :
    applyRule check_a9879d8c88d0_51 e = result check_a9879d8c88d0_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9879d8c88d0_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9879d8c88d0_51.response = .yes :=
  triggered_iff check_a9879d8c88d0_51 e
example : tests check_a9879d8c88d0_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_fafc701849f9_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_fafc701849f9_2 (e : Evidence) :
    applyRule check_fafc701849f9_2 e = result check_fafc701849f9_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fafc701849f9_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fafc701849f9_2.response = .yes :=
  triggered_iff check_fafc701849f9_2 e
example : tests check_fafc701849f9_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三十八条（节选）　发包方有《中华人民共和国农村土地承包法》第五十七条规定行为之一的，承包方有权向苏木乡镇人民政府和旗县级人民政府农牧、林业和草原等主管部门投诉、举报，并由苏木乡镇人民政府或者旗县级人民政府农牧、林业和草原等主管部门依法调查处理。
分句明示条件·完整前件与行权分支
-/
def check_b4e427d19eb2_38 : Rule :=
  ⟨"发包方有《中华人民共和国农村土地承包法》第五十七条规定行为之一的", "承包方有权向苏木乡镇人民政府和旗县级人民政府农牧、林业和草原等主管部门投诉、举报，并由苏木乡镇人民政府或者旗县级人民政府农牧、林业和草原等主管部门依法调查处理", .right⟩
theorem rule_b4e427d19eb2_38 (e : Evidence) :
    applyRule check_b4e427d19eb2_38 e = result check_b4e427d19eb2_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4e427d19eb2_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4e427d19eb2_38.response = .yes :=
  triggered_iff check_b4e427d19eb2_38 e
example : tests check_b4e427d19eb2_38 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二十三条（节选）　举行集会、游行、示威违反本办法第二十条、第二十一条、第二十二条的，人民警察应当予以制止；
分句明示条件·完整前件与应办分支
-/
def check_c1c170cfee18_23 : Rule :=
  ⟨"举行集会、游行、示威违反本办法第二十条、第二十一条、第二十二条的", "人民警察应当予以制止", .duty⟩
theorem rule_c1c170cfee18_23 (e : Evidence) :
    applyRule check_c1c170cfee18_23 e = result check_c1c170cfee18_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1c170cfee18_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1c170cfee18_23.response = .yes :=
  triggered_iff check_c1c170cfee18_23 e
example : tests check_c1c170cfee18_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第十八条（节选）　对政治条件有特别要求的，旗县级人民政府征兵办公室还应当组织走访调查；
分句明示条件·完整前件与应办分支
-/
def check_d6f02c8458f9_18 : Rule :=
  ⟨"对政治条件有特别要求的", "旗县级人民政府征兵办公室还应当组织走访调查", .duty⟩
theorem rule_d6f02c8458f9_18 (e : Evidence) :
    applyRule check_d6f02c8458f9_18 e = result check_d6f02c8458f9_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6f02c8458f9_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6f02c8458f9_18.response = .yes :=
  triggered_iff check_d6f02c8458f9_18 e
example : tests check_d6f02c8458f9_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第二十条（节选）　发现不符合征集条件的，不予列入审定新兵范围。
分句明示条件·完整前件与排除分支
-/
def check_d6f02c8458f9_20 : Rule :=
  ⟨"发现不符合征集条件的", "不予列入审定新兵范围", .exclusion⟩
theorem rule_d6f02c8458f9_20 (e : Evidence) :
    applyRule check_d6f02c8458f9_20 e = result check_d6f02c8458f9_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6f02c8458f9_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6f02c8458f9_20.response = .yes :=
  triggered_iff check_d6f02c8458f9_20 e
example : tests check_d6f02c8458f9_20 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第十八条（节选）　常务委员会会议审议议案时，遇有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，暂不交付表决，交有关专门委员会或者工作委员会调查研究，提出报告，提请下一次或者以后的常务委员会会议审议。
分句明示条件·完整前件与指定办理分支
-/
def check_875b7914b391_18 : Rule :=
  ⟨"常务委员会会议审议议案时，遇有重大问题需要进一步研究的", "由主任会议提出，经全体会议同意，暂不交付表决，交有关专门委员会或者工作委员会调查研究，提出报告，提请下一次或者以后的常务委员会会议审议", .assignment⟩
theorem rule_875b7914b391_18 (e : Evidence) :
    applyRule check_875b7914b391_18 e = result check_875b7914b391_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_875b7914b391_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_875b7914b391_18.response = .yes :=
  triggered_iff check_875b7914b391_18 e
example : tests check_875b7914b391_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第九条（节选）　因国家安全、重大任务或者突发事件，需要实施无线电管制的，依照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_d214ececace4_9 : Rule :=
  ⟨"因国家安全、重大任务或者突发事件，需要实施无线电管制的", "依照国家有关规定执行", .referral⟩
theorem rule_d214ececace4_9 (e : Evidence) :
    applyRule check_d214ececace4_9 e = result check_d214ececace4_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d214ececace4_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d214ececace4_9.response = .yes :=
  triggered_iff check_d214ececace4_9 e
example : tests check_d214ececace4_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第十七条（节选）　所有权人、管理人和使用人之间有约定的，由约定的责任人负责维护和管理。
分句明示条件·完整前件与指定办理分支
-/
def check_98fb0441b9e6_17 : Rule :=
  ⟨"所有权人、管理人和使用人之间有约定的", "由约定的责任人负责维护和管理", .assignment⟩
theorem rule_98fb0441b9e6_17 (e : Evidence) :
    applyRule check_98fb0441b9e6_17 e = result check_98fb0441b9e6_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98fb0441b9e6_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98fb0441b9e6_17.response = .yes :=
  triggered_iff check_98fb0441b9e6_17 e
example : tests check_98fb0441b9e6_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第五十六条（节选）　违反本条例规定的行为，国务院《森林防火条例》和《草原防火条例》等国家有关法律、法规已经作出具体处罚规定的，由森林公安机关执行。
分句明示条件·完整前件与指定办理分支
-/
def check_462d6246078b_56 : Rule :=
  ⟨"违反本条例规定的行为，国务院《森林防火条例》和《草原防火条例》等国家有关法律、法规已经作出具体处罚规定的", "由森林公安机关执行", .assignment⟩
theorem rule_462d6246078b_56 (e : Evidence) :
    applyRule check_462d6246078b_56 e = result check_462d6246078b_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_462d6246078b_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_462d6246078b_56.response = .yes :=
  triggered_iff check_462d6246078b_56 e
example : tests check_462d6246078b_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第三十五条（节选）　不具备成立业主大会条件，或者具备成立业主大会条件但未成立业主大会、业主大会成立后未能选举产生业主委员会的住宅小区，经物业项目所在地苏木乡镇人民政府、街道办事处指导后仍不能成立业主大会和选举产生业主委员会的，苏木乡镇人民政府、街道办事处应当组织嘎查村民委员会、居民委员会、业主组建物业管理委员会，临时履行业主委员会职责，推动符合条件的住宅小区成立业主大会，选举产生业主委员会。
分句明示条件·完整前件与应办分支
-/
def check_3a4804a65aff_35 : Rule :=
  ⟨"不具备成立业主大会条件，或者具备成立业主大会条件但未成立业主大会、业主大会成立后未能选举产生业主委员会的住宅小区，经物业项目所在地苏木乡镇人民政府、街道办事处指导后仍不能成立业主大会和选举产生业主委员会的", "苏木乡镇人民政府、街道办事处应当组织嘎查村民委员会、居民委员会、业主组建物业管理委员会，临时履行业主委员会职责，推动符合条件的住宅小区成立业主大会，选举产生业主委员会", .duty⟩
theorem rule_3a4804a65aff_35 (e : Evidence) :
    applyRule check_3a4804a65aff_35 e = result check_3a4804a65aff_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a4804a65aff_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a4804a65aff_35.response = .yes :=
  triggered_iff check_3a4804a65aff_35 e
example : tests check_3a4804a65aff_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第十八条（节选）　见义勇为牺牲的人员，不符合烈士条件的，由其所在单位比照因公死亡办理；
分句明示条件·完整前件与指定办理分支
-/
def check_3e34661575be_18 : Rule :=
  ⟨"见义勇为牺牲的人员，不符合烈士条件的", "由其所在单位比照因公死亡办理", .assignment⟩
theorem rule_3e34661575be_18 (e : Evidence) :
    applyRule check_3e34661575be_18 e = result check_3e34661575be_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e34661575be_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e34661575be_18.response = .yes :=
  triggered_iff check_3e34661575be_18 e
example : tests check_3e34661575be_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
