import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二十一条（节选）　人民调解员由人民调解委员会委员和人民调解委员会聘任的人员担任。
事项与原文指定办理方
-/
def check_396b79cd5006_21 : Rule :=
  ⟨"人民调解员", "由人民调解委员会委员和人民调解委员会聘任的人员担任", .assignment⟩
theorem rule_396b79cd5006_21 (e : Evidence) :
    applyRule check_396b79cd5006_21 e = result check_396b79cd5006_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_396b79cd5006_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_396b79cd5006_21.response = .yes :=
  triggered_iff check_396b79cd5006_21 e
example : tests check_396b79cd5006_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第八条（节选）　辅警协助人民警察依法履行职责的行为受法律保护，相关法律后果由所在公安机关承担。
事项与原文指定办理方
-/
def check_07d966e92372_8 : Rule :=
  ⟨"辅警协助人民警察依法履行职责的行为受法律保护，相关法律后果", "由所在公安机关承担", .assignment⟩
theorem rule_07d966e92372_8 (e : Evidence) :
    applyRule check_07d966e92372_8 e = result check_07d966e92372_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07d966e92372_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07d966e92372_8.response = .yes :=
  triggered_iff check_07d966e92372_8 e
example : tests check_07d966e92372_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第三条（节选）　自治区出席全国人民代表大会的代表，由自治区人民代表大会选举。
事项与原文指定办理方
-/
def check_758e72528b0c_3 : Rule :=
  ⟨"自治区出席全国人民代表大会的代表，", "由自治区人民代表大会选举", .assignment⟩
theorem rule_758e72528b0c_3 (e : Evidence) :
    applyRule check_758e72528b0c_3 e = result check_758e72528b0c_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_758e72528b0c_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_758e72528b0c_3.response = .yes :=
  triggered_iff check_758e72528b0c_3 e
example : tests check_758e72528b0c_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十六条（节选）　工会组织撤销或者解散，其经费和财产由本级工会组织在上一级工会组织的监督下进行清算，扣除有关费用和清偿债务后的结余部分，交上一级工会组织。
事项与原文指定办理方
-/
def check_6b3e1c481ee2_36 : Rule :=
  ⟨"工会组织撤销或者解散，其经费和财产", "由本级工会组织在上一级工会组织的监督下进行清算，扣除有关费用和清偿债务后的结余部分，交上一级工会组织", .assignment⟩
theorem rule_6b3e1c481ee2_36 (e : Evidence) :
    applyRule check_6b3e1c481ee2_36 e = result check_6b3e1c481ee2_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b3e1c481ee2_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b3e1c481ee2_36.response = .yes :=
  triggered_iff check_6b3e1c481ee2_36 e
example : tests check_6b3e1c481ee2_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第七条（节选）　干部职工由所在单位或企业解决。
事项与原文指定办理方
-/
def check_2d3f842df26e_7 : Rule :=
  ⟨"干部职工", "由所在单位或企业解决", .assignment⟩
theorem rule_2d3f842df26e_7 (e : Evidence) :
    applyRule check_2d3f842df26e_7 e = result check_2d3f842df26e_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d3f842df26e_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d3f842df26e_7.response = .yes :=
  triggered_iff check_2d3f842df26e_7 e
example : tests check_2d3f842df26e_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十四条（节选）　违反本办法第十一条规定由卫生健康行政部门根据情节给予通报批评或者行政处分。
事项与原文指定办理方
-/
def check_2d3f842df26e_24 : Rule :=
  ⟨"违反本办法第十一条规定", "由卫生健康行政部门根据情节给予通报批评或者行政处分", .assignment⟩
theorem rule_2d3f842df26e_24 (e : Evidence) :
    applyRule check_2d3f842df26e_24 e = result check_2d3f842df26e_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d3f842df26e_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d3f842df26e_24.response = .yes :=
  triggered_iff check_2d3f842df26e_24 e
example : tests check_2d3f842df26e_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十六条（节选）　政府有关部门和医疗、保健机构的工作人员，在母婴保健工作中玩忽职守、滥用职权、徇私舞弊的由所在单位或者上级主管部门给予行政处分；
事项与原文指定办理方
-/
def check_2d3f842df26e_26 : Rule :=
  ⟨"政府有关部门和医疗、保健机构的工作人员，在母婴保健工作中玩忽职守、滥用职权、徇私舞弊的", "由所在单位或者上级主管部门给予行政处分", .assignment⟩
theorem rule_2d3f842df26e_26 (e : Evidence) :
    applyRule check_2d3f842df26e_26 e = result check_2d3f842df26e_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d3f842df26e_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d3f842df26e_26.response = .yes :=
  triggered_iff check_2d3f842df26e_26 e
example : tests check_2d3f842df26e_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十二条（节选）　发生死亡事故和1次重伤3人以上的事故，由所在地劳动行政主管部门和矿山企业的主管部门负责立即报告同级人民政府和上一级主管部门；
事项与原文指定办理方
-/
def check_6dd67b2d6b66_42 : Rule :=
  ⟨"发生死亡事故和1次重伤3人以上的事故，", "由所在地劳动行政主管部门和矿山企业的主管部门负责立即报告同级人民政府和上一级主管部门", .assignment⟩
theorem rule_6dd67b2d6b66_42 (e : Evidence) :
    applyRule check_6dd67b2d6b66_42 e = result check_6dd67b2d6b66_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6dd67b2d6b66_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6dd67b2d6b66_42.response = .yes :=
  triggered_iff check_6dd67b2d6b66_42 e
example : tests check_6dd67b2d6b66_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十七条（节选）　没收的实物，由县级以上人民政府野生动物行政主管部门按照有关规定处理。
事项与原文指定办理方
-/
def check_87584af74f84_27 : Rule :=
  ⟨"没收的实物，", "由县级以上人民政府野生动物行政主管部门按照有关规定处理", .assignment⟩
theorem rule_87584af74f84_27 (e : Evidence) :
    applyRule check_87584af74f84_27 e = result check_87584af74f84_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87584af74f84_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87584af74f84_27.response = .yes :=
  triggered_iff check_87584af74f84_27 e
example : tests check_87584af74f84_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十九条（节选）　伪造、倒卖、转让有关证件者，由人民政府野生动物行政主管部门或者工商行政管理部门吊销或没收证件和违法所得，并视其情节轻重处五千至五万元罚款。
事项与原文指定办理方
-/
def check_87584af74f84_29 : Rule :=
  ⟨"伪造、倒卖、转让有关证件者，", "由人民政府野生动物行政主管部门或者工商行政管理部门吊销或没收证件和违法所得，并视其情节轻重处五千至五万元罚款", .assignment⟩
theorem rule_87584af74f84_29 (e : Evidence) :
    applyRule check_87584af74f84_29 e = result check_87584af74f84_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87584af74f84_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87584af74f84_29.response = .yes :=
  triggered_iff check_87584af74f84_29 e
example : tests check_87584af74f84_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三十四条（节选）　自治区重点保护野生动物种类、级别的变动，由自治区人民政府野生动物行政主管部门会同有关部门提出，报自治区人民政府批准公布实施，并报国家野生动物行政主管部门备案。
事项与原文指定办理方
-/
def check_87584af74f84_34 : Rule :=
  ⟨"自治区重点保护野生动物种类、级别的变动，", "由自治区人民政府野生动物行政主管部门会同有关部门提出，报自治区人民政府批准公布实施，并报国家野生动物行政主管部门备案", .assignment⟩
theorem rule_87584af74f84_34 (e : Evidence) :
    applyRule check_87584af74f84_34 e = result check_87584af74f84_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87584af74f84_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87584af74f84_34.response = .yes :=
  triggered_iff check_87584af74f84_34 e
example : tests check_87584af74f84_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三十五条（节选）　自治区保护的有益的或者有重要经济、科研价值的陆生野生动物名录，由自治区人民政府野生动物行政主管部门提出，报自治区人民政府备案，公布实施。
事项与原文指定办理方
-/
def check_87584af74f84_35 : Rule :=
  ⟨"自治区保护的有益的或者有重要经济、科研价值的陆生野生动物名录，", "由自治区人民政府野生动物行政主管部门提出，报自治区人民政府备案，公布实施", .assignment⟩
theorem rule_87584af74f84_35 (e : Evidence) :
    applyRule check_87584af74f84_35 e = result check_87584af74f84_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87584af74f84_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87584af74f84_35.response = .yes :=
  triggered_iff check_87584af74f84_35 e
example : tests check_87584af74f84_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五十五条（节选）　本条例规定的行政处罚，由住房和城乡建设主管部门或者其他有关部门依照法定职权实施。
事项与原文指定办理方
-/
def check_0fc350cb0dbe_55 : Rule :=
  ⟨"本条例规定的行政处罚，", "由住房和城乡建设主管部门或者其他有关部门依照法定职权实施", .assignment⟩
theorem rule_0fc350cb0dbe_55 (e : Evidence) :
    applyRule check_0fc350cb0dbe_55 e = result check_0fc350cb0dbe_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fc350cb0dbe_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fc350cb0dbe_55.response = .yes :=
  triggered_iff check_0fc350cb0dbe_55 e
example : tests check_0fc350cb0dbe_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第四十三条（节选）　对法治宣传教育工作考核不合格的部门或者单位，由司法行政部门责令限期改正；
事项与原文指定办理方
-/
def check_ea614c42eb4b_43 : Rule :=
  ⟨"对法治宣传教育工作考核不合格的部门或者单位，", "由司法行政部门责令限期改正", .assignment⟩
theorem rule_ea614c42eb4b_43 (e : Evidence) :
    applyRule check_ea614c42eb4b_43 e = result check_ea614c42eb4b_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea614c42eb4b_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea614c42eb4b_43.response = .yes :=
  triggered_iff check_ea614c42eb4b_43 e
example : tests check_ea614c42eb4b_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十八条（节选）　巡游出租汽车经营权实行无偿、有期限配置，具体期限由市（地）人民政府（行署）或者县（市、区）人民政府根据投入车辆的车型和报废周期等因素确定。
事项与原文指定办理方
-/
def check_0ee86020247a_28 : Rule :=
  ⟨"巡游出租汽车经营权实行无偿、有期限配置，具体期限", "由市（地）人民政府（行署）或者县（市、区）人民政府根据投入车辆的车型和报废周期等因素确定", .assignment⟩
theorem rule_0ee86020247a_28 (e : Evidence) :
    applyRule check_0ee86020247a_28 e = result check_0ee86020247a_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ee86020247a_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ee86020247a_28.response = .yes :=
  triggered_iff check_0ee86020247a_28 e
example : tests check_0ee86020247a_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
