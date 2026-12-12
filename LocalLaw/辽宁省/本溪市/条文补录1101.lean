import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十七条（节选）　市、自治县（区）人民政府应当鼓励和支持中小企业进入各类工业园区，建立规模化的技术创新基地和科技企业孵化基地，并提供技术信息、人才培训等服务。
并列三项任务
-/
def check_3f46e00aabba_17 : Rule := ⟨"市、自治县（区）人民政府", "鼓励和支持中小企业进入各类工业园区", "建立规模化的技术创新基地和科技企业孵化基地", ["并提供技术信息、人才培训等服务"]⟩
theorem rule_3f46e00aabba_17 (x : Record) :
    review check_3f46e00aabba_17 x = .missing ↔ gap check_3f46e00aabba_17 x :=
  missing_iff check_3f46e00aabba_17 x
example : tests check_3f46e00aabba_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十一条（节选）　有关部门应当加强对中小企业自主品牌的保护，完善品牌建设激励机制。
并列两项任务
-/
def check_3f46e00aabba_21 : Rule := ⟨"有关部门", "加强对中小企业自主品牌的保护", "完善品牌建设激励机制", []⟩
theorem rule_3f46e00aabba_21 (x : Record) :
    review check_3f46e00aabba_21 x = .missing ↔ gap check_3f46e00aabba_21 x :=
  missing_iff check_3f46e00aabba_21 x
example : tests check_3f46e00aabba_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第三十条（节选）　市、自治县（区）人民政府应当建立面向中小企业的信息公开和政策咨询制度，发布促进中小企业发展的各类政策信息。
并列两项任务
-/
def check_3f46e00aabba_30 : Rule := ⟨"市、自治县（区）人民政府", "建立面向中小企业的信息公开和政策咨询制度", "发布促进中小企业发展的各类政策信息", []⟩
theorem rule_3f46e00aabba_30 (x : Record) :
    review check_3f46e00aabba_30 x = .missing ↔ gap check_3f46e00aabba_30 x :=
  missing_iff check_3f46e00aabba_30 x
example : tests check_3f46e00aabba_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第五条（节选）　市、自治县人民政府应当促进城市供水用水事业的发展，鼓励城市供水用水科学技术研究，推广新技术。
并列三项任务
-/
def check_2e50890532d3_5 : Rule := ⟨"市、自治县人民政府", "促进城市供水用水事业的发展", "鼓励城市供水用水科学技术研究", ["推广新技术"]⟩
theorem rule_2e50890532d3_5 (x : Record) :
    review check_2e50890532d3_5 x = .missing ↔ gap check_2e50890532d3_5 x :=
  missing_iff check_2e50890532d3_5 x
example : tests check_2e50890532d3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第九条（节选）　保险机构应当建立生产安全事故预防服务制度，协助投保的生产经营单位开展安全风险辨识评估、事故隐患排查、安全管理培训等事故预防工作，建立事故快速理赔及预赔付等机制。
并列三项任务
-/
def check_65ffe5cd980a_9 : Rule := ⟨"保险机构", "建立生产安全事故预防服务制度", "协助投保的生产经营单位开展安全风险辨识评估、事故隐患排查、安全管理培训等事故预防工作", ["建立事故快速理赔及预赔付等机制"]⟩
theorem rule_65ffe5cd980a_9 (x : Record) :
    review check_65ffe5cd980a_9 x = .missing ↔ gap check_65ffe5cd980a_9 x :=
  missing_iff check_65ffe5cd980a_9 x
example : tests check_65ffe5cd980a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二十五条（节选）　市、县（区）人民政府应当统筹推进安全生产信息化建设，建立健全安全生产监督管理信息系统，实行在线监管、远程监管、移动监管和智能预警等非现场监管。
并列三项任务
-/
def check_65ffe5cd980a_25 : Rule := ⟨"市、县（区）人民政府", "统筹推进安全生产信息化建设", "建立健全安全生产监督管理信息系统", ["实行在线监管、远程监管、移动监管和智能预警等非现场监管"]⟩
theorem rule_65ffe5cd980a_25 (x : Record) :
    review check_65ffe5cd980a_25 x = .missing ↔ gap check_65ffe5cd980a_25 x :=
  missing_iff check_65ffe5cd980a_25 x
example : tests check_65ffe5cd980a_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二十六条（节选）　市、县（区）人民政府应当建立健全生产安全事故应急救援体系，组织有关部门制定应急救援预案，完善应急救援机制，保障应急救援工作经费和应急救援物资、装备的足额储备。
并列四项任务
-/
def check_65ffe5cd980a_26 : Rule := ⟨"市、县（区）人民政府", "建立健全生产安全事故应急救援体系", "组织有关部门制定应急救援预案", ["完善应急救援机制", "保障应急救援工作经费和应急救援物资、装备的足额储备"]⟩
theorem rule_65ffe5cd980a_26 (x : Record) :
    review check_65ffe5cd980a_26 x = .missing ↔ gap check_65ffe5cd980a_26 x :=
  missing_iff check_65ffe5cd980a_26 x
example : tests check_65ffe5cd980a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十九条（节选）　市、自治县、区人民政府应当培育和完善统一开放、竞争有序、功能齐全、布局合理、城乡一体化的人力资源市场，促进劳动者通过市场实现就业。
并列两项任务
-/
def check_95bc22e31300_19 : Rule := ⟨"市、自治县、区人民政府", "培育和完善统一开放、竞争有序、功能齐全、布局合理、城乡一体化的人力资源市场", "促进劳动者通过市场实现就业", []⟩
theorem rule_95bc22e31300_19 (x : Record) :
    review check_95bc22e31300_19 x = .missing ↔ gap check_95bc22e31300_19 x :=
  missing_iff check_95bc22e31300_19 x
example : tests check_95bc22e31300_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第二十条（节选）　市、自治县、区人民政府应当加强人力资源市场信息网络及相关设施建设，完善人力资源市场信息发布制度，构建市、自治县、区、乡镇（街道）、社区（行政村）四级互联互通、安全可靠、统一规范、方便灵活的人力资源市场信息服务体系。
并列三项任务
-/
def check_95bc22e31300_20 : Rule := ⟨"市、自治县、区人民政府", "加强人力资源市场信息网络及相关设施建设", "完善人力资源市场信息发布制度", ["构建市、自治县、区、乡镇（街道）、社区（行政村）四级互联互通、安全可靠、统一规范、方便灵活的人力资源市场信息服务体系"]⟩
theorem rule_95bc22e31300_20 (x : Record) :
    review check_95bc22e31300_20 x = .missing ↔ gap check_95bc22e31300_20 x :=
  missing_iff check_95bc22e31300_20 x
example : tests check_95bc22e31300_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第三十一条（节选）　市、自治县、区人民政府应当建立失业预警监测制度，制定应急预案。
并列两项任务
-/
def check_95bc22e31300_31 : Rule := ⟨"市、自治县、区人民政府", "建立失业预警监测制度", "制定应急预案", []⟩
theorem rule_95bc22e31300_31 (x : Record) :
    review check_95bc22e31300_31 x = .missing ↔ gap check_95bc22e31300_31 x :=
  missing_iff check_95bc22e31300_31 x
example : tests check_95bc22e31300_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第三十三条（节选）　市、自治县、区人民政府应当制定并实施职业能力开发计划，加大职业培训资金投入，促进各类职业学校和技工院校发展。
并列三项任务
-/
def check_95bc22e31300_33 : Rule := ⟨"市、自治县、区人民政府", "制定并实施职业能力开发计划", "加大职业培训资金投入", ["促进各类职业学校和技工院校发展"]⟩
theorem rule_95bc22e31300_33 (x : Record) :
    review check_95bc22e31300_33 x = .missing ↔ gap check_95bc22e31300_33 x :=
  missing_iff check_95bc22e31300_33 x
example : tests check_95bc22e31300_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十二条（节选）　市、县（区）人民政府应当组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动，建立健全文明行为表彰奖励制度。
并列两项任务
-/
def check_757fea11c5aa_22 : Rule := ⟨"市、县（区）人民政府", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动", "建立健全文明行为表彰奖励制度", []⟩
theorem rule_757fea11c5aa_22 (x : Record) :
    review check_757fea11c5aa_22 x = .missing ↔ gap check_757fea11c5aa_22 x :=
  missing_iff check_757fea11c5aa_22 x
example : tests check_757fea11c5aa_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十条（节选）　殡仪服务中心（站）、殡仪馆、医院和其他有保管遗体业务的单位应当建立遗体登记制度，加强遗体管理。
并列两项任务
-/
def check_8e4aec44149c_20 : Rule := ⟨"殡仪服务中心（站）、殡仪馆、医院和其他有保管遗体业务的单位", "建立遗体登记制度", "加强遗体管理", []⟩
theorem rule_8e4aec44149c_20 (x : Record) :
    review check_8e4aec44149c_20 x = .missing ↔ gap check_8e4aec44149c_20 x :=
  missing_iff check_8e4aec44149c_20 x
example : tests check_8e4aec44149c_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十七条（节选）　生态环境主管部门应当组织开展有关环境监测工作，加强对水利工程及周边区域环境保护的监督管理。
并列两项任务
-/
def check_7c9f19a6f197_17 : Rule := ⟨"生态环境主管部门", "组织开展有关环境监测工作", "加强对水利工程及周边区域环境保护的监督管理", []⟩
theorem rule_7c9f19a6f197_17 (x : Record) :
    review check_7c9f19a6f197_17 x = .missing ↔ gap check_7c9f19a6f197_17 x :=
  missing_iff check_7c9f19a6f197_17 x
example : tests check_7c9f19a6f197_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十四条（节选）　市、县（区）人民政府应当组织环保、水行政、城建、交通、农业、卫生、安监等部门编制水污染事故应急预案，建立水污染事故预警、监控、应急体系。
并列两项任务
-/
def check_cc71a3922a2c_34 : Rule := ⟨"市、县（区）人民政府", "组织环保、水行政、城建、交通、农业、卫生、安监等部门编制水污染事故应急预案", "建立水污染事故预警、监控、应急体系", []⟩
theorem rule_cc71a3922a2c_34 (x : Record) :
    review check_cc71a3922a2c_34 x = .missing ↔ gap check_cc71a3922a2c_34 x :=
  missing_iff check_cc71a3922a2c_34 x
example : tests check_cc71a3922a2c_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三十五条（节选）　市人民政府应当制定鼓励使用再生水的政策，采取措施，发展工业再生水用户，扩大农业再生水灌溉范围。
并列四项任务
-/
def check_cc71a3922a2c_35 : Rule := ⟨"市人民政府", "制定鼓励使用再生水的政策", "采取措施", ["发展工业再生水用户", "扩大农业再生水灌溉范围"]⟩
theorem rule_cc71a3922a2c_35 (x : Record) :
    review check_cc71a3922a2c_35 x = .missing ↔ gap check_cc71a3922a2c_35 x :=
  missing_iff check_cc71a3922a2c_35 x
example : tests check_cc71a3922a2c_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第四十条（节选）　自治县、区物业行政主管部门应当制定物业服务企业退出物业管理项目的应急预案，实行预警预报制度。
并列两项任务
-/
def check_aebbb4524b01_40 : Rule := ⟨"自治县、区物业行政主管部门", "制定物业服务企业退出物业管理项目的应急预案", "实行预警预报制度", []⟩
theorem rule_aebbb4524b01_40 (x : Record) :
    review check_aebbb4524b01_40 x = .missing ↔ gap check_aebbb4524b01_40 x :=
  missing_iff check_aebbb4524b01_40 x
example : tests check_aebbb4524b01_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制，鼓励单位和个人在生产、生活中减少生活垃圾的产生。
并列两项任务
-/
def check_b347e2929cd9_24 : Rule := ⟨"市、县（区）人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制", "鼓励单位和个人在生产、生活中减少生活垃圾的产生", []⟩
theorem rule_b347e2929cd9_24 (x : Record) :
    review check_b347e2929cd9_24 x = .missing ↔ gap check_b347e2929cd9_24 x :=
  missing_iff check_b347e2929cd9_24 x
example : tests check_b347e2929cd9_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第四条（节选）　市、自治县人民政府应当加强电力设施保护工作的组织领导，督促检查供用电单位建立健全电力设施保护工作长效机制。
并列两项任务
-/
def check_fd4160b97f50_4 : Rule := ⟨"市、自治县人民政府", "加强电力设施保护工作的组织领导", "督促检查供用电单位建立健全电力设施保护工作长效机制", []⟩
theorem rule_fd4160b97f50_4 (x : Record) :
    review check_fd4160b97f50_4 x = .missing ↔ gap check_fd4160b97f50_4 x :=
  missing_iff check_fd4160b97f50_4 x
example : tests check_fd4160b97f50_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第十一条（节选）　沿电力线路的乡（镇）人民政府、街道办事处、村（居）民委员会及相关单位应当配合电力企业，建立群众护线组织。
并列两项任务
-/
def check_fd4160b97f50_11 : Rule := ⟨"沿电力线路的乡（镇）人民政府、街道办事处、村（居）民委员会及相关单位", "配合电力企业", "建立群众护线组织", []⟩
theorem rule_fd4160b97f50_11 (x : Record) :
    review check_fd4160b97f50_11 x = .missing ↔ gap check_fd4160b97f50_11 x :=
  missing_iff check_fd4160b97f50_11 x
example : tests check_fd4160b97f50_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第二十三条（节选）　市、县（区）文化和旅游行政主管部门应当制定与旅游发展规划相衔接的红色资源规划，指导和支持旅游企业开发红色旅游产品，推广红色旅游线路和服务。
并列三项任务
-/
def check_1358dffe842e_23 : Rule := ⟨"市、县（区）文化和旅游行政主管部门", "制定与旅游发展规划相衔接的红色资源规划", "指导和支持旅游企业开发红色旅游产品", ["推广红色旅游线路和服务"]⟩
theorem rule_1358dffe842e_23 (x : Record) :
    review check_1358dffe842e_23 x = .missing ↔ gap check_1358dffe842e_23 x :=
  missing_iff check_1358dffe842e_23 x
example : tests check_1358dffe842e_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
