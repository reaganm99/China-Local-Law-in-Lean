import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第二十一条（节选）　违反本条例规定，向文瀛湖水体排放污水、废水，倾倒固体废弃物的，在文瀛湖水域内清洗机动车辆或者洗涤残留有毒有害污染物的物品以及其他破坏水环境行为的，由生态环境主管部门依法追究法律责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_49f911ba85e6_21 : Rule :=
  ⟨"违反本条例规定，向文瀛湖水体排放污水、废水，倾倒固体废弃物的，在文瀛湖水域内清洗机动车辆或者洗涤残留有毒有害污染物的物品以及其他破坏水环境行为的", "由生态环境主管部门依法追究法律责任", .assignment⟩
theorem rule_49f911ba85e6_21 (e : Evidence) :
    applyRule check_49f911ba85e6_21 e = result check_49f911ba85e6_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49f911ba85e6_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49f911ba85e6_21.response = .yes :=
  triggered_iff check_49f911ba85e6_21 e
example : tests check_49f911ba85e6_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十八条（节选）　殡葬服务人员不按规定履行服务职责，谋取私利，索要收受财物的，由其主管机关责令退赔，给予批评或行政处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4282971dfe6b_18 : Rule :=
  ⟨"殡葬服务人员不按规定履行服务职责，谋取私利，索要收受财物的", "由其主管机关责令退赔，给予批评或行政处分", .assignment⟩
theorem rule_4282971dfe6b_18 (e : Evidence) :
    applyRule check_4282971dfe6b_18 e = result check_4282971dfe6b_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4282971dfe6b_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4282971dfe6b_18.response = .yes :=
  triggered_iff check_4282971dfe6b_18 e
example : tests check_4282971dfe6b_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十八条（节选）　凡对堤防、护岸和其他水工程设施造成损坏或者造成河道淤积的，由责任者修复、清淤或者承担修复、清淤费用。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3d83fec97de0_18 : Rule :=
  ⟨"凡对堤防、护岸和其他水工程设施造成损坏或者造成河道淤积的", "由责任者修复、清淤或者承担修复、清淤费用", .assignment⟩
theorem rule_3d83fec97de0_18 (e : Evidence) :
    applyRule check_3d83fec97de0_18 e = result check_3d83fec97de0_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d83fec97de0_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d83fec97de0_18.response = .yes :=
  triggered_iff check_3d83fec97de0_18 e
example : tests check_3d83fec97de0_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第二十七条（节选）　造成严重后果的，应当依法追究直接负责的主管人员和其他直接责任人员的法律责任。
条件或办理时点对应的完整前件与应办分支
-/
def check_2efcf87bd8c9_27 : Rule :=
  ⟨"造成严重后果的", "应当依法追究直接负责的主管人员和其他直接责任人员的法律责任", .duty⟩
theorem rule_2efcf87bd8c9_27 (e : Evidence) :
    applyRule check_2efcf87bd8c9_27 e = result check_2efcf87bd8c9_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2efcf87bd8c9_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2efcf87bd8c9_27.response = .yes :=
  triggered_iff check_2efcf87bd8c9_27 e
example : tests check_2efcf87bd8c9_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
