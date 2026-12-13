import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十三条（节选）　有下列行为之一的，市、县（市、区）人民政府有关部门应当责令有关单位负责人和直接责任人停止侵害，限期改正；
按条内指引核对完整前件与应办分支
-/
def check_7cbb41a6faf5_23 : Rule :=
  ⟨"有下列行为之一的", "市、县（市、区）人民政府有关部门应当责令有关单位负责人和直接责任人停止侵害，限期改正", .duty⟩
theorem rule_7cbb41a6faf5_23 (e : Evidence) :
    applyRule check_7cbb41a6faf5_23 e = result check_7cbb41a6faf5_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cbb41a6faf5_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cbb41a6faf5_23.response = .yes :=
  triggered_iff check_7cbb41a6faf5_23 e
example : tests check_7cbb41a6faf5_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四十八条（节选）　本条例规定的行政处罚，按照城市管理综合执法规定应当由其他执法主体实施的，依照相关规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_1729a8f7a203_48 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理综合执法规定应当由其他执法主体实施的", "依照相关规定执行", .referral⟩
theorem rule_1729a8f7a203_48 (e : Evidence) :
    applyRule check_1729a8f7a203_48 e = result check_1729a8f7a203_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1729a8f7a203_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1729a8f7a203_48.response = .yes :=
  triggered_iff check_1729a8f7a203_48 e
example : tests check_1729a8f7a203_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第二十二条（节选）　在中小学校、幼儿园用地范围内新建、扩建教职工住宅的，由教育、城市规划、国土资源等行政管理部门按照职责分工，责令限期改正，并依照有关规定处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_9ad8c88dbd6b_22 : Rule :=
  ⟨"在中小学校、幼儿园用地范围内新建、扩建教职工住宅的", "由教育、城市规划、国土资源等行政管理部门按照职责分工，责令限期改正，并依照有关规定处罚", .assignment⟩
theorem rule_9ad8c88dbd6b_22 (e : Evidence) :
    applyRule check_9ad8c88dbd6b_22 e = result check_9ad8c88dbd6b_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ad8c88dbd6b_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ad8c88dbd6b_22.response = .yes :=
  triggered_iff check_9ad8c88dbd6b_22 e
example : tests check_9ad8c88dbd6b_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十六条（节选）　热生产企业或者热经营企业违反本条例规定有下列行为之一的，由供热行政主管部门给予警告，责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_1a591a385af0_46 : Rule :=
  ⟨"热生产企业或者热经营企业违反本条例规定有下列行为之一的", "由供热行政主管部门给予警告，责令限期改正", .assignment⟩
theorem rule_1a591a385af0_46 (e : Evidence) :
    applyRule check_1a591a385af0_46 e = result check_1a591a385af0_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a591a385af0_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a591a385af0_46.response = .yes :=
  triggered_iff check_1a591a385af0_46 e
example : tests check_1a591a385af0_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
