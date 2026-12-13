import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二十七条（节选）　因特殊情况需要复制敦煌莫高窟文物的，应当根据文物的级别，经国家文物行政部门或者省文物行政部门批准，并由敦煌莫高窟保护管理机构监制。
分句明示条件·完整前件与应办分支
-/
def check_5c4892e7d977_27 : Rule :=
  ⟨"因特殊情况需要复制敦煌莫高窟文物的", "应当根据文物的级别，经国家文物行政部门或者省文物行政部门批准，并由敦煌莫高窟保护管理机构监制", .duty⟩
theorem rule_5c4892e7d977_27 (e : Evidence) :
    applyRule check_5c4892e7d977_27 e = result check_5c4892e7d977_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c4892e7d977_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c4892e7d977_27.response = .yes :=
  triggered_iff check_5c4892e7d977_27 e
example : tests check_5c4892e7d977_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第九条（节选）　人事任免案在审议过程中，提请机关或者提请人在交付表决前要求撤回的，应当提出书面报告，经主任会议同意，并向省人大常委会会议报告，对该人事任免案的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_ca15c11ff6fa_9 : Rule :=
  ⟨"人事任免案在审议过程中，提请机关或者提请人在交付表决前要求撤回的", "应当提出书面报告，经主任会议同意，并向省人大常委会会议报告，对该人事任免案的审议即行终止", .duty⟩
theorem rule_ca15c11ff6fa_9 (e : Evidence) :
    applyRule check_ca15c11ff6fa_9 e = result check_ca15c11ff6fa_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca15c11ff6fa_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca15c11ff6fa_9.response = .yes :=
  triggered_iff check_ca15c11ff6fa_9 e
example : tests check_ca15c11ff6fa_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第十九条（节选）　利用人畜粪污、尾菜、秸秆等生物质原料制取沼气并向农村居民集中供气的，按照国家和本省有关规定减免相关费用，并对产品给予补贴；
分句明示条件·完整前件与适用依据分支
-/
def check_81a17cc5c82d_19 : Rule :=
  ⟨"利用人畜粪污、尾菜、秸秆等生物质原料制取沼气并向农村居民集中供气的", "按照国家和本省有关规定减免相关费用，并对产品给予补贴", .referral⟩
theorem rule_81a17cc5c82d_19 (e : Evidence) :
    applyRule check_81a17cc5c82d_19 e = result check_81a17cc5c82d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81a17cc5c82d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81a17cc5c82d_19.response = .yes :=
  triggered_iff check_81a17cc5c82d_19 e
example : tests check_81a17cc5c82d_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三十三条（节选）　经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第二十三条所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_d8449a05defa_33 : Rule :=
  ⟨"经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第二十三条所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_d8449a05defa_33 (e : Evidence) :
    applyRule check_d8449a05defa_33 e = result check_d8449a05defa_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d8449a05defa_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d8449a05defa_33.response = .yes :=
  triggered_iff check_d8449a05defa_33 e
example : tests check_d8449a05defa_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十二条（节选）　违反本条例第六条第二款规定的，由工商行政管理部门收缴销毁其擅自印制、销售的合同文本，视其情节轻重，给予警告，没收违法所得，可处以1千元以上1万元以下罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_997b5354c23e_22 : Rule :=
  ⟨"违反本条例第六条第二款规定的", "由工商行政管理部门收缴销毁其擅自印制、销售的合同文本，视其情节轻重，给予警告，没收违法所得，可处以1千元以上1万元以下罚款", .assignment⟩
theorem rule_997b5354c23e_22 (e : Evidence) :
    applyRule check_997b5354c23e_22 e = result check_997b5354c23e_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_997b5354c23e_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_997b5354c23e_22.response = .yes :=
  triggered_iff check_997b5354c23e_22 e
example : tests check_997b5354c23e_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十四条（节选）　违反本条例第十条规定的，由工商行政管理部门和其他有关行政主管部门视其情节轻重，给予警告，处以1千元以上1万元以下罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_997b5354c23e_24 : Rule :=
  ⟨"违反本条例第十条规定的", "由工商行政管理部门和其他有关行政主管部门视其情节轻重，给予警告，处以1千元以上1万元以下罚款", .assignment⟩
theorem rule_997b5354c23e_24 (e : Evidence) :
    applyRule check_997b5354c23e_24 e = result check_997b5354c23e_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_997b5354c23e_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_997b5354c23e_24.response = .yes :=
  triggered_iff check_997b5354c23e_24 e
example : tests check_997b5354c23e_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十八条（节选）　省人民代表大会法制委员会统一审议时，法规案有重大分歧意见又不能统一的，由法制委员会报告代表大会主席团或者常务委员会主任会议决定；
分句明示条件·完整前件与指定办理分支
-/
def check_32091514bb1a_48 : Rule :=
  ⟨"省人民代表大会法制委员会统一审议时，法规案有重大分歧意见又不能统一的", "由法制委员会报告代表大会主席团或者常务委员会主任会议决定", .assignment⟩
theorem rule_32091514bb1a_48 (e : Evidence) :
    applyRule check_32091514bb1a_48 e = result check_32091514bb1a_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32091514bb1a_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32091514bb1a_48.response = .yes :=
  triggered_iff check_32091514bb1a_48 e
example : tests check_32091514bb1a_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十条（节选）　列入省人民代表大会或者常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经代表大会主席团或者常务委员会主任会议同意，并向代表大会或者常务委员会会议报告，对该法规案的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_32091514bb1a_50 : Rule :=
  ⟨"列入省人民代表大会或者常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的", "应当说明理由，经代表大会主席团或者常务委员会主任会议同意，并向代表大会或者常务委员会会议报告，对该法规案的审议即行终止", .duty⟩
theorem rule_32091514bb1a_50 (e : Evidence) :
    applyRule check_32091514bb1a_50 e = result check_32091514bb1a_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32091514bb1a_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32091514bb1a_50.response = .yes :=
  triggered_iff check_32091514bb1a_50 e
example : tests check_32091514bb1a_50 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十六条（节选）　因见义勇为致残人员，符合享受工伤保险待遇条件的，依据国务院《工伤保险条例》落实相应待遇；
分句明示条件·完整前件与适用依据分支
-/
def check_17d1838a5481_26 : Rule :=
  ⟨"因见义勇为致残人员，符合享受工伤保险待遇条件的", "依据国务院《工伤保险条例》落实相应待遇", .referral⟩
theorem rule_17d1838a5481_26 (e : Evidence) :
    applyRule check_17d1838a5481_26 e = result check_17d1838a5481_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17d1838a5481_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17d1838a5481_26.response = .yes :=
  triggered_iff check_17d1838a5481_26 e
example : tests check_17d1838a5481_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第二条（节选）　有关法律、行政法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_2c9bd9d35166_2 : Rule :=
  ⟨"有关法律、行政法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "依照其规定执行", .referral⟩
theorem rule_2c9bd9d35166_2 (e : Evidence) :
    applyRule check_2c9bd9d35166_2 e = result check_2c9bd9d35166_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2c9bd9d35166_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2c9bd9d35166_2.response = .yes :=
  triggered_iff check_2c9bd9d35166_2 e
example : tests check_2c9bd9d35166_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四十六条（节选）　逾期不申请复议、不起诉又不履行的，由作出处罚决定的机关申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_8ea3a0226edc_46 : Rule :=
  ⟨"逾期不申请复议、不起诉又不履行的", "由作出处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_8ea3a0226edc_46 (e : Evidence) :
    applyRule check_8ea3a0226edc_46 e = result check_8ea3a0226edc_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ea3a0226edc_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ea3a0226edc_46.response = .yes :=
  triggered_iff check_8ea3a0226edc_46 e
example : tests check_8ea3a0226edc_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十九条（节选）　在选举日前返回的，应予补办登记手续。
分句明示条件·完整前件与应办分支
-/
def check_c41837ddbaee_29 : Rule :=
  ⟨"在选举日前返回的", "应予补办登记手续", .duty⟩
theorem rule_c41837ddbaee_29 (e : Evidence) :
    applyRule check_c41837ddbaee_29 e = result check_c41837ddbaee_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c41837ddbaee_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c41837ddbaee_29.response = .yes :=
  triggered_iff check_c41837ddbaee_29 e
example : tests check_c41837ddbaee_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第六十条（节选）　国家工作人员有选举法第五十八条第一款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
分句明示条件·完整前件与应办分支
-/
def check_c41837ddbaee_60 : Rule :=
  ⟨"国家工作人员有选举法第五十八条第一款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_c41837ddbaee_60 (e : Evidence) :
    applyRule check_c41837ddbaee_60 e = result check_c41837ddbaee_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c41837ddbaee_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c41837ddbaee_60.response = .yes :=
  triggered_iff check_c41837ddbaee_60 e
example : tests check_c41837ddbaee_60 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十七条（节选）　质询案在有关专门委员会会议上答复的，提案人有权列席会议，发表意见，并由有关专门委员会向常务委员会或者主任会议提出质询结果的报告。
分句明示条件·完整前件与行权分支
-/
def check_e774851a4655_67 : Rule :=
  ⟨"质询案在有关专门委员会会议上答复的", "提案人有权列席会议，发表意见，并由有关专门委员会向常务委员会或者主任会议提出质询结果的报告", .right⟩
theorem rule_e774851a4655_67 (e : Evidence) :
    applyRule check_e774851a4655_67 e = result check_e774851a4655_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e774851a4655_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e774851a4655_67.response = .yes :=
  triggered_iff check_e774851a4655_67 e
example : tests check_e774851a4655_67 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第七十一条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_e774851a4655_71 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_e774851a4655_71 (e : Evidence) :
    applyRule check_e774851a4655_71 e = result check_e774851a4655_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e774851a4655_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e774851a4655_71.response = .yes :=
  triggered_iff check_e774851a4655_71 e
example : tests check_e774851a4655_71 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二条（节选）　《中华人民共和国黄河保护法》《中华人民共和国长江保护法》等法律、行政法规对从事养殖、捕捞、增殖、保护水生生物等渔业生产及相关活动已有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_390c586843c6_2 : Rule :=
  ⟨"《中华人民共和国黄河保护法》《中华人民共和国长江保护法》等法律、行政法规对从事养殖、捕捞、增殖、保护水生生物等渔业生产及相关活动已有规定的", "依照其规定执行", .referral⟩
theorem rule_390c586843c6_2 (e : Evidence) :
    applyRule check_390c586843c6_2 e = result check_390c586843c6_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_390c586843c6_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_390c586843c6_2.response = .yes :=
  triggered_iff check_390c586843c6_2 e
example : tests check_390c586843c6_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五十条（节选）　法律、法规对金融服务、物业管理、房地产经营、旅游服务、医疗服务等行业的消费者权益保护另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_f0d85173c229_50 : Rule :=
  ⟨"法律、法规对金融服务、物业管理、房地产经营、旅游服务、医疗服务等行业的消费者权益保护另有规定的", "依照其规定执行", .referral⟩
theorem rule_f0d85173c229_50 (e : Evidence) :
    applyRule check_f0d85173c229_50 e = result check_f0d85173c229_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0d85173c229_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0d85173c229_50.response = .yes :=
  triggered_iff check_f0d85173c229_50 e
example : tests check_f0d85173c229_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第十七条（节选）　违反本条例规定，经处罚后仍不改正的，由县级以上民族事务行政主管部门收回清真食品标志牌；
分句明示条件·完整前件与指定办理分支
-/
def check_feaacc421ac2_17 : Rule :=
  ⟨"违反本条例规定，经处罚后仍不改正的", "由县级以上民族事务行政主管部门收回清真食品标志牌", .assignment⟩
theorem rule_feaacc421ac2_17 (e : Evidence) :
    applyRule check_feaacc421ac2_17 e = result check_feaacc421ac2_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_feaacc421ac2_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_feaacc421ac2_17.response = .yes :=
  triggered_iff check_feaacc421ac2_17 e
example : tests check_feaacc421ac2_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第七十条（节选）　违反本条例规定，截留、挤占、挪用、私分社会救助资金、物资的，由有关部门责令追回；
分句明示条件·完整前件与指定办理分支
-/
def check_341d47226214_70 : Rule :=
  ⟨"违反本条例规定，截留、挤占、挪用、私分社会救助资金、物资的", "由有关部门责令追回", .assignment⟩
theorem rule_341d47226214_70 (e : Evidence) :
    applyRule check_341d47226214_70 e = result check_341d47226214_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_341d47226214_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_341d47226214_70.response = .yes :=
  triggered_iff check_341d47226214_70 e
example : tests check_341d47226214_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第三十二条（节选）　各级人民政府、县级以上人民政府统计机构或者有关部门及其负责人，侵犯统计机构、统计人员独立行使统计调查、统计报告、统计监督职权，或者采用下发文件、会议布置以及其他方式授意、指使、强令统计调查对象或者其他单位、人员编造虚假统计资料的，由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报。
分句明示条件·完整前件与指定办理分支
-/
def check_2072d20e77dd_32 : Rule :=
  ⟨"各级人民政府、县级以上人民政府统计机构或者有关部门及其负责人，侵犯统计机构、统计人员独立行使统计调查、统计报告、统计监督职权，或者采用下发文件、会议布置以及其他方式授意、指使、强令统计调查对象或者其他单位、人员编造虚假统计资料的", "由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报", .assignment⟩
theorem rule_2072d20e77dd_32 (e : Evidence) :
    applyRule check_2072d20e77dd_32 e = result check_2072d20e77dd_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2072d20e77dd_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2072d20e77dd_32.response = .yes :=
  triggered_iff check_2072d20e77dd_32 e
example : tests check_2072d20e77dd_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第三十五条（节选）　统计机构、统计人员泄露国家秘密的，依法追究法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_2072d20e77dd_35 : Rule :=
  ⟨"统计机构、统计人员泄露国家秘密的", "依法追究法律责任", .referral⟩
theorem rule_2072d20e77dd_35 (e : Evidence) :
    applyRule check_2072d20e77dd_35 e = result check_2072d20e77dd_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2072d20e77dd_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2072d20e77dd_35.response = .yes :=
  triggered_iff check_2072d20e77dd_35 e
example : tests check_2072d20e77dd_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百一十六条（节选）　醉酒驾驶机动车的，依照有关法律、行政法规的规定追究责任。
分句明示条件·完整前件与适用依据分支
-/
def check_00d78b626194_116 : Rule :=
  ⟨"醉酒驾驶机动车的", "依照有关法律、行政法规的规定追究责任", .referral⟩
theorem rule_00d78b626194_116 (e : Evidence) :
    applyRule check_00d78b626194_116 e = result check_00d78b626194_116.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00d78b626194_116.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00d78b626194_116.response = .yes :=
  triggered_iff check_00d78b626194_116 e
example : tests check_00d78b626194_116 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十八条（节选）　在保护区内运输木材、林木产品、林副产品和重点保护野生动物及其制品的，按照有关法律、法规执行。
分句明示条件·完整前件与适用依据分支
-/
def check_1e1f4e18ed9e_18 : Rule :=
  ⟨"在保护区内运输木材、林木产品、林副产品和重点保护野生动物及其制品的", "按照有关法律、法规执行", .referral⟩
theorem rule_1e1f4e18ed9e_18 (e : Evidence) :
    applyRule check_1e1f4e18ed9e_18 e = result check_1e1f4e18ed9e_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e1f4e18ed9e_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e1f4e18ed9e_18.response = .yes :=
  triggered_iff check_1e1f4e18ed9e_18 e
example : tests check_1e1f4e18ed9e_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
