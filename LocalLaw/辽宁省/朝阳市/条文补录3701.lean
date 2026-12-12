import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十四条（节选）　法制委员会和有关的专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的，应当提出处理意见。
条件履责分支核对
-/
def check_a4c7a87c16d3_44 : Rule := ⟨"法制委员会和有关的专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_a4c7a87c16d3_44 (e : Evidence) :
    favorable (review check_a4c7a87c16d3_44 e) ↔ supported check_a4c7a87c16d3_44 e :=
  review_iff check_a4c7a87c16d3_44 e
example : tests check_a4c7a87c16d3_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第五十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a4c7a87c16d3_52 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a4c7a87c16d3_52 (e : Evidence) :
    favorable (review check_a4c7a87c16d3_52 e) ↔ supported check_a4c7a87c16d3_52 e :=
  review_iff check_a4c7a87c16d3_52 e
example : tests check_a4c7a87c16d3_52 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十三条（节选）　保护对象因不可抗力损毁、灭失或者保护等级、类型发生变化的，所在地的县（市）区人民政府应当提出保护名录调整方案，按照原认定程序报送审批。
条件履责分支核对
-/
def check_5a7a2972cd09_13 : Rule := ⟨"保护对象因不可抗力损毁、灭失或者保护等级、类型发生变化的", .caseFact, "所在地的县（市）区人民政府", .duty, "提出保护名录调整方案，按照原认定程序报送审批"⟩
theorem rule_5a7a2972cd09_13 (e : Evidence) :
    favorable (review check_5a7a2972cd09_13 e) ↔ supported check_5a7a2972cd09_13 e :=
  review_iff check_5a7a2972cd09_13 e
example : tests check_5a7a2972cd09_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第六条（节选）　用于房地产开发的国有土地使用权出让或者划拨前，市、县人民政府应当组织发展改革、自然资源、规划、住建、工信、水务、电业、文旅等相关部门以及供水、供电、供热、供气、通信、有线电视、宽带数据传输等相关专业经营单位，确定房地产开发用地范围内的城市基础设施建设内容、建设主体、建设时序。
事前履责分支核对
-/
def check_40da93d32d88_6 : Rule := ⟨"用于房地产开发的国有土地使用权出让或者划拨前", .before, "市、县人民政府", .duty, "组织发展改革、自然资源、规划、住建、工信、水务、电业、文旅等相关部门以及供水、供电、供热、供气、通信、有线电视、宽带数据传输等相关专业经营单位，确定房地产开发用地范围内的城市基础设施建设内容、建设主体、建设时序"⟩
theorem rule_40da93d32d88_6 (e : Evidence) :
    favorable (review check_40da93d32d88_6 e) ↔ supported check_40da93d32d88_6 e :=
  review_iff check_40da93d32d88_6 e
example : tests check_40da93d32d88_6 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第二十二条（节选）　户外广告使用电子显示装置或者附带其他夜景光源的，应当安装亮度调节装置，科学控制亮度和使用时间。
条件履责分支核对
-/
def check_7f7d1a29a307_22 : Rule := ⟨"户外广告使用电子显示装置或者附带其他夜景光源的", .caseFact, "", .duty, "安装亮度调节装置，科学控制亮度和使用时间"⟩
theorem rule_7f7d1a29a307_22 (e : Evidence) :
    favorable (review check_7f7d1a29a307_22 e) ↔ supported check_7f7d1a29a307_22 e :=
  review_iff check_7f7d1a29a307_22 e
example : tests check_7f7d1a29a307_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十三条（节选）　自然资源、生态环境、交通运输、水利、住房和城乡建设、农业农村、应急管理等部门和电力、通信等单位设置气象灾害监测设施的，应当符合国家标准或者行业标准，纳入气象灾害监测信息网络，实现气象信息资源共享。
条件履责分支核对
-/
def check_5f9258328499_23 : Rule := ⟨"自然资源、生态环境、交通运输、水利、住房和城乡建设、农业农村、应急管理等部门和电力、通信等单位设置气象灾害监测设施的", .caseFact, "", .duty, "符合国家标准或者行业标准，纳入气象灾害监测信息网络，实现气象信息资源共享"⟩
theorem rule_5f9258328499_23 (e : Evidence) :
    favorable (review check_5f9258328499_23 e) ↔ supported check_5f9258328499_23 e :=
  review_iff check_5f9258328499_23 e
example : tests check_5f9258328499_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
