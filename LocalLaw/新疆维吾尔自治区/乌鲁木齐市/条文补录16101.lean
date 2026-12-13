import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第三十四条（节选）　用户需要更名、过户或改变用水性质的，应向城市供水企业申请办理有关变更手续。
分句明示条件·完整前件与应办分支
-/
def check_59caad0b5898_34 : Rule :=
  ⟨"用户需要更名、过户或改变用水性质的", "应向城市供水企业申请办理有关变更手续", .duty⟩
theorem rule_59caad0b5898_34 (e : Evidence) :
    applyRule check_59caad0b5898_34 e = result check_59caad0b5898_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59caad0b5898_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59caad0b5898_34.response = .yes :=
  triggered_iff check_59caad0b5898_34 e
example : tests check_59caad0b5898_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第五十六条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_59caad0b5898_56 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_59caad0b5898_56 (e : Evidence) :
    applyRule check_59caad0b5898_56 e = result check_59caad0b5898_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59caad0b5898_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59caad0b5898_56.response = .yes :=
  triggered_iff check_59caad0b5898_56 e
example : tests check_59caad0b5898_56 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_c566d4a0ec6d_47 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_c566d4a0ec6d_47 (e : Evidence) :
    applyRule check_c566d4a0ec6d_47 e = result check_c566d4a0ec6d_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c566d4a0ec6d_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c566d4a0ec6d_47.response = .yes :=
  triggered_iff check_c566d4a0ec6d_47 e
example : tests check_c566d4a0ec6d_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_50a753d7c8bd_36 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_50a753d7c8bd_36 (e : Evidence) :
    applyRule check_50a753d7c8bd_36 e = result check_50a753d7c8bd_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50a753d7c8bd_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50a753d7c8bd_36.response = .yes :=
  triggered_iff check_50a753d7c8bd_36 e
example : tests check_50a753d7c8bd_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十七条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_b5316fb27c78_57 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_b5316fb27c78_57 (e : Evidence) :
    applyRule check_b5316fb27c78_57 e = result check_b5316fb27c78_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5316fb27c78_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5316fb27c78_57.response = .yes :=
  triggered_iff check_b5316fb27c78_57 e
example : tests check_b5316fb27c78_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第二十一条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_8486c41c8afe_21 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_8486c41c8afe_21 (e : Evidence) :
    applyRule check_8486c41c8afe_21 e = result check_8486c41c8afe_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8486c41c8afe_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8486c41c8afe_21.response = .yes :=
  triggered_iff check_8486c41c8afe_21 e
example : tests check_8486c41c8afe_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_5263dfcf94ea_26 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_5263dfcf94ea_26 (e : Evidence) :
    applyRule check_5263dfcf94ea_26 e = result check_5263dfcf94ea_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5263dfcf94ea_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5263dfcf94ea_26.response = .yes :=
  triggered_iff check_5263dfcf94ea_26 e
example : tests check_5263dfcf94ea_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第二十五条（节选）　巡游车驾驶员发生道路交通亡人事故并负同等以上责任的，由市交通运输主管部门责令巡游车经营者相应车辆停业整顿一个月，处二万元以上五万元以下的罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_1593c14a785c_25 : Rule :=
  ⟨"巡游车驾驶员发生道路交通亡人事故并负同等以上责任的", "由市交通运输主管部门责令巡游车经营者相应车辆停业整顿一个月，处二万元以上五万元以下的罚款", .assignment⟩
theorem rule_1593c14a785c_25 (e : Evidence) :
    applyRule check_1593c14a785c_25 e = result check_1593c14a785c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1593c14a785c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1593c14a785c_25.response = .yes :=
  triggered_iff check_1593c14a785c_25 e
example : tests check_1593c14a785c_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第二十九条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_b8a3b682fcd5_29 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_b8a3b682fcd5_29 (e : Evidence) :
    applyRule check_b8a3b682fcd5_29 e = result check_b8a3b682fcd5_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8a3b682fcd5_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8a3b682fcd5_29.response = .yes :=
  triggered_iff check_b8a3b682fcd5_29 e
example : tests check_b8a3b682fcd5_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第三十八条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_3d742c8d7643_38 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_3d742c8d7643_38 (e : Evidence) :
    applyRule check_3d742c8d7643_38 e = result check_3d742c8d7643_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d742c8d7643_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d742c8d7643_38.response = .yes :=
  triggered_iff check_3d742c8d7643_38 e
example : tests check_3d742c8d7643_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_d381e2ed950a_27 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_d381e2ed950a_27 (e : Evidence) :
    applyRule check_d381e2ed950a_27 e = result check_d381e2ed950a_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d381e2ed950a_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d381e2ed950a_27.response = .yes :=
  triggered_iff check_d381e2ed950a_27 e
example : tests check_d381e2ed950a_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
