import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第四十条（节选）　本条例施行前由农机监理机构发放的农业机械牌证，在本条例施行后继续有效。
事项与原文指定办理方
-/
def check_db16ac8789e5_40 : Rule :=
  ⟨"本条例施行前", "由农机监理机构发放的农业机械牌证，在本条例施行后继续有效", .assignment⟩
theorem rule_db16ac8789e5_40 (e : Evidence) :
    applyRule check_db16ac8789e5_40 e = result check_db16ac8789e5_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db16ac8789e5_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db16ac8789e5_40.response = .yes :=
  triggered_iff check_db16ac8789e5_40 e
example : tests check_db16ac8789e5_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十条（节选）　从事主要农作物杂交种子及其亲本种子生产经营以及实行选育生产经营相结合、有效区域为全国的种子企业的种子生产经营许可证，由自治区人民政府农业农村主管部门核发。
事项与原文指定办理方
-/
def check_d4664004c6ae_20 : Rule :=
  ⟨"从事主要农作物杂交种子及其亲本种子生产经营以及实行选育生产经营相结合、有效区域为全国的种子企业的种子生产经营许可证，", "由自治区人民政府农业农村主管部门核发", .assignment⟩
theorem rule_d4664004c6ae_20 (e : Evidence) :
    applyRule check_d4664004c6ae_20 e = result check_d4664004c6ae_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4664004c6ae_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4664004c6ae_20.response = .yes :=
  triggered_iff check_d4664004c6ae_20 e
example : tests check_d4664004c6ae_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十六条（节选）　违反本条例第十九条第二款第一项、第二项规定,在农村供水工程保护范围内修建畜禽饲养场、厕所、渗水坑、污水沟渠以及其他影响水质安全的生产、生活设施，或者倾倒、堆放、掩埋垃圾、渣土、粪便等污染物、废弃物的,由县级以上人民政府水行政主管部门责令停止违法行为,限期改正或者恢复原状,处二千元以上二万元以下罚款；
事项与原文指定办理方
-/
def check_a762b80d8c52_36 : Rule :=
  ⟨"违反本条例第十九条第二款第一项、第二项规定,在农村供水工程保护范围内修建畜禽饲养场、厕所、渗水坑、污水沟渠以及其他影响水质安全的生产、生活设施，或者倾倒、堆放、掩埋垃圾、渣土、粪便等污染物、废弃物的,", "由县级以上人民政府水行政主管部门责令停止违法行为,限期改正或者恢复原状,处二千元以上二万元以下罚款", .assignment⟩
theorem rule_a762b80d8c52_36 (e : Evidence) :
    applyRule check_a762b80d8c52_36 e = result check_a762b80d8c52_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a762b80d8c52_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a762b80d8c52_36.response = .yes :=
  triggered_iff check_a762b80d8c52_36 e
example : tests check_a762b80d8c52_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第二十三条（节选）　高速公路的道路清障、车辆救援由高速公路经营者负责。
事项与原文指定办理方
-/
def check_88f858509487_23 : Rule :=
  ⟨"高速公路的道路清障、车辆救援", "由高速公路经营者负责", .assignment⟩
theorem rule_88f858509487_23 (e : Evidence) :
    applyRule check_88f858509487_23 e = result check_88f858509487_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88f858509487_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88f858509487_23.response = .yes :=
  triggered_iff check_88f858509487_23 e
example : tests check_88f858509487_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十七条（节选）　中小学教师和职业学校教师培养计划及实施，由自治区教育行政部门负责。
事项与原文指定办理方
-/
def check_dc5ccb12a94a_17 : Rule :=
  ⟨"中小学教师和职业学校教师培养计划及实施，", "由自治区教育行政部门负责", .assignment⟩
theorem rule_dc5ccb12a94a_17 (e : Evidence) :
    applyRule check_dc5ccb12a94a_17 e = result check_dc5ccb12a94a_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5ccb12a94a_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5ccb12a94a_17.response = .yes :=
  triggered_iff check_dc5ccb12a94a_17 e
example : tests check_dc5ccb12a94a_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十六条（节选）　因建设工程工期紧迫或者有自然破坏的危险，急需进行抢救性发掘的古文化遗址、古墓葬等文物，由自治区人民政府文物行政部门组织考古发掘单位进行发掘，同时补办批准手续。
事项与原文指定办理方
-/
def check_9a7551d8aa07_16 : Rule :=
  ⟨"因建设工程工期紧迫或者有自然破坏的危险，急需进行抢救性发掘的古文化遗址、古墓葬等文物，", "由自治区人民政府文物行政部门组织考古发掘单位进行发掘，同时补办批准手续", .assignment⟩
theorem rule_9a7551d8aa07_16 (e : Evidence) :
    applyRule check_9a7551d8aa07_16 e = result check_9a7551d8aa07_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a7551d8aa07_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a7551d8aa07_16.response = .yes :=
  triggered_iff check_9a7551d8aa07_16 e
example : tests check_9a7551d8aa07_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第十三条（节选）　检测机构名录由自治区人民政府农业农村主管部门向社会公布。
事项与原文指定办理方
-/
def check_869e5ca53212_13 : Rule :=
  ⟨"检测机构名录", "由自治区人民政府农业农村主管部门向社会公布", .assignment⟩
theorem rule_869e5ca53212_13 (e : Evidence) :
    applyRule check_869e5ca53212_13 e = result check_869e5ca53212_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_869e5ca53212_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_869e5ca53212_13.response = .yes :=
  triggered_iff check_869e5ca53212_13 e
example : tests check_869e5ca53212_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十九条（节选）　一般森林火灾和较大森林火灾的原因、损失和责任分别由县级和设区的市人民政府林业主管部门会同有关部门进行调查和评估。
事项与原文指定办理方
-/
def check_5b45c14116b7_39 : Rule :=
  ⟨"一般森林火灾和较大森林火灾的原因、损失和责任分别", "由县级和设区的市人民政府林业主管部门会同有关部门进行调查和评估", .assignment⟩
theorem rule_5b45c14116b7_39 (e : Evidence) :
    applyRule check_5b45c14116b7_39 e = result check_5b45c14116b7_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b45c14116b7_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b45c14116b7_39.response = .yes :=
  triggered_iff check_5b45c14116b7_39 e
example : tests check_5b45c14116b7_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第四十条（节选）　一般森林火灾和较大森林火灾信息分别由县级和设区的市人民政府森林防火指挥机构或者林业主管部门向社会发布。
事项与原文指定办理方
-/
def check_5b45c14116b7_40 : Rule :=
  ⟨"一般森林火灾和较大森林火灾信息分别", "由县级和设区的市人民政府森林防火指挥机构或者林业主管部门向社会发布", .assignment⟩
theorem rule_5b45c14116b7_40 (e : Evidence) :
    applyRule check_5b45c14116b7_40 e = result check_5b45c14116b7_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b45c14116b7_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b45c14116b7_40.response = .yes :=
  triggered_iff check_5b45c14116b7_40 e
example : tests check_5b45c14116b7_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第四十一条（节选）　参加森林火灾扑救人员的误工补贴、生活补助以及扑救森林火灾所发生的其他费用的补偿标准，由自治区人民政府制定。
事项与原文指定办理方
-/
def check_5b45c14116b7_41 : Rule :=
  ⟨"参加森林火灾扑救人员的误工补贴、生活补助以及扑救森林火灾所发生的其他费用的补偿标准，", "由自治区人民政府制定", .assignment⟩
theorem rule_5b45c14116b7_41 (e : Evidence) :
    applyRule check_5b45c14116b7_41 e = result check_5b45c14116b7_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b45c14116b7_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b45c14116b7_41.response = .yes :=
  triggered_iff check_5b45c14116b7_41 e
example : tests check_5b45c14116b7_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十二条（节选）　经备案的开锁业经营者，由公安机关向社会公布其名称、地址和联系电话，并免费提供查询服务。
事项与原文指定办理方
-/
def check_a57812cb04a6_12 : Rule :=
  ⟨"经备案的开锁业经营者，", "由公安机关向社会公布其名称、地址和联系电话，并免费提供查询服务", .assignment⟩
theorem rule_a57812cb04a6_12 (e : Evidence) :
    applyRule check_a57812cb04a6_12 e = result check_a57812cb04a6_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a57812cb04a6_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a57812cb04a6_12.response = .yes :=
  triggered_iff check_a57812cb04a6_12 e
example : tests check_a57812cb04a6_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十七条（节选）　应急用血的范围由自治区人民政府卫生行政部门确定。
事项与原文指定办理方
-/
def check_7bc53df7de51_17 : Rule :=
  ⟨"应急用血的范围", "由自治区人民政府卫生行政部门确定", .assignment⟩
theorem rule_7bc53df7de51_17 (e : Evidence) :
    applyRule check_7bc53df7de51_17 e = result check_7bc53df7de51_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7bc53df7de51_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7bc53df7de51_17.response = .yes :=
  triggered_iff check_7bc53df7de51_17 e
example : tests check_7bc53df7de51_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十四条（节选）　国家出资勘查形成的探矿权、采矿权价款，由具有矿业权评估资质的评估机构进行评估；
事项与原文指定办理方
-/
def check_965f39e06827_24 : Rule :=
  ⟨"国家出资勘查形成的探矿权、采矿权价款，", "由具有矿业权评估资质的评估机构进行评估", .assignment⟩
theorem rule_965f39e06827_24 (e : Evidence) :
    applyRule check_965f39e06827_24 e = result check_965f39e06827_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_965f39e06827_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_965f39e06827_24.response = .yes :=
  triggered_iff check_965f39e06827_24 e
example : tests check_965f39e06827_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十条（节选）　病残强制隔离戒毒人员的具体收戒办法，由自治区人民政府公安机关、司法行政部门会同卫生健康主管部门制定。
事项与原文指定办理方
-/
def check_fc4f32a08667_60 : Rule :=
  ⟨"病残强制隔离戒毒人员的具体收戒办法，", "由自治区人民政府公安机关、司法行政部门会同卫生健康主管部门制定", .assignment⟩
theorem rule_fc4f32a08667_60 (e : Evidence) :
    applyRule check_fc4f32a08667_60 e = result check_fc4f32a08667_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fc4f32a08667_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fc4f32a08667_60.response = .yes :=
  triggered_iff check_fc4f32a08667_60 e
example : tests check_fc4f32a08667_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十六条（节选）　自治区重点保护野生动物及其制品的专用标识的范围和管理办法，由自治区人民政府野生动物保护主管部门制定并公布。
事项与原文指定办理方
-/
def check_f0b12360e673_26 : Rule :=
  ⟨"自治区重点保护野生动物及其制品的专用标识的范围和管理办法，", "由自治区人民政府野生动物保护主管部门制定并公布", .assignment⟩
theorem rule_f0b12360e673_26 (e : Evidence) :
    applyRule check_f0b12360e673_26 e = result check_f0b12360e673_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0b12360e673_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0b12360e673_26.response = .yes :=
  triggered_iff check_f0b12360e673_26 e
example : tests check_f0b12360e673_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
