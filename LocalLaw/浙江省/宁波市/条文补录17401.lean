import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第三十九条（节选）　各级人民政府及其卫生、公安、司法行政等部门和医疗机构的工作人员在医疗纠纷协商、调解和处理过程中，不得违反法律、法规和本条例的规定随意承诺赔偿或者给予赔偿。
条件或办理时点对应的完整前件与禁止分支
-/
def check_50d1ce11ad48_39 : Rule :=
  ⟨"各级人民政府及其卫生、公安、司法行政等部门和医疗机构的工作人员在医疗纠纷协商、调解和处理过程中", "不得违反法律、法规和本条例的规定随意承诺赔偿或者给予赔偿", .ban⟩
theorem rule_50d1ce11ad48_39 (e : Evidence) :
    applyRule check_50d1ce11ad48_39 e = result check_50d1ce11ad48_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50d1ce11ad48_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50d1ce11ad48_39.response = .yes :=
  triggered_iff check_50d1ce11ad48_39 e
example : tests check_50d1ce11ad48_39 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第四十八条（节选）　学前教育机构不按照规定用途使用补助的学前教育发展专项资金的，由教育行政部门按照规定责令退还已拨付的款项，并在两年内不予拨付同类专项资金，取消其当年获得补助与奖励的资格。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7fec29b3729d_48 : Rule :=
  ⟨"学前教育机构不按照规定用途使用补助的学前教育发展专项资金的", "由教育行政部门按照规定责令退还已拨付的款项，并在两年内不予拨付同类专项资金，取消其当年获得补助与奖励的资格", .assignment⟩
theorem rule_7fec29b3729d_48 (e : Evidence) :
    applyRule check_7fec29b3729d_48 e = result check_7fec29b3729d_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fec29b3729d_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fec29b3729d_48.response = .yes :=
  triggered_iff check_7fec29b3729d_48 e
example : tests check_7fec29b3729d_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第三十一条（节选）　民政部门、殡葬管理机构及其工作人员在殡葬管理中徇私舞弊、索贿受贿、滥用职权、玩忽职守的，由有关部门按管理权限对责任人给予行政处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_75aea8d96bfc_31 : Rule :=
  ⟨"民政部门、殡葬管理机构及其工作人员在殡葬管理中徇私舞弊、索贿受贿、滥用职权、玩忽职守的", "由有关部门按管理权限对责任人给予行政处分", .assignment⟩
theorem rule_75aea8d96bfc_31 (e : Evidence) :
    applyRule check_75aea8d96bfc_31 e = result check_75aea8d96bfc_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75aea8d96bfc_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75aea8d96bfc_31.response = .yes :=
  triggered_iff check_75aea8d96bfc_31 e
example : tests check_75aea8d96bfc_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第三十四条（节选）　造成水量损失的，由水行政主管部门向责任单位收取水量损失补偿费。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_684860845023_34 : Rule :=
  ⟨"造成水量损失的", "由水行政主管部门向责任单位收取水量损失补偿费", .assignment⟩
theorem rule_684860845023_34 (e : Evidence) :
    applyRule check_684860845023_34 e = result check_684860845023_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_684860845023_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_684860845023_34.response = .yes :=
  triggered_iff check_684860845023_34 e
example : tests check_684860845023_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第五十四条（节选）　燃气事故发生后，由市、县（市）区人民政府或者委托的有关部门勘查事故现场，调查取证，确定事故原因和责任，并提出相应的处理意见；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_96e9ff15fea7_54 : Rule :=
  ⟨"燃气事故发生后", "由市、县（市）区人民政府或者委托的有关部门勘查事故现场，调查取证，确定事故原因和责任，并提出相应的处理意见", .assignment⟩
theorem rule_96e9ff15fea7_54 (e : Evidence) :
    applyRule check_96e9ff15fea7_54 e = result check_96e9ff15fea7_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96e9ff15fea7_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96e9ff15fea7_54.response = .yes :=
  triggered_iff check_96e9ff15fea7_54 e
example : tests check_96e9ff15fea7_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第四十七条（节选）　违反本条例规定，恶意拨打“120”急救呼叫号码、阻碍执行院前医疗急救服务任务的急救车辆通行或者干扰、阻碍院前医疗急救服务开展的，由公安机关依法给予治安管理处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_459dbc8a5f25_47 : Rule :=
  ⟨"违反本条例规定，恶意拨打“120”急救呼叫号码、阻碍执行院前医疗急救服务任务的急救车辆通行或者干扰、阻碍院前医疗急救服务开展的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_459dbc8a5f25_47 (e : Evidence) :
    applyRule check_459dbc8a5f25_47 e = result check_459dbc8a5f25_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_459dbc8a5f25_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_459dbc8a5f25_47.response = .yes :=
  triggered_iff check_459dbc8a5f25_47 e
example : tests check_459dbc8a5f25_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
