import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十条（节选）　选区可按实际情况划分选民小组，由选民推选组长、副组长，组织本选民小组的选举活动。
事项与原文指定办理方
-/
def check_2661f2031802_10 : Rule :=
  ⟨"选区可按实际情况划分选民小组，", "由选民推选组长、副组长，组织本选民小组的选举活动", .assignment⟩
theorem rule_2661f2031802_10 (e : Evidence) :
    applyRule check_2661f2031802_10 e = result check_2661f2031802_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2661f2031802_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2661f2031802_10.response = .yes :=
  triggered_iff check_2661f2031802_10 e
example : tests check_2661f2031802_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十一条（节选）　塔委会由自治区人民政府及其有关行政主管部门、新疆生产建设兵团、流域内各州（地）、兵团各师负责人组成，邀请国家有关部委人员参加。
事项与原文指定办理方
-/
def check_8786994bacf9_11 : Rule :=
  ⟨"塔委会", "由自治区人民政府及其有关行政主管部门、新疆生产建设兵团、流域内各州（地）、兵团各师负责人组成，邀请国家有关部委人员参加", .assignment⟩
theorem rule_8786994bacf9_11 (e : Evidence) :
    applyRule check_8786994bacf9_11 e = result check_8786994bacf9_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8786994bacf9_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8786994bacf9_11.response = .yes :=
  triggered_iff check_8786994bacf9_11 e
example : tests check_8786994bacf9_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十六条（节选）　人民政府提出的撤职案，由主席、市长、州长、县长、区长向本级人民代表大会常务委员会提请；
事项与原文指定办理方
-/
def check_6b08f83b555a_66 : Rule :=
  ⟨"人民政府提出的撤职案，", "由主席、市长、州长、县长、区长向本级人民代表大会常务委员会提请", .assignment⟩
theorem rule_6b08f83b555a_66 (e : Evidence) :
    applyRule check_6b08f83b555a_66 e = result check_6b08f83b555a_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b08f83b555a_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b08f83b555a_66.response = .yes :=
  triggered_iff check_6b08f83b555a_66 e
example : tests check_6b08f83b555a_66 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十七条（节选）　城乡规划区以外的边境口岸、工矿农林牧场区等居民聚集的区域，经批准其设立的人民政府同意，由边境口岸、工矿农林牧场区所在地县级以上人民政府城乡规划行政主管部门设置派出机构，履行规划管理权。
事项与原文指定办理方
-/
def check_751548831eca_47 : Rule :=
  ⟨"城乡规划区以外的边境口岸、工矿农林牧场区等居民聚集的区域，经批准其设立的人民政府同意，", "由边境口岸、工矿农林牧场区所在地县级以上人民政府城乡规划行政主管部门设置派出机构，履行规划管理权", .assignment⟩
theorem rule_751548831eca_47 (e : Evidence) :
    applyRule check_751548831eca_47 e = result check_751548831eca_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_751548831eca_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_751548831eca_47.response = .yes :=
  triggered_iff check_751548831eca_47 e
example : tests check_751548831eca_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二条（节选）　村民委员会选举工作由自治区人民政府统一部署，各级人民政府组织实施，有关部门进行指导。
事项与原文指定办理方
-/
def check_dbf913d3f972_2 : Rule :=
  ⟨"村民委员会选举工作", "由自治区人民政府统一部署，各级人民政府组织实施，有关部门进行指导", .assignment⟩
theorem rule_dbf913d3f972_2 (e : Evidence) :
    applyRule check_dbf913d3f972_2 e = result check_dbf913d3f972_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbf913d3f972_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbf913d3f972_2.response = .yes :=
  triggered_iff check_dbf913d3f972_2 e
example : tests check_dbf913d3f972_2 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十八条（节选）　违反本条例规定，境外组织、机构和个人未经批准开展气候资源探测，由县级以上气象主管机构责令拆除非法探测设施，停止违法行为，收缴非法获取的探测资料，并处一万元以上三万元以下罚款；
事项与原文指定办理方
-/
def check_23e9330b4222_38 : Rule :=
  ⟨"违反本条例规定，境外组织、机构和个人未经批准开展气候资源探测，", "由县级以上气象主管机构责令拆除非法探测设施，停止违法行为，收缴非法获取的探测资料，并处一万元以上三万元以下罚款", .assignment⟩
theorem rule_23e9330b4222_38 (e : Evidence) :
    applyRule check_23e9330b4222_38 e = result check_23e9330b4222_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_23e9330b4222_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_23e9330b4222_38.response = .yes :=
  triggered_iff check_23e9330b4222_38 e
example : tests check_23e9330b4222_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十九条（节选）　畜禽定点屠宰证书、畜禽定点屠宰标志牌、肉品品质检验合格验讫印章和肉品品质检验合格证，由自治区人民政府农业农村主管部门统一式样。
事项与原文指定办理方
-/
def check_fa1568400a61_49 : Rule :=
  ⟨"畜禽定点屠宰证书、畜禽定点屠宰标志牌、肉品品质检验合格验讫印章和肉品品质检验合格证，", "由自治区人民政府农业农村主管部门统一式样", .assignment⟩
theorem rule_fa1568400a61_49 (e : Evidence) :
    applyRule check_fa1568400a61_49 e = result check_fa1568400a61_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_49.response = .yes :=
  triggered_iff check_fa1568400a61_49 e
example : tests check_fa1568400a61_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第五十三条（节选）　对单位由公安机关予以警告，处一万元以上三万元以下罚款。
事项与原文指定办理方
-/
def check_2931ddd6b3a4_53 : Rule :=
  ⟨"对单位", "由公安机关予以警告，处一万元以上三万元以下罚款", .assignment⟩
theorem rule_2931ddd6b3a4_53 (e : Evidence) :
    applyRule check_2931ddd6b3a4_53 e = result check_2931ddd6b3a4_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2931ddd6b3a4_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2931ddd6b3a4_53.response = .yes :=
  triggered_iff check_2931ddd6b3a4_53 e
example : tests check_2931ddd6b3a4_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十八条（节选）　审判机关、检察机关和司法行政部门辅警的招聘、使用、保障、管理和监督，参照本条例有关规定执行，具体职责和权利、义务由自治区高级人民法院、人民检察院和司法行政部门依据本条例确定的原则另行规定。
事项与原文指定办理方
-/
def check_9287342dd5f6_48 : Rule :=
  ⟨"审判机关、检察机关和司法行政部门辅警的招聘、使用、保障、管理和监督，参照本条例有关规定执行，具体职责和权利、义务", "由自治区高级人民法院、人民检察院和司法行政部门依据本条例确定的原则另行规定", .assignment⟩
theorem rule_9287342dd5f6_48 (e : Evidence) :
    applyRule check_9287342dd5f6_48 e = result check_9287342dd5f6_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9287342dd5f6_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9287342dd5f6_48.response = .yes :=
  triggered_iff check_9287342dd5f6_48 e
example : tests check_9287342dd5f6_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十九条（节选）　本条例规定的行政处罚除第三十三条外，由县级以上边境管理机构、出入境边防检查机关作出决定；
事项与原文指定办理方
-/
def check_a83d2f297a4a_39 : Rule :=
  ⟨"本条例规定的行政处罚除第三十三条外，", "由县级以上边境管理机构、出入境边防检查机关作出决定", .assignment⟩
theorem rule_a83d2f297a4a_39 (e : Evidence) :
    applyRule check_a83d2f297a4a_39 e = result check_a83d2f297a4a_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a83d2f297a4a_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a83d2f297a4a_39.response = .yes :=
  triggered_iff check_a83d2f297a4a_39 e
example : tests check_a83d2f297a4a_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第五条（节选）　铁路安全监督管理工作由国务院铁路行业监督管理部门设立的铁路监督管理机构（以下统称铁路监管部门）负责。
事项与原文指定办理方
-/
def check_4dbc59060259_5 : Rule :=
  ⟨"铁路安全监督管理工作", "由国务院铁路行业监督管理部门设立的铁路监督管理机构（以下统称铁路监管部门）负责", .assignment⟩
theorem rule_4dbc59060259_5 (e : Evidence) :
    applyRule check_4dbc59060259_5 e = result check_4dbc59060259_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4dbc59060259_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4dbc59060259_5.response = .yes :=
  triggered_iff check_4dbc59060259_5 e
example : tests check_4dbc59060259_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
