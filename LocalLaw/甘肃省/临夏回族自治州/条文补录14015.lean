import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第五条（节选）　县（市）人民政府住房和城乡建设行政主管部门根据供热专项规划制定供热工程建设计划并组织实施。
指定主体实际经办的核对
-/
def check_81004d15fdac_5 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设行政主管部门", "县（市）人民政府住房和城乡建设行政主管部门", "根据供热专项规划制定供热工程建设计划并组织实施", .routine⟩
theorem rule_81004d15fdac_5 (e : Evidence) :
    completed check_81004d15fdac_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_81004d15fdac_5.scope = .yes ∧
    e.identity check_81004d15fdac_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81004d15fdac_5.office check_81004d15fdac_5.task = .yes ∧
    e.recorded check_81004d15fdac_5.office check_81004d15fdac_5.task = .yes ∧ routeCheck check_81004d15fdac_5.route e = .yes :=
  completed_iff check_81004d15fdac_5 e
example : tests check_81004d15fdac_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十三条（节选）　合同文本由自治州人民政府住房和城乡建设行政主管部门会同市场监督管理行政主管部门监制。
指定主体共同办理的核对
-/
def check_81004d15fdac_13 : Rule :=
  ⟨"合同文本由", "自治州人民政府住房和城乡建设行政主管部门", "会同市场监督管理行政主管部门监制", .coordination⟩
theorem rule_81004d15fdac_13 (e : Evidence) :
    completed check_81004d15fdac_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_81004d15fdac_13.scope = .yes ∧
    e.identity check_81004d15fdac_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81004d15fdac_13.office check_81004d15fdac_13.task = .yes ∧
    e.recorded check_81004d15fdac_13.office check_81004d15fdac_13.task = .yes ∧ routeCheck check_81004d15fdac_13.route e = .yes :=
  completed_iff check_81004d15fdac_13 e
example : tests check_81004d15fdac_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十五条（节选）　处置费用由供热单位承担。
指定主体实际经办的核对
-/
def check_81004d15fdac_25 : Rule :=
  ⟨"处置费用由", "供热单位", "承担", .routine⟩
theorem rule_81004d15fdac_25 (e : Evidence) :
    completed check_81004d15fdac_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_81004d15fdac_25.scope = .yes ∧
    e.identity check_81004d15fdac_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81004d15fdac_25.office check_81004d15fdac_25.task = .yes ∧
    e.recorded check_81004d15fdac_25.office check_81004d15fdac_25.task = .yes ∧ routeCheck check_81004d15fdac_25.route e = .yes :=
  completed_iff check_81004d15fdac_25 e
example : tests check_81004d15fdac_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十七条（节选）　热计量表由供热单位负责维修更换。
指定主体实际经办的核对
-/
def check_81004d15fdac_27 : Rule :=
  ⟨"热计量表由", "供热单位", "负责维修更换", .routine⟩
theorem rule_81004d15fdac_27 (e : Evidence) :
    completed check_81004d15fdac_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_81004d15fdac_27.scope = .yes ∧
    e.identity check_81004d15fdac_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81004d15fdac_27.office check_81004d15fdac_27.task = .yes ∧
    e.recorded check_81004d15fdac_27.office check_81004d15fdac_27.task = .yes ∧ routeCheck check_81004d15fdac_27.route e = .yes :=
  completed_iff check_81004d15fdac_27 e
example : tests check_81004d15fdac_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第三十四条（节选）　自治州人民政府根据具体情况和实际需要，制定本条例的实施办法。
指定主体实际经办的核对
-/
def check_81004d15fdac_34 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "根据具体情况和实际需要，制定本条例的实施办法", .routine⟩
theorem rule_81004d15fdac_34 (e : Evidence) :
    completed check_81004d15fdac_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_81004d15fdac_34.scope = .yes ∧
    e.identity check_81004d15fdac_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_81004d15fdac_34.office check_81004d15fdac_34.task = .yes ∧
    e.recorded check_81004d15fdac_34.office check_81004d15fdac_34.task = .yes ∧ routeCheck check_81004d15fdac_34.route e = .yes :=
  completed_iff check_81004d15fdac_34 e
example : tests check_81004d15fdac_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第十四条（节选）　一般管理区内的乡（镇）人民政府负责本行政区域内的养犬管理工作。
指定主体实际经办的核对
-/
def check_3ff74e0b5e16_14 : Rule :=
  ⟨"一般管理区内的乡（镇）人民政府", "一般管理区内的乡（镇）人民政府", "负责本行政区域内的养犬管理工作", .routine⟩
theorem rule_3ff74e0b5e16_14 (e : Evidence) :
    completed check_3ff74e0b5e16_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_3ff74e0b5e16_14.scope = .yes ∧
    e.identity check_3ff74e0b5e16_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3ff74e0b5e16_14.office check_3ff74e0b5e16_14.task = .yes ∧
    e.recorded check_3ff74e0b5e16_14.office check_3ff74e0b5e16_14.task = .yes ∧ routeCheck check_3ff74e0b5e16_14.route e = .yes :=
  completed_iff check_3ff74e0b5e16_14 e
example : tests check_3ff74e0b5e16_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第十五条（节选）　古树名木保护管理标牌由自治州人民政府统一制作和编号，标明古树名木的中文名称、拉丁学名、科属、树龄、保护级别、编号、管护责任单位或者个人、挂牌认定单位、认定时间和二维码等内容。
指定主体实际经办的核对
-/
def check_c4951651c347_15 : Rule :=
  ⟨"古树名木保护管理标牌由", "自治州人民政府", "统一制作和编号，标明古树名木的中文名称、拉丁学名、科属、树龄、保护级别、编号、管护责任单位或者个人、挂牌认定单位、认定时间和二维码等内容", .routine⟩
theorem rule_c4951651c347_15 (e : Evidence) :
    completed check_c4951651c347_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4951651c347_15.scope = .yes ∧
    e.identity check_c4951651c347_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4951651c347_15.office check_c4951651c347_15.task = .yes ∧
    e.recorded check_c4951651c347_15.office check_c4951651c347_15.task = .yes ∧ routeCheck check_c4951651c347_15.route e = .yes :=
  completed_iff check_c4951651c347_15 e
example : tests check_c4951651c347_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十二条（节选）　因保护古树名木对有关单位或者个人造成财产损失的,由县（市）人民政府给予补偿。
指定主体实际经办的核对
-/
def check_c4951651c347_22 : Rule :=
  ⟨"因保护古树名木对有关单位或者个人造成财产损失的,由", "县（市）人民政府", "给予补偿", .routine⟩
theorem rule_c4951651c347_22 (e : Evidence) :
    completed check_c4951651c347_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4951651c347_22.scope = .yes ∧
    e.identity check_c4951651c347_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4951651c347_22.office check_c4951651c347_22.task = .yes ∧
    e.recorded check_c4951651c347_22.office check_c4951651c347_22.task = .yes ∧ routeCheck check_c4951651c347_22.route e = .yes :=
  completed_iff check_c4951651c347_22 e
example : tests check_c4951651c347_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第六条（节选）　县（市）人民政府城市管理主管部门负责公共停车场（库）、专用停车场（库）、临时停车场和城市道路外公共区域停车秩序的日常管理等工作。
指定主体实际经办的核对
-/
def check_2801b7164ddf_6 : Rule :=
  ⟨"县（市）人民政府城市管理主管部门", "县（市）人民政府城市管理主管部门", "负责公共停车场（库）、专用停车场（库）、临时停车场和城市道路外公共区域停车秩序的日常管理等工作", .routine⟩
theorem rule_2801b7164ddf_6 (e : Evidence) :
    completed check_2801b7164ddf_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_2801b7164ddf_6.scope = .yes ∧
    e.identity check_2801b7164ddf_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2801b7164ddf_6.office check_2801b7164ddf_6.task = .yes ∧
    e.recorded check_2801b7164ddf_6.office check_2801b7164ddf_6.task = .yes ∧ routeCheck check_2801b7164ddf_6.route e = .yes :=
  completed_iff check_2801b7164ddf_6 e
example : tests check_2801b7164ddf_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十二条（节选）　利用业主共有场地设置停车泊位用于经营的，由业主依法共同决定管理方式和经营单位。
指定主体实际经办的核对
-/
def check_2801b7164ddf_22 : Rule :=
  ⟨"利用业主共有场地设置停车泊位用于经营的，由", "业主", "依法共同决定管理方式和经营单位", .routine⟩
theorem rule_2801b7164ddf_22 (e : Evidence) :
    completed check_2801b7164ddf_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_2801b7164ddf_22.scope = .yes ∧
    e.identity check_2801b7164ddf_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2801b7164ddf_22.office check_2801b7164ddf_22.task = .yes ∧
    e.recorded check_2801b7164ddf_22.office check_2801b7164ddf_22.task = .yes ∧ routeCheck check_2801b7164ddf_22.route e = .yes :=
  completed_iff check_2801b7164ddf_22 e
example : tests check_2801b7164ddf_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三条（节选）　黄河文化保护传承弘扬实行政府负责、部门协作、区域协同、社会参与的工作机制，遵循保护优先、分类施策、合理利用、创新发展的方针。
指定主体实际经办的核对
-/
def check_0ad06c494d1c_3 : Rule :=
  ⟨"黄河文化保护传承弘扬实行政府", "黄河文化保护传承弘扬实行政府", "负责、部门协作、区域协同、社会参与的工作机制，遵循保护优先、分类施策、合理利用、创新发展的方针", .routine⟩
theorem rule_0ad06c494d1c_3 (e : Evidence) :
    completed check_0ad06c494d1c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_3.scope = .yes ∧
    e.identity check_0ad06c494d1c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_3.office check_0ad06c494d1c_3.task = .yes ∧
    e.recorded check_0ad06c494d1c_3.office check_0ad06c494d1c_3.task = .yes ∧ routeCheck check_0ad06c494d1c_3.route e = .yes :=
  completed_iff check_0ad06c494d1c_3 e
example : tests check_0ad06c494d1c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第五条（节选）　自治州、县（市）人民政府文化和旅游主管部门负责黄河文化保护传承弘扬工作的组织实施和监督管理。
指定主体实际经办的核对
-/
def check_0ad06c494d1c_5 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门", "自治州、县（市）人民政府文化和旅游主管部门", "负责黄河文化保护传承弘扬工作的组织实施和监督管理", .routine⟩
theorem rule_0ad06c494d1c_5 (e : Evidence) :
    completed check_0ad06c494d1c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_5.scope = .yes ∧
    e.identity check_0ad06c494d1c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_5.office check_0ad06c494d1c_5.task = .yes ∧
    e.recorded check_0ad06c494d1c_5.office check_0ad06c494d1c_5.task = .yes ∧ routeCheck check_0ad06c494d1c_5.route e = .yes :=
  completed_iff check_0ad06c494d1c_5 e
example : tests check_0ad06c494d1c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十条（节选）　鼓励档案馆、博物馆、纪念馆、文化馆、美术馆、图书馆、科技馆等单位对关于黄河文化的重要档案、文献、手稿、声像资料和实物等依法进行征集、收购、交换。
指定主体实际经办的核对
-/
def check_0ad06c494d1c_20 : Rule :=
  ⟨"鼓励档案馆、博物馆、纪念馆、文化馆、美术馆、图书馆、科技馆等单位", "鼓励档案馆、博物馆、纪念馆、文化馆、美术馆、图书馆、科技馆等单位", "对关于黄河文化的重要档案、文献、手稿、声像资料和实物等依法进行征集、收购、交换", .routine⟩
theorem rule_0ad06c494d1c_20 (e : Evidence) :
    completed check_0ad06c494d1c_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_20.scope = .yes ∧
    e.identity check_0ad06c494d1c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_20.office check_0ad06c494d1c_20.task = .yes ∧
    e.recorded check_0ad06c494d1c_20.office check_0ad06c494d1c_20.task = .yes ∧ routeCheck check_0ad06c494d1c_20.route e = .yes :=
  completed_iff check_0ad06c494d1c_20 e
example : tests check_0ad06c494d1c_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第二十九条（节选）　鼓励、支持公民、法人和其他组织在有效保护的基础上，合理利用黄河文化资源，挖掘黄河文化资源的文化价值和经济价值，打造具有黄河文化特色的旅游品牌和旅游精品线路。
指定主体实际经办的核对
-/
def check_0ad06c494d1c_29 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织", "鼓励、支持公民、法人和其他组织", "在有效保护的基础上，合理利用黄河文化资源，挖掘黄河文化资源的文化价值和经济价值，打造具有黄河文化特色的旅游品牌和旅游精品线路", .routine⟩
theorem rule_0ad06c494d1c_29 (e : Evidence) :
    completed check_0ad06c494d1c_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_29.scope = .yes ∧
    e.identity check_0ad06c494d1c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_29.office check_0ad06c494d1c_29.task = .yes ∧
    e.recorded check_0ad06c494d1c_29.office check_0ad06c494d1c_29.task = .yes ∧ routeCheck check_0ad06c494d1c_29.route e = .yes :=
  completed_iff check_0ad06c494d1c_29 e
example : tests check_0ad06c494d1c_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十一条（节选）　鼓励和支持公民、法人和其他组织依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品。
指定主体实际经办的核对
-/
def check_0ad06c494d1c_31 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织", "鼓励和支持公民、法人和其他组织", "依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品", .routine⟩
theorem rule_0ad06c494d1c_31 (e : Evidence) :
    completed check_0ad06c494d1c_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_31.scope = .yes ∧
    e.identity check_0ad06c494d1c_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_31.office check_0ad06c494d1c_31.task = .yes ∧
    e.recorded check_0ad06c494d1c_31.office check_0ad06c494d1c_31.task = .yes ∧ routeCheck check_0ad06c494d1c_31.route e = .yes :=
  completed_iff check_0ad06c494d1c_31 e
example : tests check_0ad06c494d1c_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十五条（节选）　自治州人民政府与三市（州）人民政府共同建立黄河文化保护联席会议制度，围绕黄河文化保护传承和创新发展开展合作，协调解决黄河文化保护传承弘扬相关重大事项。
指定主体共同办理的核对
-/
def check_0ad06c494d1c_35 : Rule :=
  ⟨"自治州人民政府与三市（州）人民政府", "自治州人民政府与三市（州）人民政府", "共同建立黄河文化保护联席会议制度，围绕黄河文化保护传承和创新发展开展合作，协调解决黄河文化保护传承弘扬相关重大事项", .coordination⟩
theorem rule_0ad06c494d1c_35 (e : Evidence) :
    completed check_0ad06c494d1c_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_35.scope = .yes ∧
    e.identity check_0ad06c494d1c_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_35.office check_0ad06c494d1c_35.task = .yes ∧
    e.recorded check_0ad06c494d1c_35.office check_0ad06c494d1c_35.task = .yes ∧ routeCheck check_0ad06c494d1c_35.route e = .yes :=
  completed_iff check_0ad06c494d1c_35 e
example : tests check_0ad06c494d1c_35 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十七条（节选）　自治州人民政府有关部门会同三市（州）人民政府有关部门建立健全黄河文化信息共享系统，推进黄河文化资源基础数据产生、整合，推动黄河文化信息资源数据共享、开发利用、数字化展示。
指定主体共同办理的核对
-/
def check_0ad06c494d1c_37 : Rule :=
  ⟨"自治州人民政府有关部门", "自治州人民政府有关部门", "会同三市（州）人民政府有关部门建立健全黄河文化信息共享系统，推进黄河文化资源基础数据产生、整合，推动黄河文化信息资源数据共享、开发利用、数字化展示", .coordination⟩
theorem rule_0ad06c494d1c_37 (e : Evidence) :
    completed check_0ad06c494d1c_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_37.scope = .yes ∧
    e.identity check_0ad06c494d1c_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_37.office check_0ad06c494d1c_37.task = .yes ∧
    e.recorded check_0ad06c494d1c_37.office check_0ad06c494d1c_37.task = .yes ∧ routeCheck check_0ad06c494d1c_37.route e = .yes :=
  completed_iff check_0ad06c494d1c_37 e
example : tests check_0ad06c494d1c_37 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十八条（节选）　自治州人民政府会同三市（州）人民政府加强对黄河水利遗产、红色文化遗产、工业遗产和长城遗址、丝路古道等线性、带状文化遗产的协同保护，推进遗产廊道、文化旅游线路、文化景观等的协同建设，提升黄河干流沿线整体文化风貌。
指定主体共同办理的核对
-/
def check_0ad06c494d1c_38 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "会同三市（州）人民政府加强对黄河水利遗产、红色文化遗产、工业遗产和长城遗址、丝路古道等线性、带状文化遗产的协同保护，推进遗产廊道、文化旅游线路、文化景观等的协同建设，提升黄河干流沿线整体文化风貌", .coordination⟩
theorem rule_0ad06c494d1c_38 (e : Evidence) :
    completed check_0ad06c494d1c_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_38.scope = .yes ∧
    e.identity check_0ad06c494d1c_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_38.office check_0ad06c494d1c_38.task = .yes ∧
    e.recorded check_0ad06c494d1c_38.office check_0ad06c494d1c_38.task = .yes ∧ routeCheck check_0ad06c494d1c_38.route e = .yes :=
  completed_iff check_0ad06c494d1c_38 e
example : tests check_0ad06c494d1c_38 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十九条（节选）　自治州人民政府有关部门会同三市（州）人民政府有关部门共同培育壮大与黄河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等文化产业，共同推动形成优势互补、特色鲜明的黄河文化产业体系。
指定主体共同办理的核对
-/
def check_0ad06c494d1c_39 : Rule :=
  ⟨"自治州人民政府有关部门", "自治州人民政府有关部门", "会同三市（州）人民政府有关部门共同培育壮大与黄河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等文化产业，共同推动形成优势互补、特色鲜明的黄河文化产业体系", .coordination⟩
theorem rule_0ad06c494d1c_39 (e : Evidence) :
    completed check_0ad06c494d1c_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_39.scope = .yes ∧
    e.identity check_0ad06c494d1c_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_39.office check_0ad06c494d1c_39.task = .yes ∧
    e.recorded check_0ad06c494d1c_39.office check_0ad06c494d1c_39.task = .yes ∧ routeCheck check_0ad06c494d1c_39.route e = .yes :=
  completed_iff check_0ad06c494d1c_39 e
example : tests check_0ad06c494d1c_39 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十条（节选）　自治州人民政府会同三市（州）人民政府建立健全旅游协同发展机制，采取沿黄旅游一卡通、门票互认等方式，共同开发以黄河文化为主题的精品旅游线路，联动推出红色研学、生态体验、非遗展示等主题产品，推动资源共享、客源互送、市场互促。
指定主体共同办理的核对
-/
def check_0ad06c494d1c_40 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "会同三市（州）人民政府建立健全旅游协同发展机制，采取沿黄旅游一卡通、门票互认等方式，共同开发以黄河文化为主题的精品旅游线路，联动推出红色研学、生态体验、非遗展示等主题产品，推动资源共享、客源互送、市场互促", .coordination⟩
theorem rule_0ad06c494d1c_40 (e : Evidence) :
    completed check_0ad06c494d1c_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_0ad06c494d1c_40.scope = .yes ∧
    e.identity check_0ad06c494d1c_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0ad06c494d1c_40.office check_0ad06c494d1c_40.task = .yes ∧
    e.recorded check_0ad06c494d1c_40.office check_0ad06c494d1c_40.task = .yes ∧ routeCheck check_0ad06c494d1c_40.route e = .yes :=
  completed_iff check_0ad06c494d1c_40 e
example : tests check_0ad06c494d1c_40 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
