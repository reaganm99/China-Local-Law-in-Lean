import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第八条（节选）　农村从业人员接受成人教育，经考试（考核）合格取得相应学历、技术资格等证书的，按照有关规定，在发放贷款、提供良种和推广先进技术等方面予以优先安排。
分句明示条件·完整前件与适用依据分支
-/
def check_90ac9de26bfd_8 : Rule :=
  ⟨"农村从业人员接受成人教育，经考试（考核）合格取得相应学历、技术资格等证书的", "按照有关规定，在发放贷款、提供良种和推广先进技术等方面予以优先安排", .referral⟩
theorem rule_90ac9de26bfd_8 (e : Evidence) :
    applyRule check_90ac9de26bfd_8 e = result check_90ac9de26bfd_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_90ac9de26bfd_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_90ac9de26bfd_8.response = .yes :=
  triggered_iff check_90ac9de26bfd_8 e
example : tests check_90ac9de26bfd_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十九条（节选）　对传统地名已消失但是城市道路、街道、桥梁、堤坝、建筑物、构筑物等还存在的，民政和行政审批服务主管部门应当会同自然资源和规划、文物主管部门，组织专家论证、征求公众意见后按法定程序对传统地名予以变更恢复。
分句明示条件·完整前件与应办分支
-/
def check_bf198918c95b_29 : Rule :=
  ⟨"对传统地名已消失但是城市道路、街道、桥梁、堤坝、建筑物、构筑物等还存在的", "民政和行政审批服务主管部门应当会同自然资源和规划、文物主管部门，组织专家论证、征求公众意见后按法定程序对传统地名予以变更恢复", .duty⟩
theorem rule_bf198918c95b_29 (e : Evidence) :
    applyRule check_bf198918c95b_29 e = result check_bf198918c95b_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf198918c95b_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf198918c95b_29.response = .yes :=
  triggered_iff check_bf198918c95b_29 e
example : tests check_bf198918c95b_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第二十条（节选）　违反本办法第十二条、第十三条规定的，由规划、国土资源、工商、公安等部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_321077a1d650_20 : Rule :=
  ⟨"违反本办法第十二条、第十三条规定的", "由规划、国土资源、工商、公安等部门依法处理", .assignment⟩
theorem rule_321077a1d650_20 (e : Evidence) :
    applyRule check_321077a1d650_20 e = result check_321077a1d650_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_321077a1d650_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_321077a1d650_20.response = .yes :=
  triggered_iff check_321077a1d650_20 e
example : tests check_321077a1d650_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第四十一条（节选）　阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工建立工会的，由劳动保障部门或者人事行政部门责令其改正；
分句明示条件·完整前件与指定办理分支
-/
def check_8565113714bb_41 : Rule :=
  ⟨"阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工建立工会的", "由劳动保障部门或者人事行政部门责令其改正", .assignment⟩
theorem rule_8565113714bb_41 (e : Evidence) :
    applyRule check_8565113714bb_41 e = result check_8565113714bb_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8565113714bb_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8565113714bb_41.response = .yes :=
  triggered_iff check_8565113714bb_41 e
example : tests check_8565113714bb_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第四十二条（节选）　职工因要求建立工会、参加工会活动或者工会工作人员因履行职责而被解除劳动合同的，由劳动保障部门责令所在单位恢复其工作，并补发被解除劳动合同期间应得的报酬；
分句明示条件·完整前件与指定办理分支
-/
def check_8565113714bb_42 : Rule :=
  ⟨"职工因要求建立工会、参加工会活动或者工会工作人员因履行职责而被解除劳动合同的", "由劳动保障部门责令所在单位恢复其工作，并补发被解除劳动合同期间应得的报酬", .assignment⟩
theorem rule_8565113714bb_42 (e : Evidence) :
    applyRule check_8565113714bb_42 e = result check_8565113714bb_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8565113714bb_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8565113714bb_42.response = .yes :=
  triggered_iff check_8565113714bb_42 e
example : tests check_8565113714bb_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第四十六条（节选）　履带车、铁轮车或者超高、超宽、超重的机动车辆需要通过城市桥涵的，公安机关交通管理部门在审批时应当事先征得市政设施主管部门同意。
分句明示条件·完整前件与应办分支
-/
def check_1d68ba7b3e30_46 : Rule :=
  ⟨"履带车、铁轮车或者超高、超宽、超重的机动车辆需要通过城市桥涵的", "公安机关交通管理部门在审批时应当事先征得市政设施主管部门同意", .duty⟩
theorem rule_1d68ba7b3e30_46 (e : Evidence) :
    applyRule check_1d68ba7b3e30_46 e = result check_1d68ba7b3e30_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d68ba7b3e30_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d68ba7b3e30_46.response = .yes :=
  triggered_iff check_1d68ba7b3e30_46 e
example : tests check_1d68ba7b3e30_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第四十七条（节选）　养犬人因违反本条例在两年内累计受到行政处罚三次以上的，公安机关五年内不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_d8558067ceb3_47 : Rule :=
  ⟨"养犬人因违反本条例在两年内累计受到行政处罚三次以上的", "公安机关五年内不予办理养犬登记", .exclusion⟩
theorem rule_d8558067ceb3_47 (e : Evidence) :
    applyRule check_d8558067ceb3_47 e = result check_d8558067ceb3_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d8558067ceb3_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d8558067ceb3_47.response = .yes :=
  triggered_iff check_d8558067ceb3_47 e
example : tests check_d8558067ceb3_47 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第九条（节选）　对表现突出、成效显著的，按照有关规定给予表彰、奖励。
分句明示条件·完整前件与适用依据分支
-/
def check_4a785150e67e_9 : Rule :=
  ⟨"对表现突出、成效显著的", "按照有关规定给予表彰、奖励", .referral⟩
theorem rule_4a785150e67e_9 (e : Evidence) :
    applyRule check_4a785150e67e_9 e = result check_4a785150e67e_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a785150e67e_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a785150e67e_9.response = .yes :=
  triggered_iff check_4a785150e67e_9 e
example : tests check_4a785150e67e_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第三十五条（节选）　有本条例第十八条第六项行为，乱涂乱画、随意张贴喷涂广告的，依据《济南市城市市容管理条例》的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_4a785150e67e_35 : Rule :=
  ⟨"有本条例第十八条第六项行为，乱涂乱画、随意张贴喷涂广告的", "依据《济南市城市市容管理条例》的规定予以处罚", .referral⟩
theorem rule_4a785150e67e_35 (e : Evidence) :
    applyRule check_4a785150e67e_35 e = result check_4a785150e67e_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a785150e67e_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a785150e67e_35.response = .yes :=
  triggered_iff check_4a785150e67e_35 e
example : tests check_4a785150e67e_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第三十七条（节选）　有本条例第十八条第八项行为，向泉池、泉渠乱倒污水污物的，依据《济南市名泉保护条例》的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_4a785150e67e_37 : Rule :=
  ⟨"有本条例第十八条第八项行为，向泉池、泉渠乱倒污水污物的", "依据《济南市名泉保护条例》的规定予以处罚", .referral⟩
theorem rule_4a785150e67e_37 (e : Evidence) :
    applyRule check_4a785150e67e_37 e = result check_4a785150e67e_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a785150e67e_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a785150e67e_37.response = .yes :=
  triggered_iff check_4a785150e67e_37 e
example : tests check_4a785150e67e_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四十条（节选）　有本条例第十八条第十一项行为，制造生活噪声干扰他人正常生活的，依据社会生活噪声污染防治法律法规的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_4a785150e67e_40 : Rule :=
  ⟨"有本条例第十八条第十一项行为，制造生活噪声干扰他人正常生活的", "依据社会生活噪声污染防治法律法规的规定予以处罚", .referral⟩
theorem rule_4a785150e67e_40 (e : Evidence) :
    applyRule check_4a785150e67e_40 e = result check_4a785150e67e_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a785150e67e_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a785150e67e_40.response = .yes :=
  triggered_iff check_4a785150e67e_40 e
example : tests check_4a785150e67e_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四十一条（节选）　有本条例第十八条第十二项行为，遛犬不牵绳、不清理粪便、遗弃犬只的，依据《济南市养犬管理规定》的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_4a785150e67e_41 : Rule :=
  ⟨"有本条例第十八条第十二项行为，遛犬不牵绳、不清理粪便、遗弃犬只的", "依据《济南市养犬管理规定》的规定予以处罚", .referral⟩
theorem rule_4a785150e67e_41 (e : Evidence) :
    applyRule check_4a785150e67e_41 e = result check_4a785150e67e_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a785150e67e_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a785150e67e_41.response = .yes :=
  triggered_iff check_4a785150e67e_41 e
example : tests check_4a785150e67e_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四十二条（节选）　有本条例第十八条第十三项行为，在禁烟区吸烟的，由卫生部门依据《济南市公共场所禁止吸烟的规定》的规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_4a785150e67e_42 : Rule :=
  ⟨"有本条例第十八条第十三项行为，在禁烟区吸烟的", "由卫生部门依据《济南市公共场所禁止吸烟的规定》的规定予以处罚", .assignment⟩
theorem rule_4a785150e67e_42 (e : Evidence) :
    applyRule check_4a785150e67e_42 e = result check_4a785150e67e_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a785150e67e_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a785150e67e_42.response = .yes :=
  triggered_iff check_4a785150e67e_42 e
example : tests check_4a785150e67e_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四十五条（节选）　对重点治理的不文明行为，法律法规规定了处罚种类、幅度的，有关部门应当视情节在法定处罚种类、幅度内从重处罚。
分句明示条件·完整前件与应办分支
-/
def check_4a785150e67e_45 : Rule :=
  ⟨"对重点治理的不文明行为，法律法规规定了处罚种类、幅度的", "有关部门应当视情节在法定处罚种类、幅度内从重处罚", .duty⟩
theorem rule_4a785150e67e_45 (e : Evidence) :
    applyRule check_4a785150e67e_45 e = result check_4a785150e67e_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a785150e67e_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a785150e67e_45.response = .yes :=
  triggered_iff check_4a785150e67e_45 e
example : tests check_4a785150e67e_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_600cb1eb0c98_34 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或者提起诉讼", .option⟩
theorem rule_600cb1eb0c98_34 (e : Evidence) :
    applyRule check_600cb1eb0c98_34 e = result check_600cb1eb0c98_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_600cb1eb0c98_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_600cb1eb0c98_34.response = .yes :=
  triggered_iff check_600cb1eb0c98_34 e
example : tests check_600cb1eb0c98_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十五条（节选）　新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的，有管辖权的生态环境主管部门审批时应当征求地方人民政府水行政主管部门或者有关流域管理机构的意见。
分句明示条件·完整前件与应办分支
-/
def check_6699a2a37f4b_25 : Rule :=
  ⟨"新设、改设、扩大可能影响防洪、供水、堤防安全、河势稳定的入河排污口的", "有管辖权的生态环境主管部门审批时应当征求地方人民政府水行政主管部门或者有关流域管理机构的意见", .duty⟩
theorem rule_6699a2a37f4b_25 (e : Evidence) :
    applyRule check_6699a2a37f4b_25 e = result check_6699a2a37f4b_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6699a2a37f4b_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6699a2a37f4b_25.response = .yes :=
  triggered_iff check_6699a2a37f4b_25 e
example : tests check_6699a2a37f4b_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第八条（节选）　按照城乡规划和燃气发展规划要求需要建设燃气设施但是暂不具备条件的，应当预留燃气设施建设用地。
分句明示条件·完整前件与应办分支
-/
def check_828f9557fba9_8 : Rule :=
  ⟨"按照城乡规划和燃气发展规划要求需要建设燃气设施但是暂不具备条件的", "应当预留燃气设施建设用地", .duty⟩
theorem rule_828f9557fba9_8 (e : Evidence) :
    applyRule check_828f9557fba9_8 e = result check_828f9557fba9_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_828f9557fba9_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_828f9557fba9_8.response = .yes :=
  triggered_iff check_828f9557fba9_8 e
example : tests check_828f9557fba9_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十六条（节选）　公民为维护社会治安，同违法犯罪行为作斗争壮烈牺牲的，依照《革命烈士褒扬条例》规定，报请省人民政府批准为革命烈士，并根据有关规定对其家属予以抚恤；
分句明示条件·完整前件与适用依据分支
-/
def check_fae13ab59e26_26 : Rule :=
  ⟨"公民为维护社会治安，同违法犯罪行为作斗争壮烈牺牲的", "依照《革命烈士褒扬条例》规定，报请省人民政府批准为革命烈士，并根据有关规定对其家属予以抚恤", .referral⟩
theorem rule_fae13ab59e26_26 (e : Evidence) :
    applyRule check_fae13ab59e26_26 e = result check_fae13ab59e26_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fae13ab59e26_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fae13ab59e26_26.response = .yes :=
  triggered_iff check_fae13ab59e26_26 e
example : tests check_fae13ab59e26_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
