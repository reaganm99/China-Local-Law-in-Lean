import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第十一条（节选）　业主大会成立前，或者业主大会成立后未划转自管维修资金的，维修资金由住房城乡建设主管部门或者经开区管委会代为集中管理，所需工作经费列入同级财政预算予以保障。
事项与原文指定办理方
-/
def check_cc57744a5e67_11 : Rule :=
  ⟨"业主大会成立前，或者业主大会成立后未划转自管维修资金的，维修资金", "由住房城乡建设主管部门或者经开区管委会代为集中管理，所需工作经费列入同级财政预算予以保障", .assignment⟩
theorem rule_cc57744a5e67_11 (e : Evidence) :
    applyRule check_cc57744a5e67_11 e = result check_cc57744a5e67_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc57744a5e67_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc57744a5e67_11.response = .yes :=
  triggered_iff check_cc57744a5e67_11 e
example : tests check_cc57744a5e67_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第四十四条（节选）　物业服务企业、建筑施工单位违反消防安全管理规定的不良记录，由消防救援机构提供给住房城乡建设主管部门记入其诚信档案。
事项与原文指定办理方
-/
def check_cf892b4be120_44 : Rule :=
  ⟨"物业服务企业、建筑施工单位违反消防安全管理规定的不良记录，", "由消防救援机构提供给住房城乡建设主管部门记入其诚信档案", .assignment⟩
theorem rule_cf892b4be120_44 (e : Evidence) :
    applyRule check_cf892b4be120_44 e = result check_cf892b4be120_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf892b4be120_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf892b4be120_44.response = .yes :=
  triggered_iff check_cf892b4be120_44 e
example : tests check_cf892b4be120_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文节选
第十六条（节选）　统计行政执法人员违反本规定第十二条规定情形之一尚不构成犯罪的，对直接负责的主管人员和直接责任人员，由有关机关依法给予处分。
事项与原文指定办理方
-/
def check_92c84456dc13_16 : Rule :=
  ⟨"统计行政执法人员违反本规定第十二条规定情形之一尚不构成犯罪的，对直接负责的主管人员和直接责任人员，", "由有关机关依法给予处分", .assignment⟩
theorem rule_92c84456dc13_16 (e : Evidence) :
    applyRule check_92c84456dc13_16 e = result check_92c84456dc13_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92c84456dc13_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92c84456dc13_16.response = .yes :=
  triggered_iff check_92c84456dc13_16 e
example : tests check_92c84456dc13_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第九条（节选）　综保区的民政、治安、消防、文化、教育、卫生、城市管理、交通运输、食品药品安全等方面涉及公共安全、社会管理的行政事务，由所在地县级人民政府有关主管部门依法实施管理。
事项与原文指定办理方
-/
def check_61a23c41406f_9 : Rule :=
  ⟨"综保区的民政、治安、消防、文化、教育、卫生、城市管理、交通运输、食品药品安全等方面涉及公共安全、社会管理的行政事务，", "由所在地县级人民政府有关主管部门依法实施管理", .assignment⟩
theorem rule_61a23c41406f_9 (e : Evidence) :
    applyRule check_61a23c41406f_9 e = result check_61a23c41406f_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_61a23c41406f_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_61a23c41406f_9.response = .yes :=
  triggered_iff check_61a23c41406f_9 e
example : tests check_61a23c41406f_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
