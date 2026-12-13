import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三十七条（节选）　专门委员会办公会议的工作：（一）研究、提出专门委员会会议议题草案；（二）研究、提出专门委员会工作计划、工作总结的建议；（三）研究、安排专门委员会的日常工作；（四）听取专门委员会组成人员参加的有关会议精神的传达和专题调查的汇报；（五）听取专门委员会办事机构工作情况的汇报；（六）办理省人民代表大会常务委员会主任会议交付的工作。
列举事项的分项归属
-/
def check_3f7a809d3a08_37 : Rule :=
  ⟨"专门委员会办公会议的工作：", .candidate, ["研究、提出专门委员会会议议题草案", "研究、提出专门委员会工作计划、工作总结的建议", "研究、安排专门委员会的日常工作", "听取专门委员会组成人员参加的有关会议精神的传达和专题调查的汇报", "听取专门委员会办事机构工作情况的汇报", "办理省人民代表大会常务委员会主任会议交付的工作"]⟩
theorem rule_3f7a809d3a08_37 (e : Evidence) :
    confirmed check_3f7a809d3a08_37 e = true ↔ e.sameCase = true ∧ e.common check_3f7a809d3a08_37.head = .yes ∧
      (∃ s ∈ check_3f7a809d3a08_37.items, matched check_3f7a809d3a08_37 e s = true) ∧
      (requiresAll check_3f7a809d3a08_37.mode = true → ∀ s ∈ check_3f7a809d3a08_37.items, accounted check_3f7a809d3a08_37 e s = true) :=
  confirmed_iff check_3f7a809d3a08_37 e
set_option maxRecDepth 4096 in
example : tests check_3f7a809d3a08_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第四十条（节选）　专门委员会办事机构的工作：（一）进行调查研究，为专门委员会审议、决定问题提供依据；（二）负责专门委员会会议和专门委员会办公会议的材料、会务等准备工作，承担会议记录、起草会议纪要、办理会议议决事项等工作；（三）负责专门委员会调查研究活动的各项服务工作；（四）负责专门委员会的文书档案的保管使用，资料的收集整理，简报的编发，以及公务联络等工作；（五）办理专门委员会交付的其他工作。
列举事项的分项归属
-/
def check_3f7a809d3a08_40 : Rule :=
  ⟨"专门委员会办事机构的工作：", .candidate, ["进行调查研究，为专门委员会审议、决定问题提供依据", "负责专门委员会会议和专门委员会办公会议的材料、会务等准备工作，承担会议记录、起草会议纪要、办理会议议决事项等工作", "负责专门委员会调查研究活动的各项服务工作", "负责专门委员会的文书档案的保管使用，资料的收集整理，简报的编发，以及公务联络等工作", "办理专门委员会交付的其他工作"]⟩
theorem rule_3f7a809d3a08_40 (e : Evidence) :
    confirmed check_3f7a809d3a08_40 e = true ↔ e.sameCase = true ∧ e.common check_3f7a809d3a08_40.head = .yes ∧
      (∃ s ∈ check_3f7a809d3a08_40.items, matched check_3f7a809d3a08_40 e s = true) ∧
      (requiresAll check_3f7a809d3a08_40.mode = true → ∀ s ∈ check_3f7a809d3a08_40.items, accounted check_3f7a809d3a08_40 e s = true) :=
  confirmed_iff check_3f7a809d3a08_40 e
set_option maxRecDepth 4096 in
example : tests check_3f7a809d3a08_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十九条（节选）　农村审计机构在审计过程中有下列职权：（一）要求被审计单位报送和提供财务计划、会计报表、合同以及有关资料；（二）检查被审计单位的有关账目、资产，查阅有关文件、资料和会议记录，参加与审计事项有关的会议；（三）就审计事项的有关问题向有关单位和个人进行调查，并取得有关证明材料。
列举事项的分项归属
-/
def check_533c0384460f_19 : Rule :=
  ⟨"农村审计机构在审计过程中有下列职权：", .candidate, ["要求被审计单位报送和提供财务计划、会计报表、合同以及有关资料", "检查被审计单位的有关账目、资产，查阅有关文件、资料和会议记录，参加与审计事项有关的会议", "就审计事项的有关问题向有关单位和个人进行调查，并取得有关证明材料"]⟩
theorem rule_533c0384460f_19 (e : Evidence) :
    confirmed check_533c0384460f_19 e = true ↔ e.sameCase = true ∧ e.common check_533c0384460f_19.head = .yes ∧
      (∃ s ∈ check_533c0384460f_19.items, matched check_533c0384460f_19 e s = true) ∧
      (requiresAll check_533c0384460f_19.mode = true → ∀ s ∈ check_533c0384460f_19.items, accounted check_533c0384460f_19 e s = true) :=
  confirmed_iff check_533c0384460f_19 e
set_option maxRecDepth 4096 in
example : tests check_533c0384460f_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第三十条（节选）　农村扶贫开发资金主要包括:（一）财政专项扶贫资金；（二）定点帮扶资金；（三）金融机构扶贫贷款；（四）社会捐赠资金；（五）其他用于农村扶贫开发的资金。
列举事项的分项归属
-/
def check_60469e0e59da_30 : Rule :=
  ⟨"农村扶贫开发资金主要包括:", .candidate, ["财政专项扶贫资金", "定点帮扶资金", "金融机构扶贫贷款", "社会捐赠资金", "其他用于农村扶贫开发的资金"]⟩
theorem rule_60469e0e59da_30 (e : Evidence) :
    confirmed check_60469e0e59da_30 e = true ↔ e.sameCase = true ∧ e.common check_60469e0e59da_30.head = .yes ∧
      (∃ s ∈ check_60469e0e59da_30.items, matched check_60469e0e59da_30 e s = true) ∧
      (requiresAll check_60469e0e59da_30.mode = true → ∀ s ∈ check_60469e0e59da_30.items, accounted check_60469e0e59da_30 e s = true) :=
  confirmed_iff check_60469e0e59da_30 e
set_option maxRecDepth 4096 in
example : tests check_60469e0e59da_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第九条（节选）　各级农村水利管理机构的主要职责:（一）负责贯彻执行国家和省有关水利的法律、法规和政策；（二）组织制定发展农村水利的有关规定；（三）负责组织农村水利规划、计划的编制和实施；（四）组织指导农田水利基本建设，负责农村水利社会化服务体系建设和人员培训、管理工作；（五）负责农村水利工程水价测算和水费计收、管理工作；（六）负责农村水利国有资产管理；（七）负责农村水利工程设施的保护，依法查处违法案件。
职责清单中适用项目的记录
-/
def check_0499cfb75e65_9 : Rule :=
  ⟨"各级农村水利管理机构的主要职责:", .role, ["负责贯彻执行国家和省有关水利的法律、法规和政策", "组织制定发展农村水利的有关规定", "负责组织农村水利规划、计划的编制和实施", "组织指导农田水利基本建设，负责农村水利社会化服务体系建设和人员培训、管理工作", "负责农村水利工程水价测算和水费计收、管理工作", "负责农村水利国有资产管理", "负责农村水利工程设施的保护，依法查处违法案件"]⟩
theorem rule_0499cfb75e65_9 (e : Evidence) :
    confirmed check_0499cfb75e65_9 e = true ↔ e.sameCase = true ∧ e.common check_0499cfb75e65_9.head = .yes ∧
      (∃ s ∈ check_0499cfb75e65_9.items, matched check_0499cfb75e65_9 e s = true) ∧
      (requiresAll check_0499cfb75e65_9.mode = true → ∀ s ∈ check_0499cfb75e65_9.items, accounted check_0499cfb75e65_9 e s = true) :=
  confirmed_iff check_0499cfb75e65_9 e
set_option maxRecDepth 4096 in
example : tests check_0499cfb75e65_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第五条（节选）　哲学社会科学普及的主要内容包括：（一）马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想；（二）中国共产党的路线、方针、政策；（三）社会主义核心价值观；（四）宪法、法律法规和社会主义法治理念；（五）以伟大建党精神为源头的中国共产党人的精神谱系；（六）中华优秀传统文化、革命文化、社会主义先进文化；（七）中华文明史、中国共产党党史、新中国史、改革开放史、社会主义发展史；（八）吉林省“三地三摇篮”、黑土地、冰雪以及其他历史、民族、地域特色文化和基本省情；（九）文明健康的生活理念和生活方式；（十）哲学社会科学基础理论和基本知识；（十一）其他哲学社会科学相关内容。
列举事项的分项归属
-/
def check_1496b6826732_5 : Rule :=
  ⟨"哲学社会科学普及的主要内容包括：", .candidate, ["马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "中国共产党的路线、方针、政策", "社会主义核心价值观", "宪法、法律法规和社会主义法治理念", "以伟大建党精神为源头的中国共产党人的精神谱系", "中华优秀传统文化、革命文化、社会主义先进文化", "中华文明史、中国共产党党史、新中国史、改革开放史、社会主义发展史", "吉林省“三地三摇篮”、黑土地、冰雪以及其他历史、民族、地域特色文化和基本省情", "文明健康的生活理念和生活方式", "哲学社会科学基础理论和基本知识", "其他哲学社会科学相关内容"]⟩
theorem rule_1496b6826732_5 (e : Evidence) :
    confirmed check_1496b6826732_5 e = true ↔ e.sameCase = true ∧ e.common check_1496b6826732_5.head = .yes ∧
      (∃ s ∈ check_1496b6826732_5.items, matched check_1496b6826732_5 e s = true) ∧
      (requiresAll check_1496b6826732_5.mode = true → ∀ s ∈ check_1496b6826732_5.items, accounted check_1496b6826732_5 e s = true) :=
  confirmed_iff check_1496b6826732_5 e
set_option maxRecDepth 4096 in
example : tests check_1496b6826732_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十七条（节选）　机动车在停车场以外的道路上临时停车，应当遵守下列规定:（一）没有设置停车泊位的，车身右侧距离道路边缘不得超过0.3米；（二）夜间或者遇有风、雨、雪、雾等低能见度气象条件时，应当开启示廓灯、后位灯。
逐项要求的履行记录
-/
def check_cf489207f45e_57 : Rule :=
  ⟨"机动车在停车场以外的道路上临时停车，应当遵守下列规定:", .duty, ["没有设置停车泊位的，车身右侧距离道路边缘不得超过0.3米", "夜间或者遇有风、雨、雪、雾等低能见度气象条件时，应当开启示廓灯、后位灯"]⟩
theorem rule_cf489207f45e_57 (e : Evidence) :
    confirmed check_cf489207f45e_57 e = true ↔ e.sameCase = true ∧ e.common check_cf489207f45e_57.head = .yes ∧
      (∃ s ∈ check_cf489207f45e_57.items, matched check_cf489207f45e_57 e s = true) ∧
      (requiresAll check_cf489207f45e_57.mode = true → ∀ s ∈ check_cf489207f45e_57.items, accounted check_cf489207f45e_57 e s = true) :=
  confirmed_iff check_cf489207f45e_57 e
set_option maxRecDepth 4096 in
example : tests check_cf489207f45e_57 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第九条（节选）　志愿服务组织的职责:（一）制定志愿服务活动计划并组织实施；（二）负责志愿者招募、培训、考核、评价、表彰等管理工作；（三）筹集、管理用于志愿服务活动的资金、物资；（四）维护志愿者合法权益，为志愿者提供必要的帮助；（五）开展宣传与交流活动；（六）建立健全开展志愿服务活动的制度、措施；（七）履行志愿服务组织章程规定的其他职责。
职责清单中适用项目的记录
-/
def check_00447b73b3b8_9 : Rule :=
  ⟨"志愿服务组织的职责:", .role, ["制定志愿服务活动计划并组织实施", "负责志愿者招募、培训、考核、评价、表彰等管理工作", "筹集、管理用于志愿服务活动的资金、物资", "维护志愿者合法权益，为志愿者提供必要的帮助", "开展宣传与交流活动", "建立健全开展志愿服务活动的制度、措施", "履行志愿服务组织章程规定的其他职责"]⟩
theorem rule_00447b73b3b8_9 (e : Evidence) :
    confirmed check_00447b73b3b8_9 e = true ↔ e.sameCase = true ∧ e.common check_00447b73b3b8_9.head = .yes ∧
      (∃ s ∈ check_00447b73b3b8_9.items, matched check_00447b73b3b8_9 e s = true) ∧
      (requiresAll check_00447b73b3b8_9.mode = true → ∀ s ∈ check_00447b73b3b8_9.items, accounted check_00447b73b3b8_9 e s = true) :=
  confirmed_iff check_00447b73b3b8_9 e
set_option maxRecDepth 4096 in
example : tests check_00447b73b3b8_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十六条（节选）　总河长是本行政区域河湖管理保护的第一责任人，主要职责如下：（一）负责全面领导本行政区域实施河湖长制工作，承担总督导、总调度职责；（二）负责本行政区域实施河湖长制工作的组织领导、决策部署和监督检查；（三）协调解决河湖管理保护中的重大问题；（四）监督指导本级河湖长、河湖长制成员单位和下级总河长履行职责。
职责清单中适用项目的记录
-/
def check_9a0e18412545_16 : Rule :=
  ⟨"总河长是本行政区域河湖管理保护的第一责任人，主要职责如下：", .role, ["负责全面领导本行政区域实施河湖长制工作，承担总督导、总调度职责", "负责本行政区域实施河湖长制工作的组织领导、决策部署和监督检查", "协调解决河湖管理保护中的重大问题", "监督指导本级河湖长、河湖长制成员单位和下级总河长履行职责"]⟩
theorem rule_9a0e18412545_16 (e : Evidence) :
    confirmed check_9a0e18412545_16 e = true ↔ e.sameCase = true ∧ e.common check_9a0e18412545_16.head = .yes ∧
      (∃ s ∈ check_9a0e18412545_16.items, matched check_9a0e18412545_16 e s = true) ∧
      (requiresAll check_9a0e18412545_16.mode = true → ∀ s ∈ check_9a0e18412545_16.items, accounted check_9a0e18412545_16 e s = true) :=
  confirmed_iff check_9a0e18412545_16 e
set_option maxRecDepth 4096 in
example : tests check_9a0e18412545_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十七条（节选）　省级河湖长主要职责如下：（一）组织领导其责任河湖的管理保护工作，督促和协调解决其责任河湖管理保护中的重大问题；（二）督促实施其责任河湖管理保护规划；（三）明确跨行政区域河湖管理责任，协调上下游、左右岸实行联防联控；（四）定期巡查其责任河湖；（五）监督指导本级河湖长制成员单位和下级河湖长履行职责。
职责清单中适用项目的记录
-/
def check_9a0e18412545_17 : Rule :=
  ⟨"省级河湖长主要职责如下：", .role, ["组织领导其责任河湖的管理保护工作，督促和协调解决其责任河湖管理保护中的重大问题", "督促实施其责任河湖管理保护规划", "明确跨行政区域河湖管理责任，协调上下游、左右岸实行联防联控", "定期巡查其责任河湖", "监督指导本级河湖长制成员单位和下级河湖长履行职责"]⟩
theorem rule_9a0e18412545_17 (e : Evidence) :
    confirmed check_9a0e18412545_17 e = true ↔ e.sameCase = true ∧ e.common check_9a0e18412545_17.head = .yes ∧
      (∃ s ∈ check_9a0e18412545_17.items, matched check_9a0e18412545_17 e s = true) ∧
      (requiresAll check_9a0e18412545_17.mode = true → ∀ s ∈ check_9a0e18412545_17.items, accounted check_9a0e18412545_17 e s = true) :=
  confirmed_iff check_9a0e18412545_17 e
set_option maxRecDepth 4096 in
example : tests check_9a0e18412545_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十八条（节选）　市州、县级河湖长主要职责如下：（一）组织领导其责任河湖的管理保护工作，组织对涉河湖违法违规问题开展清理整治，督促和协调解决其责任河湖管理保护中的问题；（二）组织实施其责任河湖管理保护规划；（三）明确本行政区域、跨行政区域河湖管理责任，组织建立部门、区域协调联动机制，定期会商、协调解决河湖管理保护中涉及跨县（市、区）、跨乡（镇、街道）的上下游、左右岸等问题；（四）定期巡查其责任河湖；（五）督促和协调本级河湖长制成员单位、下级河湖长及时解决和处理其责任河湖出现的问题、依法查处违法行为。
职责清单中适用项目的记录
-/
def check_9a0e18412545_18 : Rule :=
  ⟨"市州、县级河湖长主要职责如下：", .role, ["组织领导其责任河湖的管理保护工作，组织对涉河湖违法违规问题开展清理整治，督促和协调解决其责任河湖管理保护中的问题", "组织实施其责任河湖管理保护规划", "明确本行政区域、跨行政区域河湖管理责任，组织建立部门、区域协调联动机制，定期会商、协调解决河湖管理保护中涉及跨县（市、区）、跨乡（镇、街道）的上下游、左右岸等问题", "定期巡查其责任河湖", "督促和协调本级河湖长制成员单位、下级河湖长及时解决和处理其责任河湖出现的问题、依法查处违法行为"]⟩
theorem rule_9a0e18412545_18 (e : Evidence) :
    confirmed check_9a0e18412545_18 e = true ↔ e.sameCase = true ∧ e.common check_9a0e18412545_18.head = .yes ∧
      (∃ s ∈ check_9a0e18412545_18.items, matched check_9a0e18412545_18 e s = true) ∧
      (requiresAll check_9a0e18412545_18.mode = true → ∀ s ∈ check_9a0e18412545_18.items, accounted check_9a0e18412545_18 e s = true) :=
  confirmed_iff check_9a0e18412545_18 e
set_option maxRecDepth 4096 in
example : tests check_9a0e18412545_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十条（节选）　村级河湖长主要职责如下：（一）在村（居）民中开展河湖保护宣传；（二）督促落实其责任河湖日常保洁、堤岸巡护、滩涂监管等工作；（三）对其责任河湖进行日常巡查，制止相关违法行为；制止无效的，按照规定履行报告职责。
职责清单中适用项目的记录
-/
def check_9a0e18412545_20 : Rule :=
  ⟨"村级河湖长主要职责如下：", .role, ["在村（居）民中开展河湖保护宣传", "督促落实其责任河湖日常保洁、堤岸巡护、滩涂监管等工作", "对其责任河湖进行日常巡查，制止相关违法行为；制止无效的，按照规定履行报告职责"]⟩
theorem rule_9a0e18412545_20 (e : Evidence) :
    confirmed check_9a0e18412545_20 e = true ↔ e.sameCase = true ∧ e.common check_9a0e18412545_20.head = .yes ∧
      (∃ s ∈ check_9a0e18412545_20.items, matched check_9a0e18412545_20 e s = true) ∧
      (requiresAll check_9a0e18412545_20.mode = true → ∀ s ∈ check_9a0e18412545_20.items, accounted check_9a0e18412545_20 e s = true) :=
  confirmed_iff check_9a0e18412545_20 e
set_option maxRecDepth 4096 in
example : tests check_9a0e18412545_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十二条（节选）　河长制办公室主要职责如下：（一）承担本行政区域实施河湖长制工作的组织协调、监督指导、检查考核等具体工作；（二）具体负责组织编制并定期完善河湖管理保护规划；（三）落实本级总河长、河湖长交办的事项，以及公众涉河湖举报事项的分办、交办、督办工作；（四）协助河湖长协调处理跨行政区域河湖管理保护工作；（五）受理下级河湖长对其责任河湖存在问题或者相关违法行为的报告，督促本级河湖长制成员单位及时处理或者查处；（六）组织建立和应用河湖管理保护信息系统平台；（七）为河湖长履行职责提供必要的技术支撑；（八）开展本行政区域实施河湖长制的宣传工作；（九）本级总河长、河湖长确定的其他事项。
职责清单中适用项目的记录
-/
def check_9a0e18412545_22 : Rule :=
  ⟨"河长制办公室主要职责如下：", .role, ["承担本行政区域实施河湖长制工作的组织协调、监督指导、检查考核等具体工作", "具体负责组织编制并定期完善河湖管理保护规划", "落实本级总河长、河湖长交办的事项，以及公众涉河湖举报事项的分办、交办、督办工作", "协助河湖长协调处理跨行政区域河湖管理保护工作", "受理下级河湖长对其责任河湖存在问题或者相关违法行为的报告，督促本级河湖长制成员单位及时处理或者查处", "组织建立和应用河湖管理保护信息系统平台", "为河湖长履行职责提供必要的技术支撑", "开展本行政区域实施河湖长制的宣传工作", "本级总河长、河湖长确定的其他事项"]⟩
theorem rule_9a0e18412545_22 (e : Evidence) :
    confirmed check_9a0e18412545_22 e = true ↔ e.sameCase = true ∧ e.common check_9a0e18412545_22.head = .yes ∧
      (∃ s ∈ check_9a0e18412545_22.items, matched check_9a0e18412545_22 e s = true) ∧
      (requiresAll check_9a0e18412545_22.mode = true → ∀ s ∈ check_9a0e18412545_22.items, accounted check_9a0e18412545_22 e s = true) :=
  confirmed_iff check_9a0e18412545_22 e
set_option maxRecDepth 4096 in
example : tests check_9a0e18412545_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第九条（节选）　探矿权人、采矿权人或采矿权申请人申请评审矿产资源储量的，应区别情况向评审机构或专家提供下列材料:（一）矿产资源储量报告；（二）勘查许可证或采矿许可证；（三）申请人对矿产资源储量利用价值所作的评价；（四）矿产资源勘查合同、矿区开发建设有关文件；（五）地质矿产主管部门审批并下达的矿床工业指标；（六）国家和省规定应当提供的其他资料。
列举事项的分项归属
-/
def check_958672ca2485_9 : Rule :=
  ⟨"探矿权人、采矿权人或采矿权申请人申请评审矿产资源储量的，应区别情况向评审机构或专家提供下列材料:", .candidate, ["矿产资源储量报告", "勘查许可证或采矿许可证", "申请人对矿产资源储量利用价值所作的评价", "矿产资源勘查合同、矿区开发建设有关文件", "地质矿产主管部门审批并下达的矿床工业指标", "国家和省规定应当提供的其他资料"]⟩
theorem rule_958672ca2485_9 (e : Evidence) :
    confirmed check_958672ca2485_9 e = true ↔ e.sameCase = true ∧ e.common check_958672ca2485_9.head = .yes ∧
      (∃ s ∈ check_958672ca2485_9.items, matched check_958672ca2485_9 e s = true) ∧
      (requiresAll check_958672ca2485_9.mode = true → ∀ s ∈ check_958672ca2485_9.items, accounted check_958672ca2485_9 e s = true) :=
  confirmed_iff check_958672ca2485_9 e
set_option maxRecDepth 4096 in
example : tests check_958672ca2485_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第二十六条（节选）　采矿权申请人申请办理采矿许可证时，应向采矿登记管理机关提交下列资料:（一）申请登记书和矿区范围图；（二）采矿申请人资质条件证明材料；（三）经批准的矿产资源开发利用方案；（四）依法设立矿山企业的批准文件；（五）经批准的开采矿产资源的环境影响评价报告；（六）储量审批机关批准的占用储量登记材料；（七）采矿登记管理机关规定提交的其他材料。
逐项要求的履行记录
-/
def check_14d6367da2ce_26 : Rule :=
  ⟨"采矿权申请人申请办理采矿许可证时，应向采矿登记管理机关提交下列资料:", .duty, ["申请登记书和矿区范围图", "采矿申请人资质条件证明材料", "经批准的矿产资源开发利用方案", "依法设立矿山企业的批准文件", "经批准的开采矿产资源的环境影响评价报告", "储量审批机关批准的占用储量登记材料", "采矿登记管理机关规定提交的其他材料"]⟩
theorem rule_14d6367da2ce_26 (e : Evidence) :
    confirmed check_14d6367da2ce_26 e = true ↔ e.sameCase = true ∧ e.common check_14d6367da2ce_26.head = .yes ∧
      (∃ s ∈ check_14d6367da2ce_26.items, matched check_14d6367da2ce_26 e s = true) ∧
      (requiresAll check_14d6367da2ce_26.mode = true → ∀ s ∈ check_14d6367da2ce_26.items, accounted check_14d6367da2ce_26 e s = true) :=
  confirmed_iff check_14d6367da2ce_26 e
set_option maxRecDepth 4096 in
example : tests check_14d6367da2ce_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第十四条（节选）　采矿权人应当遵守下列规定:（一）不得擅自改变矿床开拓方式和开采方法；（二）地下开采和中型以上露天开采的矿山，应当及时测绘采掘工程进度图以及井上、井下采掘工程对照图、采剥工程平面图等；（三）选择合理的开采顺序、方法和选矿工艺；（四）实际生产中的开采回采率、采矿贫化率和选矿回收率，达到开发利用方案中设定的技术指标和设计要求；（五）建立健全月、季、年度开采量、损失量、增减储量及保有储量台账制度；（六）在开采主矿种的同时，综合回收具有工业价值的共生或者伴生矿产；暂时不能综合回收的矿产、滞销矿石、粉矿、尾矿、废石、煤矸石必须采取有效保护或者处理措施。
逐项要求的履行记录
-/
def check_60f8bc77ca1d_14 : Rule :=
  ⟨"采矿权人应当遵守下列规定:", .duty, ["不得擅自改变矿床开拓方式和开采方法", "地下开采和中型以上露天开采的矿山，应当及时测绘采掘工程进度图以及井上、井下采掘工程对照图、采剥工程平面图等", "选择合理的开采顺序、方法和选矿工艺", "实际生产中的开采回采率、采矿贫化率和选矿回收率，达到开发利用方案中设定的技术指标和设计要求", "建立健全月、季、年度开采量、损失量、增减储量及保有储量台账制度", "在开采主矿种的同时，综合回收具有工业价值的共生或者伴生矿产；暂时不能综合回收的矿产、滞销矿石、粉矿、尾矿、废石、煤矸石必须采取有效保护或者处理措施"]⟩
theorem rule_60f8bc77ca1d_14 (e : Evidence) :
    confirmed check_60f8bc77ca1d_14 e = true ↔ e.sameCase = true ∧ e.common check_60f8bc77ca1d_14.head = .yes ∧
      (∃ s ∈ check_60f8bc77ca1d_14.items, matched check_60f8bc77ca1d_14 e s = true) ∧
      (requiresAll check_60f8bc77ca1d_14.mode = true → ∀ s ∈ check_60f8bc77ca1d_14.items, accounted check_60f8bc77ca1d_14 e s = true) :=
  confirmed_iff check_60f8bc77ca1d_14 e
set_option maxRecDepth 4096 in
example : tests check_60f8bc77ca1d_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十四条（节选）　各类水库的汛期调度权限：（一）大型水库的调度由省防汛指挥机构负责；（二）中型水库的调度由其所在市、州防汛指挥机构负责省防汛指挥机构对其有监督权，防汛紧急时，可对其直接下达调度命令；（三）小型小库的调度由县（市、区）防汛指挥机构负责，市、州防汛指挥机构对其有监督权，防汛紧急时，可对其直接下达调度命令。
列举事项的分项归属
-/
def check_b7f3355d82a7_14 : Rule :=
  ⟨"各类水库的汛期调度权限：", .candidate, ["大型水库的调度由省防汛指挥机构负责", "中型水库的调度由其所在市、州防汛指挥机构负责省防汛指挥机构对其有监督权，防汛紧急时，可对其直接下达调度命令", "小型小库的调度由县（市、区）防汛指挥机构负责，市、州防汛指挥机构对其有监督权，防汛紧急时，可对其直接下达调度命令"]⟩
theorem rule_b7f3355d82a7_14 (e : Evidence) :
    confirmed check_b7f3355d82a7_14 e = true ↔ e.sameCase = true ∧ e.common check_b7f3355d82a7_14.head = .yes ∧
      (∃ s ∈ check_b7f3355d82a7_14.items, matched check_b7f3355d82a7_14 e s = true) ∧
      (requiresAll check_b7f3355d82a7_14.mode = true → ∀ s ∈ check_b7f3355d82a7_14.items, accounted check_b7f3355d82a7_14 e s = true) :=
  confirmed_iff check_b7f3355d82a7_14 e
set_option maxRecDepth 4096 in
example : tests check_b7f3355d82a7_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十二条（节选）　部门预算草案审查的重点内容：（一）编制预算的指导思想和原则；（二）全口径财务预算管理情况；（三）部门履职经费保障情况；（四）上一年预算资金结转结余情况；（五）专项资金项目细化情况；（六）重点或者重大项目支出预算编制情况；（七）政府采购预算和政府购买服务预算编制情况；（八）本年预算绩效目标设置情况；（九）其他需要重点审查的事项。
列举事项的分项归属
-/
def check_18f635aab24a_42 : Rule :=
  ⟨"部门预算草案审查的重点内容：", .candidate, ["编制预算的指导思想和原则", "全口径财务预算管理情况", "部门履职经费保障情况", "上一年预算资金结转结余情况", "专项资金项目细化情况", "重点或者重大项目支出预算编制情况", "政府采购预算和政府购买服务预算编制情况", "本年预算绩效目标设置情况", "其他需要重点审查的事项"]⟩
theorem rule_18f635aab24a_42 (e : Evidence) :
    confirmed check_18f635aab24a_42 e = true ↔ e.sameCase = true ∧ e.common check_18f635aab24a_42.head = .yes ∧
      (∃ s ∈ check_18f635aab24a_42.items, matched check_18f635aab24a_42 e s = true) ∧
      (requiresAll check_18f635aab24a_42.mode = true → ∀ s ∈ check_18f635aab24a_42.items, accounted check_18f635aab24a_42 e s = true) :=
  confirmed_iff check_18f635aab24a_42 e
set_option maxRecDepth 4096 in
example : tests check_18f635aab24a_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十七条（节选）　整改情况的报告重点说明以下内容：（一）审计查出问题的整改情况；（二）审计已形成决定并移交、移送有关部门的相关责任人的处理情况；（三）被审计部门建立健全相关规章制度情况；（四）尚未完成整改的问题及其原因，承诺完成整改的时限；（五）本级人民代表大会常务委员会要求报告的其他内容。
列举事项的分项归属
-/
def check_18f635aab24a_57 : Rule :=
  ⟨"整改情况的报告重点说明以下内容：", .candidate, ["审计查出问题的整改情况", "审计已形成决定并移交、移送有关部门的相关责任人的处理情况", "被审计部门建立健全相关规章制度情况", "尚未完成整改的问题及其原因，承诺完成整改的时限", "本级人民代表大会常务委员会要求报告的其他内容"]⟩
theorem rule_18f635aab24a_57 (e : Evidence) :
    confirmed check_18f635aab24a_57 e = true ↔ e.sameCase = true ∧ e.common check_18f635aab24a_57.head = .yes ∧
      (∃ s ∈ check_18f635aab24a_57.items, matched check_18f635aab24a_57 e s = true) ∧
      (requiresAll check_18f635aab24a_57.mode = true → ∀ s ∈ check_18f635aab24a_57.items, accounted check_18f635aab24a_57 e s = true) :=
  confirmed_iff check_18f635aab24a_57 e
set_option maxRecDepth 4096 in
example : tests check_18f635aab24a_57 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
