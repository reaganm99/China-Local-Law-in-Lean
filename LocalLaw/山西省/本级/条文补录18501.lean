import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十七条（节选）　提请常务委员会任命的地方国家机关工作人员，在常务委员会会议审议时，部分常务委员会组成人员认为不符合任职条件或者有问题需要查清的，由主任会议决定是否提交常务委员会全体会议表决。
按条内指引核对完整前件与指定办理分支
-/
def check_8e9e37f1adf5_17 : Rule :=
  ⟨"提请常务委员会任命的地方国家机关工作人员，在常务委员会会议审议时，部分常务委员会组成人员认为不符合任职条件或者有问题需要查清的", "由主任会议决定是否提交常务委员会全体会议表决", .assignment⟩
theorem rule_8e9e37f1adf5_17 (e : Evidence) :
    applyRule check_8e9e37f1adf5_17 e = result check_8e9e37f1adf5_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e9e37f1adf5_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e9e37f1adf5_17.response = .yes :=
  triggered_iff check_8e9e37f1adf5_17 e
example : tests check_8e9e37f1adf5_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第三十七条（节选）　国民经济和社会发展计划、财政预算经代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请常务委员会审查、批准。
按条内指引核对完整前件与应办分支
-/
def check_0e2a86c0d302_37 : Rule :=
  ⟨"国民经济和社会发展计划、财政预算经代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请常务委员会审查、批准", .duty⟩
theorem rule_0e2a86c0d302_37 (e : Evidence) :
    applyRule check_0e2a86c0d302_37 e = result check_0e2a86c0d302_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e2a86c0d302_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e2a86c0d302_37.response = .yes :=
  triggered_iff check_0e2a86c0d302_37 e
example : tests check_0e2a86c0d302_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四十六条（节选）　女性农民工、未成年农民工的权益保护，除执行本条例外，有关法律、法规另有规定的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_18d161dd8ce5_46 : Rule :=
  ⟨"女性农民工、未成年农民工的权益保护，除执行本条例外，有关法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_18d161dd8ce5_46 (e : Evidence) :
    applyRule check_18d161dd8ce5_46 e = result check_18d161dd8ce5_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18d161dd8ce5_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18d161dd8ce5_46.response = .yes :=
  triggered_iff check_18d161dd8ce5_46 e
example : tests check_18d161dd8ce5_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第六十三条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_4d4f4eb0ccae_63 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_4d4f4eb0ccae_63 (e : Evidence) :
    applyRule check_4d4f4eb0ccae_63 e = result check_4d4f4eb0ccae_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d4f4eb0ccae_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d4f4eb0ccae_63.response = .yes :=
  triggered_iff check_4d4f4eb0ccae_63 e
example : tests check_4d4f4eb0ccae_63 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第六条（节选）　承包合同另有规定，按照承包合同的规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_06e6f8ea9e51_6 : Rule :=
  ⟨"承包合同另有规定", "按照承包合同的规定执行", .referral⟩
theorem rule_06e6f8ea9e51_6 (e : Evidence) :
    applyRule check_06e6f8ea9e51_6 e = result check_06e6f8ea9e51_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_06e6f8ea9e51_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_06e6f8ea9e51_6.response = .yes :=
  triggered_iff check_06e6f8ea9e51_6 e
example : tests check_06e6f8ea9e51_6 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第四十条（节选）　各级人民政府和有关部门办理老年人的房屋所有权、土地承包经营权、宅基地使用权、知识产权等权属转移、变更登记时，应当核实是否为老年人真实意愿，依法优先办理。
按条内指引核对完整前件与应办分支
-/
def check_d192356ce639_40 : Rule :=
  ⟨"各级人民政府和有关部门办理老年人的房屋所有权、土地承包经营权、宅基地使用权、知识产权等权属转移、变更登记时", "应当核实是否为老年人真实意愿，依法优先办理", .duty⟩
theorem rule_d192356ce639_40 (e : Evidence) :
    applyRule check_d192356ce639_40 e = result check_d192356ce639_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d192356ce639_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d192356ce639_40.response = .yes :=
  triggered_iff check_d192356ce639_40 e
example : tests check_d192356ce639_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十四条（节选）　非法安装警报器、标志灯具的，由公安机关交通管理部门强制拆除，予以收缴，并处一千元罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_4729a5747ba5_84 : Rule :=
  ⟨"非法安装警报器、标志灯具的", "由公安机关交通管理部门强制拆除，予以收缴，并处一千元罚款", .assignment⟩
theorem rule_4729a5747ba5_84 (e : Evidence) :
    applyRule check_4729a5747ba5_84 e = result check_4729a5747ba5_84.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4729a5747ba5_84.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4729a5747ba5_84.response = .yes :=
  triggered_iff check_4729a5747ba5_84 e
example : tests check_4729a5747ba5_84 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十五条（节选）　对非法的无线电发射活动，无线电管理机构可以扣押无线电发射设备或者查封无线电台（站），对于无法采取行政强制措施的，可以采取技术性阻断措施。
按条内指引核对完整前件与可选分支
-/
def check_86d81edf253f_35 : Rule :=
  ⟨"对非法的无线电发射活动，无线电管理机构可以扣押无线电发射设备或者查封无线电台（站），对于无法采取行政强制措施的", "可以采取技术性阻断措施", .option⟩
theorem rule_86d81edf253f_35 (e : Evidence) :
    applyRule check_86d81edf253f_35 e = result check_86d81edf253f_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86d81edf253f_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86d81edf253f_35.response = .yes :=
  triggered_iff check_86d81edf253f_35 e
example : tests check_86d81edf253f_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第四十七条（节选）　逾期不缴纳的，除补缴欠缴数额外，还应当自欠缴之日起，按日加收千分之五的滞纳金。
按条内指引核对完整前件与应办分支
-/
def check_1f7b732711b3_47 : Rule :=
  ⟨"逾期不缴纳的", "除补缴欠缴数额外，还应当自欠缴之日起，按日加收千分之五的滞纳金", .duty⟩
theorem rule_1f7b732711b3_47 (e : Evidence) :
    applyRule check_1f7b732711b3_47 e = result check_1f7b732711b3_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f7b732711b3_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f7b732711b3_47.response = .yes :=
  triggered_iff check_1f7b732711b3_47 e
example : tests check_1f7b732711b3_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第三十条（节选）　在预算执行中，必须进行调整的，县级以上人民政府应当编制预算调整方案，说明预算调整的理由、依据、项目、数额和收支平衡等，提请本级人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_b4b156ea0d40_30 : Rule :=
  ⟨"在预算执行中，必须进行调整的", "县级以上人民政府应当编制预算调整方案，说明预算调整的理由、依据、项目、数额和收支平衡等，提请本级人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_b4b156ea0d40_30 (e : Evidence) :
    applyRule check_b4b156ea0d40_30 e = result check_b4b156ea0d40_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4b156ea0d40_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4b156ea0d40_30.response = .yes :=
  triggered_iff check_b4b156ea0d40_30 e
example : tests check_b4b156ea0d40_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
