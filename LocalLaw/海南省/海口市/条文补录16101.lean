import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第二十四条（节选）　违反本规定的行为，本规定未设定处罚但其他法律、法规已作出处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_4ad65a9a9418_24 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚但其他法律、法规已作出处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_4ad65a9a9418_24 (e : Evidence) :
    applyRule check_4ad65a9a9418_24 e = result check_4ad65a9a9418_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ad65a9a9418_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ad65a9a9418_24.response = .yes :=
  triggered_iff check_4ad65a9a9418_24 e
example : tests check_4ad65a9a9418_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第四条（节选）　未设立公园管理机构的，由公园业主单位或者市园林绿化行政主管部门授权的管理单位负责公园的日常管理和服务工作。
分句明示条件·完整前件与指定办理分支
-/
def check_91a3e2e534f7_4 : Rule :=
  ⟨"未设立公园管理机构的", "由公园业主单位或者市园林绿化行政主管部门授权的管理单位负责公园的日常管理和服务工作", .assignment⟩
theorem rule_91a3e2e534f7_4 (e : Evidence) :
    applyRule check_91a3e2e534f7_4 e = result check_91a3e2e534f7_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91a3e2e534f7_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91a3e2e534f7_4.response = .yes :=
  triggered_iff check_91a3e2e534f7_4 e
example : tests check_91a3e2e534f7_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第二十五条（节选）　违反本规定的行为，本规定未设定处罚但其他法律、法规已作出处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_11d69a996a9d_25 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚但其他法律、法规已作出处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_11d69a996a9d_25 (e : Evidence) :
    applyRule check_11d69a996a9d_25 e = result check_11d69a996a9d_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11d69a996a9d_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11d69a996a9d_25.response = .yes :=
  triggered_iff check_11d69a996a9d_25 e
example : tests check_11d69a996a9d_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第五十八条（节选）　违反本条例的行为，本条例未设定处罚但其他法律、法规已作出处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_606fdc3be4c2_58 : Rule :=
  ⟨"违反本条例的行为，本条例未设定处罚但其他法律、法规已作出处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_606fdc3be4c2_58 (e : Evidence) :
    applyRule check_606fdc3be4c2_58 e = result check_606fdc3be4c2_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_606fdc3be4c2_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_606fdc3be4c2_58.response = .yes :=
  triggered_iff check_606fdc3be4c2_58 e
example : tests check_606fdc3be4c2_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第四十七条（节选）　因建设工程施工需向城市排水设施临时排水的，应向水行政主管部门申领临时排水许可证。
分句明示条件·完整前件与应办分支
-/
def check_e7d249ff2f7c_47 : Rule :=
  ⟨"因建设工程施工需向城市排水设施临时排水的", "应向水行政主管部门申领临时排水许可证", .duty⟩
theorem rule_e7d249ff2f7c_47 (e : Evidence) :
    applyRule check_e7d249ff2f7c_47 e = result check_e7d249ff2f7c_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7d249ff2f7c_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7d249ff2f7c_47.response = .yes :=
  triggered_iff check_e7d249ff2f7c_47 e
example : tests check_e7d249ff2f7c_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第二十五条（节选）　违反本办法规定的行为，本办法未设定处罚但城乡规划、园林绿化等其他法律、法规已设定处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_478a8727bc8a_25 : Rule :=
  ⟨"违反本办法规定的行为，本办法未设定处罚但城乡规划、园林绿化等其他法律、法规已设定处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_478a8727bc8a_25 (e : Evidence) :
    applyRule check_478a8727bc8a_25 e = result check_478a8727bc8a_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_478a8727bc8a_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_478a8727bc8a_25.response = .yes :=
  triggered_iff check_478a8727bc8a_25 e
example : tests check_478a8727bc8a_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第三十八条（节选）　违反本条例的行为，本条例未设定处罚，但其他法律、法规已设定处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_3b0caa63b752_38 : Rule :=
  ⟨"违反本条例的行为，本条例未设定处罚，但其他法律、法规已设定处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_3b0caa63b752_38 (e : Evidence) :
    applyRule check_3b0caa63b752_38 e = result check_3b0caa63b752_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b0caa63b752_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b0caa63b752_38.response = .yes :=
  triggered_iff check_3b0caa63b752_38 e
example : tests check_3b0caa63b752_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十九条（节选）　履带车、铁轮车或者超重、超高、超长的车辆，确需在铺装路面道路上行驶的，必须经城市管理部门同意，并采取妥善保护措施后，按照公安交通管理部门指定的时间、路线行驶。
分句明示条件·完整前件与应办分支
-/
def check_49e1a0e23cd7_29 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长的车辆，确需在铺装路面道路上行驶的", "必须经城市管理部门同意，并采取妥善保护措施后，按照公安交通管理部门指定的时间、路线行驶", .duty⟩
theorem rule_49e1a0e23cd7_29 (e : Evidence) :
    applyRule check_49e1a0e23cd7_29 e = result check_49e1a0e23cd7_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49e1a0e23cd7_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49e1a0e23cd7_29.response = .yes :=
  triggered_iff check_49e1a0e23cd7_29 e
example : tests check_49e1a0e23cd7_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第四十二条（节选）　违反本条例的行为，本条例未设定处罚，但其他法律、法规已作出处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_fd2b0c6a2d57_42 : Rule :=
  ⟨"违反本条例的行为，本条例未设定处罚，但其他法律、法规已作出处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_fd2b0c6a2d57_42 (e : Evidence) :
    applyRule check_fd2b0c6a2d57_42 e = result check_fd2b0c6a2d57_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd2b0c6a2d57_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd2b0c6a2d57_42.response = .yes :=
  triggered_iff check_fd2b0c6a2d57_42 e
example : tests check_fd2b0c6a2d57_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第三十五条（节选）　违反本办法的行为，本办法未设定处罚但其他法律、法规已作出处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_11e05a88ce23_35 : Rule :=
  ⟨"违反本办法的行为，本办法未设定处罚但其他法律、法规已作出处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_11e05a88ce23_35 (e : Evidence) :
    applyRule check_11e05a88ce23_35 e = result check_11e05a88ce23_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11e05a88ce23_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11e05a88ce23_35.response = .yes :=
  triggered_iff check_11e05a88ce23_35 e
example : tests check_11e05a88ce23_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第四十四条（节选）　违反本办法的行为，本办法未设定处罚但其他法律、法规已设定处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_6b5b02c7cf71_44 : Rule :=
  ⟨"违反本办法的行为，本办法未设定处罚但其他法律、法规已设定处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_6b5b02c7cf71_44 (e : Evidence) :
    applyRule check_6b5b02c7cf71_44 e = result check_6b5b02c7cf71_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b5b02c7cf71_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b5b02c7cf71_44.response = .yes :=
  triggered_iff check_6b5b02c7cf71_44 e
example : tests check_6b5b02c7cf71_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第三十八条（节选）　违反本办法的行为，本办法未设定处罚但其他法律、法规已设定处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_3275fa3ccb9d_38 : Rule :=
  ⟨"违反本办法的行为，本办法未设定处罚但其他法律、法规已设定处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_3275fa3ccb9d_38 (e : Evidence) :
    applyRule check_3275fa3ccb9d_38 e = result check_3275fa3ccb9d_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3275fa3ccb9d_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3275fa3ccb9d_38.response = .yes :=
  triggered_iff check_3275fa3ccb9d_38 e
example : tests check_3275fa3ccb9d_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第三十五条（节选）　违反本规定的行为，本规定未设定处罚但其他法律、法规已设定处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_fd313632330b_35 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚但其他法律、法规已设定处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_fd313632330b_35 (e : Evidence) :
    applyRule check_fd313632330b_35 e = result check_fd313632330b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd313632330b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd313632330b_35.response = .yes :=
  triggered_iff check_fd313632330b_35 e
example : tests check_fd313632330b_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第二十二条（节选）　违反本规定的行为，本规定未设定处罚，但其他法律、法规已作出处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_c31ffc7ce71c_22 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚，但其他法律、法规已作出处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_c31ffc7ce71c_22 (e : Evidence) :
    applyRule check_c31ffc7ce71c_22 e = result check_c31ffc7ce71c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c31ffc7ce71c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c31ffc7ce71c_22.response = .yes :=
  triggered_iff check_c31ffc7ce71c_22 e
example : tests check_c31ffc7ce71c_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
