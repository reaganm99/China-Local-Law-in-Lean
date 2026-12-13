import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十八条（节选）　各级人民政府及有关部门超越法定职权或者违反法定程序审批建设用地、建设项目的，其批准文件、证件无效，由发放上述批准文件、证件的机关的上级主管部门或者监察机关对其负责人和主要责任人给予处分。
事项与原文指定办理方
-/
def check_e171b07aa5df_88 : Rule :=
  ⟨"各级人民政府及有关部门超越法定职权或者违反法定程序审批建设用地、建设项目的，其批准文件、证件无效，", "由发放上述批准文件、证件的机关的上级主管部门或者监察机关对其负责人和主要责任人给予处分", .assignment⟩
theorem rule_e171b07aa5df_88 (e : Evidence) :
    applyRule check_e171b07aa5df_88 e = result check_e171b07aa5df_88.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e171b07aa5df_88.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e171b07aa5df_88.response = .yes :=
  triggered_iff check_e171b07aa5df_88 e
example : tests check_e171b07aa5df_88 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第十三条（节选）　未选聘物业服务人的公共建筑，由其业主、使用人或者统一管理人对电动自行车消防安全进行管理。
事项与原文指定办理方
-/
def check_34e99ad760b3_13 : Rule :=
  ⟨"未选聘物业服务人的公共建筑，", "由其业主、使用人或者统一管理人对电动自行车消防安全进行管理", .assignment⟩
theorem rule_34e99ad760b3_13 (e : Evidence) :
    applyRule check_34e99ad760b3_13 e = result check_34e99ad760b3_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34e99ad760b3_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34e99ad760b3_13.response = .yes :=
  triggered_iff check_34e99ad760b3_13 e
example : tests check_34e99ad760b3_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第二十六条（节选）　拒绝、阻碍国土资源主管部门工作人员依法执行公务的,由公安机关依照《中华人民共和国治安管理处罚法》处罚。
事项与原文指定办理方
-/
def check_beff04350110_26 : Rule :=
  ⟨"拒绝、阻碍国土资源主管部门工作人员依法执行公务的,", "由公安机关依照《中华人民共和国治安管理处罚法》处罚", .assignment⟩
theorem rule_beff04350110_26 (e : Evidence) :
    applyRule check_beff04350110_26 e = result check_beff04350110_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_beff04350110_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_beff04350110_26.response = .yes :=
  triggered_iff check_beff04350110_26 e
example : tests check_beff04350110_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十一条（节选）　公安派出所、人民法庭、司法所的基础设施建设，由当地人民政府负责，纳入城乡建设总体规划，并监督实施。
事项与原文指定办理方
-/
def check_fae13ab59e26_21 : Rule :=
  ⟨"公安派出所、人民法庭、司法所的基础设施建设，", "由当地人民政府负责，纳入城乡建设总体规划，并监督实施", .assignment⟩
theorem rule_fae13ab59e26_21 (e : Evidence) :
    applyRule check_fae13ab59e26_21 e = result check_fae13ab59e26_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fae13ab59e26_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fae13ab59e26_21.response = .yes :=
  triggered_iff check_fae13ab59e26_21 e
example : tests check_fae13ab59e26_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第二十九条（节选）　社会治安综合治理工作所必需的经费，由各级人民政府列入财政预算。
事项与原文指定办理方
-/
def check_fae13ab59e26_29 : Rule :=
  ⟨"社会治安综合治理工作所必需的经费，", "由各级人民政府列入财政预算", .assignment⟩
theorem rule_fae13ab59e26_29 (e : Evidence) :
    applyRule check_fae13ab59e26_29 e = result check_fae13ab59e26_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fae13ab59e26_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fae13ab59e26_29.response = .yes :=
  triggered_iff check_fae13ab59e26_29 e
example : tests check_fae13ab59e26_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第三十六条（节选）　本条例具体应用中的问题，由济南市社会治安综合治理委员会负责解释。
事项与原文指定办理方
-/
def check_fae13ab59e26_36 : Rule :=
  ⟨"本条例具体应用中的问题，", "由济南市社会治安综合治理委员会负责解释", .assignment⟩
theorem rule_fae13ab59e26_36 (e : Evidence) :
    applyRule check_fae13ab59e26_36 e = result check_fae13ab59e26_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fae13ab59e26_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fae13ab59e26_36.response = .yes :=
  triggered_iff check_fae13ab59e26_36 e
example : tests check_fae13ab59e26_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第三十八条（节选）　非医疗急救转运服务的具体管理办法，由市人民政府另行组织制定公布。
事项与原文指定办理方
-/
def check_cbf5d8cc7190_38 : Rule :=
  ⟨"非医疗急救转运服务的具体管理办法，", "由市人民政府另行组织制定公布", .assignment⟩
theorem rule_cbf5d8cc7190_38 (e : Evidence) :
    applyRule check_cbf5d8cc7190_38 e = result check_cbf5d8cc7190_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cbf5d8cc7190_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cbf5d8cc7190_38.response = .yes :=
  triggered_iff check_cbf5d8cc7190_38 e
example : tests check_cbf5d8cc7190_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
