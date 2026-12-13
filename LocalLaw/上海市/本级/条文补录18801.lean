import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第五十条（节选）　参展单位违反本条例第三十八条第一款规定，在会展活动中展示与主题不符的展品或者从事其他与主题不符的活动，扰乱会展活动秩序，构成违反治安管理行为的,由公安机关依法给予治安管理处罚。
事项与原文指定办理方
-/
def check_56181f5cf451_50 : Rule :=
  ⟨"参展单位违反本条例第三十八条第一款规定，在会展活动中展示与主题不符的展品或者从事其他与主题不符的活动，扰乱会展活动秩序，构成违反治安管理行为的,", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_56181f5cf451_50 (e : Evidence) :
    applyRule check_56181f5cf451_50 e = result check_56181f5cf451_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56181f5cf451_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56181f5cf451_50.response = .yes :=
  triggered_iff check_56181f5cf451_50 e
example : tests check_56181f5cf451_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四十三条（节选）　对违反本条例的行为，除本条例已规定处罚外，由有关行政管理部门依照有关法律、法规予以处罚；
事项与原文指定办理方
-/
def check_40a5d7374c2c_43 : Rule :=
  ⟨"对违反本条例的行为，除本条例已规定处罚外，", "由有关行政管理部门依照有关法律、法规予以处罚", .assignment⟩
theorem rule_40a5d7374c2c_43 (e : Evidence) :
    applyRule check_40a5d7374c2c_43 e = result check_40a5d7374c2c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40a5d7374c2c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40a5d7374c2c_43.response = .yes :=
  triggered_iff check_40a5d7374c2c_43 e
example : tests check_40a5d7374c2c_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十一条（节选）　选民小组的编划，一般为四十人左右，选民小组长由选民推选。
事项与原文指定办理方
-/
def check_c4eb1675a11e_21 : Rule :=
  ⟨"选民小组的编划，一般为四十人左右，选民小组长", "由选民推选", .assignment⟩
theorem rule_c4eb1675a11e_21 (e : Evidence) :
    applyRule check_c4eb1675a11e_21 e = result check_c4eb1675a11e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4eb1675a11e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4eb1675a11e_21.response = .yes :=
  triggered_iff check_c4eb1675a11e_21 e
example : tests check_c4eb1675a11e_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十七条（节选）　选民证由区或者乡镇选举委员会制发。
事项与原文指定办理方
-/
def check_c4eb1675a11e_27 : Rule :=
  ⟨"选民证", "由区或者乡镇选举委员会制发", .assignment⟩
theorem rule_c4eb1675a11e_27 (e : Evidence) :
    applyRule check_c4eb1675a11e_27 e = result check_c4eb1675a11e_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4eb1675a11e_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4eb1675a11e_27.response = .yes :=
  triggered_iff check_c4eb1675a11e_27 e
example : tests check_c4eb1675a11e_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第十九条（节选）　公安派出机构编号后报区、县公安部门审批，其中跨区、县的城市道路和公路两侧的建筑物门弄号，由区、县公安部门报市公安部门审批。
事项与原文指定办理方
-/
def check_ca0bdcdcb82c_19 : Rule :=
  ⟨"公安派出机构编号后报区、县公安部门审批，其中跨区、县的城市道路和公路两侧的建筑物门弄号，", "由区、县公安部门报市公安部门审批", .assignment⟩
theorem rule_ca0bdcdcb82c_19 (e : Evidence) :
    applyRule check_ca0bdcdcb82c_19 e = result check_ca0bdcdcb82c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca0bdcdcb82c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca0bdcdcb82c_19.response = .yes :=
  triggered_iff check_ca0bdcdcb82c_19 e
example : tests check_ca0bdcdcb82c_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十九条（节选）　海上搜救及船舶污染事故的应急联动处置工作，由上海海上搜救中心负责组织、指挥、调度和协调，市应急联动中心负责组织相关应急联动单位予以配合。
事项与原文指定办理方
-/
def check_65cd11a7a5ee_29 : Rule :=
  ⟨"海上搜救及船舶污染事故的应急联动处置工作，", "由上海海上搜救中心负责组织、指挥、调度和协调，市应急联动中心负责组织相关应急联动单位予以配合", .assignment⟩
theorem rule_65cd11a7a5ee_29 (e : Evidence) :
    applyRule check_65cd11a7a5ee_29 e = result check_65cd11a7a5ee_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65cd11a7a5ee_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65cd11a7a5ee_29.response = .yes :=
  triggered_iff check_65cd11a7a5ee_29 e
example : tests check_65cd11a7a5ee_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第八条（节选）　技术交易项目的价款、使用费或者报酬，由当事人根据研究开发成本、应用后的经济效益和社会效益、许可使用范围以及技术市场供需状况等因素议定；
事项与原文指定办理方
-/
def check_2c0142faf49a_8 : Rule :=
  ⟨"技术交易项目的价款、使用费或者报酬，", "由当事人根据研究开发成本、应用后的经济效益和社会效益、许可使用范围以及技术市场供需状况等因素议定", .assignment⟩
theorem rule_2c0142faf49a_8 (e : Evidence) :
    applyRule check_2c0142faf49a_8 e = result check_2c0142faf49a_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2c0142faf49a_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2c0142faf49a_8.response = .yes :=
  triggered_iff check_2c0142faf49a_8 e
example : tests check_2c0142faf49a_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第三十五条（节选）　本条例第二十条、第二十三条第三款、第二十四条第二款、第二十六条第五款规定的无名、无人认领遗体，无法联系到丧事承办人的遗体以及无人认领骨灰的处置具体程序和要求，由市民政、卫生健康、公安部门制定。
事项与原文指定办理方
-/
def check_39929d89fc2b_35 : Rule :=
  ⟨"本条例第二十条、第二十三条第三款、第二十四条第二款、第二十六条第五款规定的无名、无人认领遗体，无法联系到丧事承办人的遗体以及无人认领骨灰的处置具体程序和要求，", "由市民政、卫生健康、公安部门制定", .assignment⟩
theorem rule_39929d89fc2b_35 (e : Evidence) :
    applyRule check_39929d89fc2b_35 e = result check_39929d89fc2b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39929d89fc2b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39929d89fc2b_35.response = .yes :=
  triggered_iff check_39929d89fc2b_35 e
example : tests check_39929d89fc2b_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第二十三条（节选）　灾害、灾害性事故发生时的应急救援工作，由市或者区人民政府按照分级管理原则统一组织指挥；
事项与原文指定办理方
-/
def check_aca421d320bd_23 : Rule :=
  ⟨"灾害、灾害性事故发生时的应急救援工作，", "由市或者区人民政府按照分级管理原则统一组织指挥", .assignment⟩
theorem rule_aca421d320bd_23 (e : Evidence) :
    applyRule check_aca421d320bd_23 e = result check_aca421d320bd_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aca421d320bd_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aca421d320bd_23.response = .yes :=
  triggered_iff check_aca421d320bd_23 e
example : tests check_aca421d320bd_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第七十一条（节选）　单位违反本条例第十六条、第十七条、第三十八条第二款的规定，由消防救援机构责令限期改正；
事项与原文指定办理方
-/
def check_7fa2c991aff9_71 : Rule :=
  ⟨"单位违反本条例第十六条、第十七条、第三十八条第二款的规定，", "由消防救援机构责令限期改正", .assignment⟩
theorem rule_7fa2c991aff9_71 (e : Evidence) :
    applyRule check_7fa2c991aff9_71 e = result check_7fa2c991aff9_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fa2c991aff9_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fa2c991aff9_71.response = .yes :=
  triggered_iff check_7fa2c991aff9_71 e
example : tests check_7fa2c991aff9_71 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十三条（节选）　疾病应急救助所产生的费用，由医疗机构按照有关规定，向疾病应急救助基金申请支付。
事项与原文指定办理方
-/
def check_f63336d1b683_23 : Rule :=
  ⟨"疾病应急救助所产生的费用，", "由医疗机构按照有关规定，向疾病应急救助基金申请支付", .assignment⟩
theorem rule_f63336d1b683_23 (e : Evidence) :
    applyRule check_f63336d1b683_23 e = result check_f63336d1b683_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f63336d1b683_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f63336d1b683_23.response = .yes :=
  triggered_iff check_f63336d1b683_23 e
example : tests check_f63336d1b683_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十三条（节选）　水行政主管部门实施前款相关审批的具体要求，由市人民政府另行制定。
事项与原文指定办理方
-/
def check_80cb2a349fed_23 : Rule :=
  ⟨"水行政主管部门实施前款相关审批的具体要求，", "由市人民政府另行制定", .assignment⟩
theorem rule_80cb2a349fed_23 (e : Evidence) :
    applyRule check_80cb2a349fed_23 e = result check_80cb2a349fed_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80cb2a349fed_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80cb2a349fed_23.response = .yes :=
  triggered_iff check_80cb2a349fed_23 e
example : tests check_80cb2a349fed_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三十五条（节选）　网约配送协议的示范文本，由市公安会同邮政管理、商务、市场监管等部门制定和公布。
事项与原文指定办理方
-/
def check_6ce655c35f24_35 : Rule :=
  ⟨"网约配送协议的示范文本，", "由市公安会同邮政管理、商务、市场监管等部门制定和公布", .assignment⟩
theorem rule_6ce655c35f24_35 (e : Evidence) :
    applyRule check_6ce655c35f24_35 e = result check_6ce655c35f24_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ce655c35f24_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ce655c35f24_35.response = .yes :=
  triggered_iff check_6ce655c35f24_35 e
example : tests check_6ce655c35f24_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第二十五条（节选）　饮用水水源污染事故的信息披露，由市或者区人民政府按照《中华人民共和国突发事件应对法》和本市的有关规定执行。
事项与原文指定办理方
-/
def check_7cffcf441d6c_25 : Rule :=
  ⟨"饮用水水源污染事故的信息披露，", "由市或者区人民政府按照《中华人民共和国突发事件应对法》和本市的有关规定执行", .assignment⟩
theorem rule_7cffcf441d6c_25 (e : Evidence) :
    applyRule check_7cffcf441d6c_25 e = result check_7cffcf441d6c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cffcf441d6c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cffcf441d6c_25.response = .yes :=
  triggered_iff check_7cffcf441d6c_25 e
example : tests check_7cffcf441d6c_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
