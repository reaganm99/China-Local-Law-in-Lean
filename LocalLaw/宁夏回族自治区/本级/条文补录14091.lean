import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十八条（节选）　县级以上人民政府应当按照国家和自治区有关规定，指导规模以上粮食加工企业建立企业社会责任储备，并给予政策支持。
机构身份与应办事项记录
-/
def check_35c773aaf66f_18 : Rule :=
  ⟨"县级以上人民政府", "按照国家和自治区有关规定，指导规模以上粮食加工企业建立企业社会责任储备，并给予政策支持", .duty⟩
theorem rule_35c773aaf66f_18 (e : Evidence) :
    review check_35c773aaf66f_18 e = finding check_35c773aaf66f_18.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_18.office check_35c773aaf66f_18.remit = .yes :=
  seen_iff check_35c773aaf66f_18 e
example : tests check_35c773aaf66f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十条（节选）　县级以上人民政府粮食和储备主管部门应当加强粮食收购管理和服务，规范粮食收购活动，鼓励和引导多元市场主体开展粮食收购，维护粮食流通市场秩序。
机构身份与应办事项记录
-/
def check_35c773aaf66f_20 : Rule :=
  ⟨"县级以上人民政府粮食和储备主管部门", "加强粮食收购管理和服务，规范粮食收购活动，鼓励和引导多元市场主体开展粮食收购，维护粮食流通市场秩序", .duty⟩
theorem rule_35c773aaf66f_20 (e : Evidence) :
    review check_35c773aaf66f_20 e = finding check_35c773aaf66f_20.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_20.office check_35c773aaf66f_20.remit = .yes :=
  seen_iff check_35c773aaf66f_20 e
example : tests check_35c773aaf66f_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十一条（节选）　县级以上人民政府应当加强对粮食仓储、物流等粮食流通基础设施的建设和保护，组织建设与本行政区域粮食收储规模和保障供应要求相匹配的布局合理、功能齐全的粮食流通基础设施，并引导社会资本投入粮食流通基础设施建设。
机构身份与应办事项记录
-/
def check_35c773aaf66f_21 : Rule :=
  ⟨"县级以上人民政府", "加强对粮食仓储、物流等粮食流通基础设施的建设和保护，组织建设与本行政区域粮食收储规模和保障供应要求相匹配的布局合理、功能齐全的粮食流通基础设施，并引导社会资本投入粮食流通基础设施建设", .duty⟩
theorem rule_35c773aaf66f_21 (e : Evidence) :
    review check_35c773aaf66f_21 e = finding check_35c773aaf66f_21.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_21.office check_35c773aaf66f_21.remit = .yes :=
  seen_iff check_35c773aaf66f_21 e
example : tests check_35c773aaf66f_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二十三条（节选）　县级以上人民政府应当立足本地资源优势，科学规划粮食产业发展，优化粮食产业结构和布局，推进粮食初加工和精深加工有效衔接，加强宁夏大米、杂粮等特色优质粮食的品牌培育和保护。
机构身份与应办事项记录
-/
def check_35c773aaf66f_23 : Rule :=
  ⟨"县级以上人民政府", "立足本地资源优势，科学规划粮食产业发展，优化粮食产业结构和布局，推进粮食初加工和精深加工有效衔接，加强宁夏大米、杂粮等特色优质粮食的品牌培育和保护", .duty⟩
theorem rule_35c773aaf66f_23 (e : Evidence) :
    review check_35c773aaf66f_23 e = finding check_35c773aaf66f_23.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_23.office check_35c773aaf66f_23.remit = .yes :=
  seen_iff check_35c773aaf66f_23 e
example : tests check_35c773aaf66f_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当加强粮食生产、储备、流通、加工、消费等环节的粮食节约工作，开展爱粮节粮宣传教育，提高全社会粮食安全意识。
机构身份与应办事项记录
-/
def check_35c773aaf66f_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强粮食生产、储备、流通、加工、消费等环节的粮食节约工作，开展爱粮节粮宣传教育，提高全社会粮食安全意识", .duty⟩
theorem rule_35c773aaf66f_30 (e : Evidence) :
    review check_35c773aaf66f_30 e = finding check_35c773aaf66f_30.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_30.office check_35c773aaf66f_30.remit = .yes :=
  seen_iff check_35c773aaf66f_30 e
example : tests check_35c773aaf66f_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第三十一条（节选）　餐饮服务经营者应当主动对消费者进行防止食品浪费提示提醒，在醒目位置设置或者张贴反食品浪费标识，或者由服务人员提醒消费者按需适量点餐，并提供打包服务。
机构身份与应办事项记录
-/
def check_35c773aaf66f_31 : Rule :=
  ⟨"餐饮服务经营者", "主动对消费者进行防止食品浪费提示提醒，在醒目位置设置或者张贴反食品浪费标识，或者由服务人员提醒消费者按需适量点餐，并提供打包服务", .duty⟩
theorem rule_35c773aaf66f_31 (e : Evidence) :
    review check_35c773aaf66f_31 e = finding check_35c773aaf66f_31.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_31.office check_35c773aaf66f_31.remit = .yes :=
  seen_iff check_35c773aaf66f_31 e
example : tests check_35c773aaf66f_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第三十二条（节选）　县级以上人民政府发展改革、农业农村、粮食和储备、自然资源、水行政、生态环境、市场监督管理、工业和信息化等有关部门应当依照职责对粮食生产、储备、流通、加工等实施监督检查，建立健全监督管理协调机制和信息共享机制，加强协同配合。
机构身份与应办事项记录
-/
def check_35c773aaf66f_32 : Rule :=
  ⟨"县级以上人民政府发展改革、农业农村、粮食和储备、自然资源、水行政、生态环境、市场监督管理、工业和信息化等有关部门", "依照职责对粮食生产、储备、流通、加工等实施监督检查，建立健全监督管理协调机制和信息共享机制，加强协同配合", .duty⟩
theorem rule_35c773aaf66f_32 (e : Evidence) :
    review check_35c773aaf66f_32 e = finding check_35c773aaf66f_32.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_32.office check_35c773aaf66f_32.remit = .yes :=
  seen_iff check_35c773aaf66f_32 e
example : tests check_35c773aaf66f_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第六条（节选）　县级以上人民政府及其有关部门应当加强精神卫生宣传教育，引导公众关注心理健康，普及心理健康和精神卫生常识，提升全社会对精神卫生的认知水平，预防精神障碍的发生。
机构身份与应办事项记录
-/
def check_375cf2a653a3_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强精神卫生宣传教育，引导公众关注心理健康，普及心理健康和精神卫生常识，提升全社会对精神卫生的认知水平，预防精神障碍的发生", .duty⟩
theorem rule_375cf2a653a3_6 (e : Evidence) :
    review check_375cf2a653a3_6 e = finding check_375cf2a653a3_6.role true ↔ e.sameCase = true ∧
    e.identity check_375cf2a653a3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_375cf2a653a3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_375cf2a653a3_6.office check_375cf2a653a3_6.remit = .yes :=
  seen_iff check_375cf2a653a3_6 e
example : tests check_375cf2a653a3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第七条（节选）　县级以上人民政府应当完善社会心理服务体系，加强心理健康促进和精神障碍预防能力建设。
机构身份与应办事项记录
-/
def check_375cf2a653a3_7 : Rule :=
  ⟨"县级以上人民政府", "完善社会心理服务体系，加强心理健康促进和精神障碍预防能力建设", .duty⟩
theorem rule_375cf2a653a3_7 (e : Evidence) :
    review check_375cf2a653a3_7 e = finding check_375cf2a653a3_7.role true ↔ e.sameCase = true ∧
    e.identity check_375cf2a653a3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_375cf2a653a3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_375cf2a653a3_7.office check_375cf2a653a3_7.remit = .yes :=
  seen_iff check_375cf2a653a3_7 e
example : tests check_375cf2a653a3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十二条（节选）　用人单位应当创造有益于职工身心健康的工作环境，关注职工的心理健康。
机构身份与应办事项记录
-/
def check_375cf2a653a3_12 : Rule :=
  ⟨"用人单位", "创造有益于职工身心健康的工作环境，关注职工的心理健康", .duty⟩
theorem rule_375cf2a653a3_12 (e : Evidence) :
    review check_375cf2a653a3_12 e = finding check_375cf2a653a3_12.role true ↔ e.sameCase = true ∧
    e.identity check_375cf2a653a3_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_375cf2a653a3_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_375cf2a653a3_12.office check_375cf2a653a3_12.remit = .yes :=
  seen_iff check_375cf2a653a3_12 e
example : tests check_375cf2a653a3_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十四条（节选）　心理咨询行业组织应当加强行业自律，建立健全行业规范，提高心理咨询人员的职业道德素养和业务能力。
机构身份与应办事项记录
-/
def check_375cf2a653a3_14 : Rule :=
  ⟨"心理咨询行业组织", "加强行业自律，建立健全行业规范，提高心理咨询人员的职业道德素养和业务能力", .duty⟩
theorem rule_375cf2a653a3_14 (e : Evidence) :
    review check_375cf2a653a3_14 e = finding check_375cf2a653a3_14.role true ↔ e.sameCase = true ∧
    e.identity check_375cf2a653a3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_375cf2a653a3_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_375cf2a653a3_14.office check_375cf2a653a3_14.remit = .yes :=
  seen_iff check_375cf2a653a3_14 e
example : tests check_375cf2a653a3_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第八条（节选）　县级以上人民政府统计机构和有关部门应当有计划地对统计人员进行培训，开展继续教育，提高统计人员的职业道德水平和统计业务工作水平。
机构身份与应办事项记录
-/
def check_08ed4e88bc27_8 : Rule :=
  ⟨"县级以上人民政府统计机构和有关部门", "有计划地对统计人员进行培训，开展继续教育，提高统计人员的职业道德水平和统计业务工作水平", .duty⟩
theorem rule_08ed4e88bc27_8 (e : Evidence) :
    review check_08ed4e88bc27_8 e = finding check_08ed4e88bc27_8.role true ↔ e.sameCase = true ∧
    e.identity check_08ed4e88bc27_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_08ed4e88bc27_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_08ed4e88bc27_8.office check_08ed4e88bc27_8.remit = .yes :=
  seen_iff check_08ed4e88bc27_8 e
example : tests check_08ed4e88bc27_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第四条（节选）　县级以上人民政府应当将绿色建筑发展工作纳入国民经济和社会发展规划，建立和完善绿色建筑发展工作机制和目标责任考核制度，推动绿色建筑发展。
机构身份与应办事项记录
-/
def check_91cf92da8b5d_4 : Rule :=
  ⟨"县级以上人民政府", "将绿色建筑发展工作纳入国民经济和社会发展规划，建立和完善绿色建筑发展工作机制和目标责任考核制度，推动绿色建筑发展", .duty⟩
theorem rule_91cf92da8b5d_4 (e : Evidence) :
    review check_91cf92da8b5d_4 e = finding check_91cf92da8b5d_4.role true ↔ e.sameCase = true ∧
    e.identity check_91cf92da8b5d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_91cf92da8b5d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_91cf92da8b5d_4.office check_91cf92da8b5d_4.remit = .yes :=
  seen_iff check_91cf92da8b5d_4 e
example : tests check_91cf92da8b5d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第五条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域内绿色建筑活动的监督管理工作。
机构身份与职责记录
-/
def check_91cf92da8b5d_5 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "本行政区域内绿色建筑活动的监督管理工作", .responsible⟩
theorem rule_91cf92da8b5d_5 (e : Evidence) :
    review check_91cf92da8b5d_5 e = finding check_91cf92da8b5d_5.role true ↔ e.sameCase = true ∧
    e.identity check_91cf92da8b5d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_91cf92da8b5d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_91cf92da8b5d_5.office check_91cf92da8b5d_5.remit = .yes :=
  seen_iff check_91cf92da8b5d_5 e
example : tests check_91cf92da8b5d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十四条（节选）　建设单位应当在建设项目施工现场公示绿色建筑等级和相关技术指标。
机构身份与应办事项记录
-/
def check_91cf92da8b5d_14 : Rule :=
  ⟨"建设单位", "在建设项目施工现场公示绿色建筑等级和相关技术指标", .duty⟩
theorem rule_91cf92da8b5d_14 (e : Evidence) :
    review check_91cf92da8b5d_14 e = finding check_91cf92da8b5d_14.role true ↔ e.sameCase = true ∧
    e.identity check_91cf92da8b5d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_91cf92da8b5d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_91cf92da8b5d_14.office check_91cf92da8b5d_14.remit = .yes :=
  seen_iff check_91cf92da8b5d_14 e
example : tests check_91cf92da8b5d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十五条（节选）　建设单位应当根据绿色建筑等级要求承担质量保证责任。
机构身份与应办事项记录
-/
def check_91cf92da8b5d_15 : Rule :=
  ⟨"建设单位", "根据绿色建筑等级要求承担质量保证责任", .duty⟩
theorem rule_91cf92da8b5d_15 (e : Evidence) :
    review check_91cf92da8b5d_15 e = finding check_91cf92da8b5d_15.role true ↔ e.sameCase = true ∧
    e.identity check_91cf92da8b5d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_91cf92da8b5d_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_91cf92da8b5d_15.office check_91cf92da8b5d_15.remit = .yes :=
  seen_iff check_91cf92da8b5d_15 e
example : tests check_91cf92da8b5d_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十二条（节选）　县级以上人民政府住房城乡建设主管部门应当对民用建筑运行能耗情况进行检查，检查结果依法公开。
机构身份与应办事项记录
-/
def check_91cf92da8b5d_22 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "对民用建筑运行能耗情况进行检查，检查结果依法公开", .duty⟩
theorem rule_91cf92da8b5d_22 (e : Evidence) :
    review check_91cf92da8b5d_22 e = finding check_91cf92da8b5d_22.role true ↔ e.sameCase = true ∧
    e.identity check_91cf92da8b5d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_91cf92da8b5d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_91cf92da8b5d_22.office check_91cf92da8b5d_22.remit = .yes :=
  seen_iff check_91cf92da8b5d_22 e
example : tests check_91cf92da8b5d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十三条（节选）　县级以上人民政府应当推动民用建筑绿色改造，编制改造计划，并组织实施。
机构身份与应办事项记录
-/
def check_91cf92da8b5d_23 : Rule :=
  ⟨"县级以上人民政府", "推动民用建筑绿色改造，编制改造计划，并组织实施", .duty⟩
theorem rule_91cf92da8b5d_23 (e : Evidence) :
    review check_91cf92da8b5d_23 e = finding check_91cf92da8b5d_23.role true ↔ e.sameCase = true ∧
    e.identity check_91cf92da8b5d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_91cf92da8b5d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_91cf92da8b5d_23.office check_91cf92da8b5d_23.remit = .yes :=
  seen_iff check_91cf92da8b5d_23 e
example : tests check_91cf92da8b5d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第五条（节选）　各级人民政府应当采取措施，健全保障老年人权益的各项工作制度，关心老年人的精神文化需求，实现老有所养、老有所医、老有所为、老有所学、老有所乐。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_5 : Rule :=
  ⟨"各级人民政府", "采取措施，健全保障老年人权益的各项工作制度，关心老年人的精神文化需求，实现老有所养、老有所医、老有所为、老有所学、老有所乐", .duty⟩
theorem rule_3a8c87355fcf_5 (e : Evidence) :
    review check_3a8c87355fcf_5 e = finding check_3a8c87355fcf_5.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_5.office check_3a8c87355fcf_5.remit = .yes :=
  seen_iff check_3a8c87355fcf_5 e
example : tests check_3a8c87355fcf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第六条（节选）　县级以上人民政府应当将老龄事业纳入国民经济和社会发展规划，制定老龄事业发展规划。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_6 : Rule :=
  ⟨"县级以上人民政府", "将老龄事业纳入国民经济和社会发展规划，制定老龄事业发展规划", .duty⟩
theorem rule_3a8c87355fcf_6 (e : Evidence) :
    review check_3a8c87355fcf_6 e = finding check_3a8c87355fcf_6.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_6.office check_3a8c87355fcf_6.remit = .yes :=
  seen_iff check_3a8c87355fcf_6 e
example : tests check_3a8c87355fcf_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第七条（节选）　县级以上人民政府负责老龄工作的机构，负责组织、协调、指导、督促有关部门做好老年人权益保障工作。
机构身份与职责记录
-/
def check_3a8c87355fcf_7 : Rule :=
  ⟨"县级以上人民政府", "老龄工作的机构，负责组织、协调、指导、督促有关部门做好老年人权益保障工作", .responsible⟩
theorem rule_3a8c87355fcf_7 (e : Evidence) :
    review check_3a8c87355fcf_7 e = finding check_3a8c87355fcf_7.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_7.office check_3a8c87355fcf_7.remit = .yes :=
  seen_iff check_3a8c87355fcf_7 e
example : tests check_3a8c87355fcf_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十二条（节选）　县级以上人民政府应当建立经济困难失能失智老年人护理补贴制度，对长期生活不能自理、经济困难的老年人，依据其失能失智等级给予护理补贴或者为其购买服务。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_22 : Rule :=
  ⟨"县级以上人民政府", "建立经济困难失能失智老年人护理补贴制度，对长期生活不能自理、经济困难的老年人，依据其失能失智等级给予护理补贴或者为其购买服务", .duty⟩
theorem rule_3a8c87355fcf_22 (e : Evidence) :
    review check_3a8c87355fcf_22 e = finding check_3a8c87355fcf_22.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_22.office check_3a8c87355fcf_22.remit = .yes :=
  seen_iff check_3a8c87355fcf_22 e
example : tests check_3a8c87355fcf_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十六条（节选）　各级人民政府应当将养老服务纳入基本公共服务体系，通过政府补贴、购买服务等方式，支持和规范社会力量参与养老服务。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_26 : Rule :=
  ⟨"各级人民政府", "将养老服务纳入基本公共服务体系，通过政府补贴、购买服务等方式，支持和规范社会力量参与养老服务", .duty⟩
theorem rule_3a8c87355fcf_26 (e : Evidence) :
    review check_3a8c87355fcf_26 e = finding check_3a8c87355fcf_26.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_26.office check_3a8c87355fcf_26.remit = .yes :=
  seen_iff check_3a8c87355fcf_26 e
example : tests check_3a8c87355fcf_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十七条（节选）　各级人民政府应当根据老年人口的分布状况，按照方便老年人的原则，为老年人设置交流、健身、休闲、娱乐等活动场所。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_27 : Rule :=
  ⟨"各级人民政府", "根据老年人口的分布状况，按照方便老年人的原则，为老年人设置交流、健身、休闲、娱乐等活动场所", .duty⟩
theorem rule_3a8c87355fcf_27 (e : Evidence) :
    review check_3a8c87355fcf_27 e = finding check_3a8c87355fcf_27.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_27.office check_3a8c87355fcf_27.remit = .yes :=
  seen_iff check_3a8c87355fcf_27 e
example : tests check_3a8c87355fcf_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第二十九条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会应当为老年人交流和心理服务提供场所，开展老年人心理健康关爱工作。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_29 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和村（居）民委员会", "为老年人交流和心理服务提供场所，开展老年人心理健康关爱工作", .duty⟩
theorem rule_3a8c87355fcf_29 (e : Evidence) :
    review check_3a8c87355fcf_29 e = finding check_3a8c87355fcf_29.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_29.office check_3a8c87355fcf_29.remit = .yes :=
  seen_iff check_3a8c87355fcf_29 e
example : tests check_3a8c87355fcf_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十条（节选）　各级人民政府应当培育、扶持和发展老年文化教育、体育健身、休闲旅游、健康养生、精神慰藉等老龄产业。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_30 : Rule :=
  ⟨"各级人民政府", "培育、扶持和发展老年文化教育、体育健身、休闲旅游、健康养生、精神慰藉等老龄产业", .duty⟩
theorem rule_3a8c87355fcf_30 (e : Evidence) :
    review check_3a8c87355fcf_30 e = finding check_3a8c87355fcf_30.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_30.office check_3a8c87355fcf_30.remit = .yes :=
  seen_iff check_3a8c87355fcf_30 e
example : tests check_3a8c87355fcf_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十二条（节选）　县级以上人民政府及有关部门应当根据经济社会发展状况和老年人的特殊需要，完善优待政策，提高优待水平。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_32 : Rule :=
  ⟨"县级以上人民政府及有关部门", "根据经济社会发展状况和老年人的特殊需要，完善优待政策，提高优待水平", .duty⟩
theorem rule_3a8c87355fcf_32 (e : Evidence) :
    review check_3a8c87355fcf_32 e = finding check_3a8c87355fcf_32.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_32.office check_3a8c87355fcf_32.remit = .yes :=
  seen_iff check_3a8c87355fcf_32 e
example : tests check_3a8c87355fcf_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十七条（节选）　县级以上人民政府应当统筹规划适宜老年人居住、出行、就医、养老的设施建设，通过政府和社会资本合作等模式，引导市场、社会、家庭、个人参与，推进老年宜居环境建设。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_37 : Rule :=
  ⟨"县级以上人民政府", "统筹规划适宜老年人居住、出行、就医、养老的设施建设，通过政府和社会资本合作等模式，引导市场、社会、家庭、个人参与，推进老年宜居环境建设", .duty⟩
theorem rule_3a8c87355fcf_37 (e : Evidence) :
    review check_3a8c87355fcf_37 e = finding check_3a8c87355fcf_37.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_37.office check_3a8c87355fcf_37.remit = .yes :=
  seen_iff check_3a8c87355fcf_37 e
example : tests check_3a8c87355fcf_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十八条（节选）　县级以上人民政府应当按照国家无障碍设施工程建设标准，加快推进公共场所坡（通）道、电梯、扶手、座椅等与老年人日常生活相关设施的无障碍改造，在公共场所明显位置设立无障碍标识，方便老年人出行。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_38 : Rule :=
  ⟨"县级以上人民政府", "按照国家无障碍设施工程建设标准，加快推进公共场所坡（通）道、电梯、扶手、座椅等与老年人日常生活相关设施的无障碍改造，在公共场所明显位置设立无障碍标识，方便老年人出行", .duty⟩
theorem rule_3a8c87355fcf_38 (e : Evidence) :
    review check_3a8c87355fcf_38 e = finding check_3a8c87355fcf_38.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_38.office check_3a8c87355fcf_38.remit = .yes :=
  seen_iff check_3a8c87355fcf_38 e
example : tests check_3a8c87355fcf_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十九条（节选）　县级以上人民政府应当对开发老年公寓、代际亲情社区和适合老年人生活功能的新型住宅给予相应政策扶持。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_39 : Rule :=
  ⟨"县级以上人民政府", "对开发老年公寓、代际亲情社区和适合老年人生活功能的新型住宅给予相应政策扶持", .duty⟩
theorem rule_3a8c87355fcf_39 (e : Evidence) :
    review check_3a8c87355fcf_39 e = finding check_3a8c87355fcf_39.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_39.office check_3a8c87355fcf_39.remit = .yes :=
  seen_iff check_3a8c87355fcf_39 e
example : tests check_3a8c87355fcf_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十条（节选）　各级人民政府应当鼓励和支持老年人社会组织开展有益于老年人身心健康的活动，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_40 : Rule :=
  ⟨"各级人民政府", "鼓励和支持老年人社会组织开展有益于老年人身心健康的活动，推动老年人自我管理、自我教育、自我服务，促进老年人参与社会发展", .duty⟩
theorem rule_3a8c87355fcf_40 (e : Evidence) :
    review check_3a8c87355fcf_40 e = finding check_3a8c87355fcf_40.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_40.office check_3a8c87355fcf_40.remit = .yes :=
  seen_iff check_3a8c87355fcf_40 e
example : tests check_3a8c87355fcf_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十二条（节选）　县级以上人民政府应当加大对老年教育的投入，将老年教育纳入终身教育体系，加强老年教育设施、师资力量、课程开发等方面建设，促进老年教育资源向城乡老年人公平开放。
机构身份与应办事项记录
-/
def check_3a8c87355fcf_42 : Rule :=
  ⟨"县级以上人民政府", "加大对老年教育的投入，将老年教育纳入终身教育体系，加强老年教育设施、师资力量、课程开发等方面建设，促进老年教育资源向城乡老年人公平开放", .duty⟩
theorem rule_3a8c87355fcf_42 (e : Evidence) :
    review check_3a8c87355fcf_42 e = finding check_3a8c87355fcf_42.role true ↔ e.sameCase = true ∧
    e.identity check_3a8c87355fcf_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a8c87355fcf_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a8c87355fcf_42.office check_3a8c87355fcf_42.remit = .yes :=
  seen_iff check_3a8c87355fcf_42 e
example : tests check_3a8c87355fcf_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第五条（节选）　县级以上人民政府应当将节水纳入国民经济和社会发展有关规划、年度计划，加强对节水工作的组织领导，完善并推动落实节水政策和保障措施，统筹研究和协调解决节水工作中的重大问题。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_5 : Rule :=
  ⟨"县级以上人民政府", "将节水纳入国民经济和社会发展有关规划、年度计划，加强对节水工作的组织领导，完善并推动落实节水政策和保障措施，统筹研究和协调解决节水工作中的重大问题", .duty⟩
theorem rule_fb7cbc8ec7c5_5 (e : Evidence) :
    review check_fb7cbc8ec7c5_5 e = finding check_fb7cbc8ec7c5_5.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_5.office check_fb7cbc8ec7c5_5.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_5 e
example : tests check_fb7cbc8ec7c5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第六条（节选）　县级以上人民政府水行政主管部门负责本行政区域节水工作，指导和组织推动节水型社会建设。
机构身份与职责记录
-/
def check_fb7cbc8ec7c5_6 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "本行政区域节水工作，指导和组织推动节水型社会建设", .responsible⟩
theorem rule_fb7cbc8ec7c5_6 (e : Evidence) :
    review check_fb7cbc8ec7c5_6 e = finding check_fb7cbc8ec7c5_6.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_6.office check_fb7cbc8ec7c5_6.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_6 e
example : tests check_fb7cbc8ec7c5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当推进节水技术创新体系建设，加强现代信息技术与节水技术、管理和产品的融合，促进节水科技成果转化应用，强化科技创新对促进节水的支撑作用。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "推进节水技术创新体系建设，加强现代信息技术与节水技术、管理和产品的融合，促进节水科技成果转化应用，强化科技创新对促进节水的支撑作用", .duty⟩
theorem rule_fb7cbc8ec7c5_7 (e : Evidence) :
    review check_fb7cbc8ec7c5_7 e = finding check_fb7cbc8ec7c5_7.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_7.office check_fb7cbc8ec7c5_7.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_7 e
example : tests check_fb7cbc8ec7c5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第八条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处应当组织开展多种形式的节水宣传教育和知识普及活动，提升全民节水意识和节水技能，促进形成自觉节水的社会共识和良好风尚。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处", "组织开展多种形式的节水宣传教育和知识普及活动，提升全民节水意识和节水技能，促进形成自觉节水的社会共识和良好风尚", .duty⟩
theorem rule_fb7cbc8ec7c5_8 (e : Evidence) :
    review check_fb7cbc8ec7c5_8 e = finding check_fb7cbc8ec7c5_8.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_8.office check_fb7cbc8ec7c5_8.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_8 e
example : tests check_fb7cbc8ec7c5_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十五条（节选）　用水单位应当在每年12月31日前报送本年度的用水情况和下一年度用水建议，并按照核定的年度用水计划用水。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_15 : Rule :=
  ⟨"用水单位", "在每年12月31日前报送本年度的用水情况和下一年度用水建议，并按照核定的年度用水计划用水", .duty⟩
theorem rule_fb7cbc8ec7c5_15 (e : Evidence) :
    review check_fb7cbc8ec7c5_15 e = finding check_fb7cbc8ec7c5_15.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_15.office check_fb7cbc8ec7c5_15.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_15 e
example : tests check_fb7cbc8ec7c5_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十条（节选）　用水单位不得擅自停止使用节水设施。
机构身份与禁止事项记录
-/
def check_fb7cbc8ec7c5_20 : Rule :=
  ⟨"用水单位", "擅自停止使用节水设施", .prohibition⟩
theorem rule_fb7cbc8ec7c5_20 (e : Evidence) :
    review check_fb7cbc8ec7c5_20 e = finding check_fb7cbc8ec7c5_20.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_20.office check_fb7cbc8ec7c5_20.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_20 e
example : tests check_fb7cbc8ec7c5_20 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十二条（节选）　县级以上人民政府有关部门应当建立节水统计调查制度，按照规定定期公布节水统计信息。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_22 : Rule :=
  ⟨"县级以上人民政府有关部门", "建立节水统计调查制度，按照规定定期公布节水统计信息", .duty⟩
theorem rule_fb7cbc8ec7c5_22 (e : Evidence) :
    review check_fb7cbc8ec7c5_22 e = finding check_fb7cbc8ec7c5_22.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_22.office check_fb7cbc8ec7c5_22.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_22 e
example : tests check_fb7cbc8ec7c5_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当根据经济社会发展水平和水资源状况，引导农业生产经营主体合理调整种植养殖结构和农业用水结构，积极发展节水型农业，因地制宜发展旱作农业。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_23 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "根据经济社会发展水平和水资源状况，引导农业生产经营主体合理调整种植养殖结构和农业用水结构，积极发展节水型农业，因地制宜发展旱作农业", .duty⟩
theorem rule_fb7cbc8ec7c5_23 (e : Evidence) :
    review check_fb7cbc8ec7c5_23 e = finding check_fb7cbc8ec7c5_23.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_23.office check_fb7cbc8ec7c5_23.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_23 e
example : tests check_fb7cbc8ec7c5_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十四条（节选）　各级人民政府应当因地制宜发展节水灌溉，推广喷灌、微灌、管道输水灌溉、渠道防渗输水灌溉、集雨补灌等节水灌溉技术，对农业蓄水、输水工程、配水工程结合生态保护采取必要的防渗漏措施，提高农业用水效率。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_24 : Rule :=
  ⟨"各级人民政府", "因地制宜发展节水灌溉，推广喷灌、微灌、管道输水灌溉、渠道防渗输水灌溉、集雨补灌等节水灌溉技术，对农业蓄水、输水工程、配水工程结合生态保护采取必要的防渗漏措施，提高农业用水效率", .duty⟩
theorem rule_fb7cbc8ec7c5_24 (e : Evidence) :
    review check_fb7cbc8ec7c5_24 e = finding check_fb7cbc8ec7c5_24.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_24.office check_fb7cbc8ec7c5_24.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_24 e
example : tests check_fb7cbc8ec7c5_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十五条（节选）　工业企业应当加强内部用水管理，建立节水管理制度，采用先进、适用的节水技术、工艺和设备，并对耗水量高的技术、工艺和设备进行节水技术改造，降低单位产品（产值）耗水量，提高水资源重复利用率。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_25 : Rule :=
  ⟨"工业企业", "加强内部用水管理，建立节水管理制度，采用先进、适用的节水技术、工艺和设备，并对耗水量高的技术、工艺和设备进行节水技术改造，降低单位产品（产值）耗水量，提高水资源重复利用率", .duty⟩
theorem rule_fb7cbc8ec7c5_25 (e : Evidence) :
    review check_fb7cbc8ec7c5_25 e = finding check_fb7cbc8ec7c5_25.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_25.office check_fb7cbc8ec7c5_25.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_25 e
example : tests check_fb7cbc8ec7c5_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第二十八条（节选）　各级人民政府及有关部门应当推动城乡居民家庭节水，鼓励和引导家庭使用节水型设备和器具，回收利用净水器尾水等非饮用水，倡导一水多用、重复利用等节水生活方式。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_28 : Rule :=
  ⟨"各级人民政府及有关部门", "推动城乡居民家庭节水，鼓励和引导家庭使用节水型设备和器具，回收利用净水器尾水等非饮用水，倡导一水多用、重复利用等节水生活方式", .duty⟩
theorem rule_fb7cbc8ec7c5_28 (e : Evidence) :
    review check_fb7cbc8ec7c5_28 e = finding check_fb7cbc8ec7c5_28.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_28.office check_fb7cbc8ec7c5_28.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_28 e
example : tests check_fb7cbc8ec7c5_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十条（节选）　县级以上人民政府应当推进海绵城市建设，提高雨水资源化利用水平。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_30 : Rule :=
  ⟨"县级以上人民政府", "推进海绵城市建设，提高雨水资源化利用水平", .duty⟩
theorem rule_fb7cbc8ec7c5_30 (e : Evidence) :
    review check_fb7cbc8ec7c5_30 e = finding check_fb7cbc8ec7c5_30.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_30.office check_fb7cbc8ec7c5_30.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_30 e
example : tests check_fb7cbc8ec7c5_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十二条（节选）　县级以上人民政府应当控制高耗水服务业用水。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_32 : Rule :=
  ⟨"县级以上人民政府", "控制高耗水服务业用水", .duty⟩
theorem rule_fb7cbc8ec7c5_32 (e : Evidence) :
    review check_fb7cbc8ec7c5_32 e = finding check_fb7cbc8ec7c5_32.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_32.office check_fb7cbc8ec7c5_32.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_32 e
example : tests check_fb7cbc8ec7c5_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十三条（节选）　县级以上人民政府应当将再生水、集蓄雨水、苦咸水、矿井水等非常规水纳入水资源统一配置，制定非常规水利用计划，提高非常规水利用比例。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_33 : Rule :=
  ⟨"县级以上人民政府", "将再生水、集蓄雨水、苦咸水、矿井水等非常规水纳入水资源统一配置，制定非常规水利用计划，提高非常规水利用比例", .duty⟩
theorem rule_fb7cbc8ec7c5_33 (e : Evidence) :
    review check_fb7cbc8ec7c5_33 e = finding check_fb7cbc8ec7c5_33.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_33.office check_fb7cbc8ec7c5_33.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_33 e
example : tests check_fb7cbc8ec7c5_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十五条（节选）　机关、事业单位等公共机构应当建立健全节水管理制度，率先采用先进的节水技术、工艺、设备和产品，开展节水改造，积极建设节水型单位。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_35 : Rule :=
  ⟨"机关、事业单位等公共机构", "建立健全节水管理制度，率先采用先进的节水技术、工艺、设备和产品，开展节水改造，积极建设节水型单位", .duty⟩
theorem rule_fb7cbc8ec7c5_35 (e : Evidence) :
    review check_fb7cbc8ec7c5_35 e = finding check_fb7cbc8ec7c5_35.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_35.office check_fb7cbc8ec7c5_35.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_35 e
example : tests check_fb7cbc8ec7c5_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十六条（节选）　县级以上人民政府应当逐年增加节水专项资金的投入，加大对农业节水的投入力度，支持节水灌溉、节水技术研究、节水工程的建设和改造以及污水处理和回用设施的建设，并逐步建立健全全社会节水激励机制。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_36 : Rule :=
  ⟨"县级以上人民政府", "逐年增加节水专项资金的投入，加大对农业节水的投入力度，支持节水灌溉、节水技术研究、节水工程的建设和改造以及污水处理和回用设施的建设，并逐步建立健全全社会节水激励机制", .duty⟩
theorem rule_fb7cbc8ec7c5_36 (e : Evidence) :
    review check_fb7cbc8ec7c5_36 e = finding check_fb7cbc8ec7c5_36.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_36.office check_fb7cbc8ec7c5_36.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_36 e
example : tests check_fb7cbc8ec7c5_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十九条（节选）　各级人民政府及有关部门应当根据水资源状况和节水技术发展状况，制定具体的节水技术规范，加强节水技术、工艺、设备和产品的研发推广工作。
机构身份与应办事项记录
-/
def check_fb7cbc8ec7c5_39 : Rule :=
  ⟨"各级人民政府及有关部门", "根据水资源状况和节水技术发展状况，制定具体的节水技术规范，加强节水技术、工艺、设备和产品的研发推广工作", .duty⟩
theorem rule_fb7cbc8ec7c5_39 (e : Evidence) :
    review check_fb7cbc8ec7c5_39 e = finding check_fb7cbc8ec7c5_39.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_39.office check_fb7cbc8ec7c5_39.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_39 e
example : tests check_fb7cbc8ec7c5_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四条（节选）　行政复议机关应当加强行政复议工作，支持和保障行政复议机构依法履行职责。
机构身份与应办事项记录
-/
def check_df8f935d28cb_4 : Rule :=
  ⟨"行政复议机关", "加强行政复议工作，支持和保障行政复议机构依法履行职责", .duty⟩
theorem rule_df8f935d28cb_4 (e : Evidence) :
    review check_df8f935d28cb_4 e = finding check_df8f935d28cb_4.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_4.office check_df8f935d28cb_4.remit = .yes :=
  seen_iff check_df8f935d28cb_4 e
example : tests check_df8f935d28cb_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五条（节选）　县级以上人民政府应当建立行政争议多元预防化解机制，加强行政复议与行政诉讼、信访的衔接，对符合条件的行政争议引导公民、法人或者其他组织通过行政复议解决。
机构身份与应办事项记录
-/
def check_df8f935d28cb_5 : Rule :=
  ⟨"县级以上人民政府", "建立行政争议多元预防化解机制，加强行政复议与行政诉讼、信访的衔接，对符合条件的行政争议引导公民、法人或者其他组织通过行政复议解决", .duty⟩
theorem rule_df8f935d28cb_5 (e : Evidence) :
    review check_df8f935d28cb_5 e = finding check_df8f935d28cb_5.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_5.office check_df8f935d28cb_5.remit = .yes :=
  seen_iff check_df8f935d28cb_5 e
example : tests check_df8f935d28cb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六条（节选）　行政复议机关应当建立行政复议调解工作机制，将调解贯穿行政复议案件办理全过程，促进行政争议化解。
机构身份与应办事项记录
-/
def check_df8f935d28cb_6 : Rule :=
  ⟨"行政复议机关", "建立行政复议调解工作机制，将调解贯穿行政复议案件办理全过程，促进行政争议化解", .duty⟩
theorem rule_df8f935d28cb_6 (e : Evidence) :
    review check_df8f935d28cb_6 e = finding check_df8f935d28cb_6.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_6.office check_df8f935d28cb_6.remit = .yes :=
  seen_iff check_df8f935d28cb_6 e
example : tests check_df8f935d28cb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第七条（节选）　行政复议机关应当确保行政复议机构的人员配备与所承担的工作任务相适应，提高行政复议人员专业素质，根据工作需要保障办案场所、装备等设施。
机构身份与应办事项记录
-/
def check_df8f935d28cb_7 : Rule :=
  ⟨"行政复议机关", "确保行政复议机构的人员配备与所承担的工作任务相适应，提高行政复议人员专业素质，根据工作需要保障办案场所、装备等设施", .duty⟩
theorem rule_df8f935d28cb_7 (e : Evidence) :
    review check_df8f935d28cb_7 e = finding check_df8f935d28cb_7.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_7.office check_df8f935d28cb_7.remit = .yes :=
  seen_iff check_df8f935d28cb_7 e
example : tests check_df8f935d28cb_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第八条（节选）　行政机关应当加强行政复议宣传教育，采取多种形式开展行政复议法律、法规宣传活动，引导公民、法人或者其他组织依法通过行政复议化解行政争议。
机构身份与应办事项记录
-/
def check_df8f935d28cb_8 : Rule :=
  ⟨"行政机关", "加强行政复议宣传教育，采取多种形式开展行政复议法律、法规宣传活动，引导公民、法人或者其他组织依法通过行政复议化解行政争议", .duty⟩
theorem rule_df8f935d28cb_8 (e : Evidence) :
    review check_df8f935d28cb_8 e = finding check_df8f935d28cb_8.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_8.office check_df8f935d28cb_8.remit = .yes :=
  seen_iff check_df8f935d28cb_8 e
example : tests check_df8f935d28cb_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第九条（节选）　县级以上人民政府应当把履行行政复议职责的情况纳入法治政府建设考核。
机构身份与应办事项记录
-/
def check_df8f935d28cb_9 : Rule :=
  ⟨"县级以上人民政府", "把履行行政复议职责的情况纳入法治政府建设考核", .duty⟩
theorem rule_df8f935d28cb_9 (e : Evidence) :
    review check_df8f935d28cb_9 e = finding check_df8f935d28cb_9.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_9.office check_df8f935d28cb_9.remit = .yes :=
  seen_iff check_df8f935d28cb_9 e
example : tests check_df8f935d28cb_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十九条（节选）　行政复议机关应当畅通互联网申请渠道，并在政务服务、公共法律服务等公共服务场所设置行政复议申请代收点，为群众申请行政复议提供便捷服务。
机构身份与应办事项记录
-/
def check_df8f935d28cb_19 : Rule :=
  ⟨"行政复议机关", "畅通互联网申请渠道，并在政务服务、公共法律服务等公共服务场所设置行政复议申请代收点，为群众申请行政复议提供便捷服务", .duty⟩
theorem rule_df8f935d28cb_19 (e : Evidence) :
    review check_df8f935d28cb_19 e = finding check_df8f935d28cb_19.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_19.office check_df8f935d28cb_19.remit = .yes :=
  seen_iff check_df8f935d28cb_19 e
example : tests check_df8f935d28cb_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十九条（节选）　行政复议机关应当加强行政复议调解与人民调解、司法调解等的有效衔接，协调整合各部门行政资源参与调解，促进行政争议源头治理。
机构身份与应办事项记录
-/
def check_df8f935d28cb_49 : Rule :=
  ⟨"行政复议机关", "加强行政复议调解与人民调解、司法调解等的有效衔接，协调整合各部门行政资源参与调解，促进行政争议源头治理", .duty⟩
theorem rule_df8f935d28cb_49 (e : Evidence) :
    review check_df8f935d28cb_49 e = finding check_df8f935d28cb_49.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_49.office check_df8f935d28cb_49.remit = .yes :=
  seen_iff check_df8f935d28cb_49 e
example : tests check_df8f935d28cb_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十五条（节选）　行政复议机构应当加强行政复议人员和行政复议申请代收点工作人员的教育培训，提高其业务能力和服务水平。
机构身份与应办事项记录
-/
def check_df8f935d28cb_55 : Rule :=
  ⟨"行政复议机构", "加强行政复议人员和行政复议申请代收点工作人员的教育培训，提高其业务能力和服务水平", .duty⟩
theorem rule_df8f935d28cb_55 (e : Evidence) :
    review check_df8f935d28cb_55 e = finding check_df8f935d28cb_55.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_55.office check_df8f935d28cb_55.remit = .yes :=
  seen_iff check_df8f935d28cb_55 e
example : tests check_df8f935d28cb_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十六条（节选）　各级党校（行政学院）、干部学院等相关培训机构应当将行政复议法律知识纳入法治教育课程，加强学习培训。
机构身份与应办事项记录
-/
def check_df8f935d28cb_56 : Rule :=
  ⟨"各级党校（行政学院）、干部学院等相关培训机构", "将行政复议法律知识纳入法治教育课程，加强学习培训", .duty⟩
theorem rule_df8f935d28cb_56 (e : Evidence) :
    review check_df8f935d28cb_56 e = finding check_df8f935d28cb_56.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_56.office check_df8f935d28cb_56.remit = .yes :=
  seen_iff check_df8f935d28cb_56 e
example : tests check_df8f935d28cb_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十八条（节选）　上级行政复议机构应当加强对下级行政复议机构的指导、监督，制定完善相关配套制度，规范行政复议法律文书，定期组织检查，开展案卷评查，提升行政复议办案质量。
机构身份与应办事项记录
-/
def check_df8f935d28cb_58 : Rule :=
  ⟨"上级行政复议机构", "加强对下级行政复议机构的指导、监督，制定完善相关配套制度，规范行政复议法律文书，定期组织检查，开展案卷评查，提升行政复议办案质量", .duty⟩
theorem rule_df8f935d28cb_58 (e : Evidence) :
    review check_df8f935d28cb_58 e = finding check_df8f935d28cb_58.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_58.office check_df8f935d28cb_58.remit = .yes :=
  seen_iff check_df8f935d28cb_58 e
example : tests check_df8f935d28cb_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十九条（节选）　行政复议机构应当统计分析行政复议工作情况，形成年度工作报告，向本级人民政府和上级行政复议机构报告。
机构身份与应办事项记录
-/
def check_df8f935d28cb_59 : Rule :=
  ⟨"行政复议机构", "统计分析行政复议工作情况，形成年度工作报告，向本级人民政府和上级行政复议机构报告", .duty⟩
theorem rule_df8f935d28cb_59 (e : Evidence) :
    review check_df8f935d28cb_59 e = finding check_df8f935d28cb_59.role true ↔ e.sameCase = true ∧
    e.identity check_df8f935d28cb_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df8f935d28cb_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df8f935d28cb_59.office check_df8f935d28cb_59.remit = .yes :=
  seen_iff check_df8f935d28cb_59 e
example : tests check_df8f935d28cb_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十四条（节选）　民政部门应当将家庭生活困难且符合条件的见义勇为人员家庭及时纳入最低生活保障、特困人员救助和临时救助范围。
机构身份与应办事项记录
-/
def check_d13b2347e786_24 : Rule :=
  ⟨"民政部门", "将家庭生活困难且符合条件的见义勇为人员家庭及时纳入最低生活保障、特困人员救助和临时救助范围", .duty⟩
theorem rule_d13b2347e786_24 (e : Evidence) :
    review check_d13b2347e786_24 e = finding check_d13b2347e786_24.role true ↔ e.sameCase = true ∧
    e.identity check_d13b2347e786_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d13b2347e786_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d13b2347e786_24.office check_d13b2347e786_24.remit = .yes :=
  seen_iff check_d13b2347e786_24 e
example : tests check_d13b2347e786_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十七条（节选）　人力资源和社会保障部门应当将就业困难的见义勇为人员以及因见义勇为牺牲或者丧失劳动能力的人员的配偶及其子女纳入就业援助，优先安排在公益性岗位就业。
机构身份与应办事项记录
-/
def check_d13b2347e786_27 : Rule :=
  ⟨"人力资源和社会保障部门", "将就业困难的见义勇为人员以及因见义勇为牺牲或者丧失劳动能力的人员的配偶及其子女纳入就业援助，优先安排在公益性岗位就业", .duty⟩
theorem rule_d13b2347e786_27 (e : Evidence) :
    review check_d13b2347e786_27 e = finding check_d13b2347e786_27.role true ↔ e.sameCase = true ∧
    e.identity check_d13b2347e786_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d13b2347e786_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d13b2347e786_27.office check_d13b2347e786_27.remit = .yes :=
  seen_iff check_d13b2347e786_27 e
example : tests check_d13b2347e786_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第四条（节选）　县级以上人民政府应当建立健全财政、审计、税务等部门监督工作的协调机制，统筹安排监督事项。
机构身份与应办事项记录
-/
def check_19302e142b0f_4 : Rule :=
  ⟨"县级以上人民政府", "建立健全财政、审计、税务等部门监督工作的协调机制，统筹安排监督事项", .duty⟩
theorem rule_19302e142b0f_4 (e : Evidence) :
    review check_19302e142b0f_4 e = finding check_19302e142b0f_4.role true ↔ e.sameCase = true ∧
    e.identity check_19302e142b0f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_19302e142b0f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_19302e142b0f_4.office check_19302e142b0f_4.remit = .yes :=
  seen_iff check_19302e142b0f_4 e
example : tests check_19302e142b0f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十九条（节选）　财政部门应当向本级人民政府和上一级财政部门报告监督情况，向有关部门通报或者向社会公布监督结论。
机构身份与应办事项记录
-/
def check_19302e142b0f_19 : Rule :=
  ⟨"财政部门", "向本级人民政府和上一级财政部门报告监督情况，向有关部门通报或者向社会公布监督结论", .duty⟩
theorem rule_19302e142b0f_19 (e : Evidence) :
    review check_19302e142b0f_19 e = finding check_19302e142b0f_19.role true ↔ e.sameCase = true ∧
    e.identity check_19302e142b0f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_19302e142b0f_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_19302e142b0f_19.office check_19302e142b0f_19.remit = .yes :=
  seen_iff check_19302e142b0f_19 e
example : tests check_19302e142b0f_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第五条（节选）　产区所在地县级以上人民政府应当加强对产区保护和葡萄酒产业发展工作的领导，建立健全葡萄酒产业发展协调和保护机制，完善葡萄酒产业发展政策措施，将产区保护和葡萄酒产业发展工作所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_c53e3c463fea_5 : Rule :=
  ⟨"产区所在地县级以上人民政府", "加强对产区保护和葡萄酒产业发展工作的领导，建立健全葡萄酒产业发展协调和保护机制，完善葡萄酒产业发展政策措施，将产区保护和葡萄酒产业发展工作所需经费列入本级财政预算", .duty⟩
theorem rule_c53e3c463fea_5 (e : Evidence) :
    review check_c53e3c463fea_5 e = finding check_c53e3c463fea_5.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_5.office check_c53e3c463fea_5.remit = .yes :=
  seen_iff check_c53e3c463fea_5 e
example : tests check_c53e3c463fea_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第六条（节选）　发展改革、科技、工业和信息化、财政、自然资源、生态环境、住房城乡建设、水利、农业农村、商务、文化和旅游、市场监督管理、林业和草原等部门应当按照各自职责，共同做好产区保护和相关工作。
机构身份与应办事项记录
-/
def check_c53e3c463fea_6 : Rule :=
  ⟨"发展改革、科技、工业和信息化、财政、自然资源、生态环境、住房城乡建设、水利、农业农村、商务、文化和旅游、市场监督管理、林业和草原等部门", "按照各自职责，共同做好产区保护和相关工作", .duty⟩
theorem rule_c53e3c463fea_6 (e : Evidence) :
    review check_c53e3c463fea_6 e = finding check_c53e3c463fea_6.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_6.office check_c53e3c463fea_6.remit = .yes :=
  seen_iff check_c53e3c463fea_6 e
example : tests check_c53e3c463fea_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第七条（节选）　葡萄酒行业协会应当建立健全行业规范，引导生产经营者依法生产经营，推动行业自律和诚信建设。
机构身份与应办事项记录
-/
def check_c53e3c463fea_7 : Rule :=
  ⟨"葡萄酒行业协会", "建立健全行业规范，引导生产经营者依法生产经营，推动行业自律和诚信建设", .duty⟩
theorem rule_c53e3c463fea_7 (e : Evidence) :
    review check_c53e3c463fea_7 e = finding check_c53e3c463fea_7.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_7.office check_c53e3c463fea_7.remit = .yes :=
  seen_iff check_c53e3c463fea_7 e
example : tests check_c53e3c463fea_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第八条（节选）　产区管理机构应当会同有关部门编制产区保护和葡萄酒产业发展规划，报自治区人民政府批准后实施。
机构身份与应办事项记录
-/
def check_c53e3c463fea_8 : Rule :=
  ⟨"产区管理机构", "会同有关部门编制产区保护和葡萄酒产业发展规划，报自治区人民政府批准后实施", .duty⟩
theorem rule_c53e3c463fea_8 (e : Evidence) :
    review check_c53e3c463fea_8 e = finding check_c53e3c463fea_8.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_8.office check_c53e3c463fea_8.remit = .yes :=
  seen_iff check_c53e3c463fea_8 e
example : tests check_c53e3c463fea_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第九条（节选）　产区所在地县级人民政府应当根据产区保护和葡萄酒产业发展规划，划定产区酿酒葡萄种植区保护范围，并报上一级人民政府批准。
机构身份与应办事项记录
-/
def check_c53e3c463fea_9 : Rule :=
  ⟨"产区所在地县级人民政府", "根据产区保护和葡萄酒产业发展规划，划定产区酿酒葡萄种植区保护范围，并报上一级人民政府批准", .duty⟩
theorem rule_c53e3c463fea_9 (e : Evidence) :
    review check_c53e3c463fea_9 e = finding check_c53e3c463fea_9.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_9.office check_c53e3c463fea_9.remit = .yes :=
  seen_iff check_c53e3c463fea_9 e
example : tests check_c53e3c463fea_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十四条（节选）　不动产登记机构应当按照规定办理。
机构身份与应办事项记录
-/
def check_c53e3c463fea_14 : Rule :=
  ⟨"不动产登记机构", "按照规定办理", .duty⟩
theorem rule_c53e3c463fea_14 (e : Evidence) :
    review check_c53e3c463fea_14 e = finding check_c53e3c463fea_14.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_14.office check_c53e3c463fea_14.remit = .yes :=
  seen_iff check_c53e3c463fea_14 e
example : tests check_c53e3c463fea_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十六条（节选）　产区所在地县级以上人民政府水行政主管部门应当根据本行政区域取用水总量控制指标，统筹葡萄酒产业用水。
机构身份与应办事项记录
-/
def check_c53e3c463fea_16 : Rule :=
  ⟨"产区所在地县级以上人民政府水行政主管部门", "根据本行政区域取用水总量控制指标，统筹葡萄酒产业用水", .duty⟩
theorem rule_c53e3c463fea_16 (e : Evidence) :
    review check_c53e3c463fea_16 e = finding check_c53e3c463fea_16.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_16.office check_c53e3c463fea_16.remit = .yes :=
  seen_iff check_c53e3c463fea_16 e
example : tests check_c53e3c463fea_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十七条（节选）　产区所在地县级以上人民政府及其有关部门应当采取措施加强产区的道路、供水供电供气、通讯等基础设施建设。
机构身份与应办事项记录
-/
def check_c53e3c463fea_17 : Rule :=
  ⟨"产区所在地县级以上人民政府及其有关部门", "采取措施加强产区的道路、供水供电供气、通讯等基础设施建设", .duty⟩
theorem rule_c53e3c463fea_17 (e : Evidence) :
    review check_c53e3c463fea_17 e = finding check_c53e3c463fea_17.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_17.office check_c53e3c463fea_17.remit = .yes :=
  seen_iff check_c53e3c463fea_17 e
example : tests check_c53e3c463fea_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十二条（节选）　产区管理机构应当会同有关部门按照贺兰山东麓气候特点、土壤类型等自然地理条件发布产区酿酒葡萄品种区划，对酿酒葡萄种植基地建设和管理等提供指导服务。
机构身份与应办事项记录
-/
def check_c53e3c463fea_22 : Rule :=
  ⟨"产区管理机构", "会同有关部门按照贺兰山东麓气候特点、土壤类型等自然地理条件发布产区酿酒葡萄品种区划，对酿酒葡萄种植基地建设和管理等提供指导服务", .duty⟩
theorem rule_c53e3c463fea_22 (e : Evidence) :
    review check_c53e3c463fea_22 e = finding check_c53e3c463fea_22.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_22.office check_c53e3c463fea_22.remit = .yes :=
  seen_iff check_c53e3c463fea_22 e
example : tests check_c53e3c463fea_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十六条（节选）　产区所在地县级以上人民政府及其有关部门应当建立葡萄酒品牌培育、保护、宣传、推广机制，加强产区酿酒葡萄和葡萄酒品牌建设、推广和宣传。
机构身份与应办事项记录
-/
def check_c53e3c463fea_36 : Rule :=
  ⟨"产区所在地县级以上人民政府及其有关部门", "建立葡萄酒品牌培育、保护、宣传、推广机制，加强产区酿酒葡萄和葡萄酒品牌建设、推广和宣传", .duty⟩
theorem rule_c53e3c463fea_36 (e : Evidence) :
    review check_c53e3c463fea_36 e = finding check_c53e3c463fea_36.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_36.office check_c53e3c463fea_36.remit = .yes :=
  seen_iff check_c53e3c463fea_36 e
example : tests check_c53e3c463fea_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十七条（节选）　产区管理机构应当会同相关部门举办或者组织葡萄酒行业协会、葡萄酒生产经营者等参加葡萄酒博览会等展示、展销、推介活动，提高区域公用品牌、企业品牌等的知名度和影响力。
机构身份与应办事项记录
-/
def check_c53e3c463fea_37 : Rule :=
  ⟨"产区管理机构", "会同相关部门举办或者组织葡萄酒行业协会、葡萄酒生产经营者等参加葡萄酒博览会等展示、展销、推介活动，提高区域公用品牌、企业品牌等的知名度和影响力", .duty⟩
theorem rule_c53e3c463fea_37 (e : Evidence) :
    review check_c53e3c463fea_37 e = finding check_c53e3c463fea_37.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_37.office check_c53e3c463fea_37.remit = .yes :=
  seen_iff check_c53e3c463fea_37 e
example : tests check_c53e3c463fea_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第三十八条（节选）　市场监督管理部门应当加强对地理标志保护产品专用标志、地理标志证明商标以及品牌的保护，依法查处注册商标、专用标志侵权等行为，保护消费者和生产经营者的合法权益。
机构身份与应办事项记录
-/
def check_c53e3c463fea_38 : Rule :=
  ⟨"市场监督管理部门", "加强对地理标志保护产品专用标志、地理标志证明商标以及品牌的保护，依法查处注册商标、专用标志侵权等行为，保护消费者和生产经营者的合法权益", .duty⟩
theorem rule_c53e3c463fea_38 (e : Evidence) :
    review check_c53e3c463fea_38 e = finding check_c53e3c463fea_38.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_38.office check_c53e3c463fea_38.remit = .yes :=
  seen_iff check_c53e3c463fea_38 e
example : tests check_c53e3c463fea_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十条（节选）　产区所在地县级以上人民政府应当统筹运用财政资金、基金，加大对葡萄酒产业的支持力度。
机构身份与应办事项记录
-/
def check_c53e3c463fea_40 : Rule :=
  ⟨"产区所在地县级以上人民政府", "统筹运用财政资金、基金，加大对葡萄酒产业的支持力度", .duty⟩
theorem rule_c53e3c463fea_40 (e : Evidence) :
    review check_c53e3c463fea_40 e = finding check_c53e3c463fea_40.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_40.office check_c53e3c463fea_40.remit = .yes :=
  seen_iff check_c53e3c463fea_40 e
example : tests check_c53e3c463fea_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十五条（节选）　产区所在地县级以上人民政府及其有关部门应当引导酿酒葡萄、葡萄酒生产经营者建立联农带农机制，通过提供就业等形式带动农民共享产业增值收益。
机构身份与应办事项记录
-/
def check_c53e3c463fea_45 : Rule :=
  ⟨"产区所在地县级以上人民政府及其有关部门", "引导酿酒葡萄、葡萄酒生产经营者建立联农带农机制，通过提供就业等形式带动农民共享产业增值收益", .duty⟩
theorem rule_c53e3c463fea_45 (e : Evidence) :
    review check_c53e3c463fea_45 e = finding check_c53e3c463fea_45.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_45.office check_c53e3c463fea_45.remit = .yes :=
  seen_iff check_c53e3c463fea_45 e
example : tests check_c53e3c463fea_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第四十八条（节选）　产区所在地县级以上人民政府及其有关部门应当推进贺兰山东麓生态文旅廊道建设，支持葡萄酒产业与生态、文化、旅游、康养、体育等产业融合发展，促进葡萄酒全产业链提质升级。
机构身份与应办事项记录
-/
def check_c53e3c463fea_48 : Rule :=
  ⟨"产区所在地县级以上人民政府及其有关部门", "推进贺兰山东麓生态文旅廊道建设，支持葡萄酒产业与生态、文化、旅游、康养、体育等产业融合发展，促进葡萄酒全产业链提质升级", .duty⟩
theorem rule_c53e3c463fea_48 (e : Evidence) :
    review check_c53e3c463fea_48 e = finding check_c53e3c463fea_48.role true ↔ e.sameCase = true ∧
    e.identity check_c53e3c463fea_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c53e3c463fea_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c53e3c463fea_48.office check_c53e3c463fea_48.remit = .yes :=
  seen_iff check_c53e3c463fea_48 e
example : tests check_c53e3c463fea_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三条（节选）　县级以上人民政府应当组织制定、实施道路交通安全管理规划，加大道路交通安全基础设施建设投入，保障道路交通安全管理工作与经济社会协调发展。
机构身份与应办事项记录
-/
def check_50e39f718b2e_3 : Rule :=
  ⟨"县级以上人民政府", "组织制定、实施道路交通安全管理规划，加大道路交通安全基础设施建设投入，保障道路交通安全管理工作与经济社会协调发展", .duty⟩
theorem rule_50e39f718b2e_3 (e : Evidence) :
    review check_50e39f718b2e_3 e = finding check_50e39f718b2e_3.role true ↔ e.sameCase = true ∧
    e.identity check_50e39f718b2e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_50e39f718b2e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_50e39f718b2e_3.office check_50e39f718b2e_3.remit = .yes :=
  seen_iff check_50e39f718b2e_3 e
example : tests check_50e39f718b2e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四条（节选）　县级以上人民政府应当根据国民经济和社会发展的需要，制定道路运输发展规划，并与国土空间规划相衔接。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_4 : Rule :=
  ⟨"县级以上人民政府", "根据国民经济和社会发展的需要，制定道路运输发展规划，并与国土空间规划相衔接", .duty⟩
theorem rule_3e211e1dfab8_4 (e : Evidence) :
    review check_3e211e1dfab8_4 e = finding check_3e211e1dfab8_4.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_4.office check_3e211e1dfab8_4.remit = .yes :=
  seen_iff check_3e211e1dfab8_4 e
example : tests check_3e211e1dfab8_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第六条（节选）　交通运输主管部门应当为经营者购买运输车辆提供燃料消耗量限值标准及安全、技术标准等信息服务和指导。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_6 : Rule :=
  ⟨"交通运输主管部门", "为经营者购买运输车辆提供燃料消耗量限值标准及安全、技术标准等信息服务和指导", .duty⟩
theorem rule_3e211e1dfab8_6 (e : Evidence) :
    review check_3e211e1dfab8_6 e = finding check_3e211e1dfab8_6.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_6.office check_3e211e1dfab8_6.remit = .yes :=
  seen_iff check_3e211e1dfab8_6 e
example : tests check_3e211e1dfab8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十三条（节选）　道路运输经营者、道路运输相关业务经营者应当按照国家和自治区有关规定，公布服务内容、费目费率，使用统一的凭证和发票。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_13 : Rule :=
  ⟨"道路运输经营者、道路运输相关业务经营者", "按照国家和自治区有关规定，公布服务内容、费目费率，使用统一的凭证和发票", .duty⟩
theorem rule_3e211e1dfab8_13 (e : Evidence) :
    review check_3e211e1dfab8_13 e = finding check_3e211e1dfab8_13.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_13.office check_3e211e1dfab8_13.remit = .yes :=
  seen_iff check_3e211e1dfab8_13 e
example : tests check_3e211e1dfab8_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十五条（节选）　道路运输经营者、道路运输相关业务经营者应当向所在地交通运输主管部门报送道路运输行业统计资料。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_15 : Rule :=
  ⟨"道路运输经营者、道路运输相关业务经营者", "向所在地交通运输主管部门报送道路运输行业统计资料", .duty⟩
theorem rule_3e211e1dfab8_15 (e : Evidence) :
    review check_3e211e1dfab8_15 e = finding check_3e211e1dfab8_15.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_15.office check_3e211e1dfab8_15.remit = .yes :=
  seen_iff check_3e211e1dfab8_15 e
example : tests check_3e211e1dfab8_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十六条（节选）　交通运输主管部门应当根据道路运输发展规划和客运市场供求状况，确定客运线路，并定期向社会公布。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_16 : Rule :=
  ⟨"交通运输主管部门", "根据道路运输发展规划和客运市场供求状况，确定客运线路，并定期向社会公布", .duty⟩
theorem rule_3e211e1dfab8_16 (e : Evidence) :
    review check_3e211e1dfab8_16 e = finding check_3e211e1dfab8_16.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_16.office check_3e211e1dfab8_16.remit = .yes :=
  seen_iff check_3e211e1dfab8_16 e
example : tests check_3e211e1dfab8_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十九条（节选）　县级以上人民政府应当优先发展城市公共汽车客运，统筹规划，合理提高线网密度和站点覆盖率，加强出租车运营管理。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_19 : Rule :=
  ⟨"县级以上人民政府", "优先发展城市公共汽车客运，统筹规划，合理提高线网密度和站点覆盖率，加强出租车运营管理", .duty⟩
theorem rule_3e211e1dfab8_19 (e : Evidence) :
    review check_3e211e1dfab8_19 e = finding check_3e211e1dfab8_19.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_19.office check_3e211e1dfab8_19.remit = .yes :=
  seen_iff check_3e211e1dfab8_19 e
example : tests check_3e211e1dfab8_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二十九条（节选）　县级以上人民政府应当将道路运输站（场）、物流园区建设纳入城市发展总体规划。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_29 : Rule :=
  ⟨"县级以上人民政府", "将道路运输站（场）、物流园区建设纳入城市发展总体规划", .duty⟩
theorem rule_3e211e1dfab8_29 (e : Evidence) :
    review check_3e211e1dfab8_29 e = finding check_3e211e1dfab8_29.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_29.office check_3e211e1dfab8_29.remit = .yes :=
  seen_iff check_3e211e1dfab8_29 e
example : tests check_3e211e1dfab8_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十八条（节选）　货物运输信息服务、货运代理经营者应当将受理的运输业务交由具有经营资格的道路运输经营者承运。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_38 : Rule :=
  ⟨"货物运输信息服务、货运代理经营者", "将受理的运输业务交由具有经营资格的道路运输经营者承运", .duty⟩
theorem rule_3e211e1dfab8_38 (e : Evidence) :
    review check_3e211e1dfab8_38 e = finding check_3e211e1dfab8_38.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_38.office check_3e211e1dfab8_38.remit = .yes :=
  seen_iff check_3e211e1dfab8_38 e
example : tests check_3e211e1dfab8_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十二条（节选）　交通运输主管部门应当建立举报制度，公开办事制度，接受社会监督。
机构身份与应办事项记录
-/
def check_3e211e1dfab8_42 : Rule :=
  ⟨"交通运输主管部门", "建立举报制度，公开办事制度，接受社会监督", .duty⟩
theorem rule_3e211e1dfab8_42 (e : Evidence) :
    review check_3e211e1dfab8_42 e = finding check_3e211e1dfab8_42.role true ↔ e.sameCase = true ∧
    e.identity check_3e211e1dfab8_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3e211e1dfab8_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3e211e1dfab8_42.office check_3e211e1dfab8_42.remit = .yes :=
  seen_iff check_3e211e1dfab8_42 e
example : tests check_3e211e1dfab8_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三条（节选）　县级以上人民政府应当将邮政业纳入国民经济和社会发展规划，保障邮政业与当地经济社会协调发展。
机构身份与应办事项记录
-/
def check_4014c059d9c5_3 : Rule :=
  ⟨"县级以上人民政府", "将邮政业纳入国民经济和社会发展规划，保障邮政业与当地经济社会协调发展", .duty⟩
theorem rule_4014c059d9c5_3 (e : Evidence) :
    review check_4014c059d9c5_3 e = finding check_4014c059d9c5_3.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_3.office check_4014c059d9c5_3.remit = .yes :=
  seen_iff check_4014c059d9c5_3 e
example : tests check_4014c059d9c5_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第五条（节选）　邮政企业、快递企业应当加强收寄、分拣、运输、投递、查询、投诉等环节的服务质量管理，为用户提供迅速、准确、安全、方便的服务。
机构身份与应办事项记录
-/
def check_4014c059d9c5_5 : Rule :=
  ⟨"邮政企业、快递企业", "加强收寄、分拣、运输、投递、查询、投诉等环节的服务质量管理，为用户提供迅速、准确、安全、方便的服务", .duty⟩
theorem rule_4014c059d9c5_5 (e : Evidence) :
    review check_4014c059d9c5_5 e = finding check_4014c059d9c5_5.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_5.office check_4014c059d9c5_5.remit = .yes :=
  seen_iff check_4014c059d9c5_5 e
example : tests check_4014c059d9c5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十三条（节选）　各级人民政府应当重点扶持农村地区邮政设施和村邮站的建设。
机构身份与应办事项记录
-/
def check_4014c059d9c5_13 : Rule :=
  ⟨"各级人民政府", "重点扶持农村地区邮政设施和村邮站的建设", .duty⟩
theorem rule_4014c059d9c5_13 (e : Evidence) :
    review check_4014c059d9c5_13 e = finding check_4014c059d9c5_13.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_13.office check_4014c059d9c5_13.remit = .yes :=
  seen_iff check_4014c059d9c5_13 e
example : tests check_4014c059d9c5_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十六条（节选）　邮政企业应当在邮政信筒（箱）上标明开筒（箱）的频次和时间，并按照标明的频次和时间开取邮政信筒（箱）邮件。
机构身份与应办事项记录
-/
def check_4014c059d9c5_16 : Rule :=
  ⟨"邮政企业", "在邮政信筒（箱）上标明开筒（箱）的频次和时间，并按照标明的频次和时间开取邮政信筒（箱）邮件", .duty⟩
theorem rule_4014c059d9c5_16 (e : Evidence) :
    review check_4014c059d9c5_16 e = finding check_4014c059d9c5_16.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_16.office check_4014c059d9c5_16.remit = .yes :=
  seen_iff check_4014c059d9c5_16 e
example : tests check_4014c059d9c5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十八条（节选）　机关、企业、事业单位和住宅区、写字楼的产权人或者管理单位应当在其主出入口设置收发（传达）室或者其他接收邮件的场所。
机构身份与应办事项记录
-/
def check_4014c059d9c5_18 : Rule :=
  ⟨"机关、企业、事业单位和住宅区、写字楼的产权人或者管理单位", "在其主出入口设置收发（传达）室或者其他接收邮件的场所", .duty⟩
theorem rule_4014c059d9c5_18 (e : Evidence) :
    review check_4014c059d9c5_18 e = finding check_4014c059d9c5_18.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_18.office check_4014c059d9c5_18.remit = .yes :=
  seen_iff check_4014c059d9c5_18 e
example : tests check_4014c059d9c5_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十九条（节选）　快递企业应当诚信经营，遵守承诺，符合快递服务标准和快递业务操作规范，维护消费者合法权益。
机构身份与应办事项记录
-/
def check_4014c059d9c5_29 : Rule :=
  ⟨"快递企业", "诚信经营，遵守承诺，符合快递服务标准和快递业务操作规范，维护消费者合法权益", .duty⟩
theorem rule_4014c059d9c5_29 (e : Evidence) :
    review check_4014c059d9c5_29 e = finding check_4014c059d9c5_29.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_29.office check_4014c059d9c5_29.remit = .yes :=
  seen_iff check_4014c059d9c5_29 e
example : tests check_4014c059d9c5_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十条（节选）　快递行业协会应当加强行业自律，为企业提供信息、培训等方面的服务，引导快递企业依法、诚信经营，维护快递企业的合法权益，促进快递服务业的健康发展。
机构身份与应办事项记录
-/
def check_4014c059d9c5_30 : Rule :=
  ⟨"快递行业协会", "加强行业自律，为企业提供信息、培训等方面的服务，引导快递企业依法、诚信经营，维护快递企业的合法权益，促进快递服务业的健康发展", .duty⟩
theorem rule_4014c059d9c5_30 (e : Evidence) :
    review check_4014c059d9c5_30 e = finding check_4014c059d9c5_30.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_30.office check_4014c059d9c5_30.remit = .yes :=
  seen_iff check_4014c059d9c5_30 e
example : tests check_4014c059d9c5_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十一条（节选）　各级人民政府应当扶持贫困地区的邮政服务网点建设，对提供邮政普遍服务和特殊服务的邮政企业给予财力、物力支持和政策优惠，建立邮政普遍服务、特殊服务补贴机制。
机构身份与应办事项记录
-/
def check_4014c059d9c5_31 : Rule :=
  ⟨"各级人民政府", "扶持贫困地区的邮政服务网点建设，对提供邮政普遍服务和特殊服务的邮政企业给予财力、物力支持和政策优惠，建立邮政普遍服务、特殊服务补贴机制", .duty⟩
theorem rule_4014c059d9c5_31 (e : Evidence) :
    review check_4014c059d9c5_31 e = finding check_4014c059d9c5_31.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_31.office check_4014c059d9c5_31.remit = .yes :=
  seen_iff check_4014c059d9c5_31 e
example : tests check_4014c059d9c5_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十四条（节选）　邮政管理部门应当设立并公开投诉举报电话、信箱和电子邮箱，受理投诉和举报。
机构身份与应办事项记录
-/
def check_4014c059d9c5_44 : Rule :=
  ⟨"邮政管理部门", "设立并公开投诉举报电话、信箱和电子邮箱，受理投诉和举报", .duty⟩
theorem rule_4014c059d9c5_44 (e : Evidence) :
    review check_4014c059d9c5_44 e = finding check_4014c059d9c5_44.role true ↔ e.sameCase = true ∧
    e.identity check_4014c059d9c5_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4014c059d9c5_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4014c059d9c5_44.office check_4014c059d9c5_44.remit = .yes :=
  seen_iff check_4014c059d9c5_44 e
example : tests check_4014c059d9c5_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第五条（节选）　长城所在地县级以上人民政府负责本行政区域内长城保护工作，协调解决长城保护工作中的重大问题，将长城保护工作纳入国民经济和社会发展规划、国土空间规划，长城保护所需经费列入本级财政预算。
机构身份与职责记录
-/
def check_0653c7d0b8f3_5 : Rule :=
  ⟨"长城所在地县级以上人民政府", "本行政区域内长城保护工作，协调解决长城保护工作中的重大问题，将长城保护工作纳入国民经济和社会发展规划、国土空间规划，长城保护所需经费列入本级财政预算", .responsible⟩
theorem rule_0653c7d0b8f3_5 (e : Evidence) :
    review check_0653c7d0b8f3_5 e = finding check_0653c7d0b8f3_5.role true ↔ e.sameCase = true ∧
    e.identity check_0653c7d0b8f3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0653c7d0b8f3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0653c7d0b8f3_5.office check_0653c7d0b8f3_5.remit = .yes :=
  seen_iff check_0653c7d0b8f3_5 e
example : tests check_0653c7d0b8f3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
