import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当完善创新创业扶持政策和激励措施，支持科技创新平台建设，加大科技型中小企业培育力度，鼓励市场主体与高等院校、科研机构开展联合创新攻关，推进科技成果转化。
并列五项任务
-/
def check_51c0390a6eaf_18 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "完善创新创业扶持政策和激励措施", "支持科技创新平台建设", ["加大科技型中小企业培育力度", "鼓励市场主体与高等院校、科研机构开展联合创新攻关", "推进科技成果转化"]⟩
theorem rule_51c0390a6eaf_18 (x : Record) :
    review check_51c0390a6eaf_18 x = .missing ↔ gap check_51c0390a6eaf_18 x :=
  missing_iff check_51c0390a6eaf_18 x
example : tests check_51c0390a6eaf_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当依法制定投资促进政策，完善投资项目服务推进机制，加大对创新产业、新兴产业、先进制造业和现代服务业等产业的支持力度。
并列三项任务
-/
def check_51c0390a6eaf_20 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "依法制定投资促进政策", "完善投资项目服务推进机制", ["加大对创新产业、新兴产业、先进制造业和现代服务业等产业的支持力度"]⟩
theorem rule_51c0390a6eaf_20 (x : Record) :
    review check_51c0390a6eaf_20 x = .missing ↔ gap check_51c0390a6eaf_20 x :=
  missing_iff check_51c0390a6eaf_20 x
example : tests check_51c0390a6eaf_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当建立人才工作协同推进机制，培育专业化人力资源服务机构，推进海外人才联络机构建设，引导市场主体加大人才投入，强化人才服务保障。
并列五项任务
-/
def check_51c0390a6eaf_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立人才工作协同推进机制", "培育专业化人力资源服务机构", ["推进海外人才联络机构建设", "引导市场主体加大人才投入", "强化人才服务保障"]⟩
theorem rule_51c0390a6eaf_22 (x : Record) :
    review check_51c0390a6eaf_22 x = .missing ↔ gap check_51c0390a6eaf_22 x :=
  missing_iff check_51c0390a6eaf_22 x
example : tests check_51c0390a6eaf_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当实行涉企服务事项全流程在线审批服务，加强电子印章、电子证照、电子档案互认共享和推广应用，建立电子证照的签发以及跨地区跨层级互通互认、异议处理、反馈纠错等机制。
并列三项任务
-/
def check_51c0390a6eaf_32 : Rule := ⟨"市、县（市、区）人民政府", "实行涉企服务事项全流程在线审批服务", "加强电子印章、电子证照、电子档案互认共享和推广应用", ["建立电子证照的签发以及跨地区跨层级互通互认、异议处理、反馈纠错等机制"]⟩
theorem rule_51c0390a6eaf_32 (x : Record) :
    review check_51c0390a6eaf_32 x = .missing ↔ gap check_51c0390a6eaf_32 x :=
  missing_iff check_51c0390a6eaf_32 x
example : tests check_51c0390a6eaf_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当加快传统基础设施数字化改造升级，推进新一代网络系统、工业互联网等新型基础设施建设，提升公共服务便利化、高效化、智能化水平。
并列三项任务
-/
def check_51c0390a6eaf_51 : Rule := ⟨"市、县（市、区）人民政府", "加快传统基础设施数字化改造升级", "推进新一代网络系统、工业互联网等新型基础设施建设", ["提升公共服务便利化、高效化、智能化水平"]⟩
theorem rule_51c0390a6eaf_51 (x : Record) :
    review check_51c0390a6eaf_51 x = .missing ↔ gap check_51c0390a6eaf_51 x :=
  missing_iff check_51c0390a6eaf_51 x
example : tests check_51c0390a6eaf_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五十二条（节选）　市、县（市、区）人民政府应当加快区域医疗中心建设，合理配置医疗服务资源，强化医疗保障服务，完善医疗救助制度，建设紧密型县域医共体，构建医养康养结合的养老服务体系。
并列六项任务
-/
def check_51c0390a6eaf_52 : Rule := ⟨"市、县（市、区）人民政府", "加快区域医疗中心建设", "合理配置医疗服务资源", ["强化医疗保障服务", "完善医疗救助制度", "建设紧密型县域医共体", "构建医养康养结合的养老服务体系"]⟩
theorem rule_51c0390a6eaf_52 (x : Record) :
    review check_51c0390a6eaf_52 x = .missing ↔ gap check_51c0390a6eaf_52 x :=
  missing_iff check_51c0390a6eaf_52 x
example : tests check_51c0390a6eaf_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五十三条（节选）　市、县（市、区）人民政府应当健全住房市场体系和住房保障体系，完善多主体供给、多渠道保障、租购并举的住房制度，加大保障性租赁住房供应力度，提供优质居住环境。
并列四项任务
-/
def check_51c0390a6eaf_53 : Rule := ⟨"市、县（市、区）人民政府", "健全住房市场体系和住房保障体系", "完善多主体供给、多渠道保障、租购并举的住房制度", ["加大保障性租赁住房供应力度", "提供优质居住环境"]⟩
theorem rule_51c0390a6eaf_53 (x : Record) :
    review check_51c0390a6eaf_53 x = .missing ↔ gap check_51c0390a6eaf_53 x :=
  missing_iff check_51c0390a6eaf_53 x
example : tests check_51c0390a6eaf_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当加大教育投入力度，提高教学水平，引进优质教育资源，建设高质量教育体系；
并列四项任务
-/
def check_51c0390a6eaf_55 : Rule := ⟨"市、县（市、区）人民政府", "加大教育投入力度", "提高教学水平", ["引进优质教育资源", "建设高质量教育体系"]⟩
theorem rule_51c0390a6eaf_55 (x : Record) :
    review check_51c0390a6eaf_55 x = .missing ↔ gap check_51c0390a6eaf_55 x :=
  missing_iff check_51c0390a6eaf_55 x
example : tests check_51c0390a6eaf_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五十六条（节选）　市、县（市、区）人民政府应当支持市场主体参与国际交流与合作，发展跨境贸易和外贸商务项目，推进国际化学校、国际化医院、国际化社区建设，提升城市国际化水平。
并列四项任务
-/
def check_51c0390a6eaf_56 : Rule := ⟨"市、县（市、区）人民政府", "支持市场主体参与国际交流与合作", "发展跨境贸易和外贸商务项目", ["推进国际化学校、国际化医院、国际化社区建设", "提升城市国际化水平"]⟩
theorem rule_51c0390a6eaf_56 (x : Record) :
    review check_51c0390a6eaf_56 x = .missing ↔ gap check_51c0390a6eaf_56 x :=
  missing_iff check_51c0390a6eaf_56 x
example : tests check_51c0390a6eaf_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第九条（节选）　市、县（市、区）人民政府应当保障对农村人居环境治理的财政投入，统筹安排建设经费与管护经费。
并列两项任务
-/
def check_83908b107ac3_9 : Rule := ⟨"市、县（市、区）人民政府", "保障对农村人居环境治理的财政投入", "统筹安排建设经费与管护经费", []⟩
theorem rule_83908b107ac3_9 (x : Record) :
    review check_83908b107ac3_9 x = .missing ↔ gap check_83908b107ac3_9 x :=
  missing_iff check_83908b107ac3_9 x
example : tests check_83908b107ac3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十四条（节选）　市、县（市、区）人民政府应当统筹布局城乡基础设施和公共服务设施，加强农村无障碍环境和应急避难场所建设，促进城乡人居环境协调发展。
并列三项任务
-/
def check_83908b107ac3_14 : Rule := ⟨"市、县（市、区）人民政府", "统筹布局城乡基础设施和公共服务设施", "加强农村无障碍环境和应急避难场所建设", ["促进城乡人居环境协调发展"]⟩
theorem rule_83908b107ac3_14 (x : Record) :
    review check_83908b107ac3_14 x = .missing ↔ gap check_83908b107ac3_14 x :=
  missing_iff check_83908b107ac3_14 x
example : tests check_83908b107ac3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十七条（节选）　县（市、区）人民政府应当完善农村再生资源回收利用体系，扩大农村再生资源回收利用网络服务覆盖面，推动农村再生资源回收利用网络与环卫清运网络合作融合。
并列三项任务
-/
def check_83908b107ac3_17 : Rule := ⟨"县（市、区）人民政府", "完善农村再生资源回收利用体系", "扩大农村再生资源回收利用网络服务覆盖面", ["推动农村再生资源回收利用网络与环卫清运网络合作融合"]⟩
theorem rule_83908b107ac3_17 (x : Record) :
    review check_83908b107ac3_17 x = .missing ↔ gap check_83908b107ac3_17 x :=
  missing_iff check_83908b107ac3_17 x
example : tests check_83908b107ac3_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十条（节选）　县（市、区）人民政府应当加强农村厕所粪污治理，推动农村卫生厕所改建，做好建管衔接，完善管护制度，建立信息化管理、市场化运作、专业化抽取、科学化利用的农村厕所粪污治理模式。
并列五项任务
-/
def check_83908b107ac3_30 : Rule := ⟨"县（市、区）人民政府", "加强农村厕所粪污治理", "推动农村卫生厕所改建", ["做好建管衔接", "完善管护制度", "建立信息化管理、市场化运作、专业化抽取、科学化利用的农村厕所粪污治理模式"]⟩
theorem rule_83908b107ac3_30 (x : Record) :
    review check_83908b107ac3_30 x = .missing ↔ gap check_83908b107ac3_30 x :=
  missing_iff check_83908b107ac3_30 x
example : tests check_83908b107ac3_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十四条（节选）　县（市、区）人民政府应当建设农村厕所维修服务、粪污清运、粪污处理和资源化利用等体系，提高农村厕所粪污治理服务能力。
并列两项任务
-/
def check_83908b107ac3_34 : Rule := ⟨"县（市、区）人民政府", "建设农村厕所维修服务、粪污清运、粪污处理和资源化利用等体系", "提高农村厕所粪污治理服务能力", []⟩
theorem rule_83908b107ac3_34 (x : Record) :
    review check_83908b107ac3_34 x = .missing ↔ gap check_83908b107ac3_34 x :=
  missing_iff check_83908b107ac3_34 x
example : tests check_83908b107ac3_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十五条（节选）　县（市、区）人民政府应当制定厕所粪污集中收集、无害化处理和资源化利用的扶持政策，鼓励有机肥生产企业、种植大户等对粪渣、粪液进行资源化利用。
并列两项任务
-/
def check_83908b107ac3_35 : Rule := ⟨"县（市、区）人民政府", "制定厕所粪污集中收集、无害化处理和资源化利用的扶持政策", "鼓励有机肥生产企业、种植大户等对粪渣、粪液进行资源化利用", []⟩
theorem rule_83908b107ac3_35 (x : Record) :
    review check_83908b107ac3_35 x = .missing ↔ gap check_83908b107ac3_35 x :=
  missing_iff check_83908b107ac3_35 x
example : tests check_83908b107ac3_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十二条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当加强物质文化遗产系统保护，实施历史文化遗址遗迹保护、抢救和修复工程，统筹推进文化遗产整体性、抢救性、预防性保护。
并列三项任务
-/
def check_1f90e138c4ab_12 : Rule := ⟨"市、大运河沿线县（区）文化和旅游主管部门", "加强物质文化遗产系统保护", "实施历史文化遗址遗迹保护、抢救和修复工程", ["统筹推进文化遗产整体性、抢救性、预防性保护"]⟩
theorem rule_1f90e138c4ab_12 (x : Record) :
    review check_1f90e138c4ab_12 x = .missing ↔ gap check_1f90e138c4ab_12 x :=
  missing_iff check_1f90e138c4ab_12 x
example : tests check_1f90e138c4ab_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十四条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当组织开展大运河相关非物质文化遗产资源普查、挖掘、整理、研究和推广工作，建立非物质文化遗产资源数据库，实行分类保护、动态管理，推动齐鲁文化（济宁）生态保护实验区建设。
并列四项任务
-/
def check_1f90e138c4ab_14 : Rule := ⟨"市、大运河沿线县（区）文化和旅游主管部门", "组织开展大运河相关非物质文化遗产资源普查、挖掘、整理、研究和推广工作", "建立非物质文化遗产资源数据库", ["实行分类保护、动态管理", "推动齐鲁文化（济宁）生态保护实验区建设"]⟩
theorem rule_1f90e138c4ab_14 (x : Record) :
    review check_1f90e138c4ab_14 x = .missing ↔ gap check_1f90e138c4ab_14 x :=
  missing_iff check_1f90e138c4ab_14 x
example : tests check_1f90e138c4ab_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十八条（节选）　市、大运河沿线县（区）文化和旅游主管部门应当明确大运河文化遗产保护监测专业机构，开展日常监测、定期监测和反应性监测。
并列两项任务
-/
def check_1f90e138c4ab_18 : Rule := ⟨"市、大运河沿线县（区）文化和旅游主管部门", "明确大运河文化遗产保护监测专业机构", "开展日常监测、定期监测和反应性监测", []⟩
theorem rule_1f90e138c4ab_18 (x : Record) :
    review check_1f90e138c4ab_18 x = .missing ↔ gap check_1f90e138c4ab_18 x :=
  missing_iff check_1f90e138c4ab_18 x
example : tests check_1f90e138c4ab_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十九条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当加强大运河文化遗产保护、传承和利用联合监管执法协作，加强与周边大运河沿线相关市、县（市、区）人民政府有关部门大运河文化保护传承利用联合执法，推进执法信息实时共享，规范跨行政区域重大案件办理流程，保障执法工作高效有序开展。
并列五项任务
-/
def check_1f90e138c4ab_19 : Rule := ⟨"市、大运河沿线县（区）人民政府及其有关部门", "加强大运河文化遗产保护、传承和利用联合监管执法协作", "加强与周边大运河沿线相关市、县（市、区）人民政府有关部门大运河文化保护传承利用联合执法", ["推进执法信息实时共享", "规范跨行政区域重大案件办理流程", "保障执法工作高效有序开展"]⟩
theorem rule_1f90e138c4ab_19 (x : Record) :
    review check_1f90e138c4ab_19 x = .missing ↔ gap check_1f90e138c4ab_19 x :=
  missing_iff check_1f90e138c4ab_19 x
example : tests check_1f90e138c4ab_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十条（节选）　工商行政管理、质量技术监督等部门应当运用信息技术，提升对市场主体生产、经营过程的服务和监管水平。
并列两项任务
-/
def check_9749cb09df81_50 : Rule := ⟨"工商行政管理、质量技术监督等部门", "运用信息技术", "提升对市场主体生产、经营过程的服务和监管水平", []⟩
theorem rule_9749cb09df81_50 (x : Record) :
    review check_9749cb09df81_50 x = .missing ↔ gap check_9749cb09df81_50 x :=
  missing_iff check_9749cb09df81_50 x
example : tests check_9749cb09df81_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十二条（节选）　市、县（市、区）人民政府应当鼓励和支持对大数据的开发和利用，培育和引进有影响力的信息技术企业，推动大数据产业发展。
并列三项任务
-/
def check_9749cb09df81_52 : Rule := ⟨"市、县（市、区）人民政府", "鼓励和支持对大数据的开发和利用", "培育和引进有影响力的信息技术企业", ["推动大数据产业发展"]⟩
theorem rule_9749cb09df81_52 (x : Record) :
    review check_9749cb09df81_52 x = .missing ↔ gap check_9749cb09df81_52 x :=
  missing_iff check_9749cb09df81_52 x
example : tests check_9749cb09df81_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当支持企业发展供应链电子商务，鼓励中小微企业利用第三方电子商务平台开展电子商务活动，培育电子商务示范企业，建设农村电商服务站，推动电子商务发展。
并列五项任务
-/
def check_9749cb09df81_54 : Rule := ⟨"市、县（市、区）人民政府", "支持企业发展供应链电子商务", "鼓励中小微企业利用第三方电子商务平台开展电子商务活动", ["培育电子商务示范企业", "建设农村电商服务站", "推动电子商务发展"]⟩
theorem rule_9749cb09df81_54 (x : Record) :
    review check_9749cb09df81_54 x = .missing ↔ gap check_9749cb09df81_54 x :=
  missing_iff check_9749cb09df81_54 x
example : tests check_9749cb09df81_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第五十六条（节选）　市、县（市、区）人民政府应当推进工业云服务平台建设，鼓励企业应用先进信息技术，支持企业发展智能生产车间和智能工厂。
并列三项任务
-/
def check_9749cb09df81_56 : Rule := ⟨"市、县（市、区）人民政府", "推进工业云服务平台建设", "鼓励企业应用先进信息技术", ["支持企业发展智能生产车间和智能工厂"]⟩
theorem rule_9749cb09df81_56 (x : Record) :
    review check_9749cb09df81_56 x = .missing ↔ gap check_9749cb09df81_56 x :=
  missing_iff check_9749cb09df81_56 x
example : tests check_9749cb09df81_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第六十二条（节选）　市、县（市、区）人民政府应当建立信息网络安全管理制度和安全责任制度，完善信息网络安全应急管理体系，提高信息系统的安全防御能力和处理信息网络安全突发事件的能力。
并列三项任务
-/
def check_9749cb09df81_62 : Rule := ⟨"市、县（市、区）人民政府", "建立信息网络安全管理制度和安全责任制度", "完善信息网络安全应急管理体系", ["提高信息系统的安全防御能力和处理信息网络安全突发事件的能力"]⟩
theorem rule_9749cb09df81_62 (x : Record) :
    review check_9749cb09df81_62 x = .missing ↔ gap check_9749cb09df81_62 x :=
  missing_iff check_9749cb09df81_62 x
example : tests check_9749cb09df81_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当推进污水集中处理设施和配套管网的规划建设、扩容改造，提高污水的收集率和处理率。
并列两项任务
-/
def check_037a28b8c8f0_48 : Rule := ⟨"市、县（市、区）人民政府", "推进污水集中处理设施和配套管网的规划建设、扩容改造", "提高污水的收集率和处理率", []⟩
theorem rule_037a28b8c8f0_48 (x : Record) :
    review check_037a28b8c8f0_48 x = .missing ↔ gap check_037a28b8c8f0_48 x :=
  missing_iff check_037a28b8c8f0_48 x
example : tests check_037a28b8c8f0_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当组织城乡水务、生态环境、住房和城乡建设、城市管理、农业农村等主管部门采取控源截污、内源治理、垃圾清理、清淤疏浚、生态修复、活水保质等措施，整治黑臭水体。
并列两项任务
-/
def check_037a28b8c8f0_55 : Rule := ⟨"市、县（市、区）人民政府", "组织城乡水务、生态环境、住房和城乡建设、城市管理、农业农村等主管部门采取控源截污、内源治理、垃圾清理、清淤疏浚、生态修复、活水保质等措施", "整治黑臭水体", []⟩
theorem rule_037a28b8c8f0_55 (x : Record) :
    review check_037a28b8c8f0_55 x = .missing ↔ gap check_037a28b8c8f0_55 x :=
  missing_iff check_037a28b8c8f0_55 x
example : tests check_037a28b8c8f0_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十六条（节选）　县（市、区）人民政府相关部门应当加强环卫作业规范化管理，定期组织清理雨水管网的垃圾杂物，提高雨水管网收集和排放能力。
并列三项任务
-/
def check_037a28b8c8f0_56 : Rule := ⟨"县（市、区）人民政府相关部门", "加强环卫作业规范化管理", "定期组织清理雨水管网的垃圾杂物", ["提高雨水管网收集和排放能力"]⟩
theorem rule_037a28b8c8f0_56 (x : Record) :
    review check_037a28b8c8f0_56 x = .missing ↔ gap check_037a28b8c8f0_56 x :=
  missing_iff check_037a28b8c8f0_56 x
example : tests check_037a28b8c8f0_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第五条（节选）　电梯生产、经营、使用、维护保养单位以及检验、检测机构和有关社会组织应当加强对电梯安全知识的宣传，引导社会公众正确使用电梯。
并列两项任务
-/
def check_a42c22527636_5 : Rule := ⟨"电梯生产、经营、使用、维护保养单位以及检验、检测机构和有关社会组织", "加强对电梯安全知识的宣传", "引导社会公众正确使用电梯", []⟩
theorem rule_a42c22527636_5 (x : Record) :
    review check_a42c22527636_5 x = .missing ↔ gap check_a42c22527636_5 x :=
  missing_iff check_a42c22527636_5 x
example : tests check_a42c22527636_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第三条（节选）　市、县（市、区）人民政府应当建立健全节约用水工作协调机制，协调解决节约用水工作中的重大问题。
并列两项任务
-/
def check_3cd031aac6db_3 : Rule := ⟨"市、县（市、区）人民政府", "建立健全节约用水工作协调机制", "协调解决节约用水工作中的重大问题", []⟩
theorem rule_3cd031aac6db_3 (x : Record) :
    review check_3cd031aac6db_3 x = .missing ↔ gap check_3cd031aac6db_3 x :=
  missing_iff check_3cd031aac6db_3 x
example : tests check_3cd031aac6db_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第五条（节选）　市、县（市、区）人民政府应当开展节约用水法律、法规的宣传，普及节约用水知识，提高全民节约用水意识。
并列三项任务
-/
def check_3cd031aac6db_5 : Rule := ⟨"市、县（市、区）人民政府", "开展节约用水法律、法规的宣传", "普及节约用水知识", ["提高全民节约用水意识"]⟩
theorem rule_3cd031aac6db_5 (x : Record) :
    review check_3cd031aac6db_5 x = .missing ↔ gap check_3cd031aac6db_5 x :=
  missing_iff check_3cd031aac6db_5 x
example : tests check_3cd031aac6db_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强基层水资源管护队伍建设，落实工作经费保障。
并列两项任务
-/
def check_3cd031aac6db_6 : Rule := ⟨"市、县（市、区）人民政府", "加强基层水资源管护队伍建设", "落实工作经费保障", []⟩
theorem rule_3cd031aac6db_6 (x : Record) :
    review check_3cd031aac6db_6 x = .missing ↔ gap check_3cd031aac6db_6 x :=
  missing_iff check_3cd031aac6db_6 x
example : tests check_3cd031aac6db_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第九条（节选）　负有管理职责的人民政府应当加强对引黄、南水北调工作的领导，统筹解决建设、管理中的问题，监督有关部门单位做好引黄、南水北调工程和配套工程的建设管护。
并列三项任务
-/
def check_3cd031aac6db_9 : Rule := ⟨"负有管理职责的人民政府", "加强对引黄、南水北调工作的领导", "统筹解决建设、管理中的问题", ["监督有关部门单位做好引黄、南水北调工程和配套工程的建设管护"]⟩
theorem rule_3cd031aac6db_9 (x : Record) :
    review check_3cd031aac6db_9 x = .missing ↔ gap check_3cd031aac6db_9 x :=
  missing_iff check_3cd031aac6db_9 x
example : tests check_3cd031aac6db_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第十三条（节选）　乡镇人民政府应当引导村民做好田间灌溉设施的维护，采取节水灌溉方式，提高灌溉效率。
并列三项任务
-/
def check_3cd031aac6db_13 : Rule := ⟨"乡镇人民政府", "引导村民做好田间灌溉设施的维护", "采取节水灌溉方式", ["提高灌溉效率"]⟩
theorem rule_3cd031aac6db_13 (x : Record) :
    review check_3cd031aac6db_13 x = .missing ↔ gap check_3cd031aac6db_13 x :=
  missing_iff check_3cd031aac6db_13 x
example : tests check_3cd031aac6db_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
