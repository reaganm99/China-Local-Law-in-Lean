import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第九条（节选）　代表在闭会期间提出的建议、批评和意见，由省人民代表大会常务委员会代表工作机构（以下简称省人大常委会代表工作机构）受理。
事项与原文指定办理方
-/
def check_a51730f02f87_9 : Rule :=
  ⟨"代表在闭会期间提出的建议、批评和意见，", "由省人民代表大会常务委员会代表工作机构（以下简称省人大常委会代表工作机构）受理", .assignment⟩
theorem rule_a51730f02f87_9 (e : Evidence) :
    applyRule check_a51730f02f87_9 e = result check_a51730f02f87_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a51730f02f87_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a51730f02f87_9.response = .yes :=
  triggered_iff check_a51730f02f87_9 e
example : tests check_a51730f02f87_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第三十八条（节选）　审判机关、检察机关和司法行政部门辅警的招聘、职业保障、监督管理等工作，参照本条例执行，具体岗位职责等由省高级人民法院、省人民检察院和省人民政府司法行政部门参照本条例确定的原则另行规定。
事项与原文指定办理方
-/
def check_1f63e24732fc_38 : Rule :=
  ⟨"审判机关、检察机关和司法行政部门辅警的招聘、职业保障、监督管理等工作，参照本条例执行，具体岗位职责等", "由省高级人民法院、省人民检察院和省人民政府司法行政部门参照本条例确定的原则另行规定", .assignment⟩
theorem rule_1f63e24732fc_38 (e : Evidence) :
    applyRule check_1f63e24732fc_38 e = result check_1f63e24732fc_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f63e24732fc_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f63e24732fc_38.response = .yes :=
  triggered_iff check_1f63e24732fc_38 e
example : tests check_1f63e24732fc_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十四条（节选）　参保人自办理参保手续、缴纳基本医疗保险费之日起享受相应的基本医疗保险待遇，具体标准由省医疗保障行政部门会同省财政部门制定。
事项与原文指定办理方
-/
def check_42f4603e0bfc_24 : Rule :=
  ⟨"参保人自办理参保手续、缴纳基本医疗保险费之日起享受相应的基本医疗保险待遇，具体标准", "由省医疗保障行政部门会同省财政部门制定", .assignment⟩
theorem rule_42f4603e0bfc_24 (e : Evidence) :
    applyRule check_42f4603e0bfc_24 e = result check_42f4603e0bfc_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42f4603e0bfc_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42f4603e0bfc_24.response = .yes :=
  triggered_iff check_42f4603e0bfc_24 e
example : tests check_42f4603e0bfc_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第二十四条（节选）　失业保险经办机构所需经费列入本省各级预算，由各级财政拨付。
事项与原文指定办理方
-/
def check_5be887f8ce9a_24 : Rule :=
  ⟨"失业保险经办机构所需经费列入本省各级预算，", "由各级财政拨付", .assignment⟩
theorem rule_5be887f8ce9a_24 (e : Evidence) :
    applyRule check_5be887f8ce9a_24 e = result check_5be887f8ce9a_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5be887f8ce9a_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5be887f8ce9a_24.response = .yes :=
  triggered_iff check_5be887f8ce9a_24 e
example : tests check_5be887f8ce9a_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第二十四条（节选）　对妨碍、阻挠语言文字工作部门和其他有关行政管理部门及其工作人员依法履行职责的行为，由其所在单位或者有关行政管理部门依法子以查处；
事项与原文指定办理方
-/
def check_93a2bf78f879_24 : Rule :=
  ⟨"对妨碍、阻挠语言文字工作部门和其他有关行政管理部门及其工作人员依法履行职责的行为，", "由其所在单位或者有关行政管理部门依法子以查处", .assignment⟩
theorem rule_93a2bf78f879_24 (e : Evidence) :
    applyRule check_93a2bf78f879_24 e = result check_93a2bf78f879_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_93a2bf78f879_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_93a2bf78f879_24.response = .yes :=
  triggered_iff check_93a2bf78f879_24 e
example : tests check_93a2bf78f879_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十七条（节选）　在公共场所遗弃报废的机动车或者失去使用价值的机动车的，对车辆所有人或者管理人处2000元罚款，处置费用由车辆所有人或者管理人承担。
事项与原文指定办理方
-/
def check_e83476478a4d_77 : Rule :=
  ⟨"在公共场所遗弃报废的机动车或者失去使用价值的机动车的，对车辆所有人或者管理人处2000元罚款，处置费用", "由车辆所有人或者管理人承担", .assignment⟩
theorem rule_e83476478a4d_77 (e : Evidence) :
    applyRule check_e83476478a4d_77 e = result check_e83476478a4d_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e83476478a4d_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e83476478a4d_77.response = .yes :=
  triggered_iff check_e83476478a4d_77 e
example : tests check_e83476478a4d_77 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十七条（节选）　具体周边距离，由省人民政府根据实际情况确定。
事项与原文指定办理方
-/
def check_b0ec215c7918_17 : Rule :=
  ⟨"具体周边距离，", "由省人民政府根据实际情况确定", .assignment⟩
theorem rule_b0ec215c7918_17 (e : Evidence) :
    applyRule check_b0ec215c7918_17 e = result check_b0ec215c7918_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0ec215c7918_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0ec215c7918_17.response = .yes :=
  triggered_iff check_b0ec215c7918_17 e
example : tests check_b0ec215c7918_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
