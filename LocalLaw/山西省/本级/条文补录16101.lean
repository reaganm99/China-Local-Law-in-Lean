import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第四十三条（节选）　在城市道路、道路两侧以及其他未经有关部门批准的公共场所从事人才招聘活动的，由市容管理部门予以取缔，并依法予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_e0cc60f4ad96_43 : Rule :=
  ⟨"在城市道路、道路两侧以及其他未经有关部门批准的公共场所从事人才招聘活动的", "由市容管理部门予以取缔，并依法予以处罚", .assignment⟩
theorem rule_e0cc60f4ad96_43 (e : Evidence) :
    applyRule check_e0cc60f4ad96_43 e = result check_e0cc60f4ad96_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e0cc60f4ad96_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e0cc60f4ad96_43.response = .yes :=
  triggered_iff check_e0cc60f4ad96_43 e
example : tests check_e0cc60f4ad96_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第二十一条（节选）　列入会议议程的代表议案，在审议或者审查中认为有重大问题需要进一步研究的，由主席团提议，经大会全体会议决定，授权常务委员会在本次代表大会会议闭会后审议决定，并报下次代表大会会议备案，或者提请下次代表大会会议审议。
分句明示条件·完整前件与指定办理分支
-/
def check_fdab52b8d9b8_21 : Rule :=
  ⟨"列入会议议程的代表议案，在审议或者审查中认为有重大问题需要进一步研究的", "由主席团提议，经大会全体会议决定，授权常务委员会在本次代表大会会议闭会后审议决定，并报下次代表大会会议备案，或者提请下次代表大会会议审议", .assignment⟩
theorem rule_fdab52b8d9b8_21 (e : Evidence) :
    applyRule check_fdab52b8d9b8_21 e = result check_fdab52b8d9b8_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fdab52b8d9b8_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fdab52b8d9b8_21.response = .yes :=
  triggered_iff check_fdab52b8d9b8_21 e
example : tests check_fdab52b8d9b8_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第九条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会，并根据调查委员会提出的报告作出相应的决议、决定。
分句明示条件·完整前件与可选分支
-/
def check_091aa65d4696_9 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会，并根据调查委员会提出的报告作出相应的决议、决定", .option⟩
theorem rule_091aa65d4696_9 (e : Evidence) :
    applyRule check_091aa65d4696_9 e = result check_091aa65d4696_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_091aa65d4696_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_091aa65d4696_9.response = .yes :=
  triggered_iff check_091aa65d4696_9 e
example : tests check_091aa65d4696_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十四条（节选）　禁止履带车、铁轮车或者其他可能损害公路路面的机具行驶公路，确需行驶公路的，应当采取保护措施并向有管辖权的公路管理机构办理审批手续。
分句明示条件·完整前件与应办分支
-/
def check_42190a381f1e_24 : Rule :=
  ⟨"禁止履带车、铁轮车或者其他可能损害公路路面的机具行驶公路，确需行驶公路的", "应当采取保护措施并向有管辖权的公路管理机构办理审批手续", .duty⟩
theorem rule_42190a381f1e_24 (e : Evidence) :
    applyRule check_42190a381f1e_24 e = result check_42190a381f1e_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42190a381f1e_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42190a381f1e_24.response = .yes :=
  triggered_iff check_42190a381f1e_24 e
example : tests check_42190a381f1e_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第三十二条（节选）　承担种子质量检验的，还应当取得省人民政府农业农村主管部门颁发的检验机构合格证书。
分句明示条件·完整前件与应办分支
-/
def check_9b896986ddf7_32 : Rule :=
  ⟨"承担种子质量检验的", "还应当取得省人民政府农业农村主管部门颁发的检验机构合格证书", .duty⟩
theorem rule_9b896986ddf7_32 (e : Evidence) :
    applyRule check_9b896986ddf7_32 e = result check_9b896986ddf7_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b896986ddf7_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b896986ddf7_32.response = .yes :=
  triggered_iff check_9b896986ddf7_32 e
example : tests check_9b896986ddf7_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第二十五条（节选）　用人单位管理人员违章指挥、强令冒险作业的，农民工有权拒绝执行。
分句明示条件·完整前件与行权分支
-/
def check_18d161dd8ce5_25 : Rule :=
  ⟨"用人单位管理人员违章指挥、强令冒险作业的", "农民工有权拒绝执行", .right⟩
theorem rule_18d161dd8ce5_25 (e : Evidence) :
    applyRule check_18d161dd8ce5_25 e = result check_18d161dd8ce5_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18d161dd8ce5_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18d161dd8ce5_25.response = .yes :=
  triggered_iff check_18d161dd8ce5_25 e
example : tests check_18d161dd8ce5_25 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四十三条（节选）　用人单位收取农民工抵押金、抵押物、保证金、集资款等财物，或者扣押其居民身份证等个人证件的，依照《中华人民共和国劳动合同法》、《中华人民共和国居民身份证法》等法律、法规的规定给予处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_18d161dd8ce5_43 : Rule :=
  ⟨"用人单位收取农民工抵押金、抵押物、保证金、集资款等财物，或者扣押其居民身份证等个人证件的", "依照《中华人民共和国劳动合同法》、《中华人民共和国居民身份证法》等法律、法规的规定给予处罚", .referral⟩
theorem rule_18d161dd8ce5_43 (e : Evidence) :
    applyRule check_18d161dd8ce5_43 e = result check_18d161dd8ce5_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18d161dd8ce5_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18d161dd8ce5_43.response = .yes :=
  triggered_iff check_18d161dd8ce5_43 e
example : tests check_18d161dd8ce5_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第十九条（节选）　经二级以上医疗机构确诊为更年期综合征的女职工，经治疗效果仍不显著，本人提出不能适应原劳动岗位的，用人单位应当安排其他适合的劳动岗位。
分句明示条件·完整前件与应办分支
-/
def check_3dd6d638f74d_19 : Rule :=
  ⟨"经二级以上医疗机构确诊为更年期综合征的女职工，经治疗效果仍不显著，本人提出不能适应原劳动岗位的", "用人单位应当安排其他适合的劳动岗位", .duty⟩
theorem rule_3dd6d638f74d_19 (e : Evidence) :
    applyRule check_3dd6d638f74d_19 e = result check_3dd6d638f74d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3dd6d638f74d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3dd6d638f74d_19.response = .yes :=
  triggered_iff check_3dd6d638f74d_19 e
example : tests check_3dd6d638f74d_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第五条（节选）　农民集体所有的土地依法属于村农民集体所有的，由村集体经济组织或者村民委员会经营、管理；
分句明示条件·完整前件与指定办理分支
-/
def check_d2a70db78af1_5 : Rule :=
  ⟨"农民集体所有的土地依法属于村农民集体所有的", "由村集体经济组织或者村民委员会经营、管理", .assignment⟩
theorem rule_d2a70db78af1_5 (e : Evidence) :
    applyRule check_d2a70db78af1_5 e = result check_d2a70db78af1_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2a70db78af1_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2a70db78af1_5.response = .yes :=
  triggered_iff check_d2a70db78af1_5 e
example : tests check_d2a70db78af1_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十六条（节选）　驾驶拼装的机动车或者已经达到报废标准的机动车上道路行驶的，由公安机关交通管理部门予以收缴，强制报废，处一千元罚款，并吊销机动车驾驶证。
分句明示条件·完整前件与指定办理分支
-/
def check_4729a5747ba5_86 : Rule :=
  ⟨"驾驶拼装的机动车或者已经达到报废标准的机动车上道路行驶的", "由公安机关交通管理部门予以收缴，强制报废，处一千元罚款，并吊销机动车驾驶证", .assignment⟩
theorem rule_4729a5747ba5_86 (e : Evidence) :
    applyRule check_4729a5747ba5_86 e = result check_4729a5747ba5_86.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4729a5747ba5_86.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4729a5747ba5_86.response = .yes :=
  triggered_iff check_4729a5747ba5_86 e
example : tests check_4729a5747ba5_86 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十八条（节选）　参加集会、游行、示威的人员违反本办法第十七条、第二十四条、第二十六条、第二十七条规定，或者有其他违法犯罪行为的，人民警察可以将其强行带离现场或者立即予以拘留。
分句明示条件·完整前件与可选分支
-/
def check_0e4272cdcfeb_28 : Rule :=
  ⟨"参加集会、游行、示威的人员违反本办法第十七条、第二十四条、第二十六条、第二十七条规定，或者有其他违法犯罪行为的", "人民警察可以将其强行带离现场或者立即予以拘留", .option⟩
theorem rule_0e4272cdcfeb_28 (e : Evidence) :
    applyRule check_0e4272cdcfeb_28 e = result check_0e4272cdcfeb_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e4272cdcfeb_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e4272cdcfeb_28.response = .yes :=
  triggered_iff check_0e4272cdcfeb_28 e
example : tests check_0e4272cdcfeb_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第二十条（节选）　对政治条件有特别要求的，县级人民政府征兵办公室应当组织走访调查；
分句明示条件·完整前件与应办分支
-/
def check_a825328a09d5_20 : Rule :=
  ⟨"对政治条件有特别要求的", "县级人民政府征兵办公室应当组织走访调查", .duty⟩
theorem rule_a825328a09d5_20 (e : Evidence) :
    applyRule check_a825328a09d5_20 e = result check_a825328a09d5_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a825328a09d5_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a825328a09d5_20.response = .yes :=
  triggered_iff check_a825328a09d5_20 e
example : tests check_a825328a09d5_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第十六条（节选）　宣传媒体在播发、刊登气象信息时配发广告、特约播送等获取盈利的，应予提供该信息的气象台站合理分配收益。
分句明示条件·完整前件与应办分支
-/
def check_01531b6967f5_16 : Rule :=
  ⟨"宣传媒体在播发、刊登气象信息时配发广告、特约播送等获取盈利的", "应予提供该信息的气象台站合理分配收益", .duty⟩
theorem rule_01531b6967f5_16 (e : Evidence) :
    applyRule check_01531b6967f5_16 e = result check_01531b6967f5_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01531b6967f5_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01531b6967f5_16.response = .yes :=
  triggered_iff check_01531b6967f5_16 e
example : tests check_01531b6967f5_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第三十一条（节选）　新兴行业、新兴领域的消防安全监督管理职责不明确的，由县级以上人民政府按照业务相近的原则确定监督管理部门。
分句明示条件·完整前件与指定办理分支
-/
def check_926a84e4ae54_31 : Rule :=
  ⟨"新兴行业、新兴领域的消防安全监督管理职责不明确的", "由县级以上人民政府按照业务相近的原则确定监督管理部门", .assignment⟩
theorem rule_926a84e4ae54_31 (e : Evidence) :
    applyRule check_926a84e4ae54_31 e = result check_926a84e4ae54_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_926a84e4ae54_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_926a84e4ae54_31.response = .yes :=
  triggered_iff check_926a84e4ae54_31 e
example : tests check_926a84e4ae54_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第三十五条（节选）　违反本条例第二十九条第二款规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_4992678c1e0e_35 : Rule :=
  ⟨"违反本条例第二十九条第二款规定的", "由公安机关依法处理", .assignment⟩
theorem rule_4992678c1e0e_35 (e : Evidence) :
    applyRule check_4992678c1e0e_35 e = result check_4992678c1e0e_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4992678c1e0e_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4992678c1e0e_35.response = .yes :=
  triggered_iff check_4992678c1e0e_35 e
example : tests check_4992678c1e0e_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第四十九条（节选）　本条例所列由县级以上人民代表大会常务委员会有关工作机构承担的工作职责，未设立常务委员会有关工作机构的，由人民代表大会有关专门委员会承担。
分句明示条件·完整前件与指定办理分支
-/
def check_b4b156ea0d40_49 : Rule :=
  ⟨"本条例所列由县级以上人民代表大会常务委员会有关工作机构承担的工作职责，未设立常务委员会有关工作机构的", "由人民代表大会有关专门委员会承担", .assignment⟩
theorem rule_b4b156ea0d40_49 (e : Evidence) :
    applyRule check_b4b156ea0d40_49 e = result check_b4b156ea0d40_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4b156ea0d40_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4b156ea0d40_49.response = .yes :=
  triggered_iff check_b4b156ea0d40_49 e
example : tests check_b4b156ea0d40_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
