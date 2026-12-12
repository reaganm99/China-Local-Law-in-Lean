import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第八条（节选）　市、县（区）人民政府应当加强与国内外主流媒体的交流合作，宣传临沂商城国际化发展成效和政策措施，提升临沂商城国际知名度和影响力。
并列三项任务
-/
def check_83876447cc30_8 : Rule := ⟨"市、县（区）人民政府", "加强与国内外主流媒体的交流合作", "宣传临沂商城国际化发展成效和政策措施", ["提升临沂商城国际知名度和影响力"]⟩
theorem rule_83876447cc30_8 (x : Record) :
    review check_83876447cc30_8 x = .missing ↔ gap check_83876447cc30_8 x :=
  missing_iff check_83876447cc30_8 x
example : tests check_83876447cc30_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十四条（节选）　市、县（区）人民政府应当支持跨境电商产业园建设，引导市场主体与跨境电商平台合作，扩大进出口贸易规模。
并列三项任务
-/
def check_83876447cc30_14 : Rule := ⟨"市、县（区）人民政府", "支持跨境电商产业园建设", "引导市场主体与跨境电商平台合作", ["扩大进出口贸易规模"]⟩
theorem rule_83876447cc30_14 (x : Record) :
    review check_83876447cc30_14 x = .missing ↔ gap check_83876447cc30_14 x :=
  missing_iff check_83876447cc30_14 x
example : tests check_83876447cc30_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十二条（节选）　市、县（区）人民政府商务部门应当支持市场主体在海外重点市场建设海外综合服务站、海外仓、展销中心等营销网络，完善海外仓储和物流配送体系。
并列两项任务
-/
def check_83876447cc30_22 : Rule := ⟨"市、县（区）人民政府商务部门", "支持市场主体在海外重点市场建设海外综合服务站、海外仓、展销中心等营销网络", "完善海外仓储和物流配送体系", []⟩
theorem rule_83876447cc30_22 (x : Record) :
    review check_83876447cc30_22 x = .missing ↔ gap check_83876447cc30_22 x :=
  missing_iff check_83876447cc30_22 x
example : tests check_83876447cc30_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第七条（节选）　市、县（区）人民政府应当采取措施、畅通渠道，支持、引导社会力量和公众参与诉求办理和社会治理。
并列两项任务
-/
def check_40881c0ebe39_7 : Rule := ⟨"市、县（区）人民政府", "采取措施、畅通渠道", "支持、引导社会力量和公众参与诉求办理和社会治理", []⟩
theorem rule_40881c0ebe39_7 (x : Record) :
    review check_40881c0ebe39_7 x = .missing ↔ gap check_40881c0ebe39_7 x :=
  missing_iff check_40881c0ebe39_7 x
example : tests check_40881c0ebe39_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立健全热线工作考核工作机制，制定热线工作考核办法。
并列两项任务
-/
def check_40881c0ebe39_35 : Rule := ⟨"市、县（区）人民政府", "建立健全热线工作考核工作机制", "制定热线工作考核办法", []⟩
theorem rule_40881c0ebe39_35 (x : Record) :
    review check_40881c0ebe39_35 x = .missing ↔ gap check_40881c0ebe39_35 x :=
  missing_iff check_40881c0ebe39_35 x
example : tests check_40881c0ebe39_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第七条（节选）　市、县（区）人民政府应当加强与长三角区域、鲁南经济圈、济临经济协作区等相关城市、县（区）优化营商环境的合作，推动市场规则衔接和政务服务协作，加快实现政务服务标准统一、资质互认、区域通办，促进市场要素自由流动。
并列四项任务
-/
def check_4042fff46363_7 : Rule := ⟨"市、县（区）人民政府", "加强与长三角区域、鲁南经济圈、济临经济协作区等相关城市、县（区）优化营商环境的合作", "推动市场规则衔接和政务服务协作", ["加快实现政务服务标准统一、资质互认、区域通办", "促进市场要素自由流动"]⟩
theorem rule_4042fff46363_7 (x : Record) :
    review check_4042fff46363_7 x = .missing ↔ gap check_4042fff46363_7 x :=
  missing_iff check_4042fff46363_7 x
example : tests check_4042fff46363_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立用地企业亩产效益评价机制，实行资源要素差异化配置，提高生产要素配置效率。
并列三项任务
-/
def check_4042fff46363_22 : Rule := ⟨"市、县（区）人民政府", "建立用地企业亩产效益评价机制", "实行资源要素差异化配置", ["提高生产要素配置效率"]⟩
theorem rule_4042fff46363_22 (x : Record) :
    review check_4042fff46363_22 x = .missing ↔ gap check_4042fff46363_22 x :=
  missing_iff check_4042fff46363_22 x
example : tests check_4042fff46363_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十七条（节选）　市、县（区）人民政府和有关部门应当加快培育重点产业、重要领域和战略性新兴产业人才，实施领军人才培育计划，推动人才工程项目与产业发展相衔接。
并列三项任务
-/
def check_4042fff46363_27 : Rule := ⟨"市、县（区）人民政府和有关部门", "加快培育重点产业、重要领域和战略性新兴产业人才", "实施领军人才培育计划", ["推动人才工程项目与产业发展相衔接"]⟩
theorem rule_4042fff46363_27 (x : Record) :
    review check_4042fff46363_27 x = .missing ↔ gap check_4042fff46363_27 x :=
  missing_iff check_4042fff46363_27 x
example : tests check_4042fff46363_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第二十八条（节选）　市、县（区）人民政府应当统筹职业教育资源配置，优化职业教育专业结构，深化产教融合、校企合作，开展订单式培养、套餐制培训，提高劳动者素质和技术技能水平，保障人力资源的供给。
并列六项任务
-/
def check_4042fff46363_28 : Rule := ⟨"市、县（区）人民政府", "统筹职业教育资源配置", "优化职业教育专业结构", ["深化产教融合、校企合作", "开展订单式培养、套餐制培训", "提高劳动者素质和技术技能水平", "保障人力资源的供给"]⟩
theorem rule_4042fff46363_28 (x : Record) :
    review check_4042fff46363_28 x = .missing ↔ gap check_4042fff46363_28 x :=
  missing_iff check_4042fff46363_28 x
example : tests check_4042fff46363_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第三十三条（节选）　市、县（区）人民政府应当建立健全服务市场主体发展的体制机制，完善在线政务服务平台法人服务窗口的功能和应用，深化市场主体全生命周期集成改革，推动实现进入一个平台、办企业所有事。
并列四项任务
-/
def check_4042fff46363_33 : Rule := ⟨"市、县（区）人民政府", "建立健全服务市场主体发展的体制机制", "完善在线政务服务平台法人服务窗口的功能和应用", ["深化市场主体全生命周期集成改革", "推动实现进入一个平台、办企业所有事"]⟩
theorem rule_4042fff46363_33 (x : Record) :
    review check_4042fff46363_33 x = .missing ↔ gap check_4042fff46363_33 x :=
  missing_iff check_4042fff46363_33 x
example : tests check_4042fff46363_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第三十五条（节选）　市、县（区）人民政府及其有关部门应当公布政务服务事项目录及其办事指南，实行政务服务标准化办理。
并列两项任务
-/
def check_4042fff46363_35 : Rule := ⟨"市、县（区）人民政府及其有关部门", "公布政务服务事项目录及其办事指南", "实行政务服务标准化办理", []⟩
theorem rule_4042fff46363_35 (x : Record) :
    review check_4042fff46363_35 x = .missing ↔ gap check_4042fff46363_35 x :=
  missing_iff check_4042fff46363_35 x
example : tests check_4042fff46363_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十七条（节选）　市、县（区）人民政府、人民法院应当建立和完善企业破产工作联动机制，协调解决企业破产启动、职工安置、资产处置、信用修复、涉税事项处理、破产企业重整等问题。
并列两项任务
-/
def check_4042fff46363_57 : Rule := ⟨"市、县（区）人民政府、人民法院", "建立和完善企业破产工作联动机制", "协调解决企业破产启动、职工安置、资产处置、信用修复、涉税事项处理、破产企业重整等问题", []⟩
theorem rule_4042fff46363_57 (x : Record) :
    review check_4042fff46363_57 x = .missing ↔ gap check_4042fff46363_57 x :=
  missing_iff check_4042fff46363_57 x
example : tests check_4042fff46363_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第十一条（节选）　市、县（区）人民政府应当完善健康乡村的公共设施体系、布局和标准，保障相关公共设施用地需求，推进农村健康支持性环境建设。
并列三项任务
-/
def check_a2182ab675fe_11 : Rule := ⟨"市、县（区）人民政府", "完善健康乡村的公共设施体系、布局和标准", "保障相关公共设施用地需求", ["推进农村健康支持性环境建设"]⟩
theorem rule_a2182ab675fe_11 (x : Record) :
    review check_a2182ab675fe_11 x = .missing ↔ gap check_a2182ab675fe_11 x :=
  missing_iff check_a2182ab675fe_11 x
example : tests check_a2182ab675fe_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第十四条（节选）　市、县（区）人民政府应当加强农村饮用水水源地保护，支持农村饮水安全工程建设，强化工程设施管理和维护，组织开展农村饮用水水质监测，保障村民饮水安全。
并列五项任务
-/
def check_a2182ab675fe_14 : Rule := ⟨"市、县（区）人民政府", "加强农村饮用水水源地保护", "支持农村饮水安全工程建设", ["强化工程设施管理和维护", "组织开展农村饮用水水质监测", "保障村民饮水安全"]⟩
theorem rule_a2182ab675fe_14 (x : Record) :
    review check_a2182ab675fe_14 x = .missing ↔ gap check_a2182ab675fe_14 x :=
  missing_iff check_a2182ab675fe_14 x
example : tests check_a2182ab675fe_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十条（节选）　市、县（区）人民政府应当加强县域医疗共同体建设，促进医疗卫生工作重心下移和资源下沉，提高基层服务能力，提升农村医疗服务体系整体效能。
并列四项任务
-/
def check_a2182ab675fe_30 : Rule := ⟨"市、县（区）人民政府", "加强县域医疗共同体建设", "促进医疗卫生工作重心下移和资源下沉", ["提高基层服务能力", "提升农村医疗服务体系整体效能"]⟩
theorem rule_a2182ab675fe_30 (x : Record) :
    review check_a2182ab675fe_30 x = .missing ↔ gap check_a2182ab675fe_30 x :=
  missing_iff check_a2182ab675fe_30 x
example : tests check_a2182ab675fe_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十三条（节选）　市、县（区）人民政府卫生健康主管部门应当建立二级以上医院帮扶乡镇卫生院制度，加强乡村医生业务培训，提高基层医疗卫生机构专业水平和服务质量。
并列三项任务
-/
def check_a2182ab675fe_33 : Rule := ⟨"市、县（区）人民政府卫生健康主管部门", "建立二级以上医院帮扶乡镇卫生院制度", "加强乡村医生业务培训", ["提高基层医疗卫生机构专业水平和服务质量"]⟩
theorem rule_a2182ab675fe_33 (x : Record) :
    review check_a2182ab675fe_33 x = .missing ↔ gap check_a2182ab675fe_33 x :=
  missing_iff check_a2182ab675fe_33 x
example : tests check_a2182ab675fe_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第四十六条（节选）　市、县（区）人民政府应当建立健康影响评价评估机制，评估公共政策制定对公众健康的影响，研究制定健康公共政策。
并列三项任务
-/
def check_a2182ab675fe_46 : Rule := ⟨"市、县（区）人民政府", "建立健康影响评价评估机制", "评估公共政策制定对公众健康的影响", ["研究制定健康公共政策"]⟩
theorem rule_a2182ab675fe_46 (x : Record) :
    review check_a2182ab675fe_46 x = .missing ↔ gap check_a2182ab675fe_46 x :=
  missing_iff check_a2182ab675fe_46 x
example : tests check_a2182ab675fe_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第四十七条（节选）　市、县（区）人民政府卫生健康主管部门应当建立农村基层医疗卫生机构绩效评估制度，组织对农村基层医疗卫生机构的服务质量、医疗技术、药品和医用设备使用等情况进行评估。
并列两项任务
-/
def check_a2182ab675fe_47 : Rule := ⟨"市、县（区）人民政府卫生健康主管部门", "建立农村基层医疗卫生机构绩效评估制度", "组织对农村基层医疗卫生机构的服务质量、医疗技术、药品和医用设备使用等情况进行评估", []⟩
theorem rule_a2182ab675fe_47 (x : Record) :
    review check_a2182ab675fe_47 x = .missing ↔ gap check_a2182ab675fe_47 x :=
  missing_iff check_a2182ab675fe_47 x
example : tests check_a2182ab675fe_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第四十八条（节选）　市、县（区）人民政府应当建立完善健康类人才政策体系，加强健康类高层次人才、急需紧缺人才的专项引进和培养，推动健康类人才向农村地区流动。
并列三项任务
-/
def check_a2182ab675fe_48 : Rule := ⟨"市、县（区）人民政府", "建立完善健康类人才政策体系", "加强健康类高层次人才、急需紧缺人才的专项引进和培养", ["推动健康类人才向农村地区流动"]⟩
theorem rule_a2182ab675fe_48 (x : Record) :
    review check_a2182ab675fe_48 x = .missing ↔ gap check_a2182ab675fe_48 x :=
  missing_iff check_a2182ab675fe_48 x
example : tests check_a2182ab675fe_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十三条（节选）　市、县（区）卫生健康部门应当加强基层医疗机构建设，完善基层医疗卫生服务网络，推动医疗卫生服务延伸至社区、家庭。
并列三项任务
-/
def check_dfa819ccc36d_23 : Rule := ⟨"市、县（区）卫生健康部门", "加强基层医疗机构建设", "完善基层医疗卫生服务网络", ["推动医疗卫生服务延伸至社区、家庭"]⟩
theorem rule_dfa819ccc36d_23 (x : Record) :
    review check_dfa819ccc36d_23 x = .missing ↔ gap check_dfa819ccc36d_23 x :=
  missing_iff check_dfa819ccc36d_23 x
example : tests check_dfa819ccc36d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第四十五条（节选）　市、县（区）人民政府应当建立健全医养康养结合机制，统筹推进医疗卫生服务与养老服务融合发展。
并列两项任务
-/
def check_dfa819ccc36d_45 : Rule := ⟨"市、县（区）人民政府", "建立健全医养康养结合机制", "统筹推进医疗卫生服务与养老服务融合发展", []⟩
theorem rule_dfa819ccc36d_45 (x : Record) :
    review check_dfa819ccc36d_45 x = .missing ↔ gap check_dfa819ccc36d_45 x :=
  missing_iff check_dfa819ccc36d_45 x
example : tests check_dfa819ccc36d_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五十四条（节选）　市、县（区）人民政府应当培育和扶持各类为老年人服务的志愿服务组织，建立健全养老志愿服务时间记录、储蓄、回馈等激励机制。
并列两项任务
-/
def check_dfa819ccc36d_54 : Rule := ⟨"市、县（区）人民政府", "培育和扶持各类为老年人服务的志愿服务组织", "建立健全养老志愿服务时间记录、储蓄、回馈等激励机制", []⟩
theorem rule_dfa819ccc36d_54 (x : Record) :
    review check_dfa819ccc36d_54 x = .missing ↔ gap check_dfa819ccc36d_54 x :=
  missing_iff check_dfa819ccc36d_54 x
example : tests check_dfa819ccc36d_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第六十一条（节选）　市、县（区）人民政府应当建立健全相关政策，支持养老服务产业与医疗、健康、养生、旅游、文化、健身、休闲等产业融合发展。
并列两项任务
-/
def check_dfa819ccc36d_61 : Rule := ⟨"市、县（区）人民政府", "建立健全相关政策", "支持养老服务产业与医疗、健康、养生、旅游、文化、健身、休闲等产业融合发展", []⟩
theorem rule_dfa819ccc36d_61 (x : Record) :
    review check_dfa819ccc36d_61 x = .missing ↔ gap check_dfa819ccc36d_61 x :=
  missing_iff check_dfa819ccc36d_61 x
example : tests check_dfa819ccc36d_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第三条（节选）　市、县（区）人民政府应当加强对预付卡监督管理工作的领导，明确预付卡监督管理部门职责，建立健全工作协调长效机制，督促做好预付卡监督管理工作。
并列四项任务
-/
def check_dc396c7c52fb_3 : Rule := ⟨"市、县（区）人民政府", "加强对预付卡监督管理工作的领导", "明确预付卡监督管理部门职责", ["建立健全工作协调长效机制", "督促做好预付卡监督管理工作"]⟩
theorem rule_dc396c7c52fb_3 (x : Record) :
    review check_dc396c7c52fb_3 x = .missing ↔ gap check_dc396c7c52fb_3 x :=
  missing_iff check_dc396c7c52fb_3 x
example : tests check_dc396c7c52fb_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五十条（节选）　市、县人民代表大会常务委员会和乡（镇）人民代表大会应当加强对城乡规划的监督检查，保障城乡规划法律法规、决议决定在本行政区域的有效实施。
并列两项任务
-/
def check_d85671a16a8c_50 : Rule := ⟨"市、县人民代表大会常务委员会和乡（镇）人民代表大会", "加强对城乡规划的监督检查", "保障城乡规划法律法规、决议决定在本行政区域的有效实施", []⟩
theorem rule_d85671a16a8c_50 (x : Record) :
    review check_d85671a16a8c_50 x = .missing ↔ gap check_d85671a16a8c_50 x :=
  missing_iff check_d85671a16a8c_50 x
example : tests check_d85671a16a8c_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第五十二条（节选）　市、县（区）人民政府应当建立规划监督、城市管理行政执法的联动机制和信息共享机制，加强对城乡规划监督检查工作的统筹协调。
并列两项任务
-/
def check_d85671a16a8c_52 : Rule := ⟨"市、县（区）人民政府", "建立规划监督、城市管理行政执法的联动机制和信息共享机制", "加强对城乡规划监督检查工作的统筹协调", []⟩
theorem rule_d85671a16a8c_52 (x : Record) :
    review check_d85671a16a8c_52 x = .missing ↔ gap check_d85671a16a8c_52 x :=
  missing_iff check_d85671a16a8c_52 x
example : tests check_d85671a16a8c_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第六条（节选）　市、县（区）人民政府应当加快推进城镇管理数字化、精细化、智慧化，推广应用数字化城镇管理模式，优化提升智慧城市管理系统平台，提高城镇容貌和环境卫生管理效能和水平。
并列四项任务
-/
def check_0321c164980a_6 : Rule := ⟨"市、县（区）人民政府", "加快推进城镇管理数字化、精细化、智慧化", "推广应用数字化城镇管理模式", ["优化提升智慧城市管理系统平台", "提高城镇容貌和环境卫生管理效能和水平"]⟩
theorem rule_0321c164980a_6 (x : Record) :
    review check_0321c164980a_6 x = .missing ↔ gap check_0321c164980a_6 x :=
  missing_iff check_0321c164980a_6 x
example : tests check_0321c164980a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第九条（节选）　市、县（区）人民政府及有关部门应当鼓励、支持开展大气污染成因、治理技术和防治对策的研究，推广先进适用的大气污染防治新技术、新工艺、新设备。
并列两项任务
-/
def check_e9af02c37e22_9 : Rule := ⟨"市、县（区）人民政府及有关部门", "鼓励、支持开展大气污染成因、治理技术和防治对策的研究", "推广先进适用的大气污染防治新技术、新工艺、新设备", []⟩
theorem rule_e9af02c37e22_9 (x : Record) :
    review check_e9af02c37e22_9 x = .missing ↔ gap check_e9af02c37e22_9 x :=
  missing_iff check_e9af02c37e22_9 x
example : tests check_e9af02c37e22_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第四十六条（节选）　市、县（区）精神文明建设工作机构应当建立文明乡村工作协调机制，统筹解决文明乡村工作中的重大问题。
并列两项任务
-/
def check_5697bfb4a235_46 : Rule := ⟨"市、县（区）精神文明建设工作机构", "建立文明乡村工作协调机制", "统筹解决文明乡村工作中的重大问题", []⟩
theorem rule_5697bfb4a235_46 (x : Record) :
    review check_5697bfb4a235_46 x = .missing ↔ gap check_5697bfb4a235_46 x :=
  missing_iff check_5697bfb4a235_46 x
example : tests check_5697bfb4a235_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第四十九条（节选）　市、县（区）精神文明建设工作机构应当推进新时代文明实践中心（所、站）建设，指导其在农村地区组织开展宣讲理论政策、深化移风易俗、丰富文化供给、倡树美德健康生活方式等新时代文明实践活动。
并列两项任务
-/
def check_5697bfb4a235_49 : Rule := ⟨"市、县（区）精神文明建设工作机构", "推进新时代文明实践中心（所、站）建设", "指导其在农村地区组织开展宣讲理论政策、深化移风易俗、丰富文化供给、倡树美德健康生活方式等新时代文明实践活动", []⟩
theorem rule_5697bfb4a235_49 (x : Record) :
    review check_5697bfb4a235_49 x = .missing ↔ gap check_5697bfb4a235_49 x :=
  missing_iff check_5697bfb4a235_49 x
example : tests check_5697bfb4a235_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第四条（节选）　市、县（区）人民政府应当加强对普惠金融服务乡村振兴促进工作的组织领导，建立健全工作机制，协调解决改革创新中的重大问题。
并列三项任务
-/
def check_3fefb085defd_4 : Rule := ⟨"市、县（区）人民政府", "加强对普惠金融服务乡村振兴促进工作的组织领导", "建立健全工作机制", ["协调解决改革创新中的重大问题"]⟩
theorem rule_3fefb085defd_4 (x : Record) :
    review check_3fefb085defd_4 x = .missing ↔ gap check_3fefb085defd_4 x :=
  missing_iff check_3fefb085defd_4 x
example : tests check_3fefb085defd_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第二十一条（节选）　市、县（区）人民政府应当加大政策扶持，推动农业保险扩大覆盖面，提升服务质量和保障能力。
并列三项任务
-/
def check_3fefb085defd_21 : Rule := ⟨"市、县（区）人民政府", "加大政策扶持", "推动农业保险扩大覆盖面", ["提升服务质量和保障能力"]⟩
theorem rule_3fefb085defd_21 (x : Record) :
    review check_3fefb085defd_21 x = .missing ↔ gap check_3fefb085defd_21 x :=
  missing_iff check_3fefb085defd_21 x
example : tests check_3fefb085defd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第二十四条（节选）　市、县（区）人民政府应当创新和完善促进普惠金融服务乡村振兴工作的激励措施，推动金融机构提升资源配置效能。
并列两项任务
-/
def check_3fefb085defd_24 : Rule := ⟨"市、县（区）人民政府", "创新和完善促进普惠金融服务乡村振兴工作的激励措施", "推动金融机构提升资源配置效能", []⟩
theorem rule_3fefb085defd_24 (x : Record) :
    review check_3fefb085defd_24 x = .missing ↔ gap check_3fefb085defd_24 x :=
  missing_iff check_3fefb085defd_24 x
example : tests check_3fefb085defd_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十条（节选）　市、县（区）人民政府应当完善公共法律服务体系，加强公共法律服务平台建设,为村级组织和村民提供法治宣传教育、法律咨询、法律援助、调解等公共法律服务。
并列两项任务
-/
def check_a625f311ba97_20 : Rule := ⟨"市、县（区）人民政府", "完善公共法律服务体系", "加强公共法律服务平台建设,为村级组织和村民提供法治宣传教育、法律咨询、法律援助、调解等公共法律服务", []⟩
theorem rule_a625f311ba97_20 (x : Record) :
    review check_a625f311ba97_20 x = .missing ↔ gap check_a625f311ba97_20 x :=
  missing_iff check_a625f311ba97_20 x
example : tests check_a625f311ba97_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十一条（节选）　市、县（区）人民政府司法行政部门应当加强律师、公证员、基层法律服务工作者、司法鉴定人员、人民调解员、仲裁员等公共法律服务队伍建设，充分发挥其在提供公共法律服务、促进乡村依法治理中的作用。
并列两项任务
-/
def check_a625f311ba97_21 : Rule := ⟨"市、县（区）人民政府司法行政部门", "加强律师、公证员、基层法律服务工作者、司法鉴定人员、人民调解员、仲裁员等公共法律服务队伍建设", "充分发挥其在提供公共法律服务、促进乡村依法治理中的作用", []⟩
theorem rule_a625f311ba97_21 (x : Record) :
    review check_a625f311ba97_21 x = .missing ↔ gap check_a625f311ba97_21 x :=
  missing_iff check_a625f311ba97_21 x
example : tests check_a625f311ba97_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十五条（节选）　市、县（区）人民政府应当制定具体措施，推动公证、司法鉴定、仲裁等法律服务向农村延伸，促进公共法律服务城乡均等化发展。
并列三项任务
-/
def check_a625f311ba97_25 : Rule := ⟨"市、县（区）人民政府", "制定具体措施", "推动公证、司法鉴定、仲裁等法律服务向农村延伸", ["促进公共法律服务城乡均等化发展"]⟩
theorem rule_a625f311ba97_25 (x : Record) :
    review check_a625f311ba97_25 x = .missing ↔ gap check_a625f311ba97_25 x :=
  missing_iff check_a625f311ba97_25 x
example : tests check_a625f311ba97_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强民主法治示范村建设，提高乡村治理法治化水平。
并列两项任务
-/
def check_a625f311ba97_26 : Rule := ⟨"市、县（区）人民政府", "加强民主法治示范村建设", "提高乡村治理法治化水平", []⟩
theorem rule_a625f311ba97_26 (x : Record) :
    review check_a625f311ba97_26 x = .missing ↔ gap check_a625f311ba97_26 x :=
  missing_iff check_a625f311ba97_26 x
example : tests check_a625f311ba97_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十七条（节选）　市、县（区）有关部门、单位应当推动社会治理网格化管理，优化基层网格设置，加强网格员队伍建设，推进网格员专职化、网格实体化。
并列四项任务
-/
def check_a625f311ba97_27 : Rule := ⟨"市、县（区）有关部门、单位", "推动社会治理网格化管理", "优化基层网格设置", ["加强网格员队伍建设", "推进网格员专职化、网格实体化"]⟩
theorem rule_a625f311ba97_27 (x : Record) :
    review check_a625f311ba97_27 x = .missing ↔ gap check_a625f311ba97_27 x :=
  missing_iff check_a625f311ba97_27 x
example : tests check_a625f311ba97_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十九条（节选）　县（区）有关部门、单位应当组织编制村级小微权力清单，公开权力清单内容、运行程序、运行结果。
并列两项任务
-/
def check_a625f311ba97_29 : Rule := ⟨"县（区）有关部门、单位", "组织编制村级小微权力清单", "公开权力清单内容、运行程序、运行结果", []⟩
theorem rule_a625f311ba97_29 (x : Record) :
    review check_a625f311ba97_29 x = .missing ↔ gap check_a625f311ba97_29 x :=
  missing_iff check_a625f311ba97_29 x
example : tests check_a625f311ba97_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十四条（节选）　市、县（区）人民政府应当加强农村公共安全视频监控系统的统一规划、建设和联网共享应用，提升农村治理智能化、精细化水平。
并列两项任务
-/
def check_a625f311ba97_34 : Rule := ⟨"市、县（区）人民政府", "加强农村公共安全视频监控系统的统一规划、建设和联网共享应用", "提升农村治理智能化、精细化水平", []⟩
theorem rule_a625f311ba97_34 (x : Record) :
    review check_a625f311ba97_34 x = .missing ↔ gap check_a625f311ba97_34 x :=
  missing_iff check_a625f311ba97_34 x
example : tests check_a625f311ba97_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十六条（节选）　市、县（区）人民政府应当推进基层便民服务体系建设，指导乡镇人民政府、街道办事处加强基层便民服务场所建设，完善一体化在线政务服务平台，优化办事服务流程，提升基层便民服务能力。
并列五项任务
-/
def check_a625f311ba97_36 : Rule := ⟨"市、县（区）人民政府", "推进基层便民服务体系建设", "指导乡镇人民政府、街道办事处加强基层便民服务场所建设", ["完善一体化在线政务服务平台", "优化办事服务流程", "提升基层便民服务能力"]⟩
theorem rule_a625f311ba97_36 (x : Record) :
    review check_a625f311ba97_36 x = .missing ↔ gap check_a625f311ba97_36 x :=
  missing_iff check_a625f311ba97_36 x
example : tests check_a625f311ba97_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第四十二条（节选）　市、县（区）人民政府应当加强涉农行政执法监督检查，完善执法工作投诉举报处理机制，促进公正规范文明执法。
并列三项任务
-/
def check_a625f311ba97_42 : Rule := ⟨"市、县（区）人民政府", "加强涉农行政执法监督检查", "完善执法工作投诉举报处理机制", ["促进公正规范文明执法"]⟩
theorem rule_a625f311ba97_42 (x : Record) :
    review check_a625f311ba97_42 x = .missing ↔ gap check_a625f311ba97_42 x :=
  missing_iff check_a625f311ba97_42 x
example : tests check_a625f311ba97_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第四十四条（节选）　人民检察院应当加强检察环节矛盾化解，加大涉农公益诉讼案件办理力度，加强对涉农领域的法律监督工作。
并列三项任务
-/
def check_a625f311ba97_44 : Rule := ⟨"人民检察院", "加强检察环节矛盾化解", "加大涉农公益诉讼案件办理力度", ["加强对涉农领域的法律监督工作"]⟩
theorem rule_a625f311ba97_44 (x : Record) :
    review check_a625f311ba97_44 x = .missing ↔ gap check_a625f311ba97_44 x :=
  missing_iff check_a625f311ba97_44 x
example : tests check_a625f311ba97_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第六条（节选）　市、县（区）人民政府应当建立多元化海绵城市建设投融资机制，统筹安排资金支持海绵城市建设。
并列两项任务
-/
def check_8e079a8d6a6a_6 : Rule := ⟨"市、县（区）人民政府", "建立多元化海绵城市建设投融资机制", "统筹安排资金支持海绵城市建设", []⟩
theorem rule_8e079a8d6a6a_6 (x : Record) :
    review check_8e079a8d6a6a_6 x = .missing ↔ gap check_8e079a8d6a6a_6 x :=
  missing_iff check_8e079a8d6a6a_6 x
example : tests check_8e079a8d6a6a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强智慧海绵城市建设，运用大数据、物联网等技术，提升海绵城市建设管理水平。
并列三项任务
-/
def check_8e079a8d6a6a_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强智慧海绵城市建设", "运用大数据、物联网等技术", ["提升海绵城市建设管理水平"]⟩
theorem rule_8e079a8d6a6a_7 (x : Record) :
    review check_8e079a8d6a6a_7 x = .missing ↔ gap check_8e079a8d6a6a_7 x :=
  missing_iff check_8e079a8d6a6a_7 x
example : tests check_8e079a8d6a6a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第九条（节选）　市、县（区）人民政府及有关部门应当加强海绵城市科普教育，宣传推广海绵城市建设管理创新举措和经验。
并列两项任务
-/
def check_8e079a8d6a6a_9 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强海绵城市科普教育", "宣传推广海绵城市建设管理创新举措和经验", []⟩
theorem rule_8e079a8d6a6a_9 (x : Record) :
    review check_8e079a8d6a6a_9 x = .missing ↔ gap check_8e079a8d6a6a_9 x :=
  missing_iff check_8e079a8d6a6a_9 x
example : tests check_8e079a8d6a6a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第八条（节选）　市、县（区）人民政府及其发展改革部门应当加强电力法律、法规和电力知识的宣传普及，提高全社会安全用电、节约用电意识。
并列两项任务
-/
def check_a47a0798b4f2_8 : Rule := ⟨"市、县（区）人民政府及其发展改革部门", "加强电力法律、法规和电力知识的宣传普及", "提高全社会安全用电、节约用电意识", []⟩
theorem rule_a47a0798b4f2_8 (x : Record) :
    review check_a47a0798b4f2_8 x = .missing ↔ gap check_a47a0798b4f2_8 x :=
  missing_iff check_a47a0798b4f2_8 x
example : tests check_a47a0798b4f2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第十九条（节选）　乡镇人民政府、街道办事处和村民委员会应当加强村庄绿化美化，组织引导村民在村庄周边、河边、道路两侧和庭院植树护绿，建设绿色生态村庄。
并列三项任务
-/
def check_43f16a4da418_19 : Rule := ⟨"乡镇人民政府、街道办事处和村民委员会", "加强村庄绿化美化", "组织引导村民在村庄周边、河边、道路两侧和庭院植树护绿", ["建设绿色生态村庄"]⟩
theorem rule_43f16a4da418_19 (x : Record) :
    review check_43f16a4da418_19 x = .missing ↔ gap check_43f16a4da418_19 x :=
  missing_iff check_43f16a4da418_19 x
example : tests check_43f16a4da418_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二十二条（节选）　市、有关县人民政府应当建立健全蒙山资源保护管理制度，加强调查评估，制定保护措施，落实保护责任。
并列四项任务
-/
def check_211ac0401dbe_22 : Rule := ⟨"市、有关县人民政府", "建立健全蒙山资源保护管理制度", "加强调查评估", ["制定保护措施", "落实保护责任"]⟩
theorem rule_211ac0401dbe_22 (x : Record) :
    review check_211ac0401dbe_22 x = .missing ↔ gap check_211ac0401dbe_22 x :=
  missing_iff check_211ac0401dbe_22 x
example : tests check_211ac0401dbe_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第七条（节选）　生态环境主管部门应当建立饮用水水源地保护的举报奖励制度，鼓励公民积极参与饮用水水源地保护工作。
并列两项任务
-/
def check_24b216551924_7 : Rule := ⟨"生态环境主管部门", "建立饮用水水源地保护的举报奖励制度", "鼓励公民积极参与饮用水水源地保护工作", []⟩
theorem rule_24b216551924_7 (x : Record) :
    review check_24b216551924_7 x = .missing ↔ gap check_24b216551924_7 x :=
  missing_iff check_24b216551924_7 x
example : tests check_24b216551924_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十条（节选）　市、县（区）人民政府农业农村主管部门应当采取措施，指导饮用水水源保护区、准保护区内的农业生产经营者科学、合理地施用化肥，推广精准施肥技术。
并列三项任务
-/
def check_24b216551924_20 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "采取措施", "指导饮用水水源保护区、准保护区内的农业生产经营者科学、合理地施用化肥", ["推广精准施肥技术"]⟩
theorem rule_24b216551924_20 (x : Record) :
    review check_24b216551924_20 x = .missing ↔ gap check_24b216551924_20 x :=
  missing_iff check_24b216551924_20 x
example : tests check_24b216551924_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
