import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第五十三条（节选）　本条例规定的行政处罚，由省、设区的市、县级人民政府交通运输综合执法机构以本级人民政府交通运输主管部门的名义实施。
事项与原文指定办理方
-/
def check_27bf1934bd0d_53 : Rule :=
  ⟨"本条例规定的行政处罚，", "由省、设区的市、县级人民政府交通运输综合执法机构以本级人民政府交通运输主管部门的名义实施", .assignment⟩
theorem rule_27bf1934bd0d_53 (e : Evidence) :
    applyRule check_27bf1934bd0d_53 e = result check_27bf1934bd0d_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27bf1934bd0d_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27bf1934bd0d_53.response = .yes :=
  triggered_iff check_27bf1934bd0d_53 e
example : tests check_27bf1934bd0d_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第五十一条（节选）　本条例规定的行政处罚、行政强制，由省、设区的市、县（市、区）交通运输综合执法机构以本级人民政府交通运输主管部门的名义实施。
事项与原文指定办理方
-/
def check_ce5dd1c93fb7_51 : Rule :=
  ⟨"本条例规定的行政处罚、行政强制，", "由省、设区的市、县（市、区）交通运输综合执法机构以本级人民政府交通运输主管部门的名义实施", .assignment⟩
theorem rule_ce5dd1c93fb7_51 (e : Evidence) :
    applyRule check_ce5dd1c93fb7_51 e = result check_ce5dd1c93fb7_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce5dd1c93fb7_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce5dd1c93fb7_51.response = .yes :=
  triggered_iff check_ce5dd1c93fb7_51 e
example : tests check_ce5dd1c93fb7_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第四十一条（节选）　具体办法由省人民政府制定。
事项与原文指定办理方
-/
def check_4fc0fa2ae057_41 : Rule :=
  ⟨"具体办法", "由省人民政府制定", .assignment⟩
theorem rule_4fc0fa2ae057_41 (e : Evidence) :
    applyRule check_4fc0fa2ae057_41 e = result check_4fc0fa2ae057_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fc0fa2ae057_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fc0fa2ae057_41.response = .yes :=
  triggered_iff check_4fc0fa2ae057_41 e
example : tests check_4fc0fa2ae057_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第十三条（节选）　对职业介绍机构的劳动保障监察，由批准其设立的人力资源和社会保障主管部门负责实施。
事项与原文指定办理方
-/
def check_03cd4416a7de_13 : Rule :=
  ⟨"对职业介绍机构的劳动保障监察，", "由批准其设立的人力资源和社会保障主管部门负责实施", .assignment⟩
theorem rule_03cd4416a7de_13 (e : Evidence) :
    applyRule check_03cd4416a7de_13 e = result check_03cd4416a7de_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03cd4416a7de_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03cd4416a7de_13.response = .yes :=
  triggered_iff check_03cd4416a7de_13 e
example : tests check_03cd4416a7de_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第五十四条（节选）　本条例规定的行政处罚，由县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
事项与原文指定办理方
-/
def check_3dc590c7f321_54 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定", .assignment⟩
theorem rule_3dc590c7f321_54 (e : Evidence) :
    applyRule check_3dc590c7f321_54 e = result check_3dc590c7f321_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3dc590c7f321_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3dc590c7f321_54.response = .yes :=
  triggered_iff check_3dc590c7f321_54 e
example : tests check_3dc590c7f321_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十六条（节选）　因保护重点保护野生动物，造成农作物和其他损失的，经所在地的县级人民政府野生动物主管部门调查核实，由当地人民政府予以补偿。
事项与原文指定办理方
-/
def check_ef334dbfde52_16 : Rule :=
  ⟨"因保护重点保护野生动物，造成农作物和其他损失的，经所在地的县级人民政府野生动物主管部门调查核实，", "由当地人民政府予以补偿", .assignment⟩
theorem rule_ef334dbfde52_16 (e : Evidence) :
    applyRule check_ef334dbfde52_16 e = result check_ef334dbfde52_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef334dbfde52_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef334dbfde52_16.response = .yes :=
  triggered_iff check_ef334dbfde52_16 e
example : tests check_ef334dbfde52_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第三十条（节选）　野生动物鉴定由设区的市人民政府野生动物主管部门或者省人民政府野生动物主管部门指定的单位负责。
事项与原文指定办理方
-/
def check_ef334dbfde52_30 : Rule :=
  ⟨"野生动物鉴定", "由设区的市人民政府野生动物主管部门或者省人民政府野生动物主管部门指定的单位负责", .assignment⟩
theorem rule_ef334dbfde52_30 (e : Evidence) :
    applyRule check_ef334dbfde52_30 e = result check_ef334dbfde52_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef334dbfde52_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef334dbfde52_30.response = .yes :=
  triggered_iff check_ef334dbfde52_30 e
example : tests check_ef334dbfde52_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第八条（节选）　在征兵工作中做出显著成绩的单位和个人，由县级以上人民政府或者兵役机关给予表彰、奖励。
事项与原文指定办理方
-/
def check_b1f4b07838ae_8 : Rule :=
  ⟨"在征兵工作中做出显著成绩的单位和个人，", "由县级以上人民政府或者兵役机关给予表彰、奖励", .assignment⟩
theorem rule_b1f4b07838ae_8 (e : Evidence) :
    applyRule check_b1f4b07838ae_8 e = result check_b1f4b07838ae_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1f4b07838ae_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1f4b07838ae_8.response = .yes :=
  triggered_iff check_b1f4b07838ae_8 e
example : tests check_b1f4b07838ae_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第十七条（节选）　征兵政治考核工作在县级以上人民政府征兵办公室统一组织下，由公安机关负责具体实施。
事项与原文指定办理方
-/
def check_b1f4b07838ae_17 : Rule :=
  ⟨"征兵政治考核工作在县级以上人民政府征兵办公室统一组织下，", "由公安机关负责具体实施", .assignment⟩
theorem rule_b1f4b07838ae_17 (e : Evidence) :
    applyRule check_b1f4b07838ae_17 e = result check_b1f4b07838ae_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1f4b07838ae_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1f4b07838ae_17.response = .yes :=
  triggered_iff check_b1f4b07838ae_17 e
example : tests check_b1f4b07838ae_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三十六条（节选）　县级人民政府依照本条例实施的处罚，由县级人民政府兵役机关具体办理。
事项与原文指定办理方
-/
def check_b1f4b07838ae_36 : Rule :=
  ⟨"县级人民政府依照本条例实施的处罚，", "由县级人民政府兵役机关具体办理", .assignment⟩
theorem rule_b1f4b07838ae_36 (e : Evidence) :
    applyRule check_b1f4b07838ae_36 e = result check_b1f4b07838ae_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1f4b07838ae_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1f4b07838ae_36.response = .yes :=
  triggered_iff check_b1f4b07838ae_36 e
example : tests check_b1f4b07838ae_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第五条（节选）　村民委员会换届选举工作由省人民政府统一部署，设区的市、县（市、区）和乡、民族乡、镇人民政府负责组织实施，各级人民政府民政主管部门负责日常工作。
事项与原文指定办理方
-/
def check_996a48c15d98_5 : Rule :=
  ⟨"村民委员会换届选举工作", "由省人民政府统一部署，设区的市、县（市、区）和乡、民族乡、镇人民政府负责组织实施，各级人民政府民政主管部门负责日常工作", .assignment⟩
theorem rule_996a48c15d98_5 (e : Evidence) :
    applyRule check_996a48c15d98_5 e = result check_996a48c15d98_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_996a48c15d98_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_996a48c15d98_5.response = .yes :=
  triggered_iff check_996a48c15d98_5 e
example : tests check_996a48c15d98_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第六十条（节选）　本条例规定的行政处罚、行政强制，由省、设区的市、县级交通运输综合执法机构以本级人民政府交通运输主管部门的名义实施。
事项与原文指定办理方
-/
def check_44737141bb83_60 : Rule :=
  ⟨"本条例规定的行政处罚、行政强制，", "由省、设区的市、县级交通运输综合执法机构以本级人民政府交通运输主管部门的名义实施", .assignment⟩
theorem rule_44737141bb83_60 (e : Evidence) :
    applyRule check_44737141bb83_60 e = result check_44737141bb83_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44737141bb83_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44737141bb83_60.response = .yes :=
  triggered_iff check_44737141bb83_60 e
example : tests check_44737141bb83_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第五十二条（节选）　本条例规定的行政处罚，除治安管理处罚外，由河道主管机关执行。
事项与原文指定办理方
-/
def check_228549236539_52 : Rule :=
  ⟨"本条例规定的行政处罚，除治安管理处罚外，", "由河道主管机关执行", .assignment⟩
theorem rule_228549236539_52 (e : Evidence) :
    applyRule check_228549236539_52 e = result check_228549236539_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_228549236539_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_228549236539_52.response = .yes :=
  triggered_iff check_228549236539_52 e
example : tests check_228549236539_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十六条（节选）　人民法院、人民检察院、公安机关通知辩护的刑事法律援助案件和通知法律帮助案件，由不同诉讼阶段办案机关所在地的同级司法行政部门所属法律援助机构统一受理。
事项与原文指定办理方
-/
def check_95320414b178_16 : Rule :=
  ⟨"人民法院、人民检察院、公安机关通知辩护的刑事法律援助案件和通知法律帮助案件，", "由不同诉讼阶段办案机关所在地的同级司法行政部门所属法律援助机构统一受理", .assignment⟩
theorem rule_95320414b178_16 (e : Evidence) :
    applyRule check_95320414b178_16 e = result check_95320414b178_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95320414b178_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95320414b178_16.response = .yes :=
  triggered_iff check_95320414b178_16 e
example : tests check_95320414b178_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十二条（节选）　凡经批准设置的渡口，由批准机关发给《渡口设置许可证》。
事项与原文指定办理方
-/
def check_d7b5c707d80f_12 : Rule :=
  ⟨"凡经批准设置的渡口，", "由批准机关发给《渡口设置许可证》", .assignment⟩
theorem rule_d7b5c707d80f_12 (e : Evidence) :
    applyRule check_d7b5c707d80f_12 e = result check_d7b5c707d80f_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7b5c707d80f_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7b5c707d80f_12.response = .yes :=
  triggered_iff check_d7b5c707d80f_12 e
example : tests check_d7b5c707d80f_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第六十四条（节选）　铁路机车、船舶、矿山井下使用的特种设备以及民用机场专用设备安全的监督管理，房屋建筑工地、市政工程工地用起重机械和场（厂）内专用机动车辆的安装、使用的监督管理，由有关部门依照本条例和其他有关法律、法规的规定实施。
事项与原文指定办理方
-/
def check_b111b306bc3f_64 : Rule :=
  ⟨"铁路机车、船舶、矿山井下使用的特种设备以及民用机场专用设备安全的监督管理，房屋建筑工地、市政工程工地用起重机械和场（厂）内专用机动车辆的安装、使用的监督管理，", "由有关部门依照本条例和其他有关法律、法规的规定实施", .assignment⟩
theorem rule_b111b306bc3f_64 (e : Evidence) :
    applyRule check_b111b306bc3f_64 e = result check_b111b306bc3f_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b111b306bc3f_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b111b306bc3f_64.response = .yes :=
  triggered_iff check_b111b306bc3f_64 e
example : tests check_b111b306bc3f_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
