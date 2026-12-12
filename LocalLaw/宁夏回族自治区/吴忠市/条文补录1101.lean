import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四条（节选）　市、县级人民政府应当建立城乡容貌和环境卫生治理联席会议制度和信息共享机制，加强环境卫生基础设施建设，推广运用先进技术，统筹推进城乡容貌和环境卫生治理工作。
并列四项任务
-/
def check_0ed34c737008_4 : Rule := ⟨"市、县级人民政府", "建立城乡容貌和环境卫生治理联席会议制度和信息共享机制", "加强环境卫生基础设施建设", ["推广运用先进技术", "统筹推进城乡容貌和环境卫生治理工作"]⟩
theorem rule_0ed34c737008_4 (x : Record) :
    review check_0ed34c737008_4 x = .missing ↔ gap check_0ed34c737008_4 x :=
  missing_iff check_0ed34c737008_4 x
example : tests check_0ed34c737008_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十六条（节选）　市、县级人民政府应当提供技术指导和资金补助，推进农村户用无害化卫生厕所建设和改造，提升已改造完成的农村厕所管护服务能力。
并列三项任务
-/
def check_0ed34c737008_16 : Rule := ⟨"市、县级人民政府", "提供技术指导和资金补助", "推进农村户用无害化卫生厕所建设和改造", ["提升已改造完成的农村厕所管护服务能力"]⟩
theorem rule_0ed34c737008_16 (x : Record) :
    review check_0ed34c737008_16 x = .missing ↔ gap check_0ed34c737008_16 x :=
  missing_iff check_0ed34c737008_16 x
example : tests check_0ed34c737008_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十二条（节选）　市、县级人民政府应当建立集贸市场、专业市场等交易场所的管理机制，落实环境卫生责任。
并列两项任务
-/
def check_0ed34c737008_32 : Rule := ⟨"市、县级人民政府", "建立集贸市场、专业市场等交易场所的管理机制", "落实环境卫生责任", []⟩
theorem rule_0ed34c737008_32 (x : Record) :
    review check_0ed34c737008_32 x = .missing ↔ gap check_0ed34c737008_32 x :=
  missing_iff check_0ed34c737008_32 x
example : tests check_0ed34c737008_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十三条（节选）　市、县级人民政府应当统筹规划、合理布局再生资源市场和废旧物品回收网点，落实环境卫生责任。
并列两项任务
-/
def check_0ed34c737008_33 : Rule := ⟨"市、县级人民政府", "统筹规划、合理布局再生资源市场和废旧物品回收网点", "落实环境卫生责任", []⟩
theorem rule_0ed34c737008_33 (x : Record) :
    review check_0ed34c737008_33 x = .missing ↔ gap check_0ed34c737008_33 x :=
  missing_iff check_0ed34c737008_33 x
example : tests check_0ed34c737008_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十四条（节选）　市、县级人民政府应当加强农业面源污染防治和监督管理，推进有机肥、低毒低残留农药、可降解地膜的应用和农药、兽药、化肥的包装物及农残膜等农业生产废弃物的回收处理。
并列两项任务
-/
def check_0ed34c737008_44 : Rule := ⟨"市、县级人民政府", "加强农业面源污染防治和监督管理", "推进有机肥、低毒低残留农药、可降解地膜的应用和农药、兽药、化肥的包装物及农残膜等农业生产废弃物的回收处理", []⟩
theorem rule_0ed34c737008_44 (x : Record) :
    review check_0ed34c737008_44 x = .missing ↔ gap check_0ed34c737008_44 x :=
  missing_iff check_0ed34c737008_44 x
example : tests check_0ed34c737008_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十五条（节选）　市、县级人民政府应当建立农业生产废弃物综合利用激励机制，推进秸秆等农业生产废弃物综合利用。
并列两项任务
-/
def check_0ed34c737008_45 : Rule := ⟨"市、县级人民政府", "建立农业生产废弃物综合利用激励机制", "推进秸秆等农业生产废弃物综合利用", []⟩
theorem rule_0ed34c737008_45 (x : Record) :
    review check_0ed34c737008_45 x = .missing ↔ gap check_0ed34c737008_45 x :=
  missing_iff check_0ed34c737008_45 x
example : tests check_0ed34c737008_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第二十四条（节选）　市、县级人民政府应当加强政务服务建设，优化服务流程，公开服务承诺，规范服务行为，提供高效、便民、文明、廉洁的政务服务。
并列五项任务
-/
def check_04fb399c6b68_24 : Rule := ⟨"市、县级人民政府", "加强政务服务建设", "优化服务流程", ["公开服务承诺", "规范服务行为", "提供高效、便民、文明、廉洁的政务服务"]⟩
theorem rule_04fb399c6b68_24 (x : Record) :
    review check_04fb399c6b68_24 x = .missing ↔ gap check_04fb399c6b68_24 x :=
  missing_iff check_04fb399c6b68_24 x
example : tests check_04fb399c6b68_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第二十五条（节选）　市、县级人民政府应当加强社会信用体系建设，建立统一的信用信息系统，健全守信联合激励和失信联合惩戒机制，提高全社会诚信意识和信用水平。
并列四项任务
-/
def check_04fb399c6b68_25 : Rule := ⟨"市、县级人民政府", "加强社会信用体系建设", "建立统一的信用信息系统", ["健全守信联合激励和失信联合惩戒机制", "提高全社会诚信意识和信用水平"]⟩
theorem rule_04fb399c6b68_25 (x : Record) :
    review check_04fb399c6b68_25 x = .missing ↔ gap check_04fb399c6b68_25 x :=
  missing_iff check_04fb399c6b68_25 x
example : tests check_04fb399c6b68_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第六条（节选）　重点单位应当组织实施本单位的极端天气应急处置工作，加强对重点部位和关键环节的巡查，保障运行安全。
并列三项任务
-/
def check_bc29fc91a236_6 : Rule := ⟨"重点单位", "组织实施本单位的极端天气应急处置工作", "加强对重点部位和关键环节的巡查", ["保障运行安全"]⟩
theorem rule_bc29fc91a236_6 (x : Record) :
    review check_bc29fc91a236_6 x = .missing ↔ gap check_bc29fc91a236_6 x :=
  missing_iff check_bc29fc91a236_6 x
example : tests check_bc29fc91a236_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3ba89b61175
原文节选
第八条（节选）　市、县级人民政府应当加强本行政区域内气象探测设施的建设管理，完善偏远山区、旅游景区、工矿企业、河道水库以及能源发电等重点区域气象探测设施和极端天气预警信号接收、传播终端设施，提升极端天气监测、预报、预警能力。
并列三项任务
-/
def check_bc29fc91a236_8 : Rule := ⟨"市、县级人民政府", "加强本行政区域内气象探测设施的建设管理", "完善偏远山区、旅游景区、工矿企业、河道水库以及能源发电等重点区域气象探测设施和极端天气预警信号接收、传播终端设施", ["提升极端天气监测、预报、预警能力"]⟩
theorem rule_bc29fc91a236_8 (x : Record) :
    review check_bc29fc91a236_8 x = .missing ↔ gap check_bc29fc91a236_8 x :=
  missing_iff check_bc29fc91a236_8 x
example : tests check_bc29fc91a236_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十二条（节选）　市、清水河流域县（区）人民政府应当加强流域水生态修复治理，改善水体矿化度。
并列两项任务
-/
def check_53c37b4b4f46_12 : Rule := ⟨"市、清水河流域县（区）人民政府", "加强流域水生态修复治理", "改善水体矿化度", []⟩
theorem rule_53c37b4b4f46_12 (x : Record) :
    review check_53c37b4b4f46_12 x = .missing ↔ gap check_53c37b4b4f46_12 x :=
  missing_iff check_53c37b4b4f46_12 x
example : tests check_53c37b4b4f46_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十三条（节选）　市、清水河流域县（区）人民政府应当建立灾害风险隐患排查机制、水沙调控和防洪调度机制，采取措施加快病险水库、淤地坝除险加固和提升改造，加强水工程联合调度，提高对洪涝干旱等自然灾害的防御能力。
并列四项任务
-/
def check_53c37b4b4f46_13 : Rule := ⟨"市、清水河流域县（区）人民政府", "建立灾害风险隐患排查机制、水沙调控和防洪调度机制", "采取措施加快病险水库、淤地坝除险加固和提升改造", ["加强水工程联合调度", "提高对洪涝干旱等自然灾害的防御能力"]⟩
theorem rule_53c37b4b4f46_13 (x : Record) :
    review check_53c37b4b4f46_13 x = .missing ↔ gap check_53c37b4b4f46_13 x :=
  missing_iff check_53c37b4b4f46_13 x
example : tests check_53c37b4b4f46_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十六条（节选）　市、清水河流域县（区）人民政府及其有关部门应当加大工业污染综合治理，引导支持企业实施清洁化改造，促进节能、环保、低碳、资源化利用产业发展。
并列三项任务
-/
def check_53c37b4b4f46_16 : Rule := ⟨"市、清水河流域县（区）人民政府及其有关部门", "加大工业污染综合治理", "引导支持企业实施清洁化改造", ["促进节能、环保、低碳、资源化利用产业发展"]⟩
theorem rule_53c37b4b4f46_16 (x : Record) :
    review check_53c37b4b4f46_16 x = .missing ↔ gap check_53c37b4b4f46_16 x :=
  missing_iff check_53c37b4b4f46_16 x
example : tests check_53c37b4b4f46_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第十条（节选）　市、县级人民政府应当建立红色文化遗址保护联席会议制度，协调解决红色文化遗址保护、利用及其管理方面的重大问题。
并列两项任务
-/
def check_7dbe70dc532a_10 : Rule := ⟨"市、县级人民政府", "建立红色文化遗址保护联席会议制度", "协调解决红色文化遗址保护、利用及其管理方面的重大问题", []⟩
theorem rule_7dbe70dc532a_10 (x : Record) :
    review check_7dbe70dc532a_10 x = .missing ↔ gap check_7dbe70dc532a_10 x :=
  missing_iff check_7dbe70dc532a_10 x
example : tests check_7dbe70dc532a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第三十一条（节选）　市、县级人民政府应当加强红色文化遗址的基础设施建设和生态建设，保护红色文化遗址历史风貌，改善周边环境。
并列三项任务
-/
def check_7dbe70dc532a_31 : Rule := ⟨"市、县级人民政府", "加强红色文化遗址的基础设施建设和生态建设", "保护红色文化遗址历史风貌", ["改善周边环境"]⟩
theorem rule_7dbe70dc532a_31 (x : Record) :
    review check_7dbe70dc532a_31 x = .missing ↔ gap check_7dbe70dc532a_31 x :=
  missing_iff check_7dbe70dc532a_31 x
example : tests check_7dbe70dc532a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
