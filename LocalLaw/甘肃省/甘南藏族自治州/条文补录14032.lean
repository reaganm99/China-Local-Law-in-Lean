import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第三十一条（节选）　因人为原因造成损失的，业主应当协商赔偿。
适用语境与履行义务
-/
def check_594403bd1123_31 : Rule :=
  ⟨"因人为原因造成损失的", "业主", "", "协商赔偿", .duty⟩
theorem rule_594403bd1123_31 (e : Evidence) :
    review check_594403bd1123_31 e = outcome check_594403bd1123_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_594403bd1123_31.context = .yes ∧ e.party check_594403bd1123_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_594403bd1123_31.action = .yes ∧ qualification check_594403bd1123_31 e = .yes :=
  review_iff check_594403bd1123_31 e
example : tests check_594403bd1123_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第六条（节选）　自治州、县（市）人民政府应当将公共文化服务经费纳入本级财政预算，建立与公共文化服务发展需求相适应的财政投入增长机制，保证公共文化服务需要。
适用语境与履行义务
-/
def check_0d34c929c5ad_6 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将公共文化服务经费纳入本级财政预算，建立与公共文化服务发展需求相适应的财政投入增长机制，保证公共文化服务需要", .duty⟩
theorem rule_0d34c929c5ad_6 (e : Evidence) :
    review check_0d34c929c5ad_6 e = outcome check_0d34c929c5ad_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_6.context = .yes ∧ e.party check_0d34c929c5ad_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_6.action = .yes ∧ qualification check_0d34c929c5ad_6 e = .yes :=
  review_iff check_0d34c929c5ad_6 e
example : tests check_0d34c929c5ad_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第九条（节选）　广播、电视、报刊、网络等新闻媒体应当对优秀公共文化产品和活动进行传播推广。
适用语境与履行义务
-/
def check_0d34c929c5ad_9 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体", "广播、电视、报刊、网络等新闻媒体", "", "对优秀公共文化产品和活动进行传播推广", .duty⟩
theorem rule_0d34c929c5ad_9 (e : Evidence) :
    review check_0d34c929c5ad_9 e = outcome check_0d34c929c5ad_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_9.context = .yes ∧ e.party check_0d34c929c5ad_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_9.action = .yes ∧ qualification check_0d34c929c5ad_9 e = .yes :=
  review_iff check_0d34c929c5ad_9 e
example : tests check_0d34c929c5ad_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十条（节选）　自治州、县（市）、乡（镇）人民政府应当加强对公共文化服务工作的监督检查，建立反映公众文化需求的征询反馈制度和有公众、第三方参与的公共文化服务考核评价制度，并将考核评价结果作为确定补贴或者奖励的依据。
适用语境与履行义务
-/
def check_0d34c929c5ad_10 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", "自治州、县（市）、乡（镇）人民政府", "", "加强对公共文化服务工作的监督检查，建立反映公众文化需求的征询反馈制度和有公众、第三方参与的公共文化服务考核评价制度，并将考核评价结果作为确定补贴或者奖励的依据", .duty⟩
theorem rule_0d34c929c5ad_10 (e : Evidence) :
    review check_0d34c929c5ad_10 e = outcome check_0d34c929c5ad_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_10.context = .yes ∧ e.party check_0d34c929c5ad_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_10.action = .yes ∧ qualification check_0d34c929c5ad_10 e = .yes :=
  review_iff check_0d34c929c5ad_10 e
example : tests check_0d34c929c5ad_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十三条（节选）　自治州、县（市）人民政府应当将公共文化设施建设纳入本级城乡规划。
适用语境与履行义务
-/
def check_0d34c929c5ad_13 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将公共文化设施建设纳入本级城乡规划", .duty⟩
theorem rule_0d34c929c5ad_13 (e : Evidence) :
    review check_0d34c929c5ad_13 e = outcome check_0d34c929c5ad_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_13.context = .yes ∧ e.party check_0d34c929c5ad_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_13.action = .yes ∧ qualification check_0d34c929c5ad_13 e = .yes :=
  review_iff check_0d34c929c5ad_13 e
example : tests check_0d34c929c5ad_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十五条（节选）　自治州、县（市）人民政府公共文化设施管理单位应当建立健全各类管理制度和服务规范，配置和更新必需的安全保护设施、人员和服务内容，加强公共文化设施经常性维护管理，保障公共文化设施的正常使用和安全运转,确保公众安全。
适用语境与履行义务
-/
def check_0d34c929c5ad_15 : Rule :=
  ⟨"自治州、县（市）人民政府公共文化设施管理单位", "自治州、县（市）人民政府公共文化设施管理单位", "", "建立健全各类管理制度和服务规范，配置和更新必需的安全保护设施、人员和服务内容，加强公共文化设施经常性维护管理，保障公共文化设施的正常使用和安全运转,确保公众安全", .duty⟩
theorem rule_0d34c929c5ad_15 (e : Evidence) :
    review check_0d34c929c5ad_15 e = outcome check_0d34c929c5ad_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_15.context = .yes ∧ e.party check_0d34c929c5ad_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_15.action = .yes ∧ qualification check_0d34c929c5ad_15 e = .yes :=
  review_iff check_0d34c929c5ad_15 e
example : tests check_0d34c929c5ad_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第十九条（节选）　自治州、县（市）人民政府应当加强基层综合性文化服务中心建设，整合文化宣传、科学普及、艺术普及、普法教育、体育健身等功能，推动基层公共文化设施的统一管理和综合利用，保障其发挥服务效能。
适用语境与履行义务
-/
def check_0d34c929c5ad_19 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "加强基层综合性文化服务中心建设，整合文化宣传、科学普及、艺术普及、普法教育、体育健身等功能，推动基层公共文化设施的统一管理和综合利用，保障其发挥服务效能", .duty⟩
theorem rule_0d34c929c5ad_19 (e : Evidence) :
    review check_0d34c929c5ad_19 e = outcome check_0d34c929c5ad_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_19.context = .yes ∧ e.party check_0d34c929c5ad_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_19.action = .yes ∧ qualification check_0d34c929c5ad_19 e = .yes :=
  review_iff check_0d34c929c5ad_19 e
example : tests check_0d34c929c5ad_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十六条（节选）　自治州、县（市）人民政府及有关部门应当支持开展农牧村群众性文化活动和节日民俗活动，重视发掘乡土文化产品，丰富农牧村公共文化服务内容。
适用语境与履行义务
-/
def check_0d34c929c5ad_26 : Rule :=
  ⟨"自治州、县（市）人民政府及有关部门", "自治州、县（市）人民政府及有关部门", "", "支持开展农牧村群众性文化活动和节日民俗活动，重视发掘乡土文化产品，丰富农牧村公共文化服务内容", .duty⟩
theorem rule_0d34c929c5ad_26 (e : Evidence) :
    review check_0d34c929c5ad_26 e = outcome check_0d34c929c5ad_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_26.context = .yes ∧ e.party check_0d34c929c5ad_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_26.action = .yes ∧ qualification check_0d34c929c5ad_26 e = .yes :=
  review_iff check_0d34c929c5ad_26 e
example : tests check_0d34c929c5ad_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十七条（节选）　自治州、县（市）文化主管部门应当依托公共图书馆、博物馆、文化馆、美术馆、公共数字文化工程、农牧村电影放映工程等，利用流动图书车、流动服务车、流动舞台、流动展览等形式提供公共文化服务，促进优质民族民间文化资源向农牧村延伸。
适用语境与履行义务
-/
def check_0d34c929c5ad_27 : Rule :=
  ⟨"自治州、县（市）文化主管部门", "自治州、县（市）文化主管部门", "", "依托公共图书馆、博物馆、文化馆、美术馆、公共数字文化工程、农牧村电影放映工程等，利用流动图书车、流动服务车、流动舞台、流动展览等形式提供公共文化服务，促进优质民族民间文化资源向农牧村延伸", .duty⟩
theorem rule_0d34c929c5ad_27 (e : Evidence) :
    review check_0d34c929c5ad_27 e = outcome check_0d34c929c5ad_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_27.context = .yes ∧ e.party check_0d34c929c5ad_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_27.action = .yes ∧ qualification check_0d34c929c5ad_27 e = .yes :=
  review_iff check_0d34c929c5ad_27 e
example : tests check_0d34c929c5ad_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当结合本地发展实际，开发历史文化、民族文化、农耕文化、游牧文化、红色文化、民俗文化、生态文化和饮食文化等具有本地特色的文化产品，与文化旅游事业深度融合，打造有影响力的文化产品和活动品牌。
适用语境与履行义务
-/
def check_0d34c929c5ad_29 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "结合本地发展实际，开发历史文化、民族文化、农耕文化、游牧文化、红色文化、民俗文化、生态文化和饮食文化等具有本地特色的文化产品，与文化旅游事业深度融合，打造有影响力的文化产品和活动品牌", .duty⟩
theorem rule_0d34c929c5ad_29 (e : Evidence) :
    review check_0d34c929c5ad_29 e = outcome check_0d34c929c5ad_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34c929c5ad_29.context = .yes ∧ e.party check_0d34c929c5ad_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34c929c5ad_29.action = .yes ∧ qualification check_0d34c929c5ad_29 e = .yes :=
  review_iff check_0d34c929c5ad_29 e
example : tests check_0d34c929c5ad_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第十一条（节选）　合作市人民政府应当组织面山绿化区域涉及的乡（镇）人民政府、街道办事处建立护林队伍，配备专职或兼职护林员，负责护林工作。
适用语境与履行义务
-/
def check_7ff6ed31e8b0_11 : Rule :=
  ⟨"合作市人民政府", "合作市人民政府", "", "组织面山绿化区域涉及的乡（镇）人民政府、街道办事处建立护林队伍，配备专职或兼职护林员，负责护林工作", .duty⟩
theorem rule_7ff6ed31e8b0_11 (e : Evidence) :
    review check_7ff6ed31e8b0_11 e = outcome check_7ff6ed31e8b0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ff6ed31e8b0_11.context = .yes ∧ e.party check_7ff6ed31e8b0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ff6ed31e8b0_11.action = .yes ∧ qualification check_7ff6ed31e8b0_11 e = .yes :=
  review_iff check_7ff6ed31e8b0_11 e
example : tests check_7ff6ed31e8b0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三条（节选）　城镇供热用热应当坚持政府负责、民生优先、科学规划、合理布局、保障安全、规范用热、节能环保的原则。
适用语境与履行义务
-/
def check_8b75c0677101_3 : Rule :=
  ⟨"城镇供热用热", "城镇供热用热", "", "坚持政府负责、民生优先、科学规划、合理布局、保障安全、规范用热、节能环保的原则", .duty⟩
theorem rule_8b75c0677101_3 (e : Evidence) :
    review check_8b75c0677101_3 e = outcome check_8b75c0677101_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_3.context = .yes ∧ e.party check_8b75c0677101_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_3.action = .yes ∧ qualification check_8b75c0677101_3 e = .yes :=
  review_iff check_8b75c0677101_3 e
example : tests check_8b75c0677101_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第五条（节选）　乡镇（街道）、居民（村民）委员会、物业管理单位和业主委员会应当配合做好管辖范围内的供热用热管理工作。
适用语境与履行义务
-/
def check_8b75c0677101_5 : Rule :=
  ⟨"乡镇（街道）、居民（村民）委员会、物业管理单位和业主委员会", "乡镇（街道）、居民（村民）委员会、物业管理单位和业主委员会", "", "配合做好管辖范围内的供热用热管理工作", .duty⟩
theorem rule_8b75c0677101_5 (e : Evidence) :
    review check_8b75c0677101_5 e = outcome check_8b75c0677101_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_5.context = .yes ∧ e.party check_8b75c0677101_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_5.action = .yes ∧ qualification check_8b75c0677101_5 e = .yes :=
  review_iff check_8b75c0677101_5 e
example : tests check_8b75c0677101_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第六条（节选）　自治州、县（市）人民政府应当优先发展集中供热，鼓励利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料。
适用语境与履行义务
-/
def check_8b75c0677101_6 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "优先发展集中供热，鼓励利用清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料", .duty⟩
theorem rule_8b75c0677101_6 (e : Evidence) :
    review check_8b75c0677101_6 e = outcome check_8b75c0677101_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_6.context = .yes ∧ e.party check_8b75c0677101_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_6.action = .yes ∧ qualification check_8b75c0677101_6 e = .yes :=
  review_iff check_8b75c0677101_6 e
example : tests check_8b75c0677101_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第九条（节选）　自治州、县（市）人民政府应当对老旧公共供热管网以及老旧居民小区、居民楼共用供热设施进行维修更新和节能改造。
适用语境与履行义务
-/
def check_8b75c0677101_9 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "对老旧公共供热管网以及老旧居民小区、居民楼共用供热设施进行维修更新和节能改造", .duty⟩
theorem rule_8b75c0677101_9 (e : Evidence) :
    review check_8b75c0677101_9 e = outcome check_8b75c0677101_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_9.context = .yes ∧ e.party check_8b75c0677101_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_9.action = .yes ∧ qualification check_8b75c0677101_9 e = .yes :=
  review_iff check_8b75c0677101_9 e
example : tests check_8b75c0677101_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十一条（节选）　向供热单位供应热能、水、电、燃料的单位，应当按约定参数保障供应。
适用语境与履行义务
-/
def check_8b75c0677101_11 : Rule :=
  ⟨"向供热单位供应热能、水、电、燃料的单位", "向供热单位供应热能、水、电、燃料的单位", "", "按约定参数保障供应", .duty⟩
theorem rule_8b75c0677101_11 (e : Evidence) :
    review check_8b75c0677101_11 e = outcome check_8b75c0677101_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_11.context = .yes ∧ e.party check_8b75c0677101_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_11.action = .yes ∧ qualification check_8b75c0677101_11 e = .yes :=
  review_iff check_8b75c0677101_11 e
example : tests check_8b75c0677101_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十二条（节选）　供热单位与热用户之间应当签订供热用热合同，合同内容包括供热方式、供热面积、供热时间、供热质量、收费标准、交费时间、结算方式、供热设施维护责任、违约责任以及供用热双方约定的其他事项。
适用语境与履行义务
-/
def check_8b75c0677101_12 : Rule :=
  ⟨"供热单位与热用户之间", "供热单位与热用户之间", "", "签订供热用热合同，合同内容包括供热方式、供热面积、供热时间、供热质量、收费标准、交费时间、结算方式、供热设施维护责任、违约责任以及供用热双方约定的其他事项", .duty⟩
theorem rule_8b75c0677101_12 (e : Evidence) :
    review check_8b75c0677101_12 e = outcome check_8b75c0677101_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_12.context = .yes ∧ e.party check_8b75c0677101_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_12.action = .yes ∧ qualification check_8b75c0677101_12 e = .yes :=
  review_iff check_8b75c0677101_12 e
example : tests check_8b75c0677101_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十九条（节选）　住宅小区内共用供热设施运行维护费用（包括住宅小区内共用供热设施日常维护运行、设备维修、二次增压产生的水电费等）应当计入供热成本。
适用语境与履行义务
-/
def check_8b75c0677101_19 : Rule :=
  ⟨"住宅小区内共用供热设施运行维护费用（包括住宅小区内共用供热设施日常维护运行、设备维修、二次增压产生的水电费等）", "住宅小区内共用供热设施运行维护费用（包括住宅小区内共用供热设施日常维护运行、设备维修、二次增压产生的水电费等）", "", "计入供热成本", .duty⟩
theorem rule_8b75c0677101_19 (e : Evidence) :
    review check_8b75c0677101_19 e = outcome check_8b75c0677101_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_19.context = .yes ∧ e.party check_8b75c0677101_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_19.action = .yes ∧ qualification check_8b75c0677101_19 e = .yes :=
  review_iff check_8b75c0677101_19 e
example : tests check_8b75c0677101_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十五条（节选）　供热单位进行年度供热设施检修应当避开采暖期。
适用语境与履行义务
-/
def check_8b75c0677101_25 : Rule :=
  ⟨"供热单位进行年度供热设施检修", "供热单位进行年度供热设施检修", "", "避开采暖期", .duty⟩
theorem rule_8b75c0677101_25 (e : Evidence) :
    review check_8b75c0677101_25 e = outcome check_8b75c0677101_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b75c0677101_25.context = .yes ∧ e.party check_8b75c0677101_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b75c0677101_25.action = .yes ∧ qualification check_8b75c0677101_25 e = .yes :=
  review_iff check_8b75c0677101_25 e
example : tests check_8b75c0677101_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第七条（节选）　洮河流域各级人民政府应当严格落实河（湖）长制、林长制，负责水资源保护、河湖水域岸线管理保护、水污染防治、水环境治理、水生态修复、森林草原生态保护修复、灾害防控、执法监管等工作。
适用语境与履行义务
-/
def check_276f5d20afaa_7 : Rule :=
  ⟨"洮河流域各级人民政府", "洮河流域各级人民政府", "", "严格落实河（湖）长制、林长制，负责水资源保护、河湖水域岸线管理保护、水污染防治、水环境治理、水生态修复、森林草原生态保护修复、灾害防控、执法监管等工作", .duty⟩
theorem rule_276f5d20afaa_7 (e : Evidence) :
    review check_276f5d20afaa_7 e = outcome check_276f5d20afaa_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_7.context = .yes ∧ e.party check_276f5d20afaa_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_7.action = .yes ∧ qualification check_276f5d20afaa_7 e = .yes :=
  review_iff check_276f5d20afaa_7 e
example : tests check_276f5d20afaa_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第八条（节选）　自治州、洮河流域县（市）人民政府应当鼓励依法依托洮河流域资源，发展生态种植业、生态养殖业和生态旅游业等生态产业。
适用语境与履行义务
-/
def check_276f5d20afaa_8 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", "自治州、洮河流域县（市）人民政府", "", "鼓励依法依托洮河流域资源，发展生态种植业、生态养殖业和生态旅游业等生态产业", .duty⟩
theorem rule_276f5d20afaa_8 (e : Evidence) :
    review check_276f5d20afaa_8 e = outcome check_276f5d20afaa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_8.context = .yes ∧ e.party check_276f5d20afaa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_8.action = .yes ∧ qualification check_276f5d20afaa_8 e = .yes :=
  review_iff check_276f5d20afaa_8 e
example : tests check_276f5d20afaa_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十六条（节选）　对已建小水电工程，不符合生态保护要求的，自治州、县（市）人民政府应当组织分类整改或者采取措施逐步退出。
适用语境与履行义务
-/
def check_276f5d20afaa_16 : Rule :=
  ⟨"对已建小水电工程，不符合生态保护要求的", "自治州、县（市）人民政府", "", "组织分类整改或者采取措施逐步退出", .duty⟩
theorem rule_276f5d20afaa_16 (e : Evidence) :
    review check_276f5d20afaa_16 e = outcome check_276f5d20afaa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_16.context = .yes ∧ e.party check_276f5d20afaa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_16.action = .yes ∧ qualification check_276f5d20afaa_16 e = .yes :=
  review_iff check_276f5d20afaa_16 e
example : tests check_276f5d20afaa_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十八条（节选）　自治州、洮河流域县（市）人民政府渔业行政主管部门应当会同同级市场监督管理部门开展合法科学放生知识的宣传普及，加强个人鱼类放生监督管理和鱼类市场的监督管理。
适用语境与履行义务
-/
def check_276f5d20afaa_18 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府渔业行政主管部门", "自治州、洮河流域县（市）人民政府渔业行政主管部门", "", "会同同级市场监督管理部门开展合法科学放生知识的宣传普及，加强个人鱼类放生监督管理和鱼类市场的监督管理", .duty⟩
theorem rule_276f5d20afaa_18 (e : Evidence) :
    review check_276f5d20afaa_18 e = outcome check_276f5d20afaa_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_18.context = .yes ∧ e.party check_276f5d20afaa_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_18.action = .yes ∧ qualification check_276f5d20afaa_18 e = .yes :=
  review_iff check_276f5d20afaa_18 e
example : tests check_276f5d20afaa_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十九条（节选）　自治州、洮河流域县（市）人民政府和辖区内省属林业和草原管理机构应当坚持山水林田湖草沙冰一体化保护与修复，实行自然恢复为主、自然恢复与人工修复相结合的系统治理。
适用语境与履行义务
-/
def check_276f5d20afaa_19 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府和辖区内省属林业和草原管理机构", "自治州、洮河流域县（市）人民政府和辖区内省属林业和草原管理机构", "", "坚持山水林田湖草沙冰一体化保护与修复，实行自然恢复为主、自然恢复与人工修复相结合的系统治理", .duty⟩
theorem rule_276f5d20afaa_19 (e : Evidence) :
    review check_276f5d20afaa_19 e = outcome check_276f5d20afaa_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_19.context = .yes ∧ e.party check_276f5d20afaa_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_19.action = .yes ∧ qualification check_276f5d20afaa_19 e = .yes :=
  review_iff check_276f5d20afaa_19 e
example : tests check_276f5d20afaa_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十条（节选）　自治州、洮河流域县（市）人民政府和辖区内省属林业和草原管理机构应当加强洮河流域草原、森林、湿地监测管理和保护工作，发挥水源涵养、水土保持、水质净化、防沙固土等方面的功能。
适用语境与履行义务
-/
def check_276f5d20afaa_20 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府和辖区内省属林业和草原管理机构", "自治州、洮河流域县（市）人民政府和辖区内省属林业和草原管理机构", "", "加强洮河流域草原、森林、湿地监测管理和保护工作，发挥水源涵养、水土保持、水质净化、防沙固土等方面的功能", .duty⟩
theorem rule_276f5d20afaa_20 (e : Evidence) :
    review check_276f5d20afaa_20 e = outcome check_276f5d20afaa_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_20.context = .yes ∧ e.party check_276f5d20afaa_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_20.action = .yes ∧ qualification check_276f5d20afaa_20 e = .yes :=
  review_iff check_276f5d20afaa_20 e
example : tests check_276f5d20afaa_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十一条（节选）　自治州、洮河流域县（市）人民政府应当根据甘肃省水土保持功能区划、水土保持规划、生态环境规划有序推进洮河干流及其博拉河、大峪沟、冶木河等支流的小流域综合治理和卓尼临潭高原丘陵、合作夏河碌曲高原水土流失治理工作。
适用语境与履行义务
-/
def check_276f5d20afaa_21 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", "自治州、洮河流域县（市）人民政府", "", "根据甘肃省水土保持功能区划、水土保持规划、生态环境规划有序推进洮河干流及其博拉河、大峪沟、冶木河等支流的小流域综合治理和卓尼临潭高原丘陵、合作夏河碌曲高原水土流失治理工作", .duty⟩
theorem rule_276f5d20afaa_21 (e : Evidence) :
    review check_276f5d20afaa_21 e = outcome check_276f5d20afaa_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_21.context = .yes ∧ e.party check_276f5d20afaa_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_21.action = .yes ∧ qualification check_276f5d20afaa_21 e = .yes :=
  review_iff check_276f5d20afaa_21 e
example : tests check_276f5d20afaa_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第三十六条（节选）　在洮河流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价，建设配套的水污染防治设施，落实水污染防治措施，并达标排放。
适用语境与履行义务
-/
def check_276f5d20afaa_36 : Rule :=
  ⟨"在洮河流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施", "在洮河流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施", "", "依法进行生态环境影响评价，建设配套的水污染防治设施，落实水污染防治措施，并达标排放", .duty⟩
theorem rule_276f5d20afaa_36 (e : Evidence) :
    review check_276f5d20afaa_36 e = outcome check_276f5d20afaa_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_36.context = .yes ∧ e.party check_276f5d20afaa_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_36.action = .yes ∧ qualification check_276f5d20afaa_36 e = .yes :=
  review_iff check_276f5d20afaa_36 e
example : tests check_276f5d20afaa_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十五条（节选）　农田灌溉用水应当符合相应的水质标准，防止土壤、地下水和农产品污染。
适用语境与履行义务
-/
def check_276f5d20afaa_45 : Rule :=
  ⟨"农田灌溉用水", "农田灌溉用水", "", "符合相应的水质标准，防止土壤、地下水和农产品污染", .duty⟩
theorem rule_276f5d20afaa_45 (e : Evidence) :
    review check_276f5d20afaa_45 e = outcome check_276f5d20afaa_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_45.context = .yes ∧ e.party check_276f5d20afaa_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_45.action = .yes ∧ qualification check_276f5d20afaa_45 e = .yes :=
  review_iff check_276f5d20afaa_45 e
example : tests check_276f5d20afaa_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五十条（节选）　自治州、洮河流域县（市）人民政府应当积极推动农业产业结构调整，优先发展农业无公害产品、绿色产品和有机产品，推动指导建设相应的基地，逐步实现规模化、集约化、标准化生产。
适用语境与履行义务
-/
def check_276f5d20afaa_50 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", "自治州、洮河流域县（市）人民政府", "", "积极推动农业产业结构调整，优先发展农业无公害产品、绿色产品和有机产品，推动指导建设相应的基地，逐步实现规模化、集约化、标准化生产", .duty⟩
theorem rule_276f5d20afaa_50 (e : Evidence) :
    review check_276f5d20afaa_50 e = outcome check_276f5d20afaa_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_276f5d20afaa_50.context = .yes ∧ e.party check_276f5d20afaa_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_276f5d20afaa_50.action = .yes ∧ qualification check_276f5d20afaa_50 e = .yes :=
  review_iff check_276f5d20afaa_50 e
example : tests check_276f5d20afaa_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第四条（节选）　自治州草畜平衡工作应当坚持尊重自然、保护优先，以人为本、绿色发展，政府主导、群众监督，以草定畜、动态平衡的原则。
适用语境与履行义务
-/
def check_5d437548f3d9_4 : Rule :=
  ⟨"自治州草畜平衡工作", "自治州草畜平衡工作", "", "坚持尊重自然、保护优先，以人为本、绿色发展，政府主导、群众监督，以草定畜、动态平衡的原则", .duty⟩
theorem rule_5d437548f3d9_4 (e : Evidence) :
    review check_5d437548f3d9_4 e = outcome check_5d437548f3d9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d437548f3d9_4.context = .yes ∧ e.party check_5d437548f3d9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d437548f3d9_4.action = .yes ∧ qualification check_5d437548f3d9_4 e = .yes :=
  review_iff check_5d437548f3d9_4 e
example : tests check_5d437548f3d9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第七条（节选）　自治州、县（市）、乡（镇）人民政府应当实行草畜平衡工作目标责任考核制度，逐级签订草畜平衡管理责任书。
适用语境与履行义务
-/
def check_5d437548f3d9_7 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", "自治州、县（市）、乡（镇）人民政府", "", "实行草畜平衡工作目标责任考核制度，逐级签订草畜平衡管理责任书", .duty⟩
theorem rule_5d437548f3d9_7 (e : Evidence) :
    review check_5d437548f3d9_7 e = outcome check_5d437548f3d9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d437548f3d9_7.context = .yes ∧ e.party check_5d437548f3d9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d437548f3d9_7.action = .yes ∧ qualification check_5d437548f3d9_7 e = .yes :=
  review_iff check_5d437548f3d9_7 e
example : tests check_5d437548f3d9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十二条（节选）　自治州、县（市）、乡（镇）人民政府应当坚持在持续提高草原承载能力、优化养殖方式促进畜牧业提质增效管理中实现草畜动态平衡。
适用语境与履行义务
-/
def check_5d437548f3d9_12 : Rule :=
  ⟨"自治州、县（市）、乡（镇）人民政府", "自治州、县（市）、乡（镇）人民政府", "", "坚持在持续提高草原承载能力、优化养殖方式促进畜牧业提质增效管理中实现草畜动态平衡", .duty⟩
theorem rule_5d437548f3d9_12 (e : Evidence) :
    review check_5d437548f3d9_12 e = outcome check_5d437548f3d9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d437548f3d9_12.context = .yes ∧ e.party check_5d437548f3d9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d437548f3d9_12.action = .yes ∧ qualification check_5d437548f3d9_12 e = .yes :=
  review_iff check_5d437548f3d9_12 e
example : tests check_5d437548f3d9_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十五条（节选）　自治州与县（市），县（市）与乡（镇），乡（镇）与村，村与村民小组，村民小组与农牧户应当签订草畜平衡管理责任书。
适用语境与履行义务
-/
def check_5d437548f3d9_15 : Rule :=
  ⟨"自治州与县（市），县（市）与乡（镇），乡（镇）与村，村与村民小组", "村民小组与农牧户", "", "签订草畜平衡管理责任书", .duty⟩
theorem rule_5d437548f3d9_15 (e : Evidence) :
    review check_5d437548f3d9_15 e = outcome check_5d437548f3d9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d437548f3d9_15.context = .yes ∧ e.party check_5d437548f3d9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d437548f3d9_15.action = .yes ∧ qualification check_5d437548f3d9_15 e = .yes :=
  review_iff check_5d437548f3d9_15 e
example : tests check_5d437548f3d9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十九条（节选）　县（市）人民政府草原行政主管部门和乡（镇）人民政府应当设立、公布草原违法行为的投诉举报电话、信箱，方便社会公众监督，并及时核实处理违法行为。
适用语境与履行义务
-/
def check_5d437548f3d9_19 : Rule :=
  ⟨"县（市）人民政府草原行政主管部门和乡（镇）人民政府", "县（市）人民政府草原行政主管部门和乡（镇）人民政府", "", "设立、公布草原违法行为的投诉举报电话、信箱，方便社会公众监督，并及时核实处理违法行为", .duty⟩
theorem rule_5d437548f3d9_19 (e : Evidence) :
    review check_5d437548f3d9_19 e = outcome check_5d437548f3d9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d437548f3d9_19.context = .yes ∧ e.party check_5d437548f3d9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d437548f3d9_19.action = .yes ∧ qualification check_5d437548f3d9_19 e = .yes :=
  review_iff check_5d437548f3d9_19 e
example : tests check_5d437548f3d9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第二十条（节选）　自治州、县（市）人民政府审计部门、财政部门和有关部门应当对草畜平衡奖励补助资金使用和发放等工作情况进行监督。
适用语境与履行义务
-/
def check_5d437548f3d9_20 : Rule :=
  ⟨"自治州、县（市）人民政府审计部门、财政部门和有关部门", "自治州、县（市）人民政府审计部门、财政部门和有关部门", "", "对草畜平衡奖励补助资金使用和发放等工作情况进行监督", .duty⟩
theorem rule_5d437548f3d9_20 (e : Evidence) :
    review check_5d437548f3d9_20 e = outcome check_5d437548f3d9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d437548f3d9_20.context = .yes ∧ e.party check_5d437548f3d9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d437548f3d9_20.action = .yes ∧ qualification check_5d437548f3d9_20 e = .yes :=
  review_iff check_5d437548f3d9_20 e
example : tests check_5d437548f3d9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第二十五条（节选）　自治州人民政府应当制定草畜平衡工作实施细则。
适用语境与履行义务
-/
def check_5d437548f3d9_25 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "", "制定草畜平衡工作实施细则", .duty⟩
theorem rule_5d437548f3d9_25 (e : Evidence) :
    review check_5d437548f3d9_25 e = outcome check_5d437548f3d9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d437548f3d9_25.context = .yes ∧ e.party check_5d437548f3d9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d437548f3d9_25.action = .yes ∧ qualification check_5d437548f3d9_25 e = .yes :=
  review_iff check_5d437548f3d9_25 e
example : tests check_5d437548f3d9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十一条（节选）　目录应当记载资源名称、类型、地理位置、保护责任人、保护级别、文化内涵和价值等内容。
适用语境与履行义务
-/
def check_730c99375a64_11 : Rule :=
  ⟨"目录", "目录", "", "记载资源名称、类型、地理位置、保护责任人、保护级别、文化内涵和价值等内容", .duty⟩
theorem rule_730c99375a64_11 (e : Evidence) :
    review check_730c99375a64_11 e = outcome check_730c99375a64_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_11.context = .yes ∧ e.party check_730c99375a64_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_11.action = .yes ∧ qualification check_730c99375a64_11 e = .yes :=
  review_iff check_730c99375a64_11 e
example : tests check_730c99375a64_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十三条（节选）　基本建设项目和旅游发展活动应当严格遵守文物保护法律法规，坚持文物保护优先原则，全面落实文物保护与安全管理要求，防止建设性破坏和过度商业化。
适用语境与履行义务
-/
def check_730c99375a64_13 : Rule :=
  ⟨"基本建设项目和旅游发展活动", "基本建设项目和旅游发展活动", "", "严格遵守文物保护法律法规，坚持文物保护优先原则，全面落实文物保护与安全管理要求，防止建设性破坏和过度商业化", .duty⟩
theorem rule_730c99375a64_13 (e : Evidence) :
    review check_730c99375a64_13 e = outcome check_730c99375a64_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_13.context = .yes ∧ e.party check_730c99375a64_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_13.action = .yes ∧ qualification check_730c99375a64_13 e = .yes :=
  review_iff check_730c99375a64_13 e
example : tests check_730c99375a64_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十五条（节选）　自治州、县（市）人民政府及其有关部门应当加强对农耕文化遗产的整体保护，对具有历史、文化、科学价值的传统村落、农业设施、传统农具、古农书典籍等实体遗存，依法采取修缮维护、收藏保护、整理研究等措施，系统挖掘、总结和阐释传统农耕技术所蕴含的文化精神与生态智慧。
适用语境与履行义务
-/
def check_730c99375a64_15 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "加强对农耕文化遗产的整体保护，对具有历史、文化、科学价值的传统村落、农业设施、传统农具、古农书典籍等实体遗存，依法采取修缮维护、收藏保护、整理研究等措施，系统挖掘、总结和阐释传统农耕技术所蕴含的文化精神与生态智慧", .duty⟩
theorem rule_730c99375a64_15 (e : Evidence) :
    review check_730c99375a64_15 e = outcome check_730c99375a64_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_15.context = .yes ∧ e.party check_730c99375a64_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_15.action = .yes ∧ qualification check_730c99375a64_15 e = .yes :=
  review_iff check_730c99375a64_15 e
example : tests check_730c99375a64_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十八条（节选）　自治州、县（市）人民政府及其有关部门应当建立健全红色文化资源分级分类保护制度，系统挖掘、整理红色文化物质资源和精神资源，建设革命传统教育、爱国主义教育基地。
适用语境与履行义务
-/
def check_730c99375a64_18 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "建立健全红色文化资源分级分类保护制度，系统挖掘、整理红色文化物质资源和精神资源，建设革命传统教育、爱国主义教育基地", .duty⟩
theorem rule_730c99375a64_18 (e : Evidence) :
    review check_730c99375a64_18 e = outcome check_730c99375a64_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_18.context = .yes ∧ e.party check_730c99375a64_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_18.action = .yes ∧ qualification check_730c99375a64_18 e = .yes :=
  review_iff check_730c99375a64_18 e
example : tests check_730c99375a64_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十九条（节选）　自治州、县（市）人民政府及其有关部门应当加强对工业历史、工业技艺、知名工业品牌的挖掘、研究和阐释，提炼工匠精神、创新精神，弘扬工业文化。
适用语境与履行义务
-/
def check_730c99375a64_19 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "加强对工业历史、工业技艺、知名工业品牌的挖掘、研究和阐释，提炼工匠精神、创新精神，弘扬工业文化", .duty⟩
theorem rule_730c99375a64_19 (e : Evidence) :
    review check_730c99375a64_19 e = outcome check_730c99375a64_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_19.context = .yes ∧ e.party check_730c99375a64_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_19.action = .yes ∧ qualification check_730c99375a64_19 e = .yes :=
  review_iff check_730c99375a64_19 e
example : tests check_730c99375a64_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十条（节选）　自治州、县（市）人民政府及其有关部门应当系统推进历史文化保护与城市更新协调发展，改善历史文化名城名镇名村、历史文化街区、传统村落的基础设施、公共服务设施和人居环境，重点推进临潭新城镇、碌曲郎木寺镇、迭部茨日那村等区域的保护整治，强化其历史风貌完整性，创建国家历史文化名城名镇名村。
适用语境与履行义务
-/
def check_730c99375a64_20 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "系统推进历史文化保护与城市更新协调发展，改善历史文化名城名镇名村、历史文化街区、传统村落的基础设施、公共服务设施和人居环境，重点推进临潭新城镇、碌曲郎木寺镇、迭部茨日那村等区域的保护整治，强化其历史风貌完整性，创建国家历史文化名城名镇名村", .duty⟩
theorem rule_730c99375a64_20 (e : Evidence) :
    review check_730c99375a64_20 e = outcome check_730c99375a64_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_20.context = .yes ∧ e.party check_730c99375a64_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_20.action = .yes ∧ qualification check_730c99375a64_20 e = .yes :=
  review_iff check_730c99375a64_20 e
example : tests check_730c99375a64_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十三条（节选）　自治州、县（市）人民政府应当按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活。
适用语境与履行义务
-/
def check_730c99375a64_23 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "按照真实性、整体性和传承性保护的要求，结合黄河文化的历史脉络与地域特征，推进黄河文化资源的创造性转化与创新性发展，赋能城市发展、促进乡村振兴、丰富人民精神文化生活", .duty⟩
theorem rule_730c99375a64_23 (e : Evidence) :
    review check_730c99375a64_23 e = outcome check_730c99375a64_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_23.context = .yes ∧ e.party check_730c99375a64_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_23.action = .yes ∧ qualification check_730c99375a64_23 e = .yes :=
  review_iff check_730c99375a64_23 e
example : tests check_730c99375a64_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十六条（节选）　自治州、县（市）人民政府文化和旅游主管部门可以会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护目录。
适用语境与选择办理
-/
def check_730c99375a64_26 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门", "自治州、县（市）人民政府文化和旅游主管部门", "", "会同有关单位、机构开展黄河题材文艺作品和学术研究成果交流，将优秀作品和研究成果列入保护目录", .choice⟩
theorem rule_730c99375a64_26 (e : Evidence) :
    review check_730c99375a64_26 e = outcome check_730c99375a64_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_26.context = .yes ∧ e.party check_730c99375a64_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_26.action = .yes ∧ qualification check_730c99375a64_26 e = .yes :=
  review_iff check_730c99375a64_26 e
example : tests check_730c99375a64_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十八条（节选）　自治州、县（市）人民政府及其有关部门应当通过新建、改造、提升等方式，建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等，促进文化旅游场景创新、深度融合和消费升级，推动黄河文化空间载体建设，打造彰显黄河文化、展示黄河文明的重要窗口。
适用语境与履行义务
-/
def check_730c99375a64_28 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "通过新建、改造、提升等方式，建设具有黄河文化特色的文物建筑美育空间和休闲街区、旅游景区、村镇、文化展示中心等，促进文化旅游场景创新、深度融合和消费升级，推动黄河文化空间载体建设，打造彰显黄河文化、展示黄河文明的重要窗口", .duty⟩
theorem rule_730c99375a64_28 (e : Evidence) :
    review check_730c99375a64_28 e = outcome check_730c99375a64_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_28.context = .yes ∧ e.party check_730c99375a64_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_28.action = .yes ∧ qualification check_730c99375a64_28 e = .yes :=
  review_iff check_730c99375a64_28 e
example : tests check_730c99375a64_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十一条（节选）　自治州、县（市）人民政府及其有关部门应当将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化、游牧文化资源，支持传统民居、特色村镇和乡村振兴示范带建设，推动开展以农事体验、游牧体验、高原观光等为主题的文化旅游活动，培育、打造特色黄河文化富民产业。
适用语境与履行义务
-/
def check_730c99375a64_31 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", "自治州、县（市）人民政府及其有关部门", "", "将黄河文化保护传承弘扬与乡村振兴战略相结合，挖掘和整合农耕文化、游牧文化资源，支持传统民居、特色村镇和乡村振兴示范带建设，推动开展以农事体验、游牧体验、高原观光等为主题的文化旅游活动，培育、打造特色黄河文化富民产业", .duty⟩
theorem rule_730c99375a64_31 (e : Evidence) :
    review check_730c99375a64_31 e = outcome check_730c99375a64_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_31.context = .yes ∧ e.party check_730c99375a64_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_31.action = .yes ∧ qualification check_730c99375a64_31 e = .yes :=
  review_iff check_730c99375a64_31 e
example : tests check_730c99375a64_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十三条（节选）　自治州、县（市）人民政府应当组织开展历史文化遗产数字复原，加强黄河文化数字化、信息化、智能化保护，发展数字文创、智慧旅游、沉浸式体验等新型业态，推动文化装备制造、传播服务等全链条数字化转型，提升公共文化服务数字化水平，促进黄河文化数字化发展。
适用语境与履行义务
-/
def check_730c99375a64_33 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "组织开展历史文化遗产数字复原，加强黄河文化数字化、信息化、智能化保护，发展数字文创、智慧旅游、沉浸式体验等新型业态，推动文化装备制造、传播服务等全链条数字化转型，提升公共文化服务数字化水平，促进黄河文化数字化发展", .duty⟩
theorem rule_730c99375a64_33 (e : Evidence) :
    review check_730c99375a64_33 e = outcome check_730c99375a64_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_33.context = .yes ∧ e.party check_730c99375a64_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_33.action = .yes ∧ qualification check_730c99375a64_33 e = .yes :=
  review_iff check_730c99375a64_33 e
example : tests check_730c99375a64_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四十三条（节选）　自治州人民代表大会常务委员会应当加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督。
适用语境与履行义务
-/
def check_730c99375a64_43 : Rule :=
  ⟨"自治州人民代表大会常务委员会", "自治州人民代表大会常务委员会", "", "加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督", .duty⟩
theorem rule_730c99375a64_43 (e : Evidence) :
    review check_730c99375a64_43 e = outcome check_730c99375a64_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_43.context = .yes ∧ e.party check_730c99375a64_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_43.action = .yes ∧ qualification check_730c99375a64_43 e = .yes :=
  review_iff check_730c99375a64_43 e
example : tests check_730c99375a64_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第五十一条（节选）　任何单位和个人有权对损毁、侵占、破坏、污损黄河文化资源的行为进行劝阻、投诉、举报。
适用语境与行使权利
-/
def check_730c99375a64_51 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对损毁、侵占、破坏、污损黄河文化资源的行为进行劝阻、投诉、举报", .right⟩
theorem rule_730c99375a64_51 (e : Evidence) :
    review check_730c99375a64_51 e = outcome check_730c99375a64_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_730c99375a64_51.context = .yes ∧ e.party check_730c99375a64_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_730c99375a64_51.action = .yes ∧ qualification check_730c99375a64_51 e = .yes :=
  review_iff check_730c99375a64_51 e
example : tests check_730c99375a64_51 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
