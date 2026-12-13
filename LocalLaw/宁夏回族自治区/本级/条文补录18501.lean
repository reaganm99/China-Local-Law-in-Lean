import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十七条（节选）　没有违法所得的，处五万元以上五十万元以下罚款，经营者为个人的，可以处十万元以下罚款；
按条内指引核对完整前件与可选分支
-/
def check_3496d91579d0_37 : Rule :=
  ⟨"没有违法所得的，处五万元以上五十万元以下罚款，经营者为个人的", "可以处十万元以下罚款", .option⟩
theorem rule_3496d91579d0_37 (e : Evidence) :
    applyRule check_3496d91579d0_37 e = result check_3496d91579d0_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3496d91579d0_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3496d91579d0_37.response = .yes :=
  triggered_iff check_3496d91579d0_37 e
example : tests check_3496d91579d0_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十六条（节选）　违反本条例规定，企业有下列情形之一的，由县级以上人民政府人力资源和社会保障行政主管部门责令限期改正，给予警告；
按条内指引核对完整前件与指定办理分支
-/
def check_aa984d44aca1_36 : Rule :=
  ⟨"违反本条例规定，企业有下列情形之一的", "由县级以上人民政府人力资源和社会保障行政主管部门责令限期改正，给予警告", .assignment⟩
theorem rule_aa984d44aca1_36 (e : Evidence) :
    applyRule check_aa984d44aca1_36 e = result check_aa984d44aca1_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa984d44aca1_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa984d44aca1_36.response = .yes :=
  triggered_iff check_aa984d44aca1_36 e
example : tests check_aa984d44aca1_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十八条（节选）　公证协会在查处公证机构和公证员违反职业规范、执业纪律行为的过程中，发现有依法应当给予公证机构和公证员行政处罚情形的，应当提交有管辖权的司法行政部门处理。
按条内指引核对完整前件与应办分支
-/
def check_84a55c1379d8_38 : Rule :=
  ⟨"公证协会在查处公证机构和公证员违反职业规范、执业纪律行为的过程中，发现有依法应当给予公证机构和公证员行政处罚情形的", "应当提交有管辖权的司法行政部门处理", .duty⟩
theorem rule_84a55c1379d8_38 (e : Evidence) :
    applyRule check_84a55c1379d8_38 e = result check_84a55c1379d8_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84a55c1379d8_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84a55c1379d8_38.response = .yes :=
  triggered_iff check_84a55c1379d8_38 e
example : tests check_84a55c1379d8_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第三十六条（节选）　有下列情形之一，涉及村道的，由县级人民政府交通运输主管部门予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_3fc55f51e8dd_36 : Rule :=
  ⟨"有下列情形之一，涉及村道的", "由县级人民政府交通运输主管部门予以处罚", .assignment⟩
theorem rule_3fc55f51e8dd_36 (e : Evidence) :
    applyRule check_3fc55f51e8dd_36 e = result check_3fc55f51e8dd_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3fc55f51e8dd_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3fc55f51e8dd_36.response = .yes :=
  triggered_iff check_3fc55f51e8dd_36 e
example : tests check_3fc55f51e8dd_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第七条（节选）　前款规定的事项实行事前、事中、事后三公开，事前、事中不宜公开的，事后应当及时公开。
按条内指引核对完整前件与应办分支
-/
def check_09f06efc14a4_7 : Rule :=
  ⟨"前款规定的事项实行事前、事中、事后三公开，事前、事中不宜公开的", "事后应当及时公开", .duty⟩
theorem rule_09f06efc14a4_7 (e : Evidence) :
    applyRule check_09f06efc14a4_7 e = result check_09f06efc14a4_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_09f06efc14a4_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_09f06efc14a4_7.response = .yes :=
  triggered_iff check_09f06efc14a4_7 e
example : tests check_09f06efc14a4_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三十九条（节选）　地下管线工程建设单位有下列行为之一的，由地下管线综合管理部门责令限期改正，处一万元以上五万元以下罚款；
按条内指引核对完整前件与指定办理分支
-/
def check_fbf0b50c0bdb_39 : Rule :=
  ⟨"地下管线工程建设单位有下列行为之一的", "由地下管线综合管理部门责令限期改正，处一万元以上五万元以下罚款", .assignment⟩
theorem rule_fbf0b50c0bdb_39 (e : Evidence) :
    applyRule check_fbf0b50c0bdb_39 e = result check_fbf0b50c0bdb_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbf0b50c0bdb_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbf0b50c0bdb_39.response = .yes :=
  triggered_iff check_fbf0b50c0bdb_39 e
example : tests check_fbf0b50c0bdb_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第四十二条（节选）　违反本条例规定，有下列危害地下管线安全运行行为之一的，由地下管线综合管理部门或者行业主管部门依照职权责令停止违法行为，限期恢复原状或者采取其他补救措施；
按条内指引核对完整前件与指定办理分支
-/
def check_fbf0b50c0bdb_42 : Rule :=
  ⟨"违反本条例规定，有下列危害地下管线安全运行行为之一的", "由地下管线综合管理部门或者行业主管部门依照职权责令停止违法行为，限期恢复原状或者采取其他补救措施", .assignment⟩
theorem rule_fbf0b50c0bdb_42 (e : Evidence) :
    applyRule check_fbf0b50c0bdb_42 e = result check_fbf0b50c0bdb_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbf0b50c0bdb_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbf0b50c0bdb_42.response = .yes :=
  triggered_iff check_fbf0b50c0bdb_42 e
example : tests check_fbf0b50c0bdb_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第六十二条（节选）　有前款第二项至第四项的行为，逾期未改正的，应当责令停产停业整顿。
按条内指引核对完整前件与应办分支
-/
def check_8f7023be3ad0_62 : Rule :=
  ⟨"有前款第二项至第四项的行为，逾期未改正的", "应当责令停产停业整顿", .duty⟩
theorem rule_8f7023be3ad0_62 (e : Evidence) :
    applyRule check_8f7023be3ad0_62 e = result check_8f7023be3ad0_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f7023be3ad0_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f7023be3ad0_62.response = .yes :=
  triggered_iff check_8f7023be3ad0_62 e
example : tests check_8f7023be3ad0_62 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十二条（节选）　违反本办法第九条、第十条、第十五条规定，有下列行为之一的，由县级以上人民政府文物行政主管部门责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_c16c85cf3155_32 : Rule :=
  ⟨"违反本办法第九条、第十条、第十五条规定，有下列行为之一的", "由县级以上人民政府文物行政主管部门责令改正", .assignment⟩
theorem rule_c16c85cf3155_32 (e : Evidence) :
    applyRule check_c16c85cf3155_32 e = result check_c16c85cf3155_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16c85cf3155_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16c85cf3155_32.response = .yes :=
  triggered_iff check_c16c85cf3155_32 e
example : tests check_c16c85cf3155_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第二十一条（节选）　违反本条例规定，执收单位有下列行为之一的，由县级以上人民政府财政部门责令补收应当征收的非税收入，退还违法所得。
按条内指引核对完整前件与指定办理分支
-/
def check_fbc7bc9088fc_21 : Rule :=
  ⟨"违反本条例规定，执收单位有下列行为之一的", "由县级以上人民政府财政部门责令补收应当征收的非税收入，退还违法所得", .assignment⟩
theorem rule_fbc7bc9088fc_21 (e : Evidence) :
    applyRule check_fbc7bc9088fc_21 e = result check_fbc7bc9088fc_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbc7bc9088fc_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbc7bc9088fc_21.response = .yes :=
  triggered_iff check_fbc7bc9088fc_21 e
example : tests check_fbc7bc9088fc_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十三条（节选）　乡（镇）人民政府、街道办事处以及村（居）民委员会，应当发挥网格化治理机制在燃气安全事故预防中的作用，通过网格化管理发现燃气安全事故隐患的，应当及时提醒燃气经营企业或者燃气用户，并向燃气管理部门报告。
按条内指引核对完整前件与应办分支
-/
def check_31dd8a21a374_43 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处以及村（居）民委员会，应当发挥网格化治理机制在燃气安全事故预防中的作用，通过网格化管理发现燃气安全事故隐患的", "应当及时提醒燃气经营企业或者燃气用户，并向燃气管理部门报告", .duty⟩
theorem rule_31dd8a21a374_43 (e : Evidence) :
    applyRule check_31dd8a21a374_43 e = result check_31dd8a21a374_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31dd8a21a374_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31dd8a21a374_43.response = .yes :=
  triggered_iff check_31dd8a21a374_43 e
example : tests check_31dd8a21a374_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第五十四条（节选）　违反本条例规定，有下列行为之一的，由设区的市、县（市、区）房地产行政主管部门责令限期改正，给予警告，并按照本条第二款的规定处以罚款；
按条内指引核对完整前件与指定办理分支
-/
def check_165598f092ac_54 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由设区的市、县（市、区）房地产行政主管部门责令限期改正，给予警告，并按照本条第二款的规定处以罚款", .assignment⟩
theorem rule_165598f092ac_54 (e : Evidence) :
    applyRule check_165598f092ac_54 e = result check_165598f092ac_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_54.response = .yes :=
  triggered_iff check_165598f092ac_54 e
example : tests check_165598f092ac_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第四十条（节选）　违反本条例规定，供水单位、涉水产品生产经营单位有下列情形之一的，由卫生健康主管部门、城市供水主管部门依据职责责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_ab2880f1a728_40 : Rule :=
  ⟨"违反本条例规定，供水单位、涉水产品生产经营单位有下列情形之一的", "由卫生健康主管部门、城市供水主管部门依据职责责令限期改正", .assignment⟩
theorem rule_ab2880f1a728_40 (e : Evidence) :
    applyRule check_ab2880f1a728_40 e = result check_ab2880f1a728_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ab2880f1a728_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ab2880f1a728_40.response = .yes :=
  triggered_iff check_ab2880f1a728_40 e
example : tests check_ab2880f1a728_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十七条（节选）　违反本规定，在居住建筑的室内区域停放、放置电动自行车及其蓄电池或者为电动自行车及其蓄电池充电，或者电动自行车及其蓄电池进入电梯的，由消防救援机构、公安派出所或者乡镇人民政府、街道办事处责令改正，拒不改正的，由消防救援机构处五十元以上二百元以下罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_780393bb079a_27 : Rule :=
  ⟨"违反本规定，在居住建筑的室内区域停放、放置电动自行车及其蓄电池或者为电动自行车及其蓄电池充电，或者电动自行车及其蓄电池进入电梯的，由消防救援机构、公安派出所或者乡镇人民政府、街道办事处责令改正，拒不改正的", "由消防救援机构处五十元以上二百元以下罚款", .assignment⟩
theorem rule_780393bb079a_27 (e : Evidence) :
    applyRule check_780393bb079a_27 e = result check_780393bb079a_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_780393bb079a_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_780393bb079a_27.response = .yes :=
  triggered_iff check_780393bb079a_27 e
example : tests check_780393bb079a_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十七条（节选）　冒用或者使用伪造的畜禽定点屠宰证书、畜禽定点屠宰标志牌的，依照前款规定处罚。
按条内指引核对完整前件与适用依据分支
-/
def check_1c587638c036_37 : Rule :=
  ⟨"冒用或者使用伪造的畜禽定点屠宰证书、畜禽定点屠宰标志牌的", "依照前款规定处罚", .referral⟩
theorem rule_1c587638c036_37 (e : Evidence) :
    applyRule check_1c587638c036_37 e = result check_1c587638c036_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c587638c036_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c587638c036_37.response = .yes :=
  triggered_iff check_1c587638c036_37 e
example : tests check_1c587638c036_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十七条（节选）　负有知识产权管理职责的部门依当事人请求，在各自职权范围内可以依法对知识产权纠纷进行调解，调解不成的，当事人可以依法向人民法院提起诉讼。
按条内指引核对完整前件与可选分支
-/
def check_34823ee79c50_17 : Rule :=
  ⟨"负有知识产权管理职责的部门依当事人请求，在各自职权范围内可以依法对知识产权纠纷进行调解，调解不成的", "当事人可以依法向人民法院提起诉讼", .option⟩
theorem rule_34823ee79c50_17 (e : Evidence) :
    applyRule check_34823ee79c50_17 e = result check_34823ee79c50_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34823ee79c50_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34823ee79c50_17.response = .yes :=
  triggered_iff check_34823ee79c50_17 e
example : tests check_34823ee79c50_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第三十二条（节选）　有下列行为之一的，由县级以上人民政府卫生行政部门给予警告，责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_2e395d601de4_32 : Rule :=
  ⟨"有下列行为之一的", "由县级以上人民政府卫生行政部门给予警告，责令限期改正", .assignment⟩
theorem rule_2e395d601de4_32 (e : Evidence) :
    applyRule check_2e395d601de4_32 e = result check_2e395d601de4_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e395d601de4_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e395d601de4_32.response = .yes :=
  triggered_iff check_2e395d601de4_32 e
example : tests check_2e395d601de4_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十六条（节选）　行政执法主体或者行政执法人员有下列情形之一的，由行政执法监督机构视情节轻重，报请本级人民政府或者本部门批准，责令限期改正，给予警告或者暂扣有关责任人员的行政执法证；
按条内指引核对完整前件与指定办理分支
-/
def check_59a581020a34_26 : Rule :=
  ⟨"行政执法主体或者行政执法人员有下列情形之一的", "由行政执法监督机构视情节轻重，报请本级人民政府或者本部门批准，责令限期改正，给予警告或者暂扣有关责任人员的行政执法证", .assignment⟩
theorem rule_59a581020a34_26 (e : Evidence) :
    applyRule check_59a581020a34_26 e = result check_59a581020a34_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59a581020a34_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59a581020a34_26.response = .yes :=
  triggered_iff check_59a581020a34_26 e
example : tests check_59a581020a34_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十六条（节选）　法定检验以外的出口商品，对外贸易合同约定由商检机构检验的，依照前款规定办理报验、检验事项。
按条内指引核对完整前件与适用依据分支
-/
def check_f48e19602511_16 : Rule :=
  ⟨"法定检验以外的出口商品，对外贸易合同约定由商检机构检验的", "依照前款规定办理报验、检验事项", .referral⟩
theorem rule_f48e19602511_16 (e : Evidence) :
    applyRule check_f48e19602511_16 e = result check_f48e19602511_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_16.response = .yes :=
  triggered_iff check_f48e19602511_16 e
example : tests check_f48e19602511_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第一百条（节选）　在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等有下列情形之一的，由公安机关交通管理部门责令行为人排除妨碍；
按条内指引核对完整前件与指定办理分支
-/
def check_50e39f718b2e_100 : Rule :=
  ⟨"在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等有下列情形之一的", "由公安机关交通管理部门责令行为人排除妨碍", .assignment⟩
theorem rule_50e39f718b2e_100 (e : Evidence) :
    applyRule check_50e39f718b2e_100 e = result check_50e39f718b2e_100.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50e39f718b2e_100.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50e39f718b2e_100.response = .yes :=
  triggered_iff check_50e39f718b2e_100 e
example : tests check_50e39f718b2e_100 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十条（节选）　接种单位有下列情形之一的，由县级人民政府卫生行政主管部门责令改正，给予警告；
按条内指引核对完整前件与指定办理分支
-/
def check_e7c441122edf_40 : Rule :=
  ⟨"接种单位有下列情形之一的", "由县级人民政府卫生行政主管部门责令改正，给予警告", .assignment⟩
theorem rule_e7c441122edf_40 (e : Evidence) :
    applyRule check_e7c441122edf_40 e = result check_e7c441122edf_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7c441122edf_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7c441122edf_40.response = .yes :=
  triggered_iff check_e7c441122edf_40 e
example : tests check_e7c441122edf_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十一条（节选）　疾病预防控制机构、接种单位有下列情形之一的，由县级以上人民政府卫生行政主管部门责令改正，给予警告；
按条内指引核对完整前件与指定办理分支
-/
def check_e7c441122edf_41 : Rule :=
  ⟨"疾病预防控制机构、接种单位有下列情形之一的", "由县级以上人民政府卫生行政主管部门责令改正，给予警告", .assignment⟩
theorem rule_e7c441122edf_41 (e : Evidence) :
    applyRule check_e7c441122edf_41 e = result check_e7c441122edf_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7c441122edf_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7c441122edf_41.response = .yes :=
  triggered_iff check_e7c441122edf_41 e
example : tests check_e7c441122edf_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
