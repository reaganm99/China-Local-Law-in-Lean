import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第四条（节选）　市、区（市）人民政府应当完善全市一体化大数据平台，整合公共数据资源，加强业务协同办理，推动市场主体办事线上一个总门户、一次登录、全网通办。
并列四项任务
-/
def check_8fb5e13079f6_4 : Rule := ⟨"市、区（市）人民政府", "完善全市一体化大数据平台", "整合公共数据资源", ["加强业务协同办理", "推动市场主体办事线上一个总门户、一次登录、全网通办"]⟩
theorem rule_8fb5e13079f6_4 (x : Record) :
    review check_8fb5e13079f6_4 x = .missing ↔ gap check_8fb5e13079f6_4 x :=
  missing_iff check_8fb5e13079f6_4 x
example : tests check_8fb5e13079f6_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第五条（节选）　市、区（市）人民政府应当加强对停车管理工作的领导，统筹停车设施的规划、建设和管理，研究解决停车管理工作中的重大问题。
并列三项任务
-/
def check_1bd7a1e7e2e0_5 : Rule := ⟨"市、区（市）人民政府", "加强对停车管理工作的领导", "统筹停车设施的规划、建设和管理", ["研究解决停车管理工作中的重大问题"]⟩
theorem rule_1bd7a1e7e2e0_5 (x : Record) :
    review check_1bd7a1e7e2e0_5 x = .missing ↔ gap check_1bd7a1e7e2e0_5 x :=
  missing_iff check_1bd7a1e7e2e0_5 x
example : tests check_1bd7a1e7e2e0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第七条（节选）　市、区（市）人民政府应当加大公共停车场建设投入，统筹资金用于公共停车场建设。
并列两项任务
-/
def check_1bd7a1e7e2e0_7 : Rule := ⟨"市、区（市）人民政府", "加大公共停车场建设投入", "统筹资金用于公共停车场建设", []⟩
theorem rule_1bd7a1e7e2e0_7 (x : Record) :
    review check_1bd7a1e7e2e0_7 x = .missing ↔ gap check_1bd7a1e7e2e0_7 x :=
  missing_iff check_1bd7a1e7e2e0_7 x
example : tests check_1bd7a1e7e2e0_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第二十五条（节选）　智慧停车管理平台的管理和使用单位应当履行数据和网络安全保护义务，实施技术防护，定期开展风险评估，制定安全应急预案，防范化解数据和网络安全事件。
并列五项任务
-/
def check_1bd7a1e7e2e0_25 : Rule := ⟨"智慧停车管理平台的管理和使用单位", "履行数据和网络安全保护义务", "实施技术防护", ["定期开展风险评估", "制定安全应急预案", "防范化解数据和网络安全事件"]⟩
theorem rule_1bd7a1e7e2e0_25 (x : Record) :
    review check_1bd7a1e7e2e0_25 x = .missing ↔ gap check_1bd7a1e7e2e0_25 x :=
  missing_iff check_1bd7a1e7e2e0_25 x
example : tests check_1bd7a1e7e2e0_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对全民阅读促进工作的组织领导，健全全民阅读工作协调机制，统筹协调、指导本行政区域内的全民阅读促进工作。
并列三项任务
-/
def check_0c6c2b6f14c4_5 : Rule := ⟨"市、县（市、区）人民政府", "加强对全民阅读促进工作的组织领导", "健全全民阅读工作协调机制", ["统筹协调、指导本行政区域内的全民阅读促进工作"]⟩
theorem rule_0c6c2b6f14c4_5 (x : Record) :
    review check_0c6c2b6f14c4_5 x = .missing ↔ gap check_0c6c2b6f14c4_5 x :=
  missing_iff check_0c6c2b6f14c4_5 x
example : tests check_0c6c2b6f14c4_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第五条（节选）　市、区（市）人民政府应当建立养老服务联席会议制度，统筹协调养老服务工作，完善养老服务体系，研究解决养老服务工作中的重点难点问题。
并列四项任务
-/
def check_bd1639866ec0_5 : Rule := ⟨"市、区（市）人民政府", "建立养老服务联席会议制度", "统筹协调养老服务工作", ["完善养老服务体系", "研究解决养老服务工作中的重点难点问题"]⟩
theorem rule_bd1639866ec0_5 (x : Record) :
    review check_bd1639866ec0_5 x = .missing ↔ gap check_bd1639866ec0_5 x :=
  missing_iff check_bd1639866ec0_5 x
example : tests check_bd1639866ec0_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十六条（节选）　市、区（市）人民政府应当完善居家社区养老服务政策和基本养老服务内容，推动和支持企业事业单位、社会组织等为老年人提供多样化居家社区养老服务。
并列两项任务
-/
def check_bd1639866ec0_16 : Rule := ⟨"市、区（市）人民政府", "完善居家社区养老服务政策和基本养老服务内容", "推动和支持企业事业单位、社会组织等为老年人提供多样化居家社区养老服务", []⟩
theorem rule_bd1639866ec0_16 (x : Record) :
    review check_bd1639866ec0_16 x = .missing ↔ gap check_bd1639866ec0_16 x :=
  missing_iff check_bd1639866ec0_16 x
example : tests check_bd1639866ec0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第三十三条（节选）　市、区（市）人民政府应当建立健全医养康养结合机制，统筹推进医疗卫生服务与养老服务融合发展。
并列两项任务
-/
def check_bd1639866ec0_33 : Rule := ⟨"市、区（市）人民政府", "建立健全医养康养结合机制", "统筹推进医疗卫生服务与养老服务融合发展", []⟩
theorem rule_bd1639866ec0_33 (x : Record) :
    review check_bd1639866ec0_33 x = .missing ↔ gap check_bd1639866ec0_33 x :=
  missing_iff check_bd1639866ec0_33 x
example : tests check_bd1639866ec0_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第五十一条（节选）　市、区（市）人民政府应当建立健全相关政策，优化养老营商环境，支持养老服务产业与医疗、健康、养生、旅游、文化、健身、休闲等产业融合发展。
并列三项任务
-/
def check_bd1639866ec0_51 : Rule := ⟨"市、区（市）人民政府", "建立健全相关政策", "优化养老营商环境", ["支持养老服务产业与医疗、健康、养生、旅游、文化、健身、休闲等产业融合发展"]⟩
theorem rule_bd1639866ec0_51 (x : Record) :
    review check_bd1639866ec0_51 x = .missing ↔ gap check_bd1639866ec0_51 x :=
  missing_iff check_bd1639866ec0_51 x
example : tests check_bd1639866ec0_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第六条（节选）　市、牟平区人民政府应当加强对养马岛生态环境保护的宣传教育工作，普及养马岛生态环境保护科学知识。
并列两项任务
-/
def check_9f80de44b6b3_6 : Rule := ⟨"市、牟平区人民政府", "加强对养马岛生态环境保护的宣传教育工作", "普及养马岛生态环境保护科学知识", []⟩
theorem rule_9f80de44b6b3_6 (x : Record) :
    review check_9f80de44b6b3_6 x = .missing ↔ gap check_9f80de44b6b3_6 x :=
  missing_iff check_9f80de44b6b3_6 x
example : tests check_9f80de44b6b3_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第七条（节选）　市、牟平区人民政府应当采取措施，保护养马岛自然资源、自然景观以及自然遗迹、人文遗迹等。
并列两项任务
-/
def check_9f80de44b6b3_7 : Rule := ⟨"市、牟平区人民政府", "采取措施", "保护养马岛自然资源、自然景观以及自然遗迹、人文遗迹等", []⟩
theorem rule_9f80de44b6b3_7 (x : Record) :
    review check_9f80de44b6b3_7 x = .missing ↔ gap check_9f80de44b6b3_7 x :=
  missing_iff check_9f80de44b6b3_7 x
example : tests check_9f80de44b6b3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第二十九条（节选）　市、区（市）人民政府应当组织编制饮用水安全突发事件应急预案，组织有关部门监测、评估本行政区域供水单位供水和用户水龙头出水的水质等饮用水安全状况。
并列两项任务
-/
def check_331ac3496683_29 : Rule := ⟨"市、区（市）人民政府", "组织编制饮用水安全突发事件应急预案", "组织有关部门监测、评估本行政区域供水单位供水和用户水龙头出水的水质等饮用水安全状况", []⟩
theorem rule_331ac3496683_29 (x : Record) :
    review check_331ac3496683_29 x = .missing ↔ gap check_331ac3496683_29 x :=
  missing_iff check_331ac3496683_29 x
example : tests check_331ac3496683_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第十七条（节选）　非煤地下矿山生产经营单位应当建立动火作业安全管理和审批制度，明确动火作业级别以及分级标准、动火作业审批内容以及程序、动火作业各相关人员要求；
并列两项任务
-/
def check_a3518b1c0700_17 : Rule := ⟨"非煤地下矿山生产经营单位", "建立动火作业安全管理和审批制度", "明确动火作业级别以及分级标准、动火作业审批内容以及程序、动火作业各相关人员要求", []⟩
theorem rule_a3518b1c0700_17 (x : Record) :
    review check_a3518b1c0700_17 x = .missing ↔ gap check_a3518b1c0700_17 x :=
  missing_iff check_a3518b1c0700_17 x
example : tests check_a3518b1c0700_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当组织对山体保护控制线内的山体破坏情况进行现状调查，建立问题清单，制定相应的清理整顿和修复治理计划。
并列三项任务
-/
def check_7fc810291c8b_22 : Rule := ⟨"市、县（市、区）人民政府", "组织对山体保护控制线内的山体破坏情况进行现状调查", "建立问题清单", ["制定相应的清理整顿和修复治理计划"]⟩
theorem rule_7fc810291c8b_22 (x : Record) :
    review check_7fc810291c8b_22 x = .missing ↔ gap check_7fc810291c8b_22 x :=
  missing_iff check_7fc810291c8b_22 x
example : tests check_7fc810291c8b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第三十八条（节选）　市、区（市）住房城乡建设部门应当指导乡镇人民政府、街道办事处开展房屋安全使用常识普及工作，提高农村村民的房屋使用安全意识。
并列两项任务
-/
def check_07aa9b60418a_38 : Rule := ⟨"市、区（市）住房城乡建设部门", "指导乡镇人民政府、街道办事处开展房屋安全使用常识普及工作", "提高农村村民的房屋使用安全意识", []⟩
theorem rule_07aa9b60418a_38 (x : Record) :
    review check_07aa9b60418a_38 x = .missing ↔ gap check_07aa9b60418a_38 x :=
  missing_iff check_07aa9b60418a_38 x
example : tests check_07aa9b60418a_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第九条（节选）　发展改革、科技、工业和信息化等部门应当推动虚拟现实、移动智能终端、软件和信息服务、物联网、智能网联汽车等核心技术攻关与突破，加大空天信息、人工智能、大数据、未来网络、元宇宙等新兴数字产业培育力度。
并列两项任务
-/
def check_2e22afbcfe0a_9 : Rule := ⟨"发展改革、科技、工业和信息化等部门", "推动虚拟现实、移动智能终端、软件和信息服务、物联网、智能网联汽车等核心技术攻关与突破", "加大空天信息、人工智能、大数据、未来网络、元宇宙等新兴数字产业培育力度", []⟩
theorem rule_2e22afbcfe0a_9 (x : Record) :
    review check_2e22afbcfe0a_9 x = .missing ↔ gap check_2e22afbcfe0a_9 x :=
  missing_iff check_2e22afbcfe0a_9 x
example : tests check_2e22afbcfe0a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第十条（节选）　发展改革、科技、工业和信息化等部门应当培育壮大海洋工程、航空航天等新型智能装备产业，构建现代化产业体系，提升产业规模和产业综合竞争力。
并列三项任务
-/
def check_2e22afbcfe0a_10 : Rule := ⟨"发展改革、科技、工业和信息化等部门", "培育壮大海洋工程、航空航天等新型智能装备产业", "构建现代化产业体系", ["提升产业规模和产业综合竞争力"]⟩
theorem rule_2e22afbcfe0a_10 (x : Record) :
    review check_2e22afbcfe0a_10 x = .missing ↔ gap check_2e22afbcfe0a_10 x :=
  missing_iff check_2e22afbcfe0a_10 x
example : tests check_2e22afbcfe0a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第十一条（节选）　发展改革、科技、工业和信息化等部门应当支持半导体和集成电路产业创新发展，培育壮大芯片设计、封测、装备、应用等产业链，推进新一代半导体及智能传感器等电子元器件产业发展，支持建设优质项目和产业集聚区。
并列四项任务
-/
def check_2e22afbcfe0a_11 : Rule := ⟨"发展改革、科技、工业和信息化等部门", "支持半导体和集成电路产业创新发展", "培育壮大芯片设计、封测、装备、应用等产业链", ["推进新一代半导体及智能传感器等电子元器件产业发展", "支持建设优质项目和产业集聚区"]⟩
theorem rule_2e22afbcfe0a_11 (x : Record) :
    review check_2e22afbcfe0a_11 x = .missing ↔ gap check_2e22afbcfe0a_11 x :=
  missing_iff check_2e22afbcfe0a_11 x
example : tests check_2e22afbcfe0a_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第十二条（节选）　科技、工业和信息化等部门应当支持人工智能产业创新发展，推进计算机视听觉、生物特征识别、自然语言理解、机器翻译等人工智能关键技术在相关领域的应用。
并列两项任务
-/
def check_2e22afbcfe0a_12 : Rule := ⟨"科技、工业和信息化等部门", "支持人工智能产业创新发展", "推进计算机视听觉、生物特征识别、自然语言理解、机器翻译等人工智能关键技术在相关领域的应用", []⟩
theorem rule_2e22afbcfe0a_12 (x : Record) :
    review check_2e22afbcfe0a_12 x = .missing ↔ gap check_2e22afbcfe0a_12 x :=
  missing_iff check_2e22afbcfe0a_12 x
example : tests check_2e22afbcfe0a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第十九条（节选）　农业农村、海洋发展和渔业、邮政管理等部门和单位应当支持智能控制技术和数字化农机具的示范应用，推广数字果园、智慧养殖、数字渔业、数字种业等高端农业，推广农产品电商，完善农产品质量安全追溯体系，加大仓储、物流设施建设支持力度，提升农业数字化、智能化改造和应用水平。
并列六项任务
-/
def check_2e22afbcfe0a_19 : Rule := ⟨"农业农村、海洋发展和渔业、邮政管理等部门和单位", "支持智能控制技术和数字化农机具的示范应用", "推广数字果园、智慧养殖、数字渔业、数字种业等高端农业", ["推广农产品电商", "完善农产品质量安全追溯体系", "加大仓储、物流设施建设支持力度", "提升农业数字化、智能化改造和应用水平"]⟩
theorem rule_2e22afbcfe0a_19 (x : Record) :
    review check_2e22afbcfe0a_19 x = .missing ↔ gap check_2e22afbcfe0a_19 x :=
  missing_iff check_2e22afbcfe0a_19 x
example : tests check_2e22afbcfe0a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二十二条（节选）　卫生健康、医保等部门应当支持医疗卫生机构数字化改造，推动医疗检查检验结果互联互通互认，培育发展互联网医院新业态，支持数字技术在医学检验检测诊断、公共卫生事件防控等领域的应用。
并列四项任务
-/
def check_2e22afbcfe0a_22 : Rule := ⟨"卫生健康、医保等部门", "支持医疗卫生机构数字化改造", "推动医疗检查检验结果互联互通互认", ["培育发展互联网医院新业态", "支持数字技术在医学检验检测诊断、公共卫生事件防控等领域的应用"]⟩
theorem rule_2e22afbcfe0a_22 (x : Record) :
    review check_2e22afbcfe0a_22 x = .missing ↔ gap check_2e22afbcfe0a_22 x :=
  missing_iff check_2e22afbcfe0a_22 x
example : tests check_2e22afbcfe0a_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二十三条（节选）　市、区（市）人民政府及其有关部门应当支持发展智慧交通，构建综合交通大数据中心体系，推进无人驾驶技术和智慧交通应用示范，建设智慧港口、智慧民航，提高智能运输和智能出行能力。
并列五项任务
-/
def check_2e22afbcfe0a_23 : Rule := ⟨"市、区（市）人民政府及其有关部门", "支持发展智慧交通", "构建综合交通大数据中心体系", ["推进无人驾驶技术和智慧交通应用示范", "建设智慧港口、智慧民航", "提高智能运输和智能出行能力"]⟩
theorem rule_2e22afbcfe0a_23 (x : Record) :
    review check_2e22afbcfe0a_23 x = .missing ↔ gap check_2e22afbcfe0a_23 x :=
  missing_iff check_2e22afbcfe0a_23 x
example : tests check_2e22afbcfe0a_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二十七条（节选）　大数据、财政等部门应当指导、监督和协调推进公共数据授权运营工作，支持采用市场化方式依法依规开展公共数据运营服务。
并列两项任务
-/
def check_2e22afbcfe0a_27 : Rule := ⟨"大数据、财政等部门", "指导、监督和协调推进公共数据授权运营工作", "支持采用市场化方式依法依规开展公共数据运营服务", []⟩
theorem rule_2e22afbcfe0a_27 (x : Record) :
    review check_2e22afbcfe0a_27 x = .missing ↔ gap check_2e22afbcfe0a_27 x :=
  missing_iff check_2e22afbcfe0a_27 x
example : tests check_2e22afbcfe0a_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十一条（节选）　市、区（市）人民政府及其有关部门应当推动政府一体化协同办公体系建设，推进机关事务管理、办公等数字化改造，提高政府运行效能。
并列三项任务
-/
def check_2e22afbcfe0a_31 : Rule := ⟨"市、区（市）人民政府及其有关部门", "推动政府一体化协同办公体系建设", "推进机关事务管理、办公等数字化改造", ["提高政府运行效能"]⟩
theorem rule_2e22afbcfe0a_31 (x : Record) :
    review check_2e22afbcfe0a_31 x = .missing ↔ gap check_2e22afbcfe0a_31 x :=
  missing_iff check_2e22afbcfe0a_31 x
example : tests check_2e22afbcfe0a_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十三条（节选）　应急管理、卫生健康、公安等部门应当加强数字技术在突发自然灾害、事故灾难、公共卫生事件和社会安全事件中的应用，推动应急救援信息共享共用，提高应急监测预警、应急救援处置能力。
并列三项任务
-/
def check_2e22afbcfe0a_33 : Rule := ⟨"应急管理、卫生健康、公安等部门", "加强数字技术在突发自然灾害、事故灾难、公共卫生事件和社会安全事件中的应用", "推动应急救援信息共享共用", ["提高应急监测预警、应急救援处置能力"]⟩
theorem rule_2e22afbcfe0a_33 (x : Record) :
    review check_2e22afbcfe0a_33 x = .missing ↔ gap check_2e22afbcfe0a_33 x :=
  missing_iff check_2e22afbcfe0a_33 x
example : tests check_2e22afbcfe0a_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十五条（节选）　网信、农业农村等部门应当加快数字乡村建设，推进乡村数字基础设施建设，鼓励运用数字技术发展乡村产业、提供公共服务、管理集体资产、监测农村环境，提升乡村治理水平。
并列四项任务
-/
def check_2e22afbcfe0a_35 : Rule := ⟨"网信、农业农村等部门", "加快数字乡村建设", "推进乡村数字基础设施建设", ["鼓励运用数字技术发展乡村产业、提供公共服务、管理集体资产、监测农村环境", "提升乡村治理水平"]⟩
theorem rule_2e22afbcfe0a_35 (x : Record) :
    review check_2e22afbcfe0a_35 x = .missing ↔ gap check_2e22afbcfe0a_35 x :=
  missing_iff check_2e22afbcfe0a_35 x
example : tests check_2e22afbcfe0a_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十六条（节选）　市、区（市）人民政府及其有关部门应当加强执法监督管理平台与其他相关业务系统对接融合，推动在线监督管理数据与行政执法信息资源跨部门、跨层级共享应用。
并列两项任务
-/
def check_2e22afbcfe0a_36 : Rule := ⟨"市、区（市）人民政府及其有关部门", "加强执法监督管理平台与其他相关业务系统对接融合", "推动在线监督管理数据与行政执法信息资源跨部门、跨层级共享应用", []⟩
theorem rule_2e22afbcfe0a_36 (x : Record) :
    review check_2e22afbcfe0a_36 x = .missing ↔ gap check_2e22afbcfe0a_36 x :=
  missing_iff check_2e22afbcfe0a_36 x
example : tests check_2e22afbcfe0a_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十四条（节选）　市、区（市）人民政府以及网信等部门应当健全网络安全保障体系和数据安全治理体系，建立健全数据安全风险评估、报告、信息共享、监测预警、应急处置机制，提升数据安全治理监管能力，依法查处泄露、窃取、篡改、非法使用等危害数据安全的违法活动。
并列四项任务
-/
def check_2e22afbcfe0a_44 : Rule := ⟨"市、区（市）人民政府以及网信等部门", "健全网络安全保障体系和数据安全治理体系", "建立健全数据安全风险评估、报告、信息共享、监测预警、应急处置机制", ["提升数据安全治理监管能力", "依法查处泄露、窃取、篡改、非法使用等危害数据安全的违法活动"]⟩
theorem rule_2e22afbcfe0a_44 (x : Record) :
    review check_2e22afbcfe0a_44 x = .missing ↔ gap check_2e22afbcfe0a_44 x :=
  missing_iff check_2e22afbcfe0a_44 x
example : tests check_2e22afbcfe0a_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十八条（节选）　市、区（市）人民政府应当建立健全数据安全知识宣传普及机制，提高全社会的数据安全保护意识和水平，推动社会各方共同参与数据安全保护工作。
并列三项任务
-/
def check_2e22afbcfe0a_48 : Rule := ⟨"市、区（市）人民政府", "建立健全数据安全知识宣传普及机制", "提高全社会的数据安全保护意识和水平", ["推动社会各方共同参与数据安全保护工作"]⟩
theorem rule_2e22afbcfe0a_48 (x : Record) :
    review check_2e22afbcfe0a_48 x = .missing ↔ gap check_2e22afbcfe0a_48 x :=
  missing_iff check_2e22afbcfe0a_48 x
example : tests check_2e22afbcfe0a_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十二条（节选）　发展改革、科技、工业和信息化、大数据、信息通信发展等部门和单位应当统筹推进人工智能、云计算、边缘计算、区块链、卫星互联网等新技术应用，支持建设底层技术平台、行业云平台等基础平台，建立领先的数字基础设施支撑体系。
并列三项任务
-/
def check_2e22afbcfe0a_52 : Rule := ⟨"发展改革、科技、工业和信息化、大数据、信息通信发展等部门和单位", "统筹推进人工智能、云计算、边缘计算、区块链、卫星互联网等新技术应用", "支持建设底层技术平台、行业云平台等基础平台", ["建立领先的数字基础设施支撑体系"]⟩
theorem rule_2e22afbcfe0a_52 (x : Record) :
    review check_2e22afbcfe0a_52 x = .missing ↔ gap check_2e22afbcfe0a_52 x :=
  missing_iff check_2e22afbcfe0a_52 x
example : tests check_2e22afbcfe0a_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十三条（节选）　工业和信息化、信息通信发展等部门和单位应当支持新一代移动通信网络建设，优化光纤宽带网络布局，发展物联网、卫星互联网、量子通信网，统筹骨干网、城域网、接入网建设。
并列四项任务
-/
def check_2e22afbcfe0a_53 : Rule := ⟨"工业和信息化、信息通信发展等部门和单位", "支持新一代移动通信网络建设", "优化光纤宽带网络布局", ["发展物联网、卫星互联网、量子通信网", "统筹骨干网、城域网、接入网建设"]⟩
theorem rule_2e22afbcfe0a_53 (x : Record) :
    review check_2e22afbcfe0a_53 x = .missing ↔ gap check_2e22afbcfe0a_53 x :=
  missing_iff check_2e22afbcfe0a_53 x
example : tests check_2e22afbcfe0a_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十四条（节选）　市、区（市）人民政府及其有关部门应当支持建设车路协同基础设施，推进道路基础设施、交通标志标识的数字化改造和建设，提高路侧单元与道路交通管控设施的融合接入能力。
并列三项任务
-/
def check_2e22afbcfe0a_54 : Rule := ⟨"市、区（市）人民政府及其有关部门", "支持建设车路协同基础设施", "推进道路基础设施、交通标志标识的数字化改造和建设", ["提高路侧单元与道路交通管控设施的融合接入能力"]⟩
theorem rule_2e22afbcfe0a_54 (x : Record) :
    review check_2e22afbcfe0a_54 x = .missing ↔ gap check_2e22afbcfe0a_54 x :=
  missing_iff check_2e22afbcfe0a_54 x
example : tests check_2e22afbcfe0a_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十五条（节选）　市、区（市）人民政府及其有关部门应当加强对城市公共标识设施双语化的建设和改造，提升城市国际化形象。
并列两项任务
-/
def check_b4325cb4e769_25 : Rule := ⟨"市、区（市）人民政府及其有关部门", "加强对城市公共标识设施双语化的建设和改造", "提升城市国际化形象", []⟩
theorem rule_b4325cb4e769_25 (x : Record) :
    review check_b4325cb4e769_25 x = .missing ↔ gap check_b4325cb4e769_25 x :=
  missing_iff check_b4325cb4e769_25 x
example : tests check_b4325cb4e769_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立完善知识产权质押融资风险补偿机制，支持民营经济组织与金融机构开展商标权、专利权质押融资。
并列两项任务
-/
def check_e5b0635233d0_16 : Rule := ⟨"市、县（市、区）人民政府", "建立完善知识产权质押融资风险补偿机制", "支持民营经济组织与金融机构开展商标权、专利权质押融资", []⟩
theorem rule_e5b0635233d0_16 (x : Record) :
    review check_e5b0635233d0_16 x = .missing ↔ gap check_e5b0635233d0_16 x :=
  missing_iff check_e5b0635233d0_16 x
example : tests check_e5b0635233d0_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强对民营企业家的培养，组织开展民营经济组织经营管理者培训。
并列两项任务
-/
def check_e5b0635233d0_24 : Rule := ⟨"市、县（市、区）人民政府", "加强对民营企业家的培养", "组织开展民营经济组织经营管理者培训", []⟩
theorem rule_e5b0635233d0_24 (x : Record) :
    review check_e5b0635233d0_24 x = .missing ↔ gap check_e5b0635233d0_24 x :=
  missing_iff check_e5b0635233d0_24 x
example : tests check_e5b0635233d0_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第七条（节选）　相关行业协会应当强化行业自律和诚信建设，加强行业海上交通安全制度建设。
并列两项任务
-/
def check_f8f28f0c95a6_7 : Rule := ⟨"相关行业协会", "强化行业自律和诚信建设", "加强行业海上交通安全制度建设", []⟩
theorem rule_f8f28f0c95a6_7 (x : Record) :
    review check_f8f28f0c95a6_7 x = .missing ↔ gap check_f8f28f0c95a6_7 x :=
  missing_iff check_f8f28f0c95a6_7 x
example : tests check_f8f28f0c95a6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第四十三条（节选）　市、沿海区（市）人民政府应当制定海上搜救应急预案，定期组织开展海上搜救应急培训和演练。
并列两项任务
-/
def check_f8f28f0c95a6_43 : Rule := ⟨"市、沿海区（市）人民政府", "制定海上搜救应急预案", "定期组织开展海上搜救应急培训和演练", []⟩
theorem rule_f8f28f0c95a6_43 (x : Record) :
    review check_f8f28f0c95a6_43 x = .missing ↔ gap check_f8f28f0c95a6_43 x :=
  missing_iff check_f8f28f0c95a6_43 x
example : tests check_f8f28f0c95a6_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第二十五条（节选）　沿海县(市、区)人民政府应当落实属地监管责任，加强海岸带垃圾管理和污染防治工作，维护海岸带环境卫生，提高海上垃圾打捞、处理处置能力。
并列四项任务
-/
def check_3b89890049c7_25 : Rule := ⟨"沿海县(市、区)人民政府", "落实属地监管责任", "加强海岸带垃圾管理和污染防治工作", ["维护海岸带环境卫生", "提高海上垃圾打捞、处理处置能力"]⟩
theorem rule_3b89890049c7_25 (x : Record) :
    review check_3b89890049c7_25 x = .missing ↔ gap check_3b89890049c7_25 x :=
  missing_iff check_3b89890049c7_25 x
example : tests check_3b89890049c7_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十二条（节选）　市、沿海区（市）人民政府应当采取有效措施，保护和修复滨海湿地、海岛、海湾、入海河口、海藻场、海草床、重要渔业水域等典型性、代表性海洋生态系统，提升生态系统固碳能力。
并列三项任务
-/
def check_e4c982dcb40d_12 : Rule := ⟨"市、沿海区（市）人民政府", "采取有效措施", "保护和修复滨海湿地、海岛、海湾、入海河口、海藻场、海草床、重要渔业水域等典型性、代表性海洋生态系统", ["提升生态系统固碳能力"]⟩
theorem rule_e4c982dcb40d_12 (x : Record) :
    review check_e4c982dcb40d_12 x = .missing ↔ gap check_e4c982dcb40d_12 x :=
  missing_iff check_e4c982dcb40d_12 x
example : tests check_e4c982dcb40d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十五条（节选）　市、沿海区（市）人民政府应当加强对船舶污染物管理工作的领导，建立污染物、废弃物、压载水和沉积物以及其他有害物质接收、转运、处置监管联单以及联合监管制度。
并列两项任务
-/
def check_e4c982dcb40d_35 : Rule := ⟨"市、沿海区（市）人民政府", "加强对船舶污染物管理工作的领导", "建立污染物、废弃物、压载水和沉积物以及其他有害物质接收、转运、处置监管联单以及联合监管制度", []⟩
theorem rule_e4c982dcb40d_35 (x : Record) :
    review check_e4c982dcb40d_35 x = .missing ↔ gap check_e4c982dcb40d_35 x :=
  missing_iff check_e4c982dcb40d_35 x
example : tests check_e4c982dcb40d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第四十条（节选）　市、沿海区（市）人民政府应当组织有关部门制定、实施防治赤潮、绿潮灾害的应急预案，做好防灾减灾、应急处置和信息管理等工作。
并列两项任务
-/
def check_e4c982dcb40d_40 : Rule := ⟨"市、沿海区（市）人民政府", "组织有关部门制定、实施防治赤潮、绿潮灾害的应急预案", "做好防灾减灾、应急处置和信息管理等工作", []⟩
theorem rule_e4c982dcb40d_40 (x : Record) :
    review check_e4c982dcb40d_40 x = .missing ↔ gap check_e4c982dcb40d_40 x :=
  missing_iff check_e4c982dcb40d_40 x
example : tests check_e4c982dcb40d_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第六条（节选）　市、区（市）人民政府及其有关部门应当加强海绵城市科普宣传，引导全社会积极参与海绵城市建设管理。
并列两项任务
-/
def check_dc5d019adc77_6 : Rule := ⟨"市、区（市）人民政府及其有关部门", "加强海绵城市科普宣传", "引导全社会积极参与海绵城市建设管理", []⟩
theorem rule_dc5d019adc77_6 (x : Record) :
    review check_dc5d019adc77_6 x = .missing ↔ gap check_dc5d019adc77_6 x :=
  missing_iff check_dc5d019adc77_6 x
example : tests check_dc5d019adc77_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第七条（节选）　市、区（市）人民政府应当建立政府投入为引导、企业投入为主体、金融机构为支撑、其他社会资本参与的多元化科技投入体系，推动全市科学技术投入持续稳定增长。
并列两项任务
-/
def check_fe5095ff7cc8_7 : Rule := ⟨"市、区（市）人民政府", "建立政府投入为引导、企业投入为主体、金融机构为支撑、其他社会资本参与的多元化科技投入体系", "推动全市科学技术投入持续稳定增长", []⟩
theorem rule_fe5095ff7cc8_7 (x : Record) :
    review check_fe5095ff7cc8_7 x = .missing ↔ gap check_fe5095ff7cc8_7 x :=
  missing_iff check_fe5095ff7cc8_7 x
example : tests check_fe5095ff7cc8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第八条（节选）　市、区（市）人民政府应当加强科技安全治理和科技保密能力建设，提高科技研究、开发与应用活动的安全管理水平，构建科技安全风险监测预警和应对体系，防范化解科技领域重大风险，强化产业链供应链安全保障。
并列五项任务
-/
def check_fe5095ff7cc8_8 : Rule := ⟨"市、区（市）人民政府", "加强科技安全治理和科技保密能力建设", "提高科技研究、开发与应用活动的安全管理水平", ["构建科技安全风险监测预警和应对体系", "防范化解科技领域重大风险", "强化产业链供应链安全保障"]⟩
theorem rule_fe5095ff7cc8_8 (x : Record) :
    review check_fe5095ff7cc8_8 x = .missing ↔ gap check_fe5095ff7cc8_8 x :=
  missing_iff check_fe5095ff7cc8_8 x
example : tests check_fe5095ff7cc8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十七条（节选）　市、区（市）人民政府及其有关部门应当支持专业化、特色化技术市场建设、培育和发展，建立健全跨区域科技资源流动机制，完善技术要素市场化、国际化配置体系。
并列三项任务
-/
def check_fe5095ff7cc8_17 : Rule := ⟨"市、区（市）人民政府及其有关部门", "支持专业化、特色化技术市场建设、培育和发展", "建立健全跨区域科技资源流动机制", ["完善技术要素市场化、国际化配置体系"]⟩
theorem rule_fe5095ff7cc8_17 (x : Record) :
    review check_fe5095ff7cc8_17 x = .missing ↔ gap check_fe5095ff7cc8_17 x :=
  missing_iff check_fe5095ff7cc8_17 x
example : tests check_fe5095ff7cc8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十五条（节选）　市、区（市）人民政府应当完善以企业为主体、市场为导向、产学研用深度融合的技术创新体系，引导和扶持企业开展科技创新活动，支持企业牵头承担各级科技攻关任务，促进各类创新要素向企业集聚。
并列四项任务
-/
def check_fe5095ff7cc8_25 : Rule := ⟨"市、区（市）人民政府", "完善以企业为主体、市场为导向、产学研用深度融合的技术创新体系", "引导和扶持企业开展科技创新活动", ["支持企业牵头承担各级科技攻关任务", "促进各类创新要素向企业集聚"]⟩
theorem rule_fe5095ff7cc8_25 (x : Record) :
    review check_fe5095ff7cc8_25 x = .missing ↔ gap check_fe5095ff7cc8_25 x :=
  missing_iff check_fe5095ff7cc8_25 x
example : tests check_fe5095ff7cc8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第三十四条（节选）　市、区（市）人民政府及其有关部门应当鼓励和规范新型研发机构发展，健全完善设立、建设、运营、考核、退出等机制。
并列两项任务
-/
def check_fe5095ff7cc8_34 : Rule := ⟨"市、区（市）人民政府及其有关部门", "鼓励和规范新型研发机构发展", "健全完善设立、建设、运营、考核、退出等机制", []⟩
theorem rule_fe5095ff7cc8_34 (x : Record) :
    review check_fe5095ff7cc8_34 x = .missing ↔ gap check_fe5095ff7cc8_34 x :=
  missing_iff check_fe5095ff7cc8_34 x
example : tests check_fe5095ff7cc8_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十八条（节选）　市、区（市）人民政府应当支持高新技术产业开发区建设与发展，加强政策、技术、人才、资本、服务等要素资源的供给，培育壮大高新技术产业集群，引导高新技术产业开发区发展高科技、实现产业化。
并列四项任务
-/
def check_fe5095ff7cc8_48 : Rule := ⟨"市、区（市）人民政府", "支持高新技术产业开发区建设与发展", "加强政策、技术、人才、资本、服务等要素资源的供给", ["培育壮大高新技术产业集群", "引导高新技术产业开发区发展高科技、实现产业化"]⟩
theorem rule_fe5095ff7cc8_48 (x : Record) :
    review check_fe5095ff7cc8_48 x = .missing ↔ gap check_fe5095ff7cc8_48 x :=
  missing_iff check_fe5095ff7cc8_48 x
example : tests check_fe5095ff7cc8_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十一条（节选）　市、区（市）人民政府应当建立健全覆盖科技创新全周期、全链条的金融支持体系，推动科技融资模式创新，鼓励金融机构设立科技金融专营机构，引导金融机构、投资机构等为科技创新活动提供投资、贷款、担保、保险等金融服务。
并列四项任务
-/
def check_fe5095ff7cc8_51 : Rule := ⟨"市、区（市）人民政府", "建立健全覆盖科技创新全周期、全链条的金融支持体系", "推动科技融资模式创新", ["鼓励金融机构设立科技金融专营机构", "引导金融机构、投资机构等为科技创新活动提供投资、贷款、担保、保险等金融服务"]⟩
theorem rule_fe5095ff7cc8_51 (x : Record) :
    review check_fe5095ff7cc8_51 x = .missing ↔ gap check_fe5095ff7cc8_51 x :=
  missing_iff check_fe5095ff7cc8_51 x
example : tests check_fe5095ff7cc8_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十三条（节选）　市、区（市）人民政府及其有关部门应当建立科技型企业上市资源培育机制，加强分类指导，推动科技型企业在境内外上市挂牌。
并列三项任务
-/
def check_fe5095ff7cc8_53 : Rule := ⟨"市、区（市）人民政府及其有关部门", "建立科技型企业上市资源培育机制", "加强分类指导", ["推动科技型企业在境内外上市挂牌"]⟩
theorem rule_fe5095ff7cc8_53 (x : Record) :
    review check_fe5095ff7cc8_53 x = .missing ↔ gap check_fe5095ff7cc8_53 x :=
  missing_iff check_fe5095ff7cc8_53 x
example : tests check_fe5095ff7cc8_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十七条（节选）　市、区（市）人民政府科学技术行政部门应当加强对利用财政性资金设立的科学技术计划实施情况以及科学技术计划项目申报、评审、立项、执行和验收的全程监督，优化项目绩效评价机制。
并列两项任务
-/
def check_fe5095ff7cc8_57 : Rule := ⟨"市、区（市）人民政府科学技术行政部门", "加强对利用财政性资金设立的科学技术计划实施情况以及科学技术计划项目申报、评审、立项、执行和验收的全程监督", "优化项目绩效评价机制", []⟩
theorem rule_fe5095ff7cc8_57 (x : Record) :
    review check_fe5095ff7cc8_57 x = .missing ↔ gap check_fe5095ff7cc8_57 x :=
  missing_iff check_fe5095ff7cc8_57 x
example : tests check_fe5095ff7cc8_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第六十六条（节选）　市、区（市）人民政府应当培育和壮大科技服务市场主体，引进和培养科技服务人才，促进科技服务业专业化、市场化发展。
并列三项任务
-/
def check_fe5095ff7cc8_66 : Rule := ⟨"市、区（市）人民政府", "培育和壮大科技服务市场主体", "引进和培养科技服务人才", ["促进科技服务业专业化、市场化发展"]⟩
theorem rule_fe5095ff7cc8_66 (x : Record) :
    review check_fe5095ff7cc8_66 x = .missing ↔ gap check_fe5095ff7cc8_66 x :=
  missing_iff check_fe5095ff7cc8_66 x
example : tests check_fe5095ff7cc8_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第六十七条（节选）　市、区（市）人民政府及其有关部门应当建立完善知识产权扶持、资助和奖励制度，引导科学技术研究开发机构、高等学校、企业提高创造、运用、保护、管理和服务知识产权的能力。
并列两项任务
-/
def check_fe5095ff7cc8_67 : Rule := ⟨"市、区（市）人民政府及其有关部门", "建立完善知识产权扶持、资助和奖励制度", "引导科学技术研究开发机构、高等学校、企业提高创造、运用、保护、管理和服务知识产权的能力", []⟩
theorem rule_fe5095ff7cc8_67 (x : Record) :
    review check_fe5095ff7cc8_67 x = .missing ↔ gap check_fe5095ff7cc8_67 x :=
  missing_iff check_fe5095ff7cc8_67 x
example : tests check_fe5095ff7cc8_67 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第二十三条（节选）　各级人民政府应当支持节约用水农业设施和小型水利设施建设，增加有效水源；
并列两项任务
-/
def check_6401d47f0ce9_23 : Rule := ⟨"各级人民政府", "支持节约用水农业设施和小型水利设施建设", "增加有效水源", []⟩
theorem rule_6401d47f0ce9_23 (x : Record) :
    review check_6401d47f0ce9_23 x = .missing ↔ gap check_6401d47f0ce9_23 x :=
  missing_iff check_6401d47f0ce9_23 x
example : tests check_6401d47f0ce9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第二十九条（节选）　市、区（市）人民政府应当建立健全节约用水投入机制，完善政府、企业、社会多元化投资渠道，引导、鼓励社会资本投入节水产业。
并列三项任务
-/
def check_6401d47f0ce9_29 : Rule := ⟨"市、区（市）人民政府", "建立健全节约用水投入机制", "完善政府、企业、社会多元化投资渠道", ["引导、鼓励社会资本投入节水产业"]⟩
theorem rule_6401d47f0ce9_29 (x : Record) :
    review check_6401d47f0ce9_29 x = .missing ↔ gap check_6401d47f0ce9_29 x :=
  missing_iff check_6401d47f0ce9_29 x
example : tests check_6401d47f0ce9_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三十条（节选）　市、区（市）人民政府应当建立城市供水管网与节约用水数字化管控平台，加强用水监控，提高信息化管理水平。
并列三项任务
-/
def check_6401d47f0ce9_30 : Rule := ⟨"市、区（市）人民政府", "建立城市供水管网与节约用水数字化管控平台", "加强用水监控", ["提高信息化管理水平"]⟩
theorem rule_6401d47f0ce9_30 (x : Record) :
    review check_6401d47f0ce9_30 x = .missing ↔ gap check_6401d47f0ce9_30 x :=
  missing_iff check_6401d47f0ce9_30 x
example : tests check_6401d47f0ce9_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第六条（节选）　市、芝罘区人民政府应当加强对芝罘岛生态环境保护的宣传教育工作，普及生态环境保护科学知识。
并列两项任务
-/
def check_80597f13aeed_6 : Rule := ⟨"市、芝罘区人民政府", "加强对芝罘岛生态环境保护的宣传教育工作", "普及生态环境保护科学知识", []⟩
theorem rule_80597f13aeed_6 (x : Record) :
    review check_80597f13aeed_6 x = .missing ↔ gap check_80597f13aeed_6 x :=
  missing_iff check_80597f13aeed_6 x
example : tests check_80597f13aeed_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第八条（节选）　市、芝罘区人民政府应当采取措施，保护芝罘岛自然资源、自然景观以及自然遗迹、人文遗迹等。
并列两项任务
-/
def check_80597f13aeed_8 : Rule := ⟨"市、芝罘区人民政府", "采取措施", "保护芝罘岛自然资源、自然景观以及自然遗迹、人文遗迹等", []⟩
theorem rule_80597f13aeed_8 (x : Record) :
    review check_80597f13aeed_8 x = .missing ↔ gap check_80597f13aeed_8 x :=
  missing_iff check_80597f13aeed_8 x
example : tests check_80597f13aeed_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第十九条（节选）　市、芝罘区人民政府应当加强对芝罘岛生态环境保护工作的监督，建立健全芝罘岛生态环境保护与修复长效机制。
并列两项任务
-/
def check_80597f13aeed_19 : Rule := ⟨"市、芝罘区人民政府", "加强对芝罘岛生态环境保护工作的监督", "建立健全芝罘岛生态环境保护与修复长效机制", []⟩
theorem rule_80597f13aeed_19 (x : Record) :
    review check_80597f13aeed_19 x = .missing ↔ gap check_80597f13aeed_19 x :=
  missing_iff check_80597f13aeed_19 x
example : tests check_80597f13aeed_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第六条（节选）　市、区（市）人民政府应当加强对酿酒葡萄种植区的保护，保障酿酒葡萄种植区的水、电、路等公共基础设施配套建设。
并列两项任务
-/
def check_20a4169b798d_6 : Rule := ⟨"市、区（市）人民政府", "加强对酿酒葡萄种植区的保护", "保障酿酒葡萄种植区的水、电、路等公共基础设施配套建设", []⟩
theorem rule_20a4169b798d_6 (x : Record) :
    review check_20a4169b798d_6 x = .missing ↔ gap check_20a4169b798d_6 x :=
  missing_iff check_20a4169b798d_6 x
example : tests check_20a4169b798d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
