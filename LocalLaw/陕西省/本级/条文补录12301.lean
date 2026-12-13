import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二条（节选）　在本省行政区域内从事产品生产、销售（含安装、修理）活动的，必须遵守本条例。
触发事实下的义务记录
-/
def check_e3da6f85d14c_2 : Rule :=
  ⟨"在本省行政区域内从事产品生产、销售（含安装、修理）活动的", "", "遵守本条例", .condition, .duty⟩
theorem rule_e3da6f85d14c_2 (e : Evidence) :
    review check_e3da6f85d14c_2 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_e3da6f85d14c_2.condition = .yes ∧
      e.sameSubject check_e3da6f85d14c_2.subject = .yes ∧ stageFact check_e3da6f85d14c_2 e = .yes ∧
      e.occurrence check_e3da6f85d14c_2.action = .yes :=
  positive_iff check_e3da6f85d14c_2 e
example : tests check_e3da6f85d14c_2 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第十九条（节选）　属于生产、供货方责任的，销售者可以依法追偿。
触发事实下的可选路径记录
-/
def check_e3da6f85d14c_19 : Rule :=
  ⟨"属于生产、供货方责任的", "销售者", "依法追偿", .condition, .option⟩
theorem rule_e3da6f85d14c_19 (e : Evidence) :
    review check_e3da6f85d14c_19 e = .selected ↔ e.scope = .yes ∧ e.facts check_e3da6f85d14c_19.condition = .yes ∧
      e.sameSubject check_e3da6f85d14c_19.subject = .yes ∧ stageFact check_e3da6f85d14c_19 e = .yes ∧
      e.occurrence check_e3da6f85d14c_19.action = .yes :=
  positive_iff check_e3da6f85d14c_19 e
example : tests check_e3da6f85d14c_19 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十八条（节选）　列入工资支付重点监察的用人单位,在六个月内未再拖欠劳动者工资的,应当解除重点监察,同时向社会公示。
触发事实下的义务记录
-/
def check_0abbfd823baa_28 : Rule :=
  ⟨"列入工资支付重点监察的用人单位,在六个月内未再拖欠劳动者工资的", "", "解除重点监察,同时向社会公示", .condition, .duty⟩
theorem rule_0abbfd823baa_28 (e : Evidence) :
    review check_0abbfd823baa_28 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0abbfd823baa_28.condition = .yes ∧
      e.sameSubject check_0abbfd823baa_28.subject = .yes ∧ stageFact check_0abbfd823baa_28 e = .yes ∧
      e.occurrence check_0abbfd823baa_28.action = .yes :=
  positive_iff check_0abbfd823baa_28 e
example : tests check_0abbfd823baa_28 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第十二条（节选）　进行工资集体协商时，协商双方可以聘请专业人士作为协商顾问。
办理场合下的可选路径记录
-/
def check_2ad3164c83ee_12 : Rule :=
  ⟨"进行工资集体协商时", "协商双方", "聘请专业人士作为协商顾问", .during, .option⟩
theorem rule_2ad3164c83ee_12 (e : Evidence) :
    review check_2ad3164c83ee_12 e = .selected ↔ e.scope = .yes ∧ e.facts check_2ad3164c83ee_12.condition = .yes ∧
      e.sameSubject check_2ad3164c83ee_12.subject = .yes ∧ stageFact check_2ad3164c83ee_12 e = .yes ∧
      e.occurrence check_2ad3164c83ee_12.action = .yes :=
  positive_iff check_2ad3164c83ee_12 e
example : tests check_2ad3164c83ee_12 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .selected, .otherStage] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第九条（节选）　不受理的，应当说明理由。
触发事实下的义务记录
-/
def check_b7a54b5d0b4a_9 : Rule :=
  ⟨"不受理的", "", "说明理由", .condition, .duty⟩
theorem rule_b7a54b5d0b4a_9 (e : Evidence) :
    review check_b7a54b5d0b4a_9 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_b7a54b5d0b4a_9.condition = .yes ∧
      e.sameSubject check_b7a54b5d0b4a_9.subject = .yes ∧ stageFact check_b7a54b5d0b4a_9 e = .yes ∧
      e.occurrence check_b7a54b5d0b4a_9.action = .yes :=
  positive_iff check_b7a54b5d0b4a_9 e
example : tests check_b7a54b5d0b4a_9 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二十七条（节选）　农村集体经济组织使用本集体经济组织所有的、未纳入生态保护红线的未利用地进行非农业建设的，应当由设区的市、县（市、区）人民政府批准。
触发事实下的义务记录
-/
def check_1882bff3fd14_27 : Rule :=
  ⟨"农村集体经济组织使用本集体经济组织所有的、未纳入生态保护红线的未利用地进行非农业建设的", "", "由设区的市、县（市、区）人民政府批准", .condition, .duty⟩
theorem rule_1882bff3fd14_27 (e : Evidence) :
    review check_1882bff3fd14_27 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1882bff3fd14_27.condition = .yes ∧
      e.sameSubject check_1882bff3fd14_27.subject = .yes ∧ stageFact check_1882bff3fd14_27 e = .yes ∧
      e.occurrence check_1882bff3fd14_27.action = .yes :=
  positive_iff check_1882bff3fd14_27 e
example : tests check_1882bff3fd14_27 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十九条（节选）　居民委员会成员连续任职满十五年，其中主任、副主任任职在三届以上，不再任职又无固定收入的，可以按照工作年限和贡献大小，给予生活补贴。
触发事实下的可选路径记录
-/
def check_2d59d7ef1b29_19 : Rule :=
  ⟨"居民委员会成员连续任职满十五年，其中主任、副主任任职在三届以上，不再任职又无固定收入的", "", "按照工作年限和贡献大小，给予生活补贴", .condition, .option⟩
theorem rule_2d59d7ef1b29_19 (e : Evidence) :
    review check_2d59d7ef1b29_19 e = .selected ↔ e.scope = .yes ∧ e.facts check_2d59d7ef1b29_19.condition = .yes ∧
      e.sameSubject check_2d59d7ef1b29_19.subject = .yes ∧ stageFact check_2d59d7ef1b29_19 e = .yes ∧
      e.occurrence check_2d59d7ef1b29_19.action = .yes :=
  positive_iff check_2d59d7ef1b29_19 e
example : tests check_2d59d7ef1b29_19 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第二十九条（节选）　民用建筑工程交付使用前，建设单位应当向建筑所有权人、使用权人或者运行管理单位提供建筑节能和绿色建筑关键技术指标，相关设施设备、材料的品牌、型号以及维护、保修等信息。
前置时点下的义务记录
-/
def check_60dc079f50f2_29 : Rule :=
  ⟨"民用建筑工程交付使用前", "建设单位", "向建筑所有权人、使用权人或者运行管理单位提供建筑节能和绿色建筑关键技术指标，相关设施设备、材料的品牌、型号以及维护、保修等信息", .before, .duty⟩
theorem rule_60dc079f50f2_29 (e : Evidence) :
    review check_60dc079f50f2_29 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_60dc079f50f2_29.condition = .yes ∧
      e.sameSubject check_60dc079f50f2_29.subject = .yes ∧ stageFact check_60dc079f50f2_29 e = .yes ∧
      e.occurrence check_60dc079f50f2_29.action = .yes :=
  positive_iff check_60dc079f50f2_29 e
example : tests check_60dc079f50f2_29 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十八条（节选）　在二十五度以上陡坡地种植经济林的，应当在县级以上自然资源、农业农村、林业、水利等行政主管部门指导下，科学选择树种，配套布设生态林，合理确定规模，采取修建截水沟、蓄水池、排水沟、等高植物带、边坡种草、水平阶或者垄沟种植法等水土保持措施，防止造成水土流失。
触发事实下的义务记录
-/
def check_882d21ad74e2_18 : Rule :=
  ⟨"在二十五度以上陡坡地种植经济林的", "", "在县级以上自然资源、农业农村、林业、水利等行政主管部门指导下，科学选择树种，配套布设生态林，合理确定规模，采取修建截水沟、蓄水池、排水沟、等高植物带、边坡种草、水平阶或者垄沟种植法等水土保持措施，防止造成水土流失", .condition, .duty⟩
theorem rule_882d21ad74e2_18 (e : Evidence) :
    review check_882d21ad74e2_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_882d21ad74e2_18.condition = .yes ∧
      e.sameSubject check_882d21ad74e2_18.subject = .yes ∧ stageFact check_882d21ad74e2_18 e = .yes ∧
      e.occurrence check_882d21ad74e2_18.action = .yes :=
  positive_iff check_882d21ad74e2_18 e
example : tests check_882d21ad74e2_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第四十五条（节选）　不如实向计量监督检查执法人员提供有关资料，致使违法所得难以计算的，其违法所得可以按照查处当日的违法经营所得与营业天数的乘积计算。
触发事实下的可选路径记录
-/
def check_8f2b8b2069c3_45 : Rule :=
  ⟨"不如实向计量监督检查执法人员提供有关资料，致使违法所得难以计算的", "其违法所得", "按照查处当日的违法经营所得与营业天数的乘积计算", .condition, .option⟩
theorem rule_8f2b8b2069c3_45 (e : Evidence) :
    review check_8f2b8b2069c3_45 e = .selected ↔ e.scope = .yes ∧ e.facts check_8f2b8b2069c3_45.condition = .yes ∧
      e.sameSubject check_8f2b8b2069c3_45.subject = .yes ∧ stageFact check_8f2b8b2069c3_45 e = .yes ∧
      e.occurrence check_8f2b8b2069c3_45.action = .yes :=
  positive_iff check_8f2b8b2069c3_45 e
example : tests check_8f2b8b2069c3_45 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第九条（节选）　因设立风景名胜区对风景名胜区内的土地、森林等自然资源和房屋等财产的所有权人、使用权人造成损失的，应当依法给予补偿。
触发事实下的义务记录
-/
def check_d47ff023e80b_9 : Rule :=
  ⟨"因设立风景名胜区对风景名胜区内的土地、森林等自然资源和房屋等财产的所有权人、使用权人造成损失的", "", "依法给予补偿", .condition, .duty⟩
theorem rule_d47ff023e80b_9 (e : Evidence) :
    review check_d47ff023e80b_9 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d47ff023e80b_9.condition = .yes ∧
      e.sameSubject check_d47ff023e80b_9.subject = .yes ∧ stageFact check_d47ff023e80b_9 e = .yes ∧
      e.occurrence check_d47ff023e80b_9.action = .yes :=
  positive_iff check_d47ff023e80b_9 e
example : tests check_d47ff023e80b_9 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
