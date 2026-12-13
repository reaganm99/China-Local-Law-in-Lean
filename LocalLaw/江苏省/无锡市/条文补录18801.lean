import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十九条（节选）　本条例所指一线职工的范围由双方协商确定。
事项与原文指定办理方
-/
def check_6678eb062d16_49 : Rule :=
  ⟨"本条例所指一线职工的范围", "由双方协商确定", .assignment⟩
theorem rule_6678eb062d16_49 (e : Evidence) :
    applyRule check_6678eb062d16_49 e = result check_6678eb062d16_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6678eb062d16_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6678eb062d16_49.response = .yes :=
  triggered_iff check_6678eb062d16_49 e
example : tests check_6678eb062d16_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第四条（节选）　人大常委会对公安机关、国家安全机关和司法行政机关司法工作重大事项监督的决定、意见，由同级人民政府组织实施和办理。
事项与原文指定办理方
-/
def check_1a3fe46da0c2_4 : Rule :=
  ⟨"人大常委会对公安机关、国家安全机关和司法行政机关司法工作重大事项监督的决定、意见，", "由同级人民政府组织实施和办理", .assignment⟩
theorem rule_1a3fe46da0c2_4 (e : Evidence) :
    applyRule check_1a3fe46da0c2_4 e = result check_1a3fe46da0c2_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a3fe46da0c2_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a3fe46da0c2_4.response = .yes :=
  triggered_iff check_1a3fe46da0c2_4 e
example : tests check_1a3fe46da0c2_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十九条（节选）　居民区和大型建筑物（群）名称，由建设单位在办理建设工程规划许可证前提出申请，市、县级市住房城乡建设主管部门征求本级地名主管部门的意见后批准。
事项与原文指定办理方
-/
def check_38bfce2b8504_19 : Rule :=
  ⟨"居民区和大型建筑物（群）名称，", "由建设单位在办理建设工程规划许可证前提出申请，市、县级市住房城乡建设主管部门征求本级地名主管部门的意见后批准", .assignment⟩
theorem rule_38bfce2b8504_19 (e : Evidence) :
    applyRule check_38bfce2b8504_19 e = result check_38bfce2b8504_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_38bfce2b8504_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_38bfce2b8504_19.response = .yes :=
  triggered_iff check_38bfce2b8504_19 e
example : tests check_38bfce2b8504_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第十六条（节选）　城市新建、扩建、改建的居住区绿地和单位附属绿地的绿化，除城市干道以外的城市道路、桥梁、防汛等建设工程项目的配套绿化，由建设单位组织建设，并接受城市绿化行政主管部门的监督管理和技术指导。
事项与原文指定办理方
-/
def check_de93a6ce8d7a_16 : Rule :=
  ⟨"城市新建、扩建、改建的居住区绿地和单位附属绿地的绿化，除城市干道以外的城市道路、桥梁、防汛等建设工程项目的配套绿化，", "由建设单位组织建设，并接受城市绿化行政主管部门的监督管理和技术指导", .assignment⟩
theorem rule_de93a6ce8d7a_16 (e : Evidence) :
    applyRule check_de93a6ce8d7a_16 e = result check_de93a6ce8d7a_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de93a6ce8d7a_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de93a6ce8d7a_16.response = .yes :=
  triggered_iff check_de93a6ce8d7a_16 e
example : tests check_de93a6ce8d7a_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十三条（节选）　“见义勇为模范”称号由市人民政府批准授予；
事项与原文指定办理方
-/
def check_58f8394d5e5b_23 : Rule :=
  ⟨"“见义勇为模范”称号", "由市人民政府批准授予", .assignment⟩
theorem rule_58f8394d5e5b_23 (e : Evidence) :
    applyRule check_58f8394d5e5b_23 e = result check_58f8394d5e5b_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58f8394d5e5b_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58f8394d5e5b_23.response = .yes :=
  triggered_iff check_58f8394d5e5b_23 e
example : tests check_58f8394d5e5b_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
