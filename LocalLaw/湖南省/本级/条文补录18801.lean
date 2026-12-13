import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十四条（节选）　土地违法案件由土地所在地的县、市人民政府土地管理部门管辖。
事项与原文指定办理方
-/
def check_5139f0d95453_14 : Rule :=
  ⟨"土地违法案件", "由土地所在地的县、市人民政府土地管理部门管辖", .assignment⟩
theorem rule_5139f0d95453_14 (e : Evidence) :
    applyRule check_5139f0d95453_14 e = result check_5139f0d95453_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5139f0d95453_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5139f0d95453_14.response = .yes :=
  triggered_iff check_5139f0d95453_14 e
example : tests check_5139f0d95453_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十一条（节选）　严格控制从省外转移危险废物至本省行政区域内进行资源化利用，具体办法由省人民政府制定。
事项与原文指定办理方
-/
def check_fc4674586c53_21 : Rule :=
  ⟨"严格控制从省外转移危险废物至本省行政区域内进行资源化利用，具体办法", "由省人民政府制定", .assignment⟩
theorem rule_fc4674586c53_21 (e : Evidence) :
    applyRule check_fc4674586c53_21 e = result check_fc4674586c53_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4674586c53_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4674586c53_21.response = .yes :=
  triggered_iff check_fc4674586c53_21 e
example : tests check_fc4674586c53_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十二条（节选）　对在突发事件应对工作中做出突出贡献的单位和个人，由县级以上人民政府或者有关部门给予表彰、奖励；
事项与原文指定办理方
-/
def check_29affa43c86a_12 : Rule :=
  ⟨"对在突发事件应对工作中做出突出贡献的单位和个人，", "由县级以上人民政府或者有关部门给予表彰、奖励", .assignment⟩
theorem rule_29affa43c86a_12 (e : Evidence) :
    applyRule check_29affa43c86a_12 e = result check_29affa43c86a_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29affa43c86a_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29affa43c86a_12.response = .yes :=
  triggered_iff check_29affa43c86a_12 e
example : tests check_29affa43c86a_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第四十三条（节选）　县（市、区）人民政府依照有关法律、法规和本条例实施的强制措施或者行政处罚，由县（市、区）人民政府兵役机关具体办理。
事项与原文指定办理方
-/
def check_aee67845f267_43 : Rule :=
  ⟨"县（市、区）人民政府依照有关法律、法规和本条例实施的强制措施或者行政处罚，", "由县（市、区）人民政府兵役机关具体办理", .assignment⟩
theorem rule_aee67845f267_43 (e : Evidence) :
    applyRule check_aee67845f267_43 e = result check_aee67845f267_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aee67845f267_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aee67845f267_43.response = .yes :=
  triggered_iff check_aee67845f267_43 e
example : tests check_aee67845f267_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第九条（节选）　主任督学、副主任督学由本级人民政府任免；
事项与原文指定办理方
-/
def check_af5d1b19f8e4_9 : Rule :=
  ⟨"主任督学、副主任督学", "由本级人民政府任免", .assignment⟩
theorem rule_af5d1b19f8e4_9 (e : Evidence) :
    applyRule check_af5d1b19f8e4_9 e = result check_af5d1b19f8e4_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af5d1b19f8e4_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af5d1b19f8e4_9.response = .yes :=
  triggered_iff check_af5d1b19f8e4_9 e
example : tests check_af5d1b19f8e4_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第十条（节选）　农业生物灾害信息由县级以上人民政府农业农村主管部门负责发布。
事项与原文指定办理方
-/
def check_3b05063f65c1_10 : Rule :=
  ⟨"农业生物灾害信息", "由县级以上人民政府农业农村主管部门负责发布", .assignment⟩
theorem rule_3b05063f65c1_10 (e : Evidence) :
    applyRule check_3b05063f65c1_10 e = result check_3b05063f65c1_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b05063f65c1_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b05063f65c1_10.response = .yes :=
  triggered_iff check_3b05063f65c1_10 e
example : tests check_3b05063f65c1_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第十九条（节选）　县级以上人民政府交通运输主管部门和公安机关交通管理部门在联合执法中发现的违法超限超载货运车辆，由交通运输主管部门和公安机关交通管理部门按照各自职责依法处理；
事项与原文指定办理方
-/
def check_58d2dc9e7847_19 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门和公安机关交通管理部门在联合执法中发现的违法超限超载货运车辆，", "由交通运输主管部门和公安机关交通管理部门按照各自职责依法处理", .assignment⟩
theorem rule_58d2dc9e7847_19 (e : Evidence) :
    applyRule check_58d2dc9e7847_19 e = result check_58d2dc9e7847_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58d2dc9e7847_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58d2dc9e7847_19.response = .yes :=
  triggered_iff check_58d2dc9e7847_19 e
example : tests check_58d2dc9e7847_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第九条（节选）　县级以上人民政府奖励见义勇为人员，由综治机构会同人事、劳动和社会保障、民政、财政、公安等行政管理部门根据见义勇为人员的事迹进行评审，确定奖励金额，并报同级人民政府审定。
事项与原文指定办理方
-/
def check_8e02ce192b2c_9 : Rule :=
  ⟨"县级以上人民政府奖励见义勇为人员，", "由综治机构会同人事、劳动和社会保障、民政、财政、公安等行政管理部门根据见义勇为人员的事迹进行评审，确定奖励金额，并报同级人民政府审定", .assignment⟩
theorem rule_8e02ce192b2c_9 (e : Evidence) :
    applyRule check_8e02ce192b2c_9 e = result check_8e02ce192b2c_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e02ce192b2c_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e02ce192b2c_9.response = .yes :=
  triggered_iff check_8e02ce192b2c_9 e
example : tests check_8e02ce192b2c_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
