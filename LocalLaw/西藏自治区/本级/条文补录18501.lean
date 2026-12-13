import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十四条（节选）　主任会议作出交受质询机关答复的决定以后，提案人要求撤回的，由主任会议决定是否允许撤回。
按条内指引核对完整前件与指定办理分支
-/
def check_fa0928595963_34 : Rule :=
  ⟨"主任会议作出交受质询机关答复的决定以后，提案人要求撤回的", "由主任会议决定是否允许撤回", .assignment⟩
theorem rule_fa0928595963_34 (e : Evidence) :
    applyRule check_fa0928595963_34 e = result check_fa0928595963_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa0928595963_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa0928595963_34.response = .yes :=
  triggered_iff check_fa0928595963_34 e
example : tests check_fa0928595963_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十八条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_758e72528b0c_68 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_758e72528b0c_68 (e : Evidence) :
    applyRule check_758e72528b0c_68 e = result check_758e72528b0c_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_758e72528b0c_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_758e72528b0c_68.response = .yes :=
  triggered_iff check_758e72528b0c_68 e
example : tests check_758e72528b0c_68 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十二条（节选）　由于不可抗力原因，为保障生产需要，必须使用低于国家标准或者地方标准的农作物、草种子的，种子使用者应当经用种地县级以上人民政府批准。
按条内指引核对完整前件与应办分支
-/
def check_ff32757226c4_32 : Rule :=
  ⟨"由于不可抗力原因，为保障生产需要，必须使用低于国家标准或者地方标准的农作物、草种子的", "种子使用者应当经用种地县级以上人民政府批准", .duty⟩
theorem rule_ff32757226c4_32 (e : Evidence) :
    applyRule check_ff32757226c4_32 e = result check_ff32757226c4_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff32757226c4_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff32757226c4_32.response = .yes :=
  triggered_iff check_ff32757226c4_32 e
example : tests check_ff32757226c4_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第二十四条（节选）　统计调查表的实施部门不得在实施过程中擅自变更、补充统计调查表的内容，确需变更、补充的，应当报原审批机关批准。
按条内指引核对完整前件与应办分支
-/
def check_e43192586c54_24 : Rule :=
  ⟨"统计调查表的实施部门不得在实施过程中擅自变更、补充统计调查表的内容，确需变更、补充的", "应当报原审批机关批准", .duty⟩
theorem rule_e43192586c54_24 (e : Evidence) :
    applyRule check_e43192586c54_24 e = result check_e43192586c54_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e43192586c54_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e43192586c54_24.response = .yes :=
  triggered_iff check_e43192586c54_24 e
example : tests check_e43192586c54_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十三条（节选）　具有下列行为之一的，由各级人民政府或人民政府野生动物行政主管部门视其贡献大小给予奖励。
按条内指引核对完整前件与指定办理分支
-/
def check_87584af74f84_23 : Rule :=
  ⟨"具有下列行为之一的", "由各级人民政府或人民政府野生动物行政主管部门视其贡献大小给予奖励", .assignment⟩
theorem rule_87584af74f84_23 (e : Evidence) :
    applyRule check_87584af74f84_23 e = result check_87584af74f84_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87584af74f84_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87584af74f84_23.response = .yes :=
  triggered_iff check_87584af74f84_23 e
example : tests check_87584af74f84_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十六条（节选）　村民委员会成员被依法追究刑事责任的，由村民会议或者村民代表会议罢免其职务。
按条内指引核对完整前件与指定办理分支
-/
def check_86caae73d734_36 : Rule :=
  ⟨"村民委员会成员被依法追究刑事责任的", "由村民会议或者村民代表会议罢免其职务", .assignment⟩
theorem rule_86caae73d734_36 (e : Evidence) :
    applyRule check_86caae73d734_36 e = result check_86caae73d734_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86caae73d734_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86caae73d734_36.response = .yes :=
  triggered_iff check_86caae73d734_36 e
example : tests check_86caae73d734_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十四条（节选）　依照法律、法规及本条例规定，应当提交职工代表大会审议、通过、决定的事项而未提交的，企事业单位就此事项作出的决定不得实施。
按条内指引核对完整前件与禁止分支
-/
def check_573444d651a1_24 : Rule :=
  ⟨"依照法律、法规及本条例规定，应当提交职工代表大会审议、通过、决定的事项而未提交的", "企事业单位就此事项作出的决定不得实施", .ban⟩
theorem rule_573444d651a1_24 (e : Evidence) :
    applyRule check_573444d651a1_24 e = result check_573444d651a1_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_573444d651a1_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_573444d651a1_24.response = .yes :=
  triggered_iff check_573444d651a1_24 e
example : tests check_573444d651a1_24 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第四十一条（节选）　对违反本条例的单位和个人，企事业单位工会委员会及职工有权向县级以上各级人民政府及其有关部门和上级工会申诉，依法属于人民法院受理范围的，可以向人民法院提起诉讼。
按条内指引核对完整前件与可选分支
-/
def check_573444d651a1_41 : Rule :=
  ⟨"对违反本条例的单位和个人，企事业单位工会委员会及职工有权向县级以上各级人民政府及其有关部门和上级工会申诉，依法属于人民法院受理范围的", "可以向人民法院提起诉讼", .option⟩
theorem rule_573444d651a1_41 (e : Evidence) :
    applyRule check_573444d651a1_41 e = result check_573444d651a1_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_573444d651a1_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_573444d651a1_41.response = .yes :=
  triggered_iff check_573444d651a1_41 e
example : tests check_573444d651a1_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第三十六条（节选）　前款规定的行政执法行为不予撤销的，行政执法机关应当自行采取补救措施。
按条内指引核对完整前件与应办分支
-/
def check_d6e4d08b4c84_36 : Rule :=
  ⟨"前款规定的行政执法行为不予撤销的", "行政执法机关应当自行采取补救措施", .duty⟩
theorem rule_d6e4d08b4c84_36 (e : Evidence) :
    applyRule check_d6e4d08b4c84_36 e = result check_d6e4d08b4c84_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6e4d08b4c84_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6e4d08b4c84_36.response = .yes :=
  triggered_iff check_d6e4d08b4c84_36 e
example : tests check_d6e4d08b4c84_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十八条（节选）　已经注册登记的非机动车所有权发生转移的，当事人应当到公安机关交通管理部门申请转移登记。
按条内指引核对完整前件与应办分支
-/
def check_cd73cbb174f5_28 : Rule :=
  ⟨"已经注册登记的非机动车所有权发生转移的", "当事人应当到公安机关交通管理部门申请转移登记", .duty⟩
theorem rule_cd73cbb174f5_28 (e : Evidence) :
    applyRule check_cd73cbb174f5_28 e = result check_cd73cbb174f5_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd73cbb174f5_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd73cbb174f5_28.response = .yes :=
  triggered_iff check_cd73cbb174f5_28 e
example : tests check_cd73cbb174f5_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第七十三条（节选）　非法安装警报器、标志灯具的，由公安机关交通管理部门强制拆除，予以收缴，并处二百元以上一千二百元以下罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_cd73cbb174f5_73 : Rule :=
  ⟨"非法安装警报器、标志灯具的", "由公安机关交通管理部门强制拆除，予以收缴，并处二百元以上一千二百元以下罚款", .assignment⟩
theorem rule_cd73cbb174f5_73 (e : Evidence) :
    applyRule check_cd73cbb174f5_73 e = result check_cd73cbb174f5_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd73cbb174f5_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd73cbb174f5_73.response = .yes :=
  triggered_iff check_cd73cbb174f5_73 e
example : tests check_cd73cbb174f5_73 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
