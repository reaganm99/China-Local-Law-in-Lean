import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第十一条（节选）　历史文化名城保护规划在报经省人民政府审批前，应当经市人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由市人民政府研究处理。
事前履责分支核对
-/
def check_cdd50cb917f6_11 : Rule := ⟨"历史文化名城保护规划在报经省人民政府审批前", .before, "", .duty, "经市人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由市人民政府研究处理"⟩
theorem rule_cdd50cb917f6_11 (e : Evidence) :
    favorable (review check_cdd50cb917f6_11 e) ↔ supported check_cdd50cb917f6_11 e :=
  review_iff check_cdd50cb917f6_11 e
example : tests check_cdd50cb917f6_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_cbc36c1f145c_51 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_cbc36c1f145c_51 (e : Evidence) :
    favorable (review check_cbc36c1f145c_51 e) ↔ supported check_cbc36c1f145c_51 e :=
  review_iff check_cbc36c1f145c_51 e
example : tests check_cbc36c1f145c_51 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第四条（节选）　发生劳动争议，当事人不愿协商、协商不成或者达成和解协议后不履行的，可以向调解组织申请调解。
条件授权分支核对
-/
def check_e4657d5ccd5d_4 : Rule := ⟨"发生劳动争议，当事人不愿协商、协商不成或者达成和解协议后不履行的", .caseFact, "", .permission, "向调解组织申请调解"⟩
theorem rule_e4657d5ccd5d_4 (e : Evidence) :
    favorable (review check_e4657d5ccd5d_4 e) ↔ supported check_e4657d5ccd5d_4 e :=
  review_iff check_e4657d5ccd5d_4 e
example : tests check_e4657d5ccd5d_4 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第十八条（节选）　对方当事人不同意调解的，调解组织应当作好记录，及时告知申请人不予受理。
条件履责分支核对
-/
def check_e4657d5ccd5d_18 : Rule := ⟨"对方当事人不同意调解的", .caseFact, "调解组织", .duty, "作好记录，及时告知申请人不予受理"⟩
theorem rule_e4657d5ccd5d_18 (e : Evidence) :
    favorable (review check_e4657d5ccd5d_18 e) ↔ supported check_e4657d5ccd5d_18 e :=
  review_iff check_e4657d5ccd5d_18 e
example : tests check_e4657d5ccd5d_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第二十三条（节选）　当事人无正当理由不参加调解或者未经调解员同意中途退出调解会议的，调解组织可以认定为调解不成，调解即告终止。
条件授权分支核对
-/
def check_e4657d5ccd5d_23 : Rule := ⟨"当事人无正当理由不参加调解或者未经调解员同意中途退出调解会议的", .caseFact, "调解组织", .permission, "认定为调解不成，调解即告终止"⟩
theorem rule_e4657d5ccd5d_23 (e : Evidence) :
    favorable (review check_e4657d5ccd5d_23 e) ↔ supported check_e4657d5ccd5d_23 e :=
  review_iff check_e4657d5ccd5d_23 e
example : tests check_e4657d5ccd5d_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第二十七条（节选）　达成调解协议后，一方当事人在协议约定期限内不履行调解协议的，另一方当事人可以依法申请仲裁。
条件授权分支核对
-/
def check_e4657d5ccd5d_27 : Rule := ⟨"达成调解协议后，一方当事人在协议约定期限内不履行调解协议的", .caseFact, "另一方当事人", .permission, "依法申请仲裁"⟩
theorem rule_e4657d5ccd5d_27 (e : Evidence) :
    favorable (review check_e4657d5ccd5d_27 e) ↔ supported check_e4657d5ccd5d_27 e :=
  review_iff check_e4657d5ccd5d_27 e
example : tests check_e4657d5ccd5d_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第三十四条（节选）　本市行政区域内的国家机关、事业单位、社会团体等实行聘用制的工作人员与本单位发生人事争议的，可以依照本条例执行。
条件授权分支核对
-/
def check_e4657d5ccd5d_34 : Rule := ⟨"本市行政区域内的国家机关、事业单位、社会团体等实行聘用制的工作人员与本单位发生人事争议的", .caseFact, "", .permission, "依照本条例执行"⟩
theorem rule_e4657d5ccd5d_34 (e : Evidence) :
    favorable (review check_e4657d5ccd5d_34 e) ↔ supported check_e4657d5ccd5d_34 e :=
  review_iff check_e4657d5ccd5d_34 e
example : tests check_e4657d5ccd5d_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第十条（节选）　市规划和国土主管部门在规划地铁车站用地时，应当根据地铁线网规划，以及客流量、换乘需要和用地条件，预留换乘枢纽站、机动车和非机动车停车场等公共交通、公共设施用地和紧急疏散用地。
当时履责分支核对
-/
def check_7cf88e5d32b3_10 : Rule := ⟨"市规划和国土主管部门在规划地铁车站用地时", .atEvent, "", .duty, "根据地铁线网规划，以及客流量、换乘需要和用地条件，预留换乘枢纽站、机动车和非机动车停车场等公共交通、公共设施用地和紧急疏散用地"⟩
theorem rule_7cf88e5d32b3_10 (e : Evidence) :
    favorable (review check_7cf88e5d32b3_10 e) ↔ supported check_7cf88e5d32b3_10 e :=
  review_iff check_7cf88e5d32b3_10 e
example : tests check_7cf88e5d32b3_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十四条（节选）　建设单位或者个人在申请建设工程规划核实前，应当对建设工程规划许可证确定拆除的原有建筑物、构筑物和其他设施，以及因施工需要搭建的临时建筑物、构筑物和其他设施全部拆除并清理场地。
事前履责分支核对
-/
def check_3b41a35a9a30_24 : Rule := ⟨"建设单位或者个人在申请建设工程规划核实前", .before, "", .duty, "对建设工程规划许可证确定拆除的原有建筑物、构筑物和其他设施，以及因施工需要搭建的临时建筑物、构筑物和其他设施全部拆除并清理场地"⟩
theorem rule_3b41a35a9a30_24 (e : Evidence) :
    favorable (review check_3b41a35a9a30_24 e) ↔ supported check_3b41a35a9a30_24 e :=
  review_iff check_3b41a35a9a30_24 e
example : tests check_3b41a35a9a30_24 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二十五条（节选）　城乡规划区内，因基础设施、公共服务设施、公共安全等设施建设以及其他建设工程施工，需要临时使用土地和临时建设的，建设单位或者个人应当向城乡规划主管部门申请办理临时建设用地规划许可证和临时建设工程规划许可证或者乡村建设规划许可证。
条件履责分支核对
-/
def check_3b41a35a9a30_25 : Rule := ⟨"城乡规划区内，因基础设施、公共服务设施、公共安全等设施建设以及其他建设工程施工，需要临时使用土地和临时建设的", .caseFact, "建设单位或者个人", .duty, "向城乡规划主管部门申请办理临时建设用地规划许可证和临时建设工程规划许可证或者乡村建设规划许可证"⟩
theorem rule_3b41a35a9a30_25 (e : Evidence) :
    favorable (review check_3b41a35a9a30_25 e) ↔ supported check_3b41a35a9a30_25 e :=
  review_iff check_3b41a35a9a30_25 e
example : tests check_3b41a35a9a30_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第十六条（节选）　因城市建设确需迁移、拆除、占用公共汽车客运设施的，建设单位应当依法履行相关程序，并按照规定予以就近还建或者补偿。
条件履责分支核对
-/
def check_d2495461dbe2_16 : Rule := ⟨"因城市建设确需迁移、拆除、占用公共汽车客运设施的", .caseFact, "建设单位", .duty, "依法履行相关程序，并按照规定予以就近还建或者补偿"⟩
theorem rule_d2495461dbe2_16 (e : Evidence) :
    favorable (review check_d2495461dbe2_16 e) ↔ supported check_d2495461dbe2_16 e :=
  review_iff check_d2495461dbe2_16 e
example : tests check_d2495461dbe2_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十九条（节选）　新建居住区附属绿化工程竣工后，建设单位应当制作绿地平面图标牌，在居住区的显著位置进行永久公示。
事后履责分支核对
-/
def check_a1efe5e31b9a_19 : Rule := ⟨"新建居住区附属绿化工程竣工后", .after, "建设单位", .duty, "制作绿地平面图标牌，在居住区的显著位置进行永久公示"⟩
theorem rule_a1efe5e31b9a_19 (e : Evidence) :
    favorable (review check_a1efe5e31b9a_19 e) ↔ supported check_a1efe5e31b9a_19 e :=
  review_iff check_a1efe5e31b9a_19 e
example : tests check_a1efe5e31b9a_19 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第三十二条（节选）　建设工程施工可能影响绿地使用功能和树木正常生长的，在设计和施工时，建设单位、施工单位应当采取避让和保护措施。
当时履责分支核对
-/
def check_a1efe5e31b9a_32 : Rule := ⟨"建设工程施工可能影响绿地使用功能和树木正常生长的，在设计和施工时", .atEvent, "建设单位、施工单位", .duty, "采取避让和保护措施"⟩
theorem rule_a1efe5e31b9a_32 (e : Evidence) :
    favorable (review check_a1efe5e31b9a_32 e) ↔ supported check_a1efe5e31b9a_32 e :=
  review_iff check_a1efe5e31b9a_32 e
example : tests check_a1efe5e31b9a_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第十八条（节选）　企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，市生态环境主管部门和其他负有大气环境保护监督管理职责的部门可以依法对有关设施、设备、物品进行查封、扣押。
条件授权分支核对
-/
def check_98dd6e7f29af_18 : Rule := ⟨"企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的", .caseFact, "市生态环境主管部门和其他负有大气环境保护监督管理职责的部门", .permission, "依法对有关设施、设备、物品进行查封、扣押"⟩
theorem rule_98dd6e7f29af_18 (e : Evidence) :
    favorable (review check_98dd6e7f29af_18 e) ↔ supported check_98dd6e7f29af_18 e :=
  review_iff check_98dd6e7f29af_18 e
example : tests check_98dd6e7f29af_18 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第十八条（节选）　因设备故障或者事故影响正常供热时，应当及时抢修，并立即向市工业热力管理机构报告，同时告知使用单位。
当时履责分支核对
-/
def check_e37fe7aefd50_18 : Rule := ⟨"因设备故障或者事故影响正常供热时", .atEvent, "", .duty, "及时抢修，并立即向市工业热力管理机构报告，同时告知使用单位"⟩
theorem rule_e37fe7aefd50_18 (e : Evidence) :
    favorable (review check_e37fe7aefd50_18 e) ↔ supported check_e37fe7aefd50_18 e :=
  review_iff check_e37fe7aefd50_18 e
example : tests check_e37fe7aefd50_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第十六条（节选）　技术合同发生争议时，当事人可以根据有关法律、法规，采取协商、调解或仲裁、诉讼方式解决。
当时授权分支核对
-/
def check_9eb3f11d76c3_16 : Rule := ⟨"技术合同发生争议时", .atEvent, "当事人", .permission, "根据有关法律、法规，采取协商、调解或仲裁、诉讼方式解决"⟩
theorem rule_9eb3f11d76c3_16 (e : Evidence) :
    favorable (review check_9eb3f11d76c3_16 e) ↔ supported check_9eb3f11d76c3_16 e :=
  review_iff check_9eb3f11d76c3_16 e
example : tests check_9eb3f11d76c3_16 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十条（节选）　因设备故障或者事故影响正常供热时，应当及时抢修，并立即向市和区、县（市）供热管理机构报告，同时告知用热户。
当时履责分支核对
-/
def check_8bc4ec1029c8_30 : Rule := ⟨"因设备故障或者事故影响正常供热时", .atEvent, "", .duty, "及时抢修，并立即向市和区、县（市）供热管理机构报告，同时告知用热户"⟩
theorem rule_8bc4ec1029c8_30 (e : Evidence) :
    favorable (review check_8bc4ec1029c8_30 e) ↔ supported check_8bc4ec1029c8_30 e :=
  review_iff check_8bc4ec1029c8_30 e
example : tests check_8bc4ec1029c8_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第三十六条（节选）　市物价主管部门在确定和调整采暖费价格时，应当开展价格、成本调查，举行听证会，听取用热户、供热单位和供热用热主管部门等有关方面的意见。
当时履责分支核对
-/
def check_8bc4ec1029c8_36 : Rule := ⟨"市物价主管部门在确定和调整采暖费价格时", .atEvent, "", .duty, "开展价格、成本调查，举行听证会，听取用热户、供热单位和供热用热主管部门等有关方面的意见"⟩
theorem rule_8bc4ec1029c8_36 (e : Evidence) :
    favorable (review check_8bc4ec1029c8_36 e) ↔ supported check_8bc4ec1029c8_36 e :=
  review_iff check_8bc4ec1029c8_36 e
example : tests check_8bc4ec1029c8_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第十九条（节选）　公众聚集场所的电梯使用单位在重大活动、人流高峰期间或者突发事件发生后，应当安排有关人员引导乘客安全有序乘梯，确保乘客乘梯安全。
事后履责分支核对
-/
def check_14b30ad9922a_19 : Rule := ⟨"公众聚集场所的电梯使用单位在重大活动、人流高峰期间或者突发事件发生后", .after, "", .duty, "安排有关人员引导乘客安全有序乘梯，确保乘客乘梯安全"⟩
theorem rule_14b30ad9922a_19 (e : Evidence) :
    favorable (review check_14b30ad9922a_19 e) ↔ supported check_14b30ad9922a_19 e :=
  review_iff check_14b30ad9922a_19 e
example : tests check_14b30ad9922a_19 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十八条（节选）　住宅电梯没有业主委员会、物业服务企业或者公有住房售房单位的，可以由社区居民委员会依法提出申请，区、县（市）房产主管部门或者街道办事处、乡（镇）人民政府按照职责分工组织代修。
条件授权分支核对
-/
def check_14b30ad9922a_38 : Rule := ⟨"住宅电梯没有业主委员会、物业服务企业或者公有住房售房单位的", .caseFact, "", .permission, "由社区居民委员会依法提出申请，区、县（市）房产主管部门或者街道办事处、乡（镇）人民政府按照职责分工组织代修"⟩
theorem rule_14b30ad9922a_38 (e : Evidence) :
    favorable (review check_14b30ad9922a_38 e) ↔ supported check_14b30ad9922a_38 e :=
  review_iff check_14b30ad9922a_38 e
example : tests check_14b30ad9922a_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第三十条（节选）　经营集邮票品，举办集邮票品展销、拍卖活动的，应当依法到邮政管理部门办理备案手续。
条件履责分支核对
-/
def check_b4208d65eeef_30 : Rule := ⟨"经营集邮票品，举办集邮票品展销、拍卖活动的", .caseFact, "", .duty, "依法到邮政管理部门办理备案手续"⟩
theorem rule_b4208d65eeef_30 (e : Evidence) :
    favorable (review check_b4208d65eeef_30 e) ↔ supported check_b4208d65eeef_30 e :=
  review_iff check_b4208d65eeef_30 e
example : tests check_b4208d65eeef_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
