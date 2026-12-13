import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第九条（节选）　报刊、广播电视和网络等媒体应当全面宣传优化营商环境工作的政策措施，推广典型经验，营造良好舆论氛围，对损害营商环境的行为和典型案件予以公开曝光。
适用语境与履行义务
-/
def check_07de1756cc35_9 : Rule :=
  ⟨"报刊、广播电视和网络等媒体", "报刊、广播电视和网络等媒体", "", "全面宣传优化营商环境工作的政策措施，推广典型经验，营造良好舆论氛围，对损害营商环境的行为和典型案件予以公开曝光", .duty⟩
theorem rule_07de1756cc35_9 (e : Evidence) :
    review check_07de1756cc35_9 e = outcome check_07de1756cc35_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_9.context = .yes ∧ e.party check_07de1756cc35_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_9.action = .yes ∧ qualification check_07de1756cc35_9 e = .yes :=
  review_iff check_07de1756cc35_9 e
example : tests check_07de1756cc35_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十一条（节选）　任何单位和个人有权对优化营商环境工作反映情况或者提出意见建议，并对损害营商环境的违法行为进行投诉、举报。
适用语境与行使权利
-/
def check_07de1756cc35_11 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对优化营商环境工作反映情况或者提出意见建议，并对损害营商环境的违法行为进行投诉、举报", .right⟩
theorem rule_07de1756cc35_11 (e : Evidence) :
    review check_07de1756cc35_11 e = outcome check_07de1756cc35_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_11.context = .yes ∧ e.party check_07de1756cc35_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_11.action = .yes ∧ qualification check_07de1756cc35_11 e = .yes :=
  review_iff check_07de1756cc35_11 e
example : tests check_07de1756cc35_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十九条（节选）　没有法律、行政法规依据，任何部门不得设置涉企证照事项。
适用语境与禁止行为
-/
def check_07de1756cc35_39 : Rule :=
  ⟨"没有法律、行政法规依据", "任何部门", "", "设置涉企证照事项", .ban⟩
theorem rule_07de1756cc35_39 (e : Evidence) :
    review check_07de1756cc35_39 e = outcome check_07de1756cc35_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_39.context = .yes ∧ e.party check_07de1756cc35_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_39.action = .yes ∧ qualification check_07de1756cc35_39 e = .yes :=
  review_iff check_07de1756cc35_39 e
example : tests check_07de1756cc35_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十七条（节选）　自治区人民政府应当按照国家规定优化简化并公开通关流程及口岸经营服务作业时限，清理规范口岸收费，并公布口岸收费目录清单，降低通关成本，提高口岸通关效率。
适用语境与履行义务
-/
def check_07de1756cc35_47 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "按照国家规定优化简化并公开通关流程及口岸经营服务作业时限，清理规范口岸收费，并公布口岸收费目录清单，降低通关成本，提高口岸通关效率", .duty⟩
theorem rule_07de1756cc35_47 (e : Evidence) :
    review check_07de1756cc35_47 e = outcome check_07de1756cc35_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_47.context = .yes ∧ e.party check_07de1756cc35_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_47.action = .yes ∧ qualification check_07de1756cc35_47 e = .yes :=
  review_iff check_07de1756cc35_47 e
example : tests check_07de1756cc35_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第五十四条（节选）　县级以上人民政府有关部门应当结合权责清单编制，全面梳理各级人民政府和部门职责范围内的监管事项，编制监管事项目录清单，明确监管主体、监管对象、监管措施、设定依据、处理方式等内容，并向社会公开。
适用语境与履行义务
-/
def check_07de1756cc35_54 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "结合权责清单编制，全面梳理各级人民政府和部门职责范围内的监管事项，编制监管事项目录清单，明确监管主体、监管对象、监管措施、设定依据、处理方式等内容，并向社会公开", .duty⟩
theorem rule_07de1756cc35_54 (e : Evidence) :
    review check_07de1756cc35_54 e = outcome check_07de1756cc35_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_54.context = .yes ∧ e.party check_07de1756cc35_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_54.action = .yes ∧ qualification check_07de1756cc35_54 e = .yes :=
  review_iff check_07de1756cc35_54 e
example : tests check_07de1756cc35_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十二条（节选）　裁量基准应当根据法律、法规、规章等调整情况和执法实践实行动态管理并予以公布。
适用语境与履行义务
-/
def check_07de1756cc35_62 : Rule :=
  ⟨"裁量基准", "裁量基准", "", "根据法律、法规、规章等调整情况和执法实践实行动态管理并予以公布", .duty⟩
theorem rule_07de1756cc35_62 (e : Evidence) :
    review check_07de1756cc35_62 e = outcome check_07de1756cc35_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_07de1756cc35_62.context = .yes ∧ e.party check_07de1756cc35_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07de1756cc35_62.action = .yes ∧ qualification check_07de1756cc35_62 e = .yes :=
  review_iff check_07de1756cc35_62 e
example : tests check_07de1756cc35_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十二条（节选）　机关、团体、学校和企业、事业单位的专用体育场地应当有专职或者兼职人员负责日常管理工作，定期维修，保证安全使用。
适用语境与履行义务
-/
def check_ad8573023733_12 : Rule :=
  ⟨"机关、团体、学校和企业、事业单位的专用体育场地", "机关、团体、学校和企业、事业单位的专用体育场地", "", "有专职或者兼职人员负责日常管理工作，定期维修，保证安全使用", .duty⟩
theorem rule_ad8573023733_12 (e : Evidence) :
    review check_ad8573023733_12 e = outcome check_ad8573023733_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad8573023733_12.context = .yes ∧ e.party check_ad8573023733_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad8573023733_12.action = .yes ∧ qualification check_ad8573023733_12 e = .yes :=
  review_iff check_ad8573023733_12 e
example : tests check_ad8573023733_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第二条（节选）　在本自治区行政区域内从事体育经营活动及其管理的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_97341722720b_2 : Rule :=
  ⟨"在本自治区行政区域内从事体育经营活动及其管理的单位和个人", "在本自治区行政区域内从事体育经营活动及其管理的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_97341722720b_2 (e : Evidence) :
    review check_97341722720b_2 e = outcome check_97341722720b_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_2.context = .yes ∧ e.party check_97341722720b_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_2.action = .yes ∧ qualification check_97341722720b_2 e = .yes :=
  review_iff check_97341722720b_2 e
example : tests check_97341722720b_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十条（节选）　经营者领取营业执照后，应当依法办理税务登记。
限定方式与履行义务
-/
def check_97341722720b_10 : Rule :=
  ⟨"经营者领取营业执照后", "经营者领取营业执照后", "依法", "办理税务登记", .duty⟩
theorem rule_97341722720b_10 (e : Evidence) :
    review check_97341722720b_10 e = outcome check_97341722720b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_10.context = .yes ∧ e.party check_97341722720b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_10.action = .yes ∧ qualification check_97341722720b_10 e = .yes :=
  review_iff check_97341722720b_10 e
example : tests check_97341722720b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十四条（节选）　经营者应当认真做好体育设施、器材的维修保养工作，确保其正常、安全使用。
适用语境与履行义务
-/
def check_97341722720b_14 : Rule :=
  ⟨"经营者", "经营者", "", "认真做好体育设施、器材的维修保养工作，确保其正常、安全使用", .duty⟩
theorem rule_97341722720b_14 (e : Evidence) :
    review check_97341722720b_14 e = outcome check_97341722720b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_14.context = .yes ∧ e.party check_97341722720b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_14.action = .yes ∧ qualification check_97341722720b_14 e = .yes :=
  review_iff check_97341722720b_14 e
example : tests check_97341722720b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十六条（节选）　未按国家有关规定和本条例规定举办的体育经营活动，各类体育场所的经营者不得为其提供场地。
适用语境与禁止行为
-/
def check_97341722720b_16 : Rule :=
  ⟨"未按国家有关规定和本条例规定举办的体育经营活动", "各类体育场所的经营者", "", "为其提供场地", .ban⟩
theorem rule_97341722720b_16 (e : Evidence) :
    review check_97341722720b_16 e = outcome check_97341722720b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_16.context = .yes ∧ e.party check_97341722720b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_16.action = .yes ∧ qualification check_97341722720b_16 e = .yes :=
  review_iff check_97341722720b_16 e
example : tests check_97341722720b_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十九条（节选）　参加体育活动的消费者应当遵守公共秩序和体育场所的有关管理规定。
适用语境与履行义务
-/
def check_97341722720b_19 : Rule :=
  ⟨"参加体育活动的消费者", "参加体育活动的消费者", "", "遵守公共秩序和体育场所的有关管理规定", .duty⟩
theorem rule_97341722720b_19 (e : Evidence) :
    review check_97341722720b_19 e = outcome check_97341722720b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_97341722720b_19.context = .yes ∧ e.party check_97341722720b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97341722720b_19.action = .yes ∧ qualification check_97341722720b_19 e = .yes :=
  review_iff check_97341722720b_19 e
example : tests check_97341722720b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第九条（节选）　自治区人民政府散装水泥主管部门应当根据国家产业政策和本自治区实际，适时发布、调整散装水泥发展和应用的相关生产技术规程和产品指导目录。
适用语境与履行义务
-/
def check_bb61ac1fccbc_9 : Rule :=
  ⟨"自治区人民政府散装水泥主管部门", "自治区人民政府散装水泥主管部门", "", "根据国家产业政策和本自治区实际，适时发布、调整散装水泥发展和应用的相关生产技术规程和产品指导目录", .duty⟩
theorem rule_bb61ac1fccbc_9 (e : Evidence) :
    review check_bb61ac1fccbc_9 e = outcome check_bb61ac1fccbc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb61ac1fccbc_9.context = .yes ∧ e.party check_bb61ac1fccbc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb61ac1fccbc_9.action = .yes ∧ qualification check_bb61ac1fccbc_9 e = .yes :=
  review_iff check_bb61ac1fccbc_9 e
example : tests check_bb61ac1fccbc_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十三条（节选）　县级以上人民政府散装水泥主管部门和其他行政主管部门及其工作人员不得限定或者变相限定行政管理相对人购买、使用指定的水泥、预拌混凝土、预拌砂浆和水泥制品。
适用语境与禁止行为
-/
def check_bb61ac1fccbc_23 : Rule :=
  ⟨"县级以上人民政府散装水泥主管部门和其他行政主管部门及其工作人员", "县级以上人民政府散装水泥主管部门和其他行政主管部门及其工作人员", "", "限定或者变相限定行政管理相对人购买、使用指定的水泥、预拌混凝土、预拌砂浆和水泥制品", .ban⟩
theorem rule_bb61ac1fccbc_23 (e : Evidence) :
    review check_bb61ac1fccbc_23 e = outcome check_bb61ac1fccbc_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb61ac1fccbc_23.context = .yes ∧ e.party check_bb61ac1fccbc_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb61ac1fccbc_23.action = .yes ∧ qualification check_bb61ac1fccbc_23 e = .yes :=
  review_iff check_bb61ac1fccbc_23 e
example : tests check_bb61ac1fccbc_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第二条（节选）　公民对国家机关和国家工作人员的违纪、违法行为，有举报的权利和义务，其人身权利、民主权利和其他合法权益应受到法律的保护，任何单位和个人不得以任何借口进行阻拦、压制或者打击报复。
适用语境与禁止行为
-/
def check_971a5fdc17ba_2 : Rule :=
  ⟨"公民对国家机关和国家工作人员的违纪、违法行为，有举报的权利和义务，其人身权利、民主权利和其他合法权益应受到法律的保护", "任何单位和个人", "", "以任何借口进行阻拦、压制或者打击报复", .ban⟩
theorem rule_971a5fdc17ba_2 (e : Evidence) :
    review check_971a5fdc17ba_2 e = outcome check_971a5fdc17ba_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_971a5fdc17ba_2.context = .yes ∧ e.party check_971a5fdc17ba_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_971a5fdc17ba_2.action = .yes ∧ qualification check_971a5fdc17ba_2 e = .yes :=
  review_iff check_971a5fdc17ba_2 e
example : tests check_971a5fdc17ba_2 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第八条（节选）　未经举报人同意，不得在新闻报导或者其他场合公开举报人单位、姓名和有关情况。
适用语境与禁止行为
-/
def check_971a5fdc17ba_8 : Rule :=
  ⟨"未经举报人同意", "未经举报人同意", "", "在新闻报导或者其他场合公开举报人单位、姓名和有关情况", .ban⟩
theorem rule_971a5fdc17ba_8 (e : Evidence) :
    review check_971a5fdc17ba_8 e = outcome check_971a5fdc17ba_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_971a5fdc17ba_8.context = .yes ∧ e.party check_971a5fdc17ba_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_971a5fdc17ba_8.action = .yes ∧ qualification check_971a5fdc17ba_8 e = .yes :=
  review_iff check_971a5fdc17ba_8 e
example : tests check_971a5fdc17ba_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第十条（节选）　未经举报人同意，表扬、奖励不得以公开方式进行。
适用语境与禁止行为
-/
def check_971a5fdc17ba_10 : Rule :=
  ⟨"未经举报人同意", "表扬、奖励", "", "以公开方式进行", .ban⟩
theorem rule_971a5fdc17ba_10 (e : Evidence) :
    review check_971a5fdc17ba_10 e = outcome check_971a5fdc17ba_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_971a5fdc17ba_10.context = .yes ∧ e.party check_971a5fdc17ba_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_971a5fdc17ba_10.action = .yes ∧ qualification check_971a5fdc17ba_10 e = .yes :=
  review_iff check_971a5fdc17ba_10 e
example : tests check_971a5fdc17ba_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十二条（节选）　种植生产记录应当至少保存二年。
适用语境与履行义务
-/
def check_8100787380ef_12 : Rule :=
  ⟨"种植生产记录", "种植生产记录", "", "至少保存二年", .duty⟩
theorem rule_8100787380ef_12 (e : Evidence) :
    review check_8100787380ef_12 e = outcome check_8100787380ef_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8100787380ef_12.context = .yes ∧ e.party check_8100787380ef_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8100787380ef_12.action = .yes ∧ qualification check_8100787380ef_12 e = .yes :=
  review_iff check_8100787380ef_12 e
example : tests check_8100787380ef_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十五条（节选）　生产加工记录和有关凭证应当至少保存二年。
适用语境与履行义务
-/
def check_8100787380ef_15 : Rule :=
  ⟨"生产加工记录和有关凭证", "生产加工记录和有关凭证", "", "至少保存二年", .duty⟩
theorem rule_8100787380ef_15 (e : Evidence) :
    review check_8100787380ef_15 e = outcome check_8100787380ef_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8100787380ef_15.context = .yes ∧ e.party check_8100787380ef_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8100787380ef_15.action = .yes ∧ qualification check_8100787380ef_15 e = .yes :=
  review_iff check_8100787380ef_15 e
example : tests check_8100787380ef_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第十九条（节选）　自治区人民政府和六堡茶产区人民政府商务、市场监督管理等有关部门应当支持举办六堡茶展销活动，引导六堡茶生产经营主体参加国内外涉茶展销会、交易会、博览会，开拓国内外市场，拓展销售渠道。
适用语境与履行义务
-/
def check_8100787380ef_19 : Rule :=
  ⟨"自治区人民政府和六堡茶产区人民政府商务、市场监督管理等有关部门", "自治区人民政府和六堡茶产区人民政府商务、市场监督管理等有关部门", "", "支持举办六堡茶展销活动，引导六堡茶生产经营主体参加国内外涉茶展销会、交易会、博览会，开拓国内外市场，拓展销售渠道", .duty⟩
theorem rule_8100787380ef_19 (e : Evidence) :
    review check_8100787380ef_19 e = outcome check_8100787380ef_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8100787380ef_19.context = .yes ∧ e.party check_8100787380ef_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8100787380ef_19.action = .yes ∧ qualification check_8100787380ef_19 e = .yes :=
  review_iff check_8100787380ef_19 e
example : tests check_8100787380ef_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十一条（节选）　自治区人民政府和六堡茶产区人民政府茶产业发展主管部门、文化和旅游等有关部门应当推动产业融合发展，鼓励六堡茶生产经营主体将六堡茶生产、仓储、营销与特色旅游、民族风情、历史文化、健康养生、陶瓷工艺等融合发展，支持六堡茶主题公园、特色村镇等茶旅游休闲项目建设，开发推广六堡茶文化旅游，提升产业综合效益。
适用语境与履行义务
-/
def check_8100787380ef_21 : Rule :=
  ⟨"自治区人民政府和六堡茶产区人民政府茶产业发展主管部门、文化和旅游等有关部门", "自治区人民政府和六堡茶产区人民政府茶产业发展主管部门、文化和旅游等有关部门", "", "推动产业融合发展，鼓励六堡茶生产经营主体将六堡茶生产、仓储、营销与特色旅游、民族风情、历史文化、健康养生、陶瓷工艺等融合发展，支持六堡茶主题公园、特色村镇等茶旅游休闲项目建设，开发推广六堡茶文化旅游，提升产业综合效益", .duty⟩
theorem rule_8100787380ef_21 (e : Evidence) :
    review check_8100787380ef_21 e = outcome check_8100787380ef_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8100787380ef_21.context = .yes ∧ e.party check_8100787380ef_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8100787380ef_21.action = .yes ∧ qualification check_8100787380ef_21 e = .yes :=
  review_iff check_8100787380ef_21 e
example : tests check_8100787380ef_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三条（节选）　养老服务应当坚持以人民为中心的发展思想，与经济社会发展水平相适应，遵循政府主导、社会参与、市场运作、城乡统筹、保障基本、普惠多样的原则，建立健全居家社区机构相协调、医养康养相结合的养老服务体系，推动养老事业和养老产业协同发展。
适用语境与履行义务
-/
def check_9d2660b36a4d_3 : Rule :=
  ⟨"养老服务", "养老服务", "", "坚持以人民为中心的发展思想，与经济社会发展水平相适应，遵循政府主导、社会参与、市场运作、城乡统筹、保障基本、普惠多样的原则，建立健全居家社区机构相协调、医养康养相结合的养老服务体系，推动养老事业和养老产业协同发展", .duty⟩
theorem rule_9d2660b36a4d_3 (e : Evidence) :
    review check_9d2660b36a4d_3 e = outcome check_9d2660b36a4d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_3.context = .yes ∧ e.party check_9d2660b36a4d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_3.action = .yes ∧ qualification check_9d2660b36a4d_3 e = .yes :=
  review_iff check_9d2660b36a4d_3 e
example : tests check_9d2660b36a4d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十三条（节选）　县级以上人民政府自然资源部门在提出居住用地规划条件时，应当明确配套养老服务设施同步规划设计要求，确定地块位置、使用性质、开发强度等内容。
适用语境与履行义务
-/
def check_9d2660b36a4d_13 : Rule :=
  ⟨"县级以上人民政府自然资源部门在提出居住用地规划条件时", "县级以上人民政府自然资源部门在提出居住用地规划条件时", "", "明确配套养老服务设施同步规划设计要求，确定地块位置、使用性质、开发强度等内容", .duty⟩
theorem rule_9d2660b36a4d_13 (e : Evidence) :
    review check_9d2660b36a4d_13 e = outcome check_9d2660b36a4d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_13.context = .yes ∧ e.party check_9d2660b36a4d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_13.action = .yes ∧ qualification check_9d2660b36a4d_13 e = .yes :=
  review_iff check_9d2660b36a4d_13 e
example : tests check_9d2660b36a4d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第十八条（节选）　县级以上人民政府应当将农村养老服务设施建设纳入乡村振兴规划，统筹农村养老服务设施建设，鼓励和支持社会力量采取改建、扩建、租赁乡镇闲置的办公用房、学校等措施，扩大农村特困人员供养设施规模，将基础条件好、区位优势明显、辐射能力强的农村特困人员供养设施建设为区域性养老服务中心，向社会提供养老服务。
适用语境与履行义务
-/
def check_9d2660b36a4d_18 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将农村养老服务设施建设纳入乡村振兴规划，统筹农村养老服务设施建设，鼓励和支持社会力量采取改建、扩建、租赁乡镇闲置的办公用房、学校等措施，扩大农村特困人员供养设施规模，将基础条件好、区位优势明显、辐射能力强的农村特困人员供养设施建设为区域性养老服务中心，向社会提供养老服务", .duty⟩
theorem rule_9d2660b36a4d_18 (e : Evidence) :
    review check_9d2660b36a4d_18 e = outcome check_9d2660b36a4d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_18.context = .yes ∧ e.party check_9d2660b36a4d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_18.action = .yes ∧ qualification check_9d2660b36a4d_18 e = .yes :=
  review_iff check_9d2660b36a4d_18 e
example : tests check_9d2660b36a4d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十三条（节选）　老年人养老主要以居家为基础，负有赡养、扶养义务的人应当自觉承担赡养、扶养义务，尊重、关心和照料老年人。
适用语境与履行义务
-/
def check_9d2660b36a4d_23 : Rule :=
  ⟨"老年人养老主要以居家为基础", "负有赡养、扶养义务的人", "", "自觉承担赡养、扶养义务，尊重、关心和照料老年人", .duty⟩
theorem rule_9d2660b36a4d_23 (e : Evidence) :
    review check_9d2660b36a4d_23 e = outcome check_9d2660b36a4d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_23.context = .yes ∧ e.party check_9d2660b36a4d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_23.action = .yes ∧ qualification check_9d2660b36a4d_23 e = .yes :=
  review_iff check_9d2660b36a4d_23 e
example : tests check_9d2660b36a4d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十九条（节选）　农村地区可以根据当地实际情况，将乡镇卫生院、村卫生室与敬老院、农村幸福院统筹规划，毗邻建设。
适用语境与选择办理
-/
def check_9d2660b36a4d_39 : Rule :=
  ⟨"农村地区", "农村地区", "", "根据当地实际情况，将乡镇卫生院、村卫生室与敬老院、农村幸福院统筹规划，毗邻建设", .choice⟩
theorem rule_9d2660b36a4d_39 (e : Evidence) :
    review check_9d2660b36a4d_39 e = outcome check_9d2660b36a4d_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_39.context = .yes ∧ e.party check_9d2660b36a4d_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_39.action = .yes ∧ qualification check_9d2660b36a4d_39 e = .yes :=
  review_iff check_9d2660b36a4d_39 e
example : tests check_9d2660b36a4d_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第四十六条（节选）　在养老机构工作的医务人员，可以参照基层医务人员享受相关激励政策。
适用语境与选择办理
-/
def check_9d2660b36a4d_46 : Rule :=
  ⟨"在养老机构工作的医务人员", "在养老机构工作的医务人员", "", "参照基层医务人员享受相关激励政策", .choice⟩
theorem rule_9d2660b36a4d_46 (e : Evidence) :
    review check_9d2660b36a4d_46 e = outcome check_9d2660b36a4d_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_46.context = .yes ∧ e.party check_9d2660b36a4d_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_46.action = .yes ∧ qualification check_9d2660b36a4d_46 e = .yes :=
  review_iff check_9d2660b36a4d_46 e
example : tests check_9d2660b36a4d_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第五十九条（节选）　自治区人民政府应当制定政府购买养老服务的标准和指导性目录。
适用语境与履行义务
-/
def check_9d2660b36a4d_59 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "制定政府购买养老服务的标准和指导性目录", .duty⟩
theorem rule_9d2660b36a4d_59 (e : Evidence) :
    review check_9d2660b36a4d_59 e = outcome check_9d2660b36a4d_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d2660b36a4d_59.context = .yes ∧ e.party check_9d2660b36a4d_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d2660b36a4d_59.action = .yes ∧ qualification check_9d2660b36a4d_59 e = .yes :=
  review_iff check_9d2660b36a4d_59 e
example : tests check_9d2660b36a4d_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第五条（节选）　县级以上人民政府农业机械化主管部门应当通过报纸、广播、电视、网络等方式开展农业机械应用技术、安全生产知识和有关法律、法规的宣传。
适用语境与履行义务
-/
def check_b059cde410f3_5 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "县级以上人民政府农业机械化主管部门", "", "通过报纸、广播、电视、网络等方式开展农业机械应用技术、安全生产知识和有关法律、法规的宣传", .duty⟩
theorem rule_b059cde410f3_5 (e : Evidence) :
    review check_b059cde410f3_5 e = outcome check_b059cde410f3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_5.context = .yes ∧ e.party check_b059cde410f3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_5.action = .yes ∧ qualification check_b059cde410f3_5 e = .yes :=
  review_iff check_b059cde410f3_5 e
example : tests check_b059cde410f3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第六条（节选）　各级农业机械化技术推广机构，应当根据当地农业和农村经济发展的需要，结合自治区优势特色农业生产实际，推广适应本地特点的先进适用农业机械新技术、新产品。
适用语境与履行义务
-/
def check_b059cde410f3_6 : Rule :=
  ⟨"各级农业机械化技术推广机构", "各级农业机械化技术推广机构", "", "根据当地农业和农村经济发展的需要，结合自治区优势特色农业生产实际，推广适应本地特点的先进适用农业机械新技术、新产品", .duty⟩
theorem rule_b059cde410f3_6 (e : Evidence) :
    review check_b059cde410f3_6 e = outcome check_b059cde410f3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_6.context = .yes ∧ e.party check_b059cde410f3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_6.action = .yes ∧ qualification check_b059cde410f3_6 e = .yes :=
  review_iff check_b059cde410f3_6 e
example : tests check_b059cde410f3_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第八条（节选）　自治区人民政府农业机械化主管部门应当会同有关部门根据农业结构调整、推广农业新技术和加快农业机械更新的需要，确定、调整并公布农业机械推广产品目录，为农民以及其他从事农业生产经营的组织和个人选购农业机械提供信息服务。
适用语境与履行义务
-/
def check_b059cde410f3_8 : Rule :=
  ⟨"自治区人民政府农业机械化主管部门", "自治区人民政府农业机械化主管部门", "", "会同有关部门根据农业结构调整、推广农业新技术和加快农业机械更新的需要，确定、调整并公布农业机械推广产品目录，为农民以及其他从事农业生产经营的组织和个人选购农业机械提供信息服务", .duty⟩
theorem rule_b059cde410f3_8 (e : Evidence) :
    review check_b059cde410f3_8 e = outcome check_b059cde410f3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_8.context = .yes ∧ e.party check_b059cde410f3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_8.action = .yes ∧ qualification check_b059cde410f3_8 e = .yes :=
  review_iff check_b059cde410f3_8 e
example : tests check_b059cde410f3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十条（节选）　自治区人民政府农业机械化主管部门应当会同有关部门制定并公布农业机械化示范基地建设标准。
适用语境与履行义务
-/
def check_b059cde410f3_10 : Rule :=
  ⟨"自治区人民政府农业机械化主管部门", "自治区人民政府农业机械化主管部门", "", "会同有关部门制定并公布农业机械化示范基地建设标准", .duty⟩
theorem rule_b059cde410f3_10 (e : Evidence) :
    review check_b059cde410f3_10 e = outcome check_b059cde410f3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_10.context = .yes ∧ e.party check_b059cde410f3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_10.action = .yes ∧ qualification check_b059cde410f3_10 e = .yes :=
  review_iff check_b059cde410f3_10 e
example : tests check_b059cde410f3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十二条（节选）　各级人民政府及有关部门应当鼓励和支持农民以及其他从事农业生产经营的组织和个人与农业机械作业组织按照自愿协商的原则开展有偿农业机械作业服务。
适用语境与履行义务
-/
def check_b059cde410f3_12 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "鼓励和支持农民以及其他从事农业生产经营的组织和个人与农业机械作业组织按照自愿协商的原则开展有偿农业机械作业服务", .duty⟩
theorem rule_b059cde410f3_12 (e : Evidence) :
    review check_b059cde410f3_12 e = outcome check_b059cde410f3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_12.context = .yes ∧ e.party check_b059cde410f3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_12.action = .yes ∧ qualification check_b059cde410f3_12 e = .yes :=
  review_iff check_b059cde410f3_12 e
example : tests check_b059cde410f3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第十六条（节选）　自治区人民政府农业机械化主管部门应当会同科学技术行政部门，根据农业生产实际，组织编制农业机械产品需求与科研导向目录，报自治区人民政府审定发布。
适用语境与履行义务
-/
def check_b059cde410f3_16 : Rule :=
  ⟨"自治区人民政府农业机械化主管部门", "自治区人民政府农业机械化主管部门", "", "会同科学技术行政部门，根据农业生产实际，组织编制农业机械产品需求与科研导向目录，报自治区人民政府审定发布", .duty⟩
theorem rule_b059cde410f3_16 (e : Evidence) :
    review check_b059cde410f3_16 e = outcome check_b059cde410f3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_16.context = .yes ∧ e.party check_b059cde410f3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_16.action = .yes ∧ qualification check_b059cde410f3_16 e = .yes :=
  review_iff check_b059cde410f3_16 e
example : tests check_b059cde410f3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十八条（节选）　自治区人民政府应当在农业发展资金安排中，适当倾斜支持国家和自治区确定的贫困县的农业机械化发展。
适用语境与履行义务
-/
def check_b059cde410f3_28 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "在农业发展资金安排中，适当倾斜支持国家和自治区确定的贫困县的农业机械化发展", .duty⟩
theorem rule_b059cde410f3_28 (e : Evidence) :
    review check_b059cde410f3_28 e = outcome check_b059cde410f3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b059cde410f3_28.context = .yes ∧ e.party check_b059cde410f3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b059cde410f3_28.action = .yes ∧ qualification check_b059cde410f3_28 e = .yes :=
  review_iff check_b059cde410f3_28 e
example : tests check_b059cde410f3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三条（节选）　在自治区行政区域内从事农业机械安全监督管理和驾驶、操作农业机械，以及与农业机械作业安全有关的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_db16ac8789e5_3 : Rule :=
  ⟨"在自治区行政区域内从事农业机械安全监督管理和驾驶、操作农业机械，以及与农业机械作业安全有关的单位和个人", "在自治区行政区域内从事农业机械安全监督管理和驾驶、操作农业机械，以及与农业机械作业安全有关的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_db16ac8789e5_3 (e : Evidence) :
    review check_db16ac8789e5_3 e = outcome check_db16ac8789e5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_3.context = .yes ∧ e.party check_db16ac8789e5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_3.action = .yes ∧ qualification check_db16ac8789e5_3 e = .yes :=
  review_iff check_db16ac8789e5_3 e
example : tests check_db16ac8789e5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第十九条（节选）　对不实行登记管理的农业机械，县级以上农机监理机构应当给予技术指导，提供便利和服务，并依法实施安全监督管理。
适用语境与履行义务
-/
def check_db16ac8789e5_19 : Rule :=
  ⟨"对不实行登记管理的农业机械", "县级以上农机监理机构", "", "给予技术指导，提供便利和服务，并依法实施安全监督管理", .duty⟩
theorem rule_db16ac8789e5_19 (e : Evidence) :
    review check_db16ac8789e5_19 e = outcome check_db16ac8789e5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_19.context = .yes ∧ e.party check_db16ac8789e5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_19.action = .yes ∧ qualification check_db16ac8789e5_19 e = .yes :=
  review_iff check_db16ac8789e5_19 e
example : tests check_db16ac8789e5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十七条（节选）　未取得驾驶操作证件或者被依法吊销、暂扣驾驶操作证件的，不得驾驶实行登记管理的农业机械。
适用语境与禁止行为
-/
def check_db16ac8789e5_27 : Rule :=
  ⟨"未取得驾驶操作证件或者被依法吊销、暂扣驾驶操作证件的", "未取得驾驶操作证件或者被依法吊销、暂扣驾驶操作证件的", "", "驾驶实行登记管理的农业机械", .ban⟩
theorem rule_db16ac8789e5_27 (e : Evidence) :
    review check_db16ac8789e5_27 e = outcome check_db16ac8789e5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_db16ac8789e5_27.context = .yes ∧ e.party check_db16ac8789e5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db16ac8789e5_27.action = .yes ∧ qualification check_db16ac8789e5_27 e = .yes :=
  review_iff check_db16ac8789e5_27 e
example : tests check_db16ac8789e5_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十二条（节选）　使用不易分解、有污染的塑料薄膜，其残膜应当回收，防止残膜对农业环境造成危害。
适用语境与履行义务
-/
def check_38c2bb4ab0e1_22 : Rule :=
  ⟨"使用不易分解、有污染的塑料薄膜", "其残膜", "", "回收，防止残膜对农业环境造成危害", .duty⟩
theorem rule_38c2bb4ab0e1_22 (e : Evidence) :
    review check_38c2bb4ab0e1_22 e = outcome check_38c2bb4ab0e1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_38c2bb4ab0e1_22.context = .yes ∧ e.party check_38c2bb4ab0e1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38c2bb4ab0e1_22.action = .yes ∧ qualification check_38c2bb4ab0e1_22 e = .yes :=
  review_iff check_38c2bb4ab0e1_22 e
example : tests check_38c2bb4ab0e1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三条（节选）　自治区人民政府应当制定农作物种业发展规划并组织实施，完善种业发展激励机制，提升种业科技创新能力，促进科技成果转化，协调解决种业工作中出现的重大问题。
适用语境与履行义务
-/
def check_d4664004c6ae_3 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "制定农作物种业发展规划并组织实施，完善种业发展激励机制，提升种业科技创新能力，促进科技成果转化，协调解决种业工作中出现的重大问题", .duty⟩
theorem rule_d4664004c6ae_3 (e : Evidence) :
    review check_d4664004c6ae_3 e = outcome check_d4664004c6ae_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_3.context = .yes ∧ e.party check_d4664004c6ae_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_3.action = .yes ∧ qualification check_d4664004c6ae_3 e = .yes :=
  review_iff check_d4664004c6ae_3 e
example : tests check_d4664004c6ae_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十四条（节选）　申请者可以直接申请国家级审定或者自治区级审定。
适用语境与选择办理
-/
def check_d4664004c6ae_14 : Rule :=
  ⟨"申请者", "申请者", "", "直接申请国家级审定或者自治区级审定", .choice⟩
theorem rule_d4664004c6ae_14 (e : Evidence) :
    review check_d4664004c6ae_14 e = outcome check_d4664004c6ae_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_14.context = .yes ∧ e.party check_d4664004c6ae_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_14.action = .yes ∧ qualification check_d4664004c6ae_14 e = .yes :=
  review_iff check_d4664004c6ae_14 e
example : tests check_d4664004c6ae_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十条（节选）　支持推广使用高效、安全制种采种技术和先进适用的制种采种机械，符合条件的制种采种机械应当纳入农机具购置补贴范围。
适用语境与履行义务
-/
def check_d4664004c6ae_30 : Rule :=
  ⟨"支持推广使用高效、安全制种采种技术和先进适用的制种采种机械", "符合条件的制种采种机械", "", "纳入农机具购置补贴范围", .duty⟩
theorem rule_d4664004c6ae_30 (e : Evidence) :
    review check_d4664004c6ae_30 e = outcome check_d4664004c6ae_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_30.context = .yes ∧ e.party check_d4664004c6ae_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_30.action = .yes ∧ qualification check_d4664004c6ae_30 e = .yes :=
  review_iff check_d4664004c6ae_30 e
example : tests check_d4664004c6ae_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十五条（节选）　自治区人民政府农业农村主管部门应当会同发展改革、科技、财政等有关部门，加强南繁广西基地建设和管理，加大扶持力度，推动南繁广西基地可持续发展。
适用语境与履行义务
-/
def check_d4664004c6ae_35 : Rule :=
  ⟨"自治区人民政府农业农村主管部门", "自治区人民政府农业农村主管部门", "", "会同发展改革、科技、财政等有关部门，加强南繁广西基地建设和管理，加大扶持力度，推动南繁广西基地可持续发展", .duty⟩
theorem rule_d4664004c6ae_35 (e : Evidence) :
    review check_d4664004c6ae_35 e = outcome check_d4664004c6ae_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4664004c6ae_35.context = .yes ∧ e.party check_d4664004c6ae_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4664004c6ae_35.action = .yes ∧ qualification check_d4664004c6ae_35 e = .yes :=
  review_iff check_d4664004c6ae_35 e
example : tests check_d4664004c6ae_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十一条（节选）　规模化供水工程应当按照有关规定组建项目法人并负责工程建设。
适用语境与履行义务
-/
def check_a762b80d8c52_11 : Rule :=
  ⟨"规模化供水工程", "规模化供水工程", "", "按照有关规定组建项目法人并负责工程建设", .duty⟩
theorem rule_a762b80d8c52_11 (e : Evidence) :
    review check_a762b80d8c52_11 e = outcome check_a762b80d8c52_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_11.context = .yes ∧ e.party check_a762b80d8c52_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_11.action = .yes ∧ qualification check_a762b80d8c52_11 e = .yes :=
  review_iff check_a762b80d8c52_11 e
example : tests check_a762b80d8c52_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十五条（节选）　农村供水工程按照谁投资谁所有的原则或者按照出资协议确定产权，产权所有者应当确定运行管护主体。
适用语境与履行义务
-/
def check_a762b80d8c52_15 : Rule :=
  ⟨"农村供水工程按照谁投资谁所有的原则或者按照出资协议确定产权", "产权所有者", "", "确定运行管护主体", .duty⟩
theorem rule_a762b80d8c52_15 (e : Evidence) :
    review check_a762b80d8c52_15 e = outcome check_a762b80d8c52_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_15.context = .yes ∧ e.party check_a762b80d8c52_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_15.action = .yes ∧ qualification check_a762b80d8c52_15 e = .yes :=
  review_iff check_a762b80d8c52_15 e
example : tests check_a762b80d8c52_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十六条（节选）　运行管护主体应当建立健全管护制度,明确管护责任,落实运行管护与安全生产措施,保证供水工程正常供水。
适用语境与履行义务
-/
def check_a762b80d8c52_16 : Rule :=
  ⟨"运行管护主体", "运行管护主体", "", "建立健全管护制度,明确管护责任,落实运行管护与安全生产措施,保证供水工程正常供水", .duty⟩
theorem rule_a762b80d8c52_16 (e : Evidence) :
    review check_a762b80d8c52_16 e = outcome check_a762b80d8c52_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_16.context = .yes ∧ e.party check_a762b80d8c52_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_16.action = .yes ∧ qualification check_a762b80d8c52_16 e = .yes :=
  review_iff check_a762b80d8c52_16 e
example : tests check_a762b80d8c52_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十五条（节选）　新建规模化供水工程水质应当符合国家生活饮用水卫生标准。
适用语境与履行义务
-/
def check_a762b80d8c52_25 : Rule :=
  ⟨"新建规模化供水工程水质", "新建规模化供水工程水质", "", "符合国家生活饮用水卫生标准", .duty⟩
theorem rule_a762b80d8c52_25 (e : Evidence) :
    review check_a762b80d8c52_25 e = outcome check_a762b80d8c52_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_25.context = .yes ∧ e.party check_a762b80d8c52_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_25.action = .yes ∧ qualification check_a762b80d8c52_25 e = .yes :=
  review_iff check_a762b80d8c52_25 e
example : tests check_a762b80d8c52_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十八条（节选）　运行管护主体应当保持供水安全稳定,按照价格标准计量收费,规范供水档案管理,设立服务电话并向社会公布,接受用水户监督。
适用语境与履行义务
-/
def check_a762b80d8c52_28 : Rule :=
  ⟨"运行管护主体", "运行管护主体", "", "保持供水安全稳定,按照价格标准计量收费,规范供水档案管理,设立服务电话并向社会公布,接受用水户监督", .duty⟩
theorem rule_a762b80d8c52_28 (e : Evidence) :
    review check_a762b80d8c52_28 e = outcome check_a762b80d8c52_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_28.context = .yes ∧ e.party check_a762b80d8c52_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_28.action = .yes ∧ qualification check_a762b80d8c52_28 e = .yes :=
  review_iff check_a762b80d8c52_28 e
example : tests check_a762b80d8c52_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十条（节选）　入户水表应当依法检定合格。
限定方式与履行义务
-/
def check_a762b80d8c52_30 : Rule :=
  ⟨"入户水表", "入户水表", "依法", "检定合格", .duty⟩
theorem rule_a762b80d8c52_30 (e : Evidence) :
    review check_a762b80d8c52_30 e = outcome check_a762b80d8c52_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a762b80d8c52_30.context = .yes ∧ e.party check_a762b80d8c52_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a762b80d8c52_30.action = .yes ∧ qualification check_a762b80d8c52_30 e = .yes :=
  review_iff check_a762b80d8c52_30 e
example : tests check_a762b80d8c52_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三条（节选）　农村公路发展应当遵循统筹规划、因地制宜、安全适用、生态环保和建设、养护、运营、管理并重的原则。
适用语境与履行义务
-/
def check_b794883fe0ab_3 : Rule :=
  ⟨"农村公路发展", "农村公路发展", "", "遵循统筹规划、因地制宜、安全适用、生态环保和建设、养护、运营、管理并重的原则", .duty⟩
theorem rule_b794883fe0ab_3 (e : Evidence) :
    review check_b794883fe0ab_3 e = outcome check_b794883fe0ab_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_3.context = .yes ∧ e.party check_b794883fe0ab_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_3.action = .yes ∧ qualification check_b794883fe0ab_3 e = .yes :=
  review_iff check_b794883fe0ab_3 e
example : tests check_b794883fe0ab_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第九条（节选）　农村客运站点和物流网点应当与农村公路统一规划、统筹建设。
适用语境与履行义务
-/
def check_b794883fe0ab_9 : Rule :=
  ⟨"农村客运站点和物流网点", "农村客运站点和物流网点", "", "与农村公路统一规划、统筹建设", .duty⟩
theorem rule_b794883fe0ab_9 (e : Evidence) :
    review check_b794883fe0ab_9 e = outcome check_b794883fe0ab_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_9.context = .yes ∧ e.party check_b794883fe0ab_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_9.action = .yes ∧ qualification check_b794883fe0ab_9 e = .yes :=
  review_iff check_b794883fe0ab_9 e
example : tests check_b794883fe0ab_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十三条（节选）　农村公路建设应当优先利用现有道路改建和扩建。
适用语境与履行义务
-/
def check_b794883fe0ab_13 : Rule :=
  ⟨"农村公路建设", "农村公路建设", "", "优先利用现有道路改建和扩建", .duty⟩
theorem rule_b794883fe0ab_13 (e : Evidence) :
    review check_b794883fe0ab_13 e = outcome check_b794883fe0ab_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_13.context = .yes ∧ e.party check_b794883fe0ab_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_13.action = .yes ∧ qualification check_b794883fe0ab_13 e = .yes :=
  review_iff check_b794883fe0ab_13 e
example : tests check_b794883fe0ab_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十四条（节选）　农村公路保洁、绿化等日常养护工作可以通过个人、家庭分段承包等方式交由沿线村（居）民实施，并给予合理的劳动报酬。
适用语境与选择办理
-/
def check_b794883fe0ab_24 : Rule :=
  ⟨"农村公路保洁、绿化等日常养护工作", "农村公路保洁、绿化等日常养护工作", "", "通过个人、家庭分段承包等方式交由沿线村（居）民实施，并给予合理的劳动报酬", .choice⟩
theorem rule_b794883fe0ab_24 (e : Evidence) :
    review check_b794883fe0ab_24 e = outcome check_b794883fe0ab_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_24.context = .yes ∧ e.party check_b794883fe0ab_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_24.action = .yes ∧ qualification check_b794883fe0ab_24 e = .yes :=
  review_iff check_b794883fe0ab_24 e
example : tests check_b794883fe0ab_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十七条（节选）　发现农村公路损毁、交通中断或者侵害路产路权的行为等情况时，应当按照国家及自治区有关规定处置和报告。
适用语境与履行义务
-/
def check_b794883fe0ab_27 : Rule :=
  ⟨"发现农村公路损毁、交通中断或者侵害路产路权的行为等情况时", "发现农村公路损毁、交通中断或者侵害路产路权的行为等情况时", "", "按照国家及自治区有关规定处置和报告", .duty⟩
theorem rule_b794883fe0ab_27 (e : Evidence) :
    review check_b794883fe0ab_27 e = outcome check_b794883fe0ab_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_27.context = .yes ∧ e.party check_b794883fe0ab_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_27.action = .yes ∧ qualification check_b794883fe0ab_27 e = .yes :=
  review_iff check_b794883fe0ab_27 e
example : tests check_b794883fe0ab_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十一条（节选）　农村公路的运营应当坚持政府主导、社会化经营、因地制宜、城乡统筹、以城带乡、客货并举、运邮结合的原则。
适用语境与履行义务
-/
def check_b794883fe0ab_31 : Rule :=
  ⟨"农村公路的运营", "农村公路的运营", "", "坚持政府主导、社会化经营、因地制宜、城乡统筹、以城带乡、客货并举、运邮结合的原则", .duty⟩
theorem rule_b794883fe0ab_31 (e : Evidence) :
    review check_b794883fe0ab_31 e = outcome check_b794883fe0ab_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_31.context = .yes ∧ e.party check_b794883fe0ab_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_31.action = .yes ∧ qualification check_b794883fe0ab_31 e = .yes :=
  review_iff check_b794883fe0ab_31 e
example : tests check_b794883fe0ab_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十四条（节选）　占用、挖掘村道或者使村道改线的，建设单位应当按照不低于该段公路原有的技术标准予以修复、改建或者给予相应的经济补偿。
适用语境与履行义务
-/
def check_b794883fe0ab_44 : Rule :=
  ⟨"占用、挖掘村道或者使村道改线的", "建设单位", "", "按照不低于该段公路原有的技术标准予以修复、改建或者给予相应的经济补偿", .duty⟩
theorem rule_b794883fe0ab_44 (e : Evidence) :
    review check_b794883fe0ab_44 e = outcome check_b794883fe0ab_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_b794883fe0ab_44.context = .yes ∧ e.party check_b794883fe0ab_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b794883fe0ab_44.action = .yes ∧ qualification check_b794883fe0ab_44 e = .yes :=
  review_iff check_b794883fe0ab_44 e
example : tests check_b794883fe0ab_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二条（节选）　在本自治区行政区域内，从事农村能源（包括农村生活、生产使用的沼气、秸秆、薪柴、太阳能、风能、地热能、微水能、潮汐能等）建设、管理、使用以及从事农村能源设备、器材生产、经营的单位和个人，应当遵守本条例。
适用语境与履行义务
-/
def check_81c1f7a66fad_2 : Rule :=
  ⟨"在本自治区行政区域内，从事农村能源（包括农村生活、生产使用的沼气、秸秆、薪柴、太阳能、风能、地热能、微水能、潮汐能等）建设、管理、使用以及从事农村能源设备、器材生产、经营的单位和个人", "在本自治区行政区域内，从事农村能源（包括农村生活、生产使用的沼气、秸秆、薪柴、太阳能、风能、地热能、微水能、潮汐能等）建设、管理、使用以及从事农村能源设备、器材生产、经营的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_81c1f7a66fad_2 (e : Evidence) :
    review check_81c1f7a66fad_2 e = outcome check_81c1f7a66fad_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1f7a66fad_2.context = .yes ∧ e.party check_81c1f7a66fad_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1f7a66fad_2.action = .yes ∧ qualification check_81c1f7a66fad_2 e = .yes :=
  review_iff check_81c1f7a66fad_2 e
example : tests check_81c1f7a66fad_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第三条（节选）　农村能源建设与管理应当遵循开发与节约并举和因地制宜、多能互补、综合利用、讲求效益的原则。
适用语境与履行义务
-/
def check_81c1f7a66fad_3 : Rule :=
  ⟨"农村能源建设与管理", "农村能源建设与管理", "", "遵循开发与节约并举和因地制宜、多能互补、综合利用、讲求效益的原则", .duty⟩
theorem rule_81c1f7a66fad_3 (e : Evidence) :
    review check_81c1f7a66fad_3 e = outcome check_81c1f7a66fad_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1f7a66fad_3.context = .yes ∧ e.party check_81c1f7a66fad_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1f7a66fad_3.action = .yes ∧ qualification check_81c1f7a66fad_3 e = .yes :=
  review_iff check_81c1f7a66fad_3 e
example : tests check_81c1f7a66fad_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第九条（节选）　新建、改建农村住房时，根据实际情况可以配建沼气池。
适用语境与选择办理
-/
def check_81c1f7a66fad_9 : Rule :=
  ⟨"新建、改建农村住房时", "根据实际情况", "", "配建沼气池", .choice⟩
theorem rule_81c1f7a66fad_9 (e : Evidence) :
    review check_81c1f7a66fad_9 e = outcome check_81c1f7a66fad_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1f7a66fad_9.context = .yes ∧ e.party check_81c1f7a66fad_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1f7a66fad_9.action = .yes ∧ qualification check_81c1f7a66fad_9 e = .yes :=
  review_iff check_81c1f7a66fad_9 e
example : tests check_81c1f7a66fad_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十条（节选）　小城镇、小康村建设应当有计划地兴建生活污水沼气净化工程、太阳能利用等工程，并与小城镇、小康村建设同步进行。
适用语境与履行义务
-/
def check_81c1f7a66fad_10 : Rule :=
  ⟨"小城镇、小康村建设", "小城镇、小康村建设", "", "有计划地兴建生活污水沼气净化工程、太阳能利用等工程，并与小城镇、小康村建设同步进行", .duty⟩
theorem rule_81c1f7a66fad_10 (e : Evidence) :
    review check_81c1f7a66fad_10 e = outcome check_81c1f7a66fad_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1f7a66fad_10.context = .yes ∧ e.party check_81c1f7a66fad_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1f7a66fad_10.action = .yes ∧ qualification check_81c1f7a66fad_10 e = .yes :=
  review_iff check_81c1f7a66fad_10 e
example : tests check_81c1f7a66fad_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第四条（节选）　承包方依照承包合同享有的承包经营权受法律保护，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_3b4bc875ad85_4 : Rule :=
  ⟨"承包方依照承包合同享有的承包经营权受法律保护", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_3b4bc875ad85_4 (e : Evidence) :
    review check_3b4bc875ad85_4 e = outcome check_3b4bc875ad85_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b4bc875ad85_4.context = .yes ∧ e.party check_3b4bc875ad85_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b4bc875ad85_4.action = .yes ∧ qualification check_3b4bc875ad85_4 e = .yes :=
  review_iff check_3b4bc875ad85_4 e
example : tests check_3b4bc875ad85_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十五条（节选）　农村集体经济组织所有的荒山、荒地、荒水、荒滩的使用权，依法可以采取招标承包、租赁等方式进行开发利用，所取得的资金，归农村集体经济组织所有，用于扩大再生产。
适用语境与选择办理
-/
def check_7fdd8cbc6f7a_15 : Rule :=
  ⟨"农村集体经济组织所有的荒山、荒地、荒水、荒滩的使用权", "依法", "", "采取招标承包、租赁等方式进行开发利用，所取得的资金，归农村集体经济组织所有，用于扩大再生产", .choice⟩
theorem rule_7fdd8cbc6f7a_15 (e : Evidence) :
    review check_7fdd8cbc6f7a_15 e = outcome check_7fdd8cbc6f7a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fdd8cbc6f7a_15.context = .yes ∧ e.party check_7fdd8cbc6f7a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fdd8cbc6f7a_15.action = .yes ∧ qualification check_7fdd8cbc6f7a_15 e = .yes :=
  review_iff check_7fdd8cbc6f7a_15 e
example : tests check_7fdd8cbc6f7a_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三条（节选）　处理劳动人事争议应当遵循合法、公正、及时、着重调解的原则，坚持预防为主、基层为主、调解为主，依法保护当事人的合法权益。
适用语境与履行义务
-/
def check_ee0877faad2f_3 : Rule :=
  ⟨"处理劳动人事争议", "处理劳动人事争议", "", "遵循合法、公正、及时、着重调解的原则，坚持预防为主、基层为主、调解为主，依法保护当事人的合法权益", .duty⟩
theorem rule_ee0877faad2f_3 (e : Evidence) :
    review check_ee0877faad2f_3 e = outcome check_ee0877faad2f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_3.context = .yes ∧ e.party check_ee0877faad2f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_3.action = .yes ∧ qualification check_ee0877faad2f_3 e = .yes :=
  review_iff check_ee0877faad2f_3 e
example : tests check_ee0877faad2f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第九条（节选）　劳动人事争议案件多发的地区，司法行政部门、地方总工会可以在劳动人事争议调解组织、仲裁委员会派驻法律服务工作人员。
适用语境与选择办理
-/
def check_ee0877faad2f_9 : Rule :=
  ⟨"劳动人事争议案件多发的地区", "司法行政部门、地方总工会", "", "在劳动人事争议调解组织、仲裁委员会派驻法律服务工作人员", .choice⟩
theorem rule_ee0877faad2f_9 (e : Evidence) :
    review check_ee0877faad2f_9 e = outcome check_ee0877faad2f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_9.context = .yes ∧ e.party check_ee0877faad2f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_9.action = .yes ∧ qualification check_ee0877faad2f_9 e = .yes :=
  review_iff check_ee0877faad2f_9 e
example : tests check_ee0877faad2f_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十四条（节选）　用人单位设立的劳动人事争议调解组织，可以调解本单位及其管理的单位发生的劳动人事争议。
适用语境与选择办理
-/
def check_ee0877faad2f_24 : Rule :=
  ⟨"用人单位设立的劳动人事争议调解组织", "用人单位设立的劳动人事争议调解组织", "", "调解本单位及其管理的单位发生的劳动人事争议", .choice⟩
theorem rule_ee0877faad2f_24 (e : Evidence) :
    review check_ee0877faad2f_24 e = outcome check_ee0877faad2f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_24.context = .yes ∧ e.party check_ee0877faad2f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_24.action = .yes ∧ qualification check_ee0877faad2f_24 e = .yes :=
  review_iff check_ee0877faad2f_24 e
example : tests check_ee0877faad2f_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十七条（节选）　劳动者一方在十人以上并有共同请求的集体劳动人事争议、履行集体合同发生的劳动人事争议等重大劳动人事争议，仲裁委员会可以组织地方总工会、用人单位代表组织或者用人单位主管部门等有关方面代表参加仲裁调解活动，协助解决争议。
适用语境与选择办理
-/
def check_ee0877faad2f_47 : Rule :=
  ⟨"劳动者一方在十人以上并有共同请求的集体劳动人事争议、履行集体合同发生的劳动人事争议等重大劳动人事争议", "仲裁委员会", "", "组织地方总工会、用人单位代表组织或者用人单位主管部门等有关方面代表参加仲裁调解活动，协助解决争议", .choice⟩
theorem rule_ee0877faad2f_47 (e : Evidence) :
    review check_ee0877faad2f_47 e = outcome check_ee0877faad2f_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_47.context = .yes ∧ e.party check_ee0877faad2f_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_47.action = .yes ∧ qualification check_ee0877faad2f_47 e = .yes :=
  review_iff check_ee0877faad2f_47 e
example : tests check_ee0877faad2f_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第四十九条（节选）　举证期限届满后，仲裁庭可以根据查明案件事实的需要，要求当事人在指定期限内补充提交证据并组织质证。
适用语境与选择办理
-/
def check_ee0877faad2f_49 : Rule :=
  ⟨"举证期限届满后", "仲裁庭", "", "根据查明案件事实的需要，要求当事人在指定期限内补充提交证据并组织质证", .choice⟩
theorem rule_ee0877faad2f_49 (e : Evidence) :
    review check_ee0877faad2f_49 e = outcome check_ee0877faad2f_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_49.context = .yes ∧ e.party check_ee0877faad2f_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_49.action = .yes ∧ qualification check_ee0877faad2f_49 e = .yes :=
  review_iff check_ee0877faad2f_49 e
example : tests check_ee0877faad2f_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十四条（节选）　仲裁委员会送达仲裁文书可以依法采取直接送达、留置送达、委托送达、邮寄送达、电子送达、转交送达等方式。
适用语境与选择办理
-/
def check_ee0877faad2f_54 : Rule :=
  ⟨"仲裁委员会送达仲裁文书", "仲裁委员会送达仲裁文书", "", "依法采取直接送达、留置送达、委托送达、邮寄送达、电子送达、转交送达等方式", .choice⟩
theorem rule_ee0877faad2f_54 (e : Evidence) :
    review check_ee0877faad2f_54 e = outcome check_ee0877faad2f_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0877faad2f_54.context = .yes ∧ e.party check_ee0877faad2f_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0877faad2f_54.action = .yes ∧ qualification check_ee0877faad2f_54 e = .yes :=
  review_iff check_ee0877faad2f_54 e
example : tests check_ee0877faad2f_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第九条（节选）　根据北海银滩保护的需要，北海市人民政府可以依法对北海银滩核心保护区内的单位和居民实行搬迁安置。
适用语境与选择办理
-/
def check_a758dd9a3a8e_9 : Rule :=
  ⟨"根据北海银滩保护的需要", "北海市人民政府", "", "依法对北海银滩核心保护区内的单位和居民实行搬迁安置", .choice⟩
theorem rule_a758dd9a3a8e_9 (e : Evidence) :
    review check_a758dd9a3a8e_9 e = outcome check_a758dd9a3a8e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_9.context = .yes ∧ e.party check_a758dd9a3a8e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_9.action = .yes ∧ qualification check_a758dd9a3a8e_9 e = .yes :=
  review_iff check_a758dd9a3a8e_9 e
example : tests check_a758dd9a3a8e_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十二条（节选）　根据北海银滩核心保护区控制性详细规划的实施需要，北海市城乡规划主管部门可以组织编制北海银滩重要地块的修建性详细规划，报北海市人民政府批准后实施。
适用语境与选择办理
-/
def check_a758dd9a3a8e_12 : Rule :=
  ⟨"根据北海银滩核心保护区控制性详细规划的实施需要", "北海市城乡规划主管部门", "", "组织编制北海银滩重要地块的修建性详细规划，报北海市人民政府批准后实施", .choice⟩
theorem rule_a758dd9a3a8e_12 (e : Evidence) :
    review check_a758dd9a3a8e_12 e = outcome check_a758dd9a3a8e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_12.context = .yes ∧ e.party check_a758dd9a3a8e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_12.action = .yes ∧ qualification check_a758dd9a3a8e_12 e = .yes :=
  review_iff check_a758dd9a3a8e_12 e
example : tests check_a758dd9a3a8e_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十七条（节选）　严格控制在北海银滩保护范围内开采地下水，地下水的开发利用应当符合水功能区划和地下水保护规划的要求。
适用语境与履行义务
-/
def check_a758dd9a3a8e_17 : Rule :=
  ⟨"严格控制在北海银滩保护范围内开采地下水", "地下水的开发利用", "", "符合水功能区划和地下水保护规划的要求", .duty⟩
theorem rule_a758dd9a3a8e_17 (e : Evidence) :
    review check_a758dd9a3a8e_17 e = outcome check_a758dd9a3a8e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_17.context = .yes ∧ e.party check_a758dd9a3a8e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_17.action = .yes ∧ qualification check_a758dd9a3a8e_17 e = .yes :=
  review_iff check_a758dd9a3a8e_17 e
example : tests check_a758dd9a3a8e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十条（节选）　经批准的北海银滩保护范围内的建设项目，其布局、高度、体量、造型、风格、色调应当与周围自然景观和环境相协调。
适用语境与履行义务
-/
def check_a758dd9a3a8e_20 : Rule :=
  ⟨"经批准的北海银滩保护范围内的建设项目", "其布局、高度、体量、造型、风格、色调", "", "与周围自然景观和环境相协调", .duty⟩
theorem rule_a758dd9a3a8e_20 (e : Evidence) :
    review check_a758dd9a3a8e_20 e = outcome check_a758dd9a3a8e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_20.context = .yes ∧ e.party check_a758dd9a3a8e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_20.action = .yes ∧ qualification check_a758dd9a3a8e_20 e = .yes :=
  review_iff check_a758dd9a3a8e_20 e
example : tests check_a758dd9a3a8e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十三条（节选）　各类污水应当按规定进入市政污水管网。
适用语境与履行义务
-/
def check_a758dd9a3a8e_23 : Rule :=
  ⟨"各类污水", "各类污水", "", "按规定进入市政污水管网", .duty⟩
theorem rule_a758dd9a3a8e_23 (e : Evidence) :
    review check_a758dd9a3a8e_23 e = outcome check_a758dd9a3a8e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_23.context = .yes ∧ e.party check_a758dd9a3a8e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_23.action = .yes ∧ qualification check_a758dd9a3a8e_23 e = .yes :=
  review_iff check_a758dd9a3a8e_23 e
example : tests check_a758dd9a3a8e_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十九条（节选）　海洋行政主管部门应当定期对北海银滩海水浴场及北海银滩近岸海域水质实施监测，并将监测结果及时公布。
适用语境与履行义务
-/
def check_a758dd9a3a8e_29 : Rule :=
  ⟨"海洋行政主管部门", "海洋行政主管部门", "", "定期对北海银滩海水浴场及北海银滩近岸海域水质实施监测，并将监测结果及时公布", .duty⟩
theorem rule_a758dd9a3a8e_29 (e : Evidence) :
    review check_a758dd9a3a8e_29 e = outcome check_a758dd9a3a8e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a758dd9a3a8e_29.context = .yes ∧ e.party check_a758dd9a3a8e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a758dd9a3a8e_29.action = .yes ∧ qualification check_a758dd9a3a8e_29 e = .yes :=
  review_iff check_a758dd9a3a8e_29 e
example : tests check_a758dd9a3a8e_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二条（节选）　在本自治区行政区域内从事商品经营和营利性服务的经营者，以及从事与市场竞争有关活动的其他组织和个人，必须遵守本条例。
适用语境与履行义务
-/
def check_1249672d3bd7_2 : Rule :=
  ⟨"在本自治区行政区域内从事商品经营和营利性服务的经营者，以及从事与市场竞争有关活动的其他组织和个人", "在本自治区行政区域内从事商品经营和营利性服务的经营者，以及从事与市场竞争有关活动的其他组织和个人", "", "遵守本条例", .duty⟩
theorem rule_1249672d3bd7_2 (e : Evidence) :
    review check_1249672d3bd7_2 e = outcome check_1249672d3bd7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1249672d3bd7_2.context = .yes ∧ e.party check_1249672d3bd7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1249672d3bd7_2.action = .yes ∧ qualification check_1249672d3bd7_2 e = .yes :=
  review_iff check_1249672d3bd7_2 e
example : tests check_1249672d3bd7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三条（节选）　经营者在商品交易中，应当遵循自愿、平等、公平、诚实信用原则。
适用语境与履行义务
-/
def check_1249672d3bd7_3 : Rule :=
  ⟨"经营者在商品交易中", "经营者在商品交易中", "", "遵循自愿、平等、公平、诚实信用原则", .duty⟩
theorem rule_1249672d3bd7_3 (e : Evidence) :
    review check_1249672d3bd7_3 e = outcome check_1249672d3bd7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1249672d3bd7_3.context = .yes ∧ e.party check_1249672d3bd7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1249672d3bd7_3.action = .yes ∧ qualification check_1249672d3bd7_3 e = .yes :=
  review_iff check_1249672d3bd7_3 e
example : tests check_1249672d3bd7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十四条（节选）　经营者销售商品，不得违背购买者的意愿搭售商品或者附加其他不合理的条件。
适用语境与禁止行为
-/
def check_1249672d3bd7_14 : Rule :=
  ⟨"经营者销售商品", "经营者销售商品", "", "违背购买者的意愿搭售商品或者附加其他不合理的条件", .ban⟩
theorem rule_1249672d3bd7_14 (e : Evidence) :
    review check_1249672d3bd7_14 e = outcome check_1249672d3bd7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1249672d3bd7_14.context = .yes ∧ e.party check_1249672d3bd7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1249672d3bd7_14.action = .yes ∧ qualification check_1249672d3bd7_14 e = .yes :=
  review_iff check_1249672d3bd7_14 e
example : tests check_1249672d3bd7_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十七条（节选）　经营者不得捏造、散布虚假事实，损害竞争对手的商业信誉、商品声誉。
适用语境与禁止行为
-/
def check_1249672d3bd7_17 : Rule :=
  ⟨"经营者", "经营者", "", "捏造、散布虚假事实，损害竞争对手的商业信誉、商品声誉", .ban⟩
theorem rule_1249672d3bd7_17 (e : Evidence) :
    review check_1249672d3bd7_17 e = outcome check_1249672d3bd7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1249672d3bd7_17.context = .yes ∧ e.party check_1249672d3bd7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1249672d3bd7_17.action = .yes ∧ qualification check_1249672d3bd7_17 e = .yes :=
  review_iff check_1249672d3bd7_17 e
example : tests check_1249672d3bd7_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第九条（节选）　捐献、捐资、认养古树名木的单位和个人可以在古树名木保护牌中享有一定期限的署名权。
适用语境与选择办理
-/
def check_84cb87b14cc1_9 : Rule :=
  ⟨"捐献、捐资、认养古树名木的单位和个人", "捐献、捐资、认养古树名木的单位和个人", "", "在古树名木保护牌中享有一定期限的署名权", .choice⟩
theorem rule_84cb87b14cc1_9 (e : Evidence) :
    review check_84cb87b14cc1_9 e = outcome check_84cb87b14cc1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_84cb87b14cc1_9.context = .yes ∧ e.party check_84cb87b14cc1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84cb87b14cc1_9.action = .yes ∧ qualification check_84cb87b14cc1_9 e = .yes :=
  review_iff check_84cb87b14cc1_9 e
example : tests check_84cb87b14cc1_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十四条（节选）　诉讼活动中，对本条例第三条所列鉴定事项发生争议，需要进行司法鉴定的，应当委托司法行政部门登记名册中的司法鉴定机构进行司法鉴定。
适用语境与履行义务
-/
def check_31a6894971ec_24 : Rule :=
  ⟨"诉讼活动中，对本条例第三条所列鉴定事项发生争议，需要进行司法鉴定的", "诉讼活动中，对本条例第三条所列鉴定事项发生争议，需要进行司法鉴定的", "", "委托司法行政部门登记名册中的司法鉴定机构进行司法鉴定", .duty⟩
theorem rule_31a6894971ec_24 (e : Evidence) :
    review check_31a6894971ec_24 e = outcome check_31a6894971ec_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a6894971ec_24.context = .yes ∧ e.party check_31a6894971ec_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a6894971ec_24.action = .yes ∧ qualification check_31a6894971ec_24 e = .yes :=
  review_iff check_31a6894971ec_24 e
example : tests check_31a6894971ec_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十八条（节选）　司法鉴定机构受理委托后，应当指定本机构两名以上具有委托鉴定事项执业资格的司法鉴定人进行鉴定。
适用语境与履行义务
-/
def check_31a6894971ec_28 : Rule :=
  ⟨"司法鉴定机构受理委托后", "司法鉴定机构受理委托后", "", "指定本机构两名以上具有委托鉴定事项执业资格的司法鉴定人进行鉴定", .duty⟩
theorem rule_31a6894971ec_28 (e : Evidence) :
    review check_31a6894971ec_28 e = outcome check_31a6894971ec_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a6894971ec_28.context = .yes ∧ e.party check_31a6894971ec_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a6894971ec_28.action = .yes ∧ qualification check_31a6894971ec_28 e = .yes :=
  review_iff check_31a6894971ec_28 e
example : tests check_31a6894971ec_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十六条（节选）　对初次鉴定有争议的重大疑难鉴定事项，或者经两次以上鉴定后仍有争议的鉴定事项，司法鉴定协会可以接受司法机关的委托组织有关专家进行论证，提供咨询意见。
适用语境与选择办理
-/
def check_31a6894971ec_36 : Rule :=
  ⟨"对初次鉴定有争议的重大疑难鉴定事项，或者经两次以上鉴定后仍有争议的鉴定事项", "司法鉴定协会", "", "接受司法机关的委托组织有关专家进行论证，提供咨询意见", .choice⟩
theorem rule_31a6894971ec_36 (e : Evidence) :
    review check_31a6894971ec_36 e = outcome check_31a6894971ec_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a6894971ec_36.context = .yes ∧ e.party check_31a6894971ec_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a6894971ec_36.action = .yes ∧ qualification check_31a6894971ec_36 e = .yes :=
  review_iff check_31a6894971ec_36 e
example : tests check_31a6894971ec_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十三条（节选）　司法鉴定机构被吊销《司法鉴定许可证》的，其负责人三年内不得申请从事司法鉴定业务。
适用语境与禁止行为
-/
def check_31a6894971ec_43 : Rule :=
  ⟨"司法鉴定机构被吊销《司法鉴定许可证》的", "其负责人三年内", "", "申请从事司法鉴定业务", .ban⟩
theorem rule_31a6894971ec_43 (e : Evidence) :
    review check_31a6894971ec_43 e = outcome check_31a6894971ec_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a6894971ec_43.context = .yes ∧ e.party check_31a6894971ec_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a6894971ec_43.action = .yes ∧ qualification check_31a6894971ec_43 e = .yes :=
  review_iff check_31a6894971ec_43 e
example : tests check_31a6894971ec_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十五条（节选）　常委会会议审议专项工作报告时，报告机关应当派有关负责人员到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_4bcaa70420bf_15 : Rule :=
  ⟨"常委会会议审议专项工作报告时", "报告机关", "", "派有关负责人员到会，听取意见，回答询问", .duty⟩
theorem rule_4bcaa70420bf_15 (e : Evidence) :
    review check_4bcaa70420bf_15 e = outcome check_4bcaa70420bf_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcaa70420bf_15.context = .yes ∧ e.party check_4bcaa70420bf_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcaa70420bf_15.action = .yes ∧ qualification check_4bcaa70420bf_15 e = .yes :=
  review_iff check_4bcaa70420bf_15 e
example : tests check_4bcaa70420bf_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十六条（节选）　审议意见应当包括对专项工作报告的总体评价、存在的主要问题、改进工作的建议和报告研究处理情况的时限。
适用语境与履行义务
-/
def check_4bcaa70420bf_16 : Rule :=
  ⟨"审议意见", "审议意见", "", "包括对专项工作报告的总体评价、存在的主要问题、改进工作的建议和报告研究处理情况的时限", .duty⟩
theorem rule_4bcaa70420bf_16 (e : Evidence) :
    review check_4bcaa70420bf_16 e = outcome check_4bcaa70420bf_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcaa70420bf_16.context = .yes ∧ e.party check_4bcaa70420bf_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcaa70420bf_16.action = .yes ∧ qualification check_4bcaa70420bf_16 e = .yes :=
  review_iff check_4bcaa70420bf_16 e
example : tests check_4bcaa70420bf_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十七条（节选）　必要时，主任会议可以决定将该报告提请常委会会议审议。
适用语境与选择办理
-/
def check_4bcaa70420bf_17 : Rule :=
  ⟨"必要时", "主任会议", "", "决定将该报告提请常委会会议审议", .choice⟩
theorem rule_4bcaa70420bf_17 (e : Evidence) :
    review check_4bcaa70420bf_17 e = outcome check_4bcaa70420bf_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcaa70420bf_17.context = .yes ∧ e.party check_4bcaa70420bf_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcaa70420bf_17.action = .yes ∧ qualification check_4bcaa70420bf_17 e = .yes :=
  review_iff check_4bcaa70420bf_17 e
example : tests check_4bcaa70420bf_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十八条（节选）　常委会认为必要时，可以对执法检查报告作出决议。
适用语境与选择办理
-/
def check_8472b5f24357_18 : Rule :=
  ⟨"常委会认为必要时", "常委会认为必要时", "", "对执法检查报告作出决议", .choice⟩
theorem rule_8472b5f24357_18 (e : Evidence) :
    review check_8472b5f24357_18 e = outcome check_8472b5f24357_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8472b5f24357_18.context = .yes ∧ e.party check_8472b5f24357_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8472b5f24357_18.action = .yes ∧ qualification check_8472b5f24357_18 e = .yes :=
  review_iff check_8472b5f24357_18 e
example : tests check_8472b5f24357_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第七条（节选）　开展备案审查工作应当坚持和发展全过程人民民主，听取制定机关说明情况、反馈意见，广泛听取国家机关、社会团体、企业事业组织、利益相关方和公民的意见，注重发挥专家学者在备案审查工作中的作用。
适用语境与履行义务
-/
def check_e2d3e0481cbb_7 : Rule :=
  ⟨"开展备案审查工作", "开展备案审查工作", "", "坚持和发展全过程人民民主，听取制定机关说明情况、反馈意见，广泛听取国家机关、社会团体、企业事业组织、利益相关方和公民的意见，注重发挥专家学者在备案审查工作中的作用", .duty⟩
theorem rule_e2d3e0481cbb_7 (e : Evidence) :
    review check_e2d3e0481cbb_7 e = outcome check_e2d3e0481cbb_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d3e0481cbb_7.context = .yes ∧ e.party check_e2d3e0481cbb_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d3e0481cbb_7.action = .yes ∧ qualification check_e2d3e0481cbb_7 e = .yes :=
  review_iff check_e2d3e0481cbb_7 e
example : tests check_e2d3e0481cbb_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十一条（节选）　县级以上人民代表大会常务委员会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的，可以与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议。
适用语境与选择办理
-/
def check_e2d3e0481cbb_21 : Rule :=
  ⟨"县级以上人民代表大会常务委员会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的", "县级以上人民代表大会常务委员会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的", "", "与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议", .choice⟩
theorem rule_e2d3e0481cbb_21 (e : Evidence) :
    review check_e2d3e0481cbb_21 e = outcome check_e2d3e0481cbb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d3e0481cbb_21.context = .yes ∧ e.party check_e2d3e0481cbb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d3e0481cbb_21.action = .yes ∧ qualification check_e2d3e0481cbb_21 e = .yes :=
  review_iff check_e2d3e0481cbb_21 e
example : tests check_e2d3e0481cbb_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委应当加强调查研究，通过走访调研、座谈会、听证会、论证会、委托研究等方式，提高审查工作针对性和实效性。
适用语境与履行义务
-/
def check_e2d3e0481cbb_30 : Rule :=
  ⟨"对规范性文件进行审查", "备案审查工作机构、相关专工委", "", "加强调查研究，通过走访调研、座谈会、听证会、论证会、委托研究等方式，提高审查工作针对性和实效性", .duty⟩
theorem rule_e2d3e0481cbb_30 (e : Evidence) :
    review check_e2d3e0481cbb_30 e = outcome check_e2d3e0481cbb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d3e0481cbb_30.context = .yes ∧ e.party check_e2d3e0481cbb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d3e0481cbb_30.action = .yes ∧ qualification check_e2d3e0481cbb_30 e = .yes :=
  review_iff check_e2d3e0481cbb_30 e
example : tests check_e2d3e0481cbb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十条（节选）　县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
适用语境与选择办理
-/
def check_e2d3e0481cbb_40 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后", "备案审查工作机构", "", "通过备案审查信息平台向制定机关反馈审查结果", .choice⟩
theorem rule_e2d3e0481cbb_40 (e : Evidence) :
    review check_e2d3e0481cbb_40 e = outcome check_e2d3e0481cbb_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d3e0481cbb_40.context = .yes ∧ e.party check_e2d3e0481cbb_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d3e0481cbb_40.action = .yes ∧ qualification check_e2d3e0481cbb_40 e = .yes :=
  review_iff check_e2d3e0481cbb_40 e
example : tests check_e2d3e0481cbb_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十三条（节选）　人民代表大会常务委员会审议重大议案、报告时，有关国家机关负责人应当到会作出说明，回答询问、听取意见。
适用语境与履行义务
-/
def check_d16c39584e59_13 : Rule :=
  ⟨"人民代表大会常务委员会审议重大议案、报告时", "有关国家机关负责人", "", "到会作出说明，回答询问、听取意见", .duty⟩
theorem rule_d16c39584e59_13 (e : Evidence) :
    review check_d16c39584e59_13 e = outcome check_d16c39584e59_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d16c39584e59_13.context = .yes ∧ e.party check_d16c39584e59_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d16c39584e59_13.action = .yes ∧ qualification check_d16c39584e59_13 e = .yes :=
  review_iff check_d16c39584e59_13 e
example : tests check_d16c39584e59_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十六条（节选）　人民代表大会常务委员会就重大事项作出的决议、决定，有关机关应当认真执行，并在规定的时间内向常务委员会报告执行情况。
适用语境与履行义务
-/
def check_d16c39584e59_16 : Rule :=
  ⟨"人民代表大会常务委员会就重大事项作出的决议、决定", "有关机关", "", "认真执行，并在规定的时间内向常务委员会报告执行情况", .duty⟩
theorem rule_d16c39584e59_16 (e : Evidence) :
    review check_d16c39584e59_16 e = outcome check_d16c39584e59_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d16c39584e59_16.context = .yes ∧ e.party check_d16c39584e59_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d16c39584e59_16.action = .yes ∧ qualification check_d16c39584e59_16 e = .yes :=
  review_iff check_d16c39584e59_16 e
example : tests check_d16c39584e59_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三条（节选）　各级人民代表大会代表的选举应当充分发扬民主，严格依法办事，切实保障各族人民的民主权利。
适用语境与履行义务
-/
def check_d618a471594d_3 : Rule :=
  ⟨"各级人民代表大会代表的选举", "各级人民代表大会代表的选举", "", "充分发扬民主，严格依法办事，切实保障各族人民的民主权利", .duty⟩
theorem rule_d618a471594d_3 (e : Evidence) :
    review check_d618a471594d_3 e = outcome check_d618a471594d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_3.context = .yes ∧ e.party check_d618a471594d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_3.action = .yes ∧ qualification check_d618a471594d_3 e = .yes :=
  review_iff check_d618a471594d_3 e
example : tests check_d618a471594d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十六条（节选）　有少数民族聚居的地方，每一聚居的少数民族都应当有代表参加当地的人民代表大会。
适用语境与履行义务
-/
def check_d618a471594d_16 : Rule :=
  ⟨"有少数民族聚居的地方", "每一聚居的少数民族都", "", "有代表参加当地的人民代表大会", .duty⟩
theorem rule_d618a471594d_16 (e : Evidence) :
    review check_d618a471594d_16 e = outcome check_d618a471594d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_16.context = .yes ∧ e.party check_d618a471594d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_16.action = .yes ∧ qualification check_d618a471594d_16 e = .yes :=
  review_iff check_d618a471594d_16 e
example : tests check_d618a471594d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十八条（节选）　有少数民族聚居的不设区的市、市辖区、县、乡、民族乡、镇的人民代表大会代表的产生，按照当地的民族关系和居住状况，各少数民族选民可以单独选举或者联合选举。
适用语境与选择办理
-/
def check_d618a471594d_18 : Rule :=
  ⟨"有少数民族聚居的不设区的市、市辖区、县、乡、民族乡、镇的人民代表大会代表的产生，按照当地的民族关系和居住状况", "各少数民族选民", "", "单独选举或者联合选举", .choice⟩
theorem rule_d618a471594d_18 (e : Evidence) :
    review check_d618a471594d_18 e = outcome check_d618a471594d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_18.context = .yes ∧ e.party check_d618a471594d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_18.action = .yes ∧ qualification check_d618a471594d_18 e = .yes :=
  review_iff check_d618a471594d_18 e
example : tests check_d618a471594d_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十条（节选）　在选举过程中，应当宣传民族政策，进行民族平等、民族团结的教育，并使用当地民族形式和民族语言。
适用语境与履行义务
-/
def check_d618a471594d_20 : Rule :=
  ⟨"在选举过程中", "在选举过程中", "", "宣传民族政策，进行民族平等、民族团结的教育，并使用当地民族形式和民族语言", .duty⟩
theorem rule_d618a471594d_20 (e : Evidence) :
    review check_d618a471594d_20 e = outcome check_d618a471594d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_20.context = .yes ∧ e.party check_d618a471594d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_20.action = .yes ∧ qualification check_d618a471594d_20 e = .yes :=
  review_iff check_d618a471594d_20 e
example : tests check_d618a471594d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十条（节选）　县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时，提名、酝酿代表候选人的时间不得少于两天。
适用语境与禁止行为
-/
def check_d618a471594d_30 : Rule :=
  ⟨"县级以上的地方各级人民代表大会在选举上一级人民代表大会代表时", "提名、酝酿代表候选人的时间", "", "少于两天", .ban⟩
theorem rule_d618a471594d_30 (e : Evidence) :
    review check_d618a471594d_30 e = outcome check_d618a471594d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_30.context = .yes ∧ e.party check_d618a471594d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_30.action = .yes ∧ qualification check_d618a471594d_30 e = .yes :=
  review_iff check_d618a471594d_30 e
example : tests check_d618a471594d_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十二条（节选）　在同一次选举中的一个选区或者选举单位落选的代表候选人，不得再提名推荐为另一个选区或者选举单位的代表候选人。
适用语境与禁止行为
-/
def check_d618a471594d_32 : Rule :=
  ⟨"在同一次选举中的一个选区或者选举单位落选的代表候选人", "在同一次选举中的一个选区或者选举单位落选的代表候选人", "", "再提名推荐为另一个选区或者选举单位的代表候选人", .ban⟩
theorem rule_d618a471594d_32 (e : Evidence) :
    review check_d618a471594d_32 e = outcome check_d618a471594d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_32.context = .yes ∧ e.party check_d618a471594d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_32.action = .yes ∧ qualification check_d618a471594d_32 e = .yes :=
  review_iff check_d618a471594d_32 e
example : tests check_d618a471594d_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第三十七条（节选）　在选民直接选举人民代表大会代表时，选举委员会应当将投票选举的时间、地点在选举日的七日以前公布。
适用语境与履行义务
-/
def check_d618a471594d_37 : Rule :=
  ⟨"在选民直接选举人民代表大会代表时", "选举委员会", "", "将投票选举的时间、地点在选举日的七日以前公布", .duty⟩
theorem rule_d618a471594d_37 (e : Evidence) :
    review check_d618a471594d_37 e = outcome check_d618a471594d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_37.context = .yes ∧ e.party check_d618a471594d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_37.action = .yes ∧ qualification check_d618a471594d_37 e = .yes :=
  review_iff check_d618a471594d_37 e
example : tests check_d618a471594d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
