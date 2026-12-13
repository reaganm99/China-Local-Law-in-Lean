import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第八条（节选）　开发区管委会履行下列职责：(一)贯彻落实国家法律、法规和自治区地方性法规;(二)行使国家、自治区赋予开发区的经济管理和审批权限实行制度创新、政策创新和管理体制创新;(三)编制和组织实施开发区总体发展规划和各专项发展规划，并依法进行环境影响评价;(四)负责招商引资工作，按规定权限审批、审定、申报各类投资项目;(五)负责开发区规划建设，基础设施和公共设施建设管理工作;(六)负责开发区财政预决算、国有资产管理、投融资工作;(七)负责开发区的项目申报、基础经济数据统计;(八)根据规定权限负责开发区各类进出口行政事务;(九)承担与派驻地政府、部门及相关单位的沟通联系和协调职责，履行开发区相应社会管理和社会服务职能;(十)负责定期组织召开开发区园区工作协调会，共同研究开发建设、产业发展、招商引资等涉及开发区整体发展事宜;(十一)行使自治区人民政府委托的其他职权。
职责清单中适用项目的记录
-/
def check_71aceb39468a_8 : Rule :=
  ⟨"开发区管委会履行下列职责：", .role, ["贯彻落实国家法律、法规和自治区地方性法规", "行使国家、自治区赋予开发区的经济管理和审批权限实行制度创新、政策创新和管理体制创新", "编制和组织实施开发区总体发展规划和各专项发展规划，并依法进行环境影响评价", "负责招商引资工作，按规定权限审批、审定、申报各类投资项目", "负责开发区规划建设，基础设施和公共设施建设管理工作", "负责开发区财政预决算、国有资产管理、投融资工作", "负责开发区的项目申报、基础经济数据统计", "根据规定权限负责开发区各类进出口行政事务", "承担与派驻地政府、部门及相关单位的沟通联系和协调职责，履行开发区相应社会管理和社会服务职能", "负责定期组织召开开发区园区工作协调会，共同研究开发建设、产业发展、招商引资等涉及开发区整体发展事宜", "行使自治区人民政府委托的其他职权"]⟩
theorem rule_71aceb39468a_8 (e : Evidence) :
    confirmed check_71aceb39468a_8 e = true ↔ e.sameCase = true ∧ e.common check_71aceb39468a_8.head = .yes ∧
      (∃ s ∈ check_71aceb39468a_8.items, matched check_71aceb39468a_8 e s = true) ∧
      (requiresAll check_71aceb39468a_8.mode = true → ∀ s ∈ check_71aceb39468a_8.items, accounted check_71aceb39468a_8 e s = true) :=
  confirmed_iff check_71aceb39468a_8 e
set_option maxRecDepth 4096 in
example : tests check_71aceb39468a_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第八条（节选）　专业技术人员所在单位应当履行下列职责：（一）制定本单位继续教育计划并组织实施；（二）保证专业技术人员参加继续教育的时间，保障继续教育期间的工资、福利和社会保险等待遇；（三）如实统计参加继续教育学习的人数、学时、内容等基本情况，报送所在地人力资源和社会保障主管部门；（四）接受人力资源和社会保障主管部门及有关行业主管部门的指导和监督。
职责清单中适用项目的记录
-/
def check_57e0f1838940_8 : Rule :=
  ⟨"专业技术人员所在单位应当履行下列职责：", .role, ["制定本单位继续教育计划并组织实施", "保证专业技术人员参加继续教育的时间，保障继续教育期间的工资、福利和社会保险等待遇", "如实统计参加继续教育学习的人数、学时、内容等基本情况，报送所在地人力资源和社会保障主管部门", "接受人力资源和社会保障主管部门及有关行业主管部门的指导和监督"]⟩
theorem rule_57e0f1838940_8 (e : Evidence) :
    confirmed check_57e0f1838940_8 e = true ↔ e.sameCase = true ∧ e.common check_57e0f1838940_8.head = .yes ∧
      (∃ s ∈ check_57e0f1838940_8.items, matched check_57e0f1838940_8 e s = true) ∧
      (requiresAll check_57e0f1838940_8.mode = true → ∀ s ∈ check_57e0f1838940_8.items, accounted check_57e0f1838940_8 e s = true) :=
  confirmed_iff check_57e0f1838940_8 e
set_option maxRecDepth 4096 in
example : tests check_57e0f1838940_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第九条（节选）　专业技术人员接受继续教育享有下列权利：（一）按照国家规定的学时参加继续教育学习；（二）专业技术人员经其所在单位委派接受继续教育学习期间，其工资、福利、社会保险等待遇与本人在岗时相同；（三）专业技术人员因继续教育学习与所在单位发生争议的，可以向上级主管部门提出申诉，或者依法提起仲裁或诉讼。
列举事项的分项归属
-/
def check_57e0f1838940_9 : Rule :=
  ⟨"专业技术人员接受继续教育享有下列权利：", .candidate, ["按照国家规定的学时参加继续教育学习", "专业技术人员经其所在单位委派接受继续教育学习期间，其工资、福利、社会保险等待遇与本人在岗时相同", "专业技术人员因继续教育学习与所在单位发生争议的，可以向上级主管部门提出申诉，或者依法提起仲裁或诉讼"]⟩
theorem rule_57e0f1838940_9 (e : Evidence) :
    confirmed check_57e0f1838940_9 e = true ↔ e.sameCase = true ∧ e.common check_57e0f1838940_9.head = .yes ∧
      (∃ s ∈ check_57e0f1838940_9.items, matched check_57e0f1838940_9 e s = true) ∧
      (requiresAll check_57e0f1838940_9.mode = true → ∀ s ∈ check_57e0f1838940_9.items, accounted check_57e0f1838940_9 e s = true) :=
  confirmed_iff check_57e0f1838940_9 e
set_option maxRecDepth 4096 in
example : tests check_57e0f1838940_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十条（节选）　国有资产占有单位有下列情形之一的，应当委托具有法定资质的资产评估机构按照国家有关规定进行专利资产评估：（一）转让专利申请权、专利权的；（二）以专利技术作价投资的；（三）以专利权质押担保的；（四）引进、输出专利技术或者专利产品的；（五）合并、分立、改制、上市、重组和破产等涉及专利资产的；（六）法律、法规规定的其他情形。
择一事由的触发
-/
def check_eed0a35e25bf_30 : Rule :=
  ⟨"国有资产占有单位有下列情形之一的，应当委托具有法定资质的资产评估机构按照国家有关规定进行专利资产评估：", .reason, ["转让专利申请权、专利权的", "以专利技术作价投资的", "以专利权质押担保的", "引进、输出专利技术或者专利产品的", "合并、分立、改制、上市、重组和破产等涉及专利资产的", "法律、法规规定的其他情形"]⟩
theorem rule_eed0a35e25bf_30 (e : Evidence) :
    confirmed check_eed0a35e25bf_30 e = true ↔ e.sameCase = true ∧ e.common check_eed0a35e25bf_30.head = .yes ∧
      (∃ s ∈ check_eed0a35e25bf_30.items, matched check_eed0a35e25bf_30 e s = true) ∧
      (requiresAll check_eed0a35e25bf_30.mode = true → ∀ s ∈ check_eed0a35e25bf_30.items, accounted check_eed0a35e25bf_30 e s = true) :=
  confirmed_iff check_eed0a35e25bf_30 e
set_option maxRecDepth 4096 in
example : tests check_eed0a35e25bf_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十一条（节选）　企业事业单位有下列情形之一的，应当进行专利检索分析：（一）研究开发新技术、新产品、新工艺；（二）进行涉及专利的技术贸易；（三）以专利资产投资入股；（四）法律、法规规定的其他情形。
择一事由的触发
-/
def check_eed0a35e25bf_31 : Rule :=
  ⟨"企业事业单位有下列情形之一的，应当进行专利检索分析：", .reason, ["研究开发新技术、新产品、新工艺", "进行涉及专利的技术贸易", "以专利资产投资入股", "法律、法规规定的其他情形"]⟩
theorem rule_eed0a35e25bf_31 (e : Evidence) :
    confirmed check_eed0a35e25bf_31 e = true ↔ e.sameCase = true ∧ e.common check_eed0a35e25bf_31.head = .yes ∧
      (∃ s ∈ check_eed0a35e25bf_31.items, matched check_eed0a35e25bf_31 e s = true) ∧
      (requiresAll check_eed0a35e25bf_31.mode = true → ∀ s ∈ check_eed0a35e25bf_31.items, accounted check_eed0a35e25bf_31 e s = true) :=
  confirmed_iff check_eed0a35e25bf_31 e
set_option maxRecDepth 4096 in
example : tests check_eed0a35e25bf_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第三十二条（节选）　法人、非法人组织和自然人有下列情形之一的，应当提供专利权有效证明：（一）组织标注专利标识的商品进入商场、超市等市场销售的；（二）委托广告经营者设计、制作、发布的广告，内容标注专利标识的；（三）组织推广专利技术的；（四）进行专利资产评估和办理专利权质押的；（五）请求海关保护专利产品进出口的；（六）法律、法规规定的其他情形。
择一事由的触发
-/
def check_eed0a35e25bf_32 : Rule :=
  ⟨"法人、非法人组织和自然人有下列情形之一的，应当提供专利权有效证明：", .reason, ["组织标注专利标识的商品进入商场、超市等市场销售的", "委托广告经营者设计、制作、发布的广告，内容标注专利标识的", "组织推广专利技术的", "进行专利资产评估和办理专利权质押的", "请求海关保护专利产品进出口的", "法律、法规规定的其他情形"]⟩
theorem rule_eed0a35e25bf_32 (e : Evidence) :
    confirmed check_eed0a35e25bf_32 e = true ↔ e.sameCase = true ∧ e.common check_eed0a35e25bf_32.head = .yes ∧
      (∃ s ∈ check_eed0a35e25bf_32.items, matched check_eed0a35e25bf_32 e s = true) ∧
      (requiresAll check_eed0a35e25bf_32.mode = true → ∀ s ∈ check_eed0a35e25bf_32.items, accounted check_eed0a35e25bf_32 e s = true) :=
  confirmed_iff check_eed0a35e25bf_32 e
set_option maxRecDepth 4096 in
example : tests check_eed0a35e25bf_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十一条（节选）　主席团在召集和主持会议时，行使下列职权:(一)确定人民代表大会会议召开时间;(二)决定列席人民代表大会会议人员名单;(三)提出人民代表大会会议议程草案、选举办法草案，代表议案、建议、批评和意见处理办法草案，主席团成员、代表资格审查委员会成员等建议名单，提请大会会议选举或者通过;(四)决定本级人民政府提出的议案提交大会会议审议，代表联名提出的议案是否列入大会会议议程;(五)依照法定程序提出乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单;(六)决定代表联名提出的质询案的处理，将主席团或者代表联名提出的罢免案提请大会会议审议;(七)提出各项决议、决定草案，提请大会会议审议和表决;(八)其他依法需要由主席团讨论决定的事项。
列举事项的分项归属
-/
def check_6407868738d0_11 : Rule :=
  ⟨"主席团在召集和主持会议时，行使下列职权:", .candidate, ["确定人民代表大会会议召开时间", "决定列席人民代表大会会议人员名单", "提出人民代表大会会议议程草案、选举办法草案，代表议案、建议、批评和意见处理办法草案，主席团成员、代表资格审查委员会成员等建议名单，提请大会会议选举或者通过", "决定本级人民政府提出的议案提交大会会议审议，代表联名提出的议案是否列入大会会议议程", "依照法定程序提出乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人名单", "决定代表联名提出的质询案的处理，将主席团或者代表联名提出的罢免案提请大会会议审议", "提出各项决议、决定草案，提请大会会议审议和表决", "其他依法需要由主席团讨论决定的事项"]⟩
theorem rule_6407868738d0_11 (e : Evidence) :
    confirmed check_6407868738d0_11 e = true ↔ e.sameCase = true ∧ e.common check_6407868738d0_11.head = .yes ∧
      (∃ s ∈ check_6407868738d0_11.items, matched check_6407868738d0_11 e s = true) ∧
      (requiresAll check_6407868738d0_11.mode = true → ∀ s ∈ check_6407868738d0_11.items, accounted check_6407868738d0_11 e s = true) :=
  confirmed_iff check_6407868738d0_11 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十一条（节选）　乡、民族乡、镇人民代表大会主席对本届人民代表大会和主席团负责并报告工作，受本级人民代表大会和主席团的监督，并履行下列职责：（一）处理主席团的日常工作，召集主席团会议；（二）负责乡、民族乡、镇人民代表大会会议筹备工作；（三）依照本条例第二十九条的规定向主席团提出代表活动计划，根据主席团的安排，组织代表开展活动；（四）组织代表宣传宪法、法律、法规和党的路线方针、政策，以及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定；（五）出席或者列席乡、民族乡、镇重要会议，参与有关重大问题的研究；（六）联系代表，总结交流代表小组和代表活动的经验，接待、办理代表、选民的来信来访，向代表通报本级人民政府重要会议精神和重点工作安排；（七）反映代表和群众对本级人民政府工作的建议、批评和意见，检查、督促本级人民政府和有关单位、组织办理、答复本级人民代表大会代表建议、批评和意见，对重点建议可以采取专题调研、跟踪督办、实地考察、开展满意度测评等方式加强督办；（八）制定代表培训计划，组织代表参加任职培训、履职培训、专题培训等履职学习活动；（九）建立代表履职档案，记录代表履职情况；（十）掌握代表变动情况；（十一）办理主席团和上级人民代表大会常务委员会委托办理的事项。
职责清单中适用项目的记录
-/
def check_6407868738d0_31 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席对本届人民代表大会和主席团负责并报告工作，受本级人民代表大会和主席团的监督，并履行下列职责：", .role, ["处理主席团的日常工作，召集主席团会议", "负责乡、民族乡、镇人民代表大会会议筹备工作", "依照本条例第二十九条的规定向主席团提出代表活动计划，根据主席团的安排，组织代表开展活动", "组织代表宣传宪法、法律、法规和党的路线方针、政策，以及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定", "出席或者列席乡、民族乡、镇重要会议，参与有关重大问题的研究", "联系代表，总结交流代表小组和代表活动的经验，接待、办理代表、选民的来信来访，向代表通报本级人民政府重要会议精神和重点工作安排", "反映代表和群众对本级人民政府工作的建议、批评和意见，检查、督促本级人民政府和有关单位、组织办理、答复本级人民代表大会代表建议、批评和意见，对重点建议可以采取专题调研、跟踪督办、实地考察、开展满意度测评等方式加强督办", "制定代表培训计划，组织代表参加任职培训、履职培训、专题培训等履职学习活动", "建立代表履职档案，记录代表履职情况", "掌握代表变动情况", "办理主席团和上级人民代表大会常务委员会委托办理的事项"]⟩
theorem rule_6407868738d0_31 (e : Evidence) :
    confirmed check_6407868738d0_31 e = true ↔ e.sameCase = true ∧ e.common check_6407868738d0_31.head = .yes ∧
      (∃ s ∈ check_6407868738d0_31.items, matched check_6407868738d0_31 e s = true) ∧
      (requiresAll check_6407868738d0_31.mode = true → ∀ s ∈ check_6407868738d0_31.items, accounted check_6407868738d0_31 e s = true) :=
  confirmed_iff check_6407868738d0_31 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十二条（节选）　代表小组由代表推选小组长，组织代表开展下列活动：（一）学习、宣传宪法、法律、法规；（二）开展就地视察；（三）进行调查研究；（四）了解法律、法规的实施情况；（五）分工联系选民，采取多种方式听取和反映人民群众的意见和要求；（六）开展代表履职经验交流活动。
列举事项的分项归属
-/
def check_6407868738d0_32 : Rule :=
  ⟨"代表小组由代表推选小组长，组织代表开展下列活动：", .candidate, ["学习、宣传宪法、法律、法规", "开展就地视察", "进行调查研究", "了解法律、法规的实施情况", "分工联系选民，采取多种方式听取和反映人民群众的意见和要求", "开展代表履职经验交流活动"]⟩
theorem rule_6407868738d0_32 (e : Evidence) :
    confirmed check_6407868738d0_32 e = true ↔ e.sameCase = true ∧ e.common check_6407868738d0_32.head = .yes ∧
      (∃ s ∈ check_6407868738d0_32.items, matched check_6407868738d0_32 e s = true) ∧
      (requiresAll check_6407868738d0_32.mode = true → ∀ s ∈ check_6407868738d0_32.items, accounted check_6407868738d0_32 e s = true) :=
  confirmed_iff check_6407868738d0_32 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第六条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止地方性法规，解释地方性法规的事项；（二）对自治区人民政府和监察委员会、高级人民法院、人民检察院监督工作中的有关事项；（三）应当由自治区人民代表大会及其常务委员会讨论、决定自治区经济建设、政治建设、文化建设、社会建设和生态文明建设的重大事项。（四）自治区人民代表大会职权范围内的其他事项。
列举事项的分项归属
-/
def check_3f47d77c3759_6 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改、废止地方性法规，解释地方性法规的事项", "对自治区人民政府和监察委员会、高级人民法院、人民检察院监督工作中的有关事项", "应当由自治区人民代表大会及其常务委员会讨论、决定自治区经济建设、政治建设、文化建设、社会建设和生态文明建设的重大事项", "自治区人民代表大会职权范围内的其他事项"]⟩
theorem rule_3f47d77c3759_6 (e : Evidence) :
    confirmed check_3f47d77c3759_6 e = true ↔ e.sameCase = true ∧ e.common check_3f47d77c3759_6.head = .yes ∧
      (∃ s ∈ check_3f47d77c3759_6.items, matched check_3f47d77c3759_6 e s = true) ∧
      (requiresAll check_3f47d77c3759_6.mode = true → ∀ s ∈ check_3f47d77c3759_6.items, accounted check_3f47d77c3759_6 e s = true) :=
  confirmed_iff check_3f47d77c3759_6 e
set_option maxRecDepth 4096 in
example : tests check_3f47d77c3759_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第五条（节选）　地区人大工作委员会按照派出机关的授权，在本行政区域内行使下列职权：（一）检查地区行政公署、地区中级人民法院、人民检察院地区分院对宪法、法律、法规和上级人民代表大会及其常务委员会的决议、决定在本地区的遵守和执行情况，重要情况向派出机关报告；（二）审查和批准本地区国民经济和社会发展计划、财政预算和决算；根据地区行政公署的建议，决定对本地行政区域内国民经济和社会发展计划、预算的部分变更；（三）听取、审议地区行政公署、地区中级人民法院、人民检察院地区分院的专项工作报告，必要时做出相应的决议或决定；接待、处理人大代表和人民群众的来信来访；检查、督促有关机关、组织办理代表提出的建议、批评和意见的情况；了解本地区由上一级人民代表大会常务委员会任命的法官、检察官履行职责的情况；（四）对本地区行政公署、地区中级人民法院、人民检察院地区分院的不适当的决议、决定及其他规范性文件提出意见，并向派出机关报告；对本地区县级人民代表大会及其常务委员会的不适当的决议、决定及其他规范性文件提出意见，并向派出机关报告；（五）按照派出机关准备审议的议题进行调查研究，征求在本地区的上级人民代表大会代表及有关部门的意见，及时向派出机关报告；（六）联系在本地区的上级人民代表大会代表，组织代表开展活动，反映代表的意见和要求，为代表执行职务提供服务；（七）组织在本地区的上级人民代表大会代表和地区人大工作委员会组成人员对地区行政公署及其工作部门、地区中级人民法院、人民检察院地区分院的工作进行检查、视察和评议；受理人民群众对地区行政公署、地区中级人民法院、人民检察院地区分院及工作人员的申诉和意见，交有关部门办理，并检查办理情况；（八）参加派出机关组织的视察、检查、调查活动，为派出机关行使职权服务；（九）指导、支持本地区县、自治县、市人民代表大会及其常务委员会和乡、民族乡、镇人民代表大会及其主席团依法开展工作，调查了解情况，总结交流经验，培训人大干部；（十）组织、指导本地区县、自治县、市、乡、民族乡、镇人民代表大会的换届选举工作和上级人民代表大会代表的选举工作；（十一）负责对法律、法规草案征求意见的工作；（十二）承办派出机关交办的其他事项。
列举事项的分项归属
-/
def check_949dfec127d7_5 : Rule :=
  ⟨"地区人大工作委员会按照派出机关的授权，在本行政区域内行使下列职权：", .candidate, ["检查地区行政公署、地区中级人民法院、人民检察院地区分院对宪法、法律、法规和上级人民代表大会及其常务委员会的决议、决定在本地区的遵守和执行情况，重要情况向派出机关报告", "审查和批准本地区国民经济和社会发展计划、财政预算和决算；根据地区行政公署的建议，决定对本地行政区域内国民经济和社会发展计划、预算的部分变更", "听取、审议地区行政公署、地区中级人民法院、人民检察院地区分院的专项工作报告，必要时做出相应的决议或决定；接待、处理人大代表和人民群众的来信来访；检查、督促有关机关、组织办理代表提出的建议、批评和意见的情况；了解本地区由上一级人民代表大会常务委员会任命的法官、检察官履行职责的情况", "对本地区行政公署、地区中级人民法院、人民检察院地区分院的不适当的决议、决定及其他规范性文件提出意见，并向派出机关报告；对本地区县级人民代表大会及其常务委员会的不适当的决议、决定及其他规范性文件提出意见，并向派出机关报告", "按照派出机关准备审议的议题进行调查研究，征求在本地区的上级人民代表大会代表及有关部门的意见，及时向派出机关报告", "联系在本地区的上级人民代表大会代表，组织代表开展活动，反映代表的意见和要求，为代表执行职务提供服务", "组织在本地区的上级人民代表大会代表和地区人大工作委员会组成人员对地区行政公署及其工作部门、地区中级人民法院、人民检察院地区分院的工作进行检查、视察和评议；受理人民群众对地区行政公署、地区中级人民法院、人民检察院地区分院及工作人员的申诉和意见，交有关部门办理，并检查办理情况", "参加派出机关组织的视察、检查、调查活动，为派出机关行使职权服务", "指导、支持本地区县、自治县、市人民代表大会及其常务委员会和乡、民族乡、镇人民代表大会及其主席团依法开展工作，调查了解情况，总结交流经验，培训人大干部", "组织、指导本地区县、自治县、市、乡、民族乡、镇人民代表大会的换届选举工作和上级人民代表大会代表的选举工作", "负责对法律、法规草案征求意见的工作", "承办派出机关交办的其他事项"]⟩
theorem rule_949dfec127d7_5 (e : Evidence) :
    confirmed check_949dfec127d7_5 e = true ↔ e.sameCase = true ∧ e.common check_949dfec127d7_5.head = .yes ∧
      (∃ s ∈ check_949dfec127d7_5.items, matched check_949dfec127d7_5 e s = true) ∧
      (requiresAll check_949dfec127d7_5.mode = true → ∀ s ∈ check_949dfec127d7_5.items, accounted check_949dfec127d7_5 e s = true) :=
  confirmed_iff check_949dfec127d7_5 e
set_option maxRecDepth 4096 in
example : tests check_949dfec127d7_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第八条（节选）　地区行政公署、地区中级人民法院、人民检察院地区分院应当接受地区人大工作委员会的监督，依法履行下列职责：（一）规范性文件应抄送地区人大工作委员会；（二）对地区人大工作委员会依法组织的各种活动，应给予支持和配合；（三）对地区人大工作委员会提出的意见和建议，应认真研究办理，并及时报告办理结果；（四）地区行政公署在任命各工作部门负责人前，应听取地区人大工作委员会的意见；地区中级人民法院、人民检察院地区分院在上报任免法官、检察官前，应征求地区人大工作委员会的意见；（五）召开地区性工作会议或开展有关重要活动时，应邀请地区人大工作委员会派员参加。
职责清单中适用项目的记录
-/
def check_949dfec127d7_8 : Rule :=
  ⟨"地区行政公署、地区中级人民法院、人民检察院地区分院应当接受地区人大工作委员会的监督，依法履行下列职责：", .role, ["规范性文件应抄送地区人大工作委员会", "对地区人大工作委员会依法组织的各种活动，应给予支持和配合", "对地区人大工作委员会提出的意见和建议，应认真研究办理，并及时报告办理结果", "地区行政公署在任命各工作部门负责人前，应听取地区人大工作委员会的意见；地区中级人民法院、人民检察院地区分院在上报任免法官、检察官前，应征求地区人大工作委员会的意见", "召开地区性工作会议或开展有关重要活动时，应邀请地区人大工作委员会派员参加"]⟩
theorem rule_949dfec127d7_8 (e : Evidence) :
    confirmed check_949dfec127d7_8 e = true ↔ e.sameCase = true ∧ e.common check_949dfec127d7_8.head = .yes ∧
      (∃ s ∈ check_949dfec127d7_8.items, matched check_949dfec127d7_8 e s = true) ∧
      (requiresAll check_949dfec127d7_8.mode = true → ∀ s ∈ check_949dfec127d7_8.items, accounted check_949dfec127d7_8 e s = true) :=
  confirmed_iff check_949dfec127d7_8 e
set_option maxRecDepth 4096 in
example : tests check_949dfec127d7_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十一条（节选）　重大事项的议案一般包括以下主要内容：（一）重大事项的基本情况、必要性、需要解决的问题；（二）重大事项的决策方案及其可行性说明；（三）有关法律、法规、规章和政策依据；（四）公众参与、专家论证、风险评估等情况；（五）其他需要说明的情况。
列举事项的分项归属
-/
def check_0985764f5aa9_11 : Rule :=
  ⟨"重大事项的议案一般包括以下主要内容：", .candidate, ["重大事项的基本情况、必要性、需要解决的问题", "重大事项的决策方案及其可行性说明", "有关法律、法规、规章和政策依据", "公众参与、专家论证、风险评估等情况", "其他需要说明的情况"]⟩
theorem rule_0985764f5aa9_11 (e : Evidence) :
    confirmed check_0985764f5aa9_11 e = true ↔ e.sameCase = true ∧ e.common check_0985764f5aa9_11.head = .yes ∧
      (∃ s ∈ check_0985764f5aa9_11.items, matched check_0985764f5aa9_11 e s = true) ∧
      (requiresAll check_0985764f5aa9_11.mode = true → ∀ s ∈ check_0985764f5aa9_11.items, accounted check_0985764f5aa9_11 e s = true) :=
  confirmed_iff check_0985764f5aa9_11 e
set_option maxRecDepth 4096 in
example : tests check_0985764f5aa9_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十二条（节选）　重大事项的报告一般包括以下主要内容：（一）重大事项的基本情况、主要特点；（二）存在的问题和不足；（三）下一步工作意见和建议；（四）其他需要报告的情况。
列举事项的分项归属
-/
def check_0985764f5aa9_12 : Rule :=
  ⟨"重大事项的报告一般包括以下主要内容：", .candidate, ["重大事项的基本情况、主要特点", "存在的问题和不足", "下一步工作意见和建议", "其他需要报告的情况"]⟩
theorem rule_0985764f5aa9_12 (e : Evidence) :
    confirmed check_0985764f5aa9_12 e = true ↔ e.sameCase = true ∧ e.common check_0985764f5aa9_12.head = .yes ∧
      (∃ s ∈ check_0985764f5aa9_12.items, matched check_0985764f5aa9_12 e s = true) ∧
      (requiresAll check_0985764f5aa9_12.mode = true → ∀ s ∈ check_0985764f5aa9_12.items, accounted check_0985764f5aa9_12 e s = true) :=
  confirmed_iff check_0985764f5aa9_12 e
set_option maxRecDepth 4096 in
example : tests check_0985764f5aa9_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十八条（节选）　下列机关和人员可以向常务委员会提出属于常务委员会职权范围内的议案：（一）常务委员会主任会议；（二）自治区人民政府；（三）自治区人民代表大会专门委员会；（四）常务委员会组成人员五人以上联名。
列举事项的分项归属
-/
def check_f9fdba8a2601_18 : Rule :=
  ⟨"下列机关和人员可以向常务委员会提出属于常务委员会职权范围内的议案：", .candidate, ["常务委员会主任会议", "自治区人民政府", "自治区人民代表大会专门委员会", "常务委员会组成人员五人以上联名"]⟩
theorem rule_f9fdba8a2601_18 (e : Evidence) :
    confirmed check_f9fdba8a2601_18 e = true ↔ e.sameCase = true ∧ e.common check_f9fdba8a2601_18.head = .yes ∧
      (∃ s ∈ check_f9fdba8a2601_18.items, matched check_f9fdba8a2601_18 e s = true) ∧
      (requiresAll check_f9fdba8a2601_18.mode = true → ∀ s ∈ check_f9fdba8a2601_18.items, accounted check_f9fdba8a2601_18 e s = true) :=
  confirmed_iff check_f9fdba8a2601_18 e
set_option maxRecDepth 4096 in
example : tests check_f9fdba8a2601_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十条（节选）　人民调解委员会工作职责是：（一）预防和化解民间纠纷；（二）参与基层社会治理，开展民间纠纷排查；（三）通过调解工作宣传法律、法规、规章和政策，弘扬社会主义核心价值观，教育公民遵纪守法，尊重社会公德；（四）向设立单位、基层人民政府、相关行业主管部门和司法行政部门反映民间纠纷和调解工作情况。
职责清单中适用项目的记录
-/
def check_9d83558788e6_10 : Rule :=
  ⟨"人民调解委员会工作职责是：", .role, ["预防和化解民间纠纷", "参与基层社会治理，开展民间纠纷排查", "通过调解工作宣传法律、法规、规章和政策，弘扬社会主义核心价值观，教育公民遵纪守法，尊重社会公德", "向设立单位、基层人民政府、相关行业主管部门和司法行政部门反映民间纠纷和调解工作情况"]⟩
theorem rule_9d83558788e6_10 (e : Evidence) :
    confirmed check_9d83558788e6_10 e = true ↔ e.sameCase = true ∧ e.common check_9d83558788e6_10.head = .yes ∧
      (∃ s ∈ check_9d83558788e6_10.items, matched check_9d83558788e6_10 e s = true) ∧
      (requiresAll check_9d83558788e6_10.mode = true → ∀ s ∈ check_9d83558788e6_10.items, accounted check_9d83558788e6_10 e s = true) :=
  confirmed_iff check_9d83558788e6_10 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十一条（节选）　人民调解员从事人民调解工作，享有下列权利：（一）根据调解工作需要，调查核实纠纷情况和证据材料；（二）批评、制止扰乱调解秩序的行为；（三）向有关单位提出调解工作意见和建议；（四）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_9d83558788e6_21 : Rule :=
  ⟨"人民调解员从事人民调解工作，享有下列权利：", .candidate, ["根据调解工作需要，调查核实纠纷情况和证据材料", "批评、制止扰乱调解秩序的行为", "向有关单位提出调解工作意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_9d83558788e6_21 (e : Evidence) :
    confirmed check_9d83558788e6_21 e = true ↔ e.sameCase = true ∧ e.common check_9d83558788e6_21.head = .yes ∧
      (∃ s ∈ check_9d83558788e6_21.items, matched check_9d83558788e6_21 e s = true) ∧
      (requiresAll check_9d83558788e6_21.mode = true → ∀ s ∈ check_9d83558788e6_21.items, accounted check_9d83558788e6_21 e s = true) :=
  confirmed_iff check_9d83558788e6_21 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十一条（节选）　有下列情形之一的，人民调解委员会应当终止调解：（一）当事人拒绝继续接受调解的；（二）经调解不能达成调解协议，当事人提出通过仲裁、行政或诉讼等途径解决的；（三）纠纷情况发生变化，不宜继续采用调解方式解决的；（四）其他应当终止调解的情形。
择一事由的触发
-/
def check_9d83558788e6_31 : Rule :=
  ⟨"有下列情形之一的，人民调解委员会应当终止调解：", .reason, ["当事人拒绝继续接受调解的", "经调解不能达成调解协议，当事人提出通过仲裁、行政或诉讼等途径解决的", "纠纷情况发生变化，不宜继续采用调解方式解决的", "其他应当终止调解的情形"]⟩
theorem rule_9d83558788e6_31 (e : Evidence) :
    confirmed check_9d83558788e6_31 e = true ↔ e.sameCase = true ∧ e.common check_9d83558788e6_31.head = .yes ∧
      (∃ s ∈ check_9d83558788e6_31.items, matched check_9d83558788e6_31 e s = true) ∧
      (requiresAll check_9d83558788e6_31.mode = true → ∀ s ∈ check_9d83558788e6_31.items, accounted check_9d83558788e6_31 e s = true) :=
  confirmed_iff check_9d83558788e6_31 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十五条（节选）　县级以上人民政府司法行政部门履行下列指导职责：（一）贯彻实施人民调解法律法规和政策；（二）制定并指导实施人民调解工作规划、规范和标准；（三）指导人民调解委员会、人民调解员协会设立、换届和开展工作；（四）组织开展人民调解工作培训；（五）研究处理人民调解工作意见建议、咨询和投诉；（六）其他对人民调解工作的指导职责。
职责清单中适用项目的记录
-/
def check_9d83558788e6_35 : Rule :=
  ⟨"县级以上人民政府司法行政部门履行下列指导职责：", .role, ["贯彻实施人民调解法律法规和政策", "制定并指导实施人民调解工作规划、规范和标准", "指导人民调解委员会、人民调解员协会设立、换届和开展工作", "组织开展人民调解工作培训", "研究处理人民调解工作意见建议、咨询和投诉", "其他对人民调解工作的指导职责"]⟩
theorem rule_9d83558788e6_35 (e : Evidence) :
    confirmed check_9d83558788e6_35 e = true ↔ e.sameCase = true ∧ e.common check_9d83558788e6_35.head = .yes ∧
      (∃ s ∈ check_9d83558788e6_35.items, matched check_9d83558788e6_35 e s = true) ∧
      (requiresAll check_9d83558788e6_35.mode = true → ∀ s ∈ check_9d83558788e6_35.items, accounted check_9d83558788e6_35 e s = true) :=
  confirmed_iff check_9d83558788e6_35 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十条（节选）　信访人及其代理人应当履行下列义务：（一）维护祖国统一、民族团结、宗教和谐、社会稳定；（二）遵守社会公共秩序和信访秩序，不得损害国家、社会、集体的利益和他人的合法权益；（三）提出信访事项应当对其所提供材料内容的真实性负责，不得歪曲捏造事实、诬告陷害他人；（四）配合各级机关、单位对信访事项进行调查、核实和处理；（五）法律法规规定的其他义务。
逐项要求的履行记录
-/
def check_8e0f9d24a332_10 : Rule :=
  ⟨"信访人及其代理人应当履行下列义务：", .duty, ["维护祖国统一、民族团结、宗教和谐、社会稳定", "遵守社会公共秩序和信访秩序，不得损害国家、社会、集体的利益和他人的合法权益", "提出信访事项应当对其所提供材料内容的真实性负责，不得歪曲捏造事实、诬告陷害他人", "配合各级机关、单位对信访事项进行调查、核实和处理", "法律法规规定的其他义务"]⟩
theorem rule_8e0f9d24a332_10 (e : Evidence) :
    confirmed check_8e0f9d24a332_10 e = true ↔ e.sameCase = true ∧ e.common check_8e0f9d24a332_10.head = .yes ∧
      (∃ s ∈ check_8e0f9d24a332_10.items, matched check_8e0f9d24a332_10 e s = true) ∧
      (requiresAll check_8e0f9d24a332_10.mode = true → ∀ s ∈ check_8e0f9d24a332_10.items, accounted check_8e0f9d24a332_10 e s = true) :=
  confirmed_iff check_8e0f9d24a332_10 e
set_option maxRecDepth 4096 in
example : tests check_8e0f9d24a332_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十五条（节选）　驾驶拖拉机、联合收割机，必须随身携带驾驶证，禁止实施下列行为：（一）将拖拉机、联合收割机交给无驾驶证的人驾驶；（二）酒后驾驶拖拉机、联合收割机；（三）违反规定装运货物；（四）法律、法规禁止实施的其他行为。
列举禁令的行为命中
-/
def check_b1ab13f06661_15 : Rule :=
  ⟨"驾驶拖拉机、联合收割机，必须随身携带驾驶证，禁止实施下列行为：", .prohibited, ["将拖拉机、联合收割机交给无驾驶证的人驾驶", "酒后驾驶拖拉机、联合收割机", "违反规定装运货物", "法律、法规禁止实施的其他行为"]⟩
theorem rule_b1ab13f06661_15 (e : Evidence) :
    confirmed check_b1ab13f06661_15 e = true ↔ e.sameCase = true ∧ e.common check_b1ab13f06661_15.head = .yes ∧
      (∃ s ∈ check_b1ab13f06661_15.items, matched check_b1ab13f06661_15 e s = true) ∧
      (requiresAll check_b1ab13f06661_15.mode = true → ∀ s ∈ check_b1ab13f06661_15.items, accounted check_b1ab13f06661_15 e s = true) :=
  confirmed_iff check_b1ab13f06661_15 e
set_option maxRecDepth 4096 in
example : tests check_b1ab13f06661_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十九条（节选）　农村公路建筑控制区的范围，从公路用地外缘起向外的距离标准为：（一）县道不少于十米；（二）乡道不少于五米；（三）村道不少于三米。
列举事项的分项归属
-/
def check_2cee74f49287_29 : Rule :=
  ⟨"农村公路建筑控制区的范围，从公路用地外缘起向外的距离标准为：", .candidate, ["县道不少于十米", "乡道不少于五米", "村道不少于三米"]⟩
theorem rule_2cee74f49287_29 (e : Evidence) :
    confirmed check_2cee74f49287_29 e = true ↔ e.sameCase = true ∧ e.common check_2cee74f49287_29.head = .yes ∧
      (∃ s ∈ check_2cee74f49287_29.items, matched check_2cee74f49287_29 e s = true) ∧
      (requiresAll check_2cee74f49287_29.mode = true → ∀ s ∈ check_2cee74f49287_29.items, accounted check_2cee74f49287_29 e s = true) :=
  confirmed_iff check_2cee74f49287_29 e
set_option maxRecDepth 4096 in
example : tests check_2cee74f49287_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十二条（节选）　有下列情形之一的，县（市）农村经济经营管理机构应当对农村集体经济组织及其经营单位的资产或财务组织进行审计：（一）农村经济组织及其经营单位主要负责人和财会人员离任时；（二）年终财务决算时；（三）农村集体经济组织成员大会或成员代表大会提出要求时；（四）乡（镇）人民政府和县（市）农村经济经营管理机构认为需要时。
择一事由的触发
-/
def check_381786643e01_22 : Rule :=
  ⟨"有下列情形之一的，县（市）农村经济经营管理机构应当对农村集体经济组织及其经营单位的资产或财务组织进行审计：", .reason, ["农村经济组织及其经营单位主要负责人和财会人员离任时", "年终财务决算时", "农村集体经济组织成员大会或成员代表大会提出要求时", "乡（镇）人民政府和县（市）农村经济经营管理机构认为需要时"]⟩
theorem rule_381786643e01_22 (e : Evidence) :
    confirmed check_381786643e01_22 e = true ↔ e.sameCase = true ∧ e.common check_381786643e01_22.head = .yes ∧
      (∃ s ∈ check_381786643e01_22.items, matched check_381786643e01_22 e s = true) ∧
      (requiresAll check_381786643e01_22.mode = true → ∀ s ∈ check_381786643e01_22.items, accounted check_381786643e01_22 e s = true) :=
  confirmed_iff check_381786643e01_22 e
set_option maxRecDepth 4096 in
example : tests check_381786643e01_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第七条（节选）　历史文化街区，由州、市（地）人民政府（行署）住房城乡建设主管部门会同文物等有关部门组织鉴定，符合下列条件之一的，由州、市（地）人民政府（行署）报自治区人民政府批准公布：（一）历史建筑集中连片；（二）街区内有丰富的传统文化艺术、民风民俗遗存和传统民间工艺制作。
择一事由的触发
-/
def check_db524b3a98be_7 : Rule :=
  ⟨"历史文化街区，由州、市（地）人民政府（行署）住房城乡建设主管部门会同文物等有关部门组织鉴定，符合下列条件之一的，由州、市（地）人民政府（行署）报自治区人民政府批准公布：", .reason, ["历史建筑集中连片", "街区内有丰富的传统文化艺术、民风民俗遗存和传统民间工艺制作"]⟩
theorem rule_db524b3a98be_7 (e : Evidence) :
    confirmed check_db524b3a98be_7 e = true ↔ e.sameCase = true ∧ e.common check_db524b3a98be_7.head = .yes ∧
      (∃ s ∈ check_db524b3a98be_7.items, matched check_db524b3a98be_7 e s = true) ∧
      (requiresAll check_db524b3a98be_7.mode = true → ∀ s ∈ check_db524b3a98be_7.items, accounted check_db524b3a98be_7 e s = true) :=
  confirmed_iff check_db524b3a98be_7 e
set_option maxRecDepth 4096 in
example : tests check_db524b3a98be_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第八条（节选）　历史建筑，由城市、县人民政府住房城乡建设主管部门会同文物等有关部门组织鉴定，符合下列条件之一的，由城市、县人民政府批准后公布：（一）具有重要的政治、经济、历史、文化、科学、艺术价值；（二）能够较完整真实地体现地方、民族特色和传统风貌；（三）建筑类型、空间形式和建筑艺术独具特色。
择一事由的触发
-/
def check_db524b3a98be_8 : Rule :=
  ⟨"历史建筑，由城市、县人民政府住房城乡建设主管部门会同文物等有关部门组织鉴定，符合下列条件之一的，由城市、县人民政府批准后公布：", .reason, ["具有重要的政治、经济、历史、文化、科学、艺术价值", "能够较完整真实地体现地方、民族特色和传统风貌", "建筑类型、空间形式和建筑艺术独具特色"]⟩
theorem rule_db524b3a98be_8 (e : Evidence) :
    confirmed check_db524b3a98be_8 e = true ↔ e.sameCase = true ∧ e.common check_db524b3a98be_8.head = .yes ∧
      (∃ s ∈ check_db524b3a98be_8.items, matched check_db524b3a98be_8 e s = true) ∧
      (requiresAll check_db524b3a98be_8.mode = true → ∀ s ∈ check_db524b3a98be_8.items, accounted check_db524b3a98be_8 e s = true) :=
  confirmed_iff check_db524b3a98be_8 e
set_option maxRecDepth 4096 in
example : tests check_db524b3a98be_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第九条（节选）　受极端主义影响，下列言论和行为属于极端化，予以禁止：（一）宣扬、散布极端化思想的；（二）干涉他人宗教信仰自由，强迫他人参加宗教活动，强迫他人向宗教活动场所、宗教教职人员提供财物或者劳务的；（三）干涉他人婚丧嫁娶、遗产继承等活动的；（四）干涉他人与其他民族或者有其他信仰的人员交往交流交融、共同生活，驱赶其他民族或者有其他信仰的人员离开居住地的；（五）干预正常文化娱乐活动，排斥、拒绝广播、电视等公共产品和服务的；（六）泛化清真概念，将清真概念扩大到清真食品领域之外的其他领域，借不清真之名排斥、干预他人世俗生活的；（七）自己或强迫他人穿戴蒙面罩袍、佩戴极端化标志的；（八）以非正常蓄须、起名渲染宗教狂热的；（九）不履行法律手续以宗教方式结婚或者离婚的；（十）不允许子女接受国民教育，妨碍国家教育制度实施的；（十一）恐吓、诱导他人抵制享受国家政策，故意损毁居民身份证、户口簿等国家法定证件以及污损人民币的；（十二）故意损毁、破坏公私财物的；（十三）出版、印刷、发行、销售、制作、下载、存储、复制、查阅、摘抄、持有含极端化内容的文章、出版物、音视频的；（十四）蓄意干涉或破坏计划生育政策实施的；（十五）其他极端化言论和行为。
列举禁令的行为命中
-/
def check_5d58f533b518_9 : Rule :=
  ⟨"受极端主义影响，下列言论和行为属于极端化，予以禁止：", .prohibited, ["宣扬、散布极端化思想的", "干涉他人宗教信仰自由，强迫他人参加宗教活动，强迫他人向宗教活动场所、宗教教职人员提供财物或者劳务的", "干涉他人婚丧嫁娶、遗产继承等活动的", "干涉他人与其他民族或者有其他信仰的人员交往交流交融、共同生活，驱赶其他民族或者有其他信仰的人员离开居住地的", "干预正常文化娱乐活动，排斥、拒绝广播、电视等公共产品和服务的", "泛化清真概念，将清真概念扩大到清真食品领域之外的其他领域，借不清真之名排斥、干预他人世俗生活的", "自己或强迫他人穿戴蒙面罩袍、佩戴极端化标志的", "以非正常蓄须、起名渲染宗教狂热的", "不履行法律手续以宗教方式结婚或者离婚的", "不允许子女接受国民教育，妨碍国家教育制度实施的", "恐吓、诱导他人抵制享受国家政策，故意损毁居民身份证、户口簿等国家法定证件以及污损人民币的", "故意损毁、破坏公私财物的", "出版、印刷、发行、销售、制作、下载、存储、复制、查阅、摘抄、持有含极端化内容的文章、出版物、音视频的", "蓄意干涉或破坏计划生育政策实施的", "其他极端化言论和行为"]⟩
theorem rule_5d58f533b518_9 (e : Evidence) :
    confirmed check_5d58f533b518_9 e = true ↔ e.sameCase = true ∧ e.common check_5d58f533b518_9.head = .yes ∧
      (∃ s ∈ check_5d58f533b518_9.items, matched check_5d58f533b518_9 e s = true) ∧
      (requiresAll check_5d58f533b518_9.mode = true → ∀ s ∈ check_5d58f533b518_9.items, accounted check_5d58f533b518_9 e s = true) :=
  confirmed_iff check_5d58f533b518_9 e
set_option maxRecDepth 4096 in
example : tests check_5d58f533b518_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第八条（节选）　选举委员会履行以下职责：（一）负责有关法律和本实施细则的执行，解答选举工作的有关咨询和问题；（二）制定选举工作计划，培训选举工作人员，部署和检查指导选举工作；（三）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；（四）印制选民证、选民登记表、选票，编写选举宣传材料；（五）进行选民登记，审查选民资格，公布选民名单，受理对于选民名单不同意见的申诉，并作出决定；（六）确定并公布选举日期；（七）了解核实并组织介绍代表候选人的情况，根据较多数选民的意见，确定和公布正式代表候选人名单；（八）根据各选区公布的选民状况，按照方便选民投票的原则设立投票站，决定是否召开选举大会或者使用流动票箱；（九）主持或者委派人员主持选区的选举，监督选举投票；（十）确定选举结果是否有效，公布当选代表名单；（十一）编制选举经费预算和决算，负责选举经费的管理和使用；（十二）对破坏选举的行为或者收到对破坏选举行为的举报，依法进行处理；（十三）法律规定的其他职责。
职责清单中适用项目的记录
-/
def check_2661f2031802_8 : Rule :=
  ⟨"选举委员会履行以下职责：", .role, ["负责有关法律和本实施细则的执行，解答选举工作的有关咨询和问题", "制定选举工作计划，培训选举工作人员，部署和检查指导选举工作", "划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额", "印制选民证、选民登记表、选票，编写选举宣传材料", "进行选民登记，审查选民资格，公布选民名单，受理对于选民名单不同意见的申诉，并作出决定", "确定并公布选举日期", "了解核实并组织介绍代表候选人的情况，根据较多数选民的意见，确定和公布正式代表候选人名单", "根据各选区公布的选民状况，按照方便选民投票的原则设立投票站，决定是否召开选举大会或者使用流动票箱", "主持或者委派人员主持选区的选举，监督选举投票", "确定选举结果是否有效，公布当选代表名单", "编制选举经费预算和决算，负责选举经费的管理和使用", "对破坏选举的行为或者收到对破坏选举行为的举报，依法进行处理", "法律规定的其他职责"]⟩
theorem rule_2661f2031802_8 (e : Evidence) :
    confirmed check_2661f2031802_8 e = true ↔ e.sameCase = true ∧ e.common check_2661f2031802_8.head = .yes ∧
      (∃ s ∈ check_2661f2031802_8.items, matched check_2661f2031802_8 e s = true) ∧
      (requiresAll check_2661f2031802_8.mode = true → ∀ s ∈ check_2661f2031802_8.items, accounted check_2661f2031802_8 e s = true) :=
  confirmed_iff check_2661f2031802_8 e
set_option maxRecDepth 4096 in
example : tests check_2661f2031802_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第八条（节选）　国民经济和社会发展总体规划包括以下内容：（一）上一规划期的执行情况，下一规划期的发展环境和条件；（二）指导思想、发展战略、发展目标及其指标体系；（三）主要任务、发展重点和相关政策；（四）规划实施的保障措施。
列举事项的分项归属
-/
def check_5d7268523e8a_8 : Rule :=
  ⟨"国民经济和社会发展总体规划包括以下内容：", .candidate, ["上一规划期的执行情况，下一规划期的发展环境和条件", "指导思想、发展战略、发展目标及其指标体系", "主要任务、发展重点和相关政策", "规划实施的保障措施"]⟩
theorem rule_5d7268523e8a_8 (e : Evidence) :
    confirmed check_5d7268523e8a_8 e = true ↔ e.sameCase = true ∧ e.common check_5d7268523e8a_8.head = .yes ∧
      (∃ s ∈ check_5d7268523e8a_8.items, matched check_5d7268523e8a_8 e s = true) ∧
      (requiresAll check_5d7268523e8a_8.mode = true → ∀ s ∈ check_5d7268523e8a_8.items, accounted check_5d7268523e8a_8 e s = true) :=
  confirmed_iff check_5d7268523e8a_8 e
set_option maxRecDepth 4096 in
example : tests check_5d7268523e8a_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十一条（节选）　下列地区可以编制区域规划：（一）国民经济和社会发展总体规划确定的重点开发区域或者保护区域；（二）对区域发展总体战略或者布局有重要影响的地区；（三）经济和社会发展联系紧密的城镇密集地区；（四）以中心城市为依托的经济圈、经济带；（五）自治区人民政府确定的其他地区。
列举事项的分项归属
-/
def check_5d7268523e8a_11 : Rule :=
  ⟨"下列地区可以编制区域规划：", .candidate, ["国民经济和社会发展总体规划确定的重点开发区域或者保护区域", "对区域发展总体战略或者布局有重要影响的地区", "经济和社会发展联系紧密的城镇密集地区", "以中心城市为依托的经济圈、经济带", "自治区人民政府确定的其他地区"]⟩
theorem rule_5d7268523e8a_11 (e : Evidence) :
    confirmed check_5d7268523e8a_11 e = true ↔ e.sameCase = true ∧ e.common check_5d7268523e8a_11.head = .yes ∧
      (∃ s ∈ check_5d7268523e8a_11.items, matched check_5d7268523e8a_11 e s = true) ∧
      (requiresAll check_5d7268523e8a_11.mode = true → ∀ s ∈ check_5d7268523e8a_11.items, accounted check_5d7268523e8a_11 e s = true) :=
  confirmed_iff check_5d7268523e8a_11 e
set_option maxRecDepth 4096 in
example : tests check_5d7268523e8a_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十二条（节选）　国民经济和社会发展年度计划包括以下内容：（一）上年度计划执行情况和本年度计划目标；（二）本年度国民经济和社会发展的主要任务和政策措施；（三）与本年度计划相配套的专项计划；（四）其他需要安排的重大事项。
列举事项的分项归属
-/
def check_5d7268523e8a_12 : Rule :=
  ⟨"国民经济和社会发展年度计划包括以下内容：", .candidate, ["上年度计划执行情况和本年度计划目标", "本年度国民经济和社会发展的主要任务和政策措施", "与本年度计划相配套的专项计划", "其他需要安排的重大事项"]⟩
theorem rule_5d7268523e8a_12 (e : Evidence) :
    confirmed check_5d7268523e8a_12 e = true ↔ e.sameCase = true ∧ e.common check_5d7268523e8a_12.head = .yes ∧
      (∃ s ∈ check_5d7268523e8a_12.items, matched check_5d7268523e8a_12 e s = true) ∧
      (requiresAll check_5d7268523e8a_12.mode = true → ∀ s ∈ check_5d7268523e8a_12.items, accounted check_5d7268523e8a_12 e s = true) :=
  confirmed_iff check_5d7268523e8a_12 e
set_option maxRecDepth 4096 in
example : tests check_5d7268523e8a_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十七条（节选）　列入编制目录的重点专项规划应当符合下列条件：（一）国民经济和社会发展总体规划确定的重大战略任务和重大工程；（二）关系国民经济和社会发展全局的重要领域和薄弱环节；（三）需要国家、自治区审批或者核准的重大项目以及申请国家和自治区投资且数额较大的领域；（四）涉及重大产业布局、行业发展或者重要资源开发的领域。
逐项要求的履行记录
-/
def check_5d7268523e8a_17 : Rule :=
  ⟨"列入编制目录的重点专项规划应当符合下列条件：", .duty, ["国民经济和社会发展总体规划确定的重大战略任务和重大工程", "关系国民经济和社会发展全局的重要领域和薄弱环节", "需要国家、自治区审批或者核准的重大项目以及申请国家和自治区投资且数额较大的领域", "涉及重大产业布局、行业发展或者重要资源开发的领域"]⟩
theorem rule_5d7268523e8a_17 (e : Evidence) :
    confirmed check_5d7268523e8a_17 e = true ↔ e.sameCase = true ∧ e.common check_5d7268523e8a_17.head = .yes ∧
      (∃ s ∈ check_5d7268523e8a_17.items, matched check_5d7268523e8a_17 e s = true) ∧
      (requiresAll check_5d7268523e8a_17.mode = true → ∀ s ∈ check_5d7268523e8a_17.items, accounted check_5d7268523e8a_17 e s = true) :=
  confirmed_iff check_5d7268523e8a_17 e
set_option maxRecDepth 4096 in
example : tests check_5d7268523e8a_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十六条（节选）　有下列情形之一的，发展规划可以调整或者修订：（一）上一级发展规划调整或者修订的；（二）经过中期评估需要调整或者修订的；（三）国家和自治区发展战略、发展布局进行重大调整的；（四）经济社会情况发生重大变化的；（五）法律、行政法规规定的其他情形。
择一事由的触发
-/
def check_5d7268523e8a_36 : Rule :=
  ⟨"有下列情形之一的，发展规划可以调整或者修订：", .reason, ["上一级发展规划调整或者修订的", "经过中期评估需要调整或者修订的", "国家和自治区发展战略、发展布局进行重大调整的", "经济社会情况发生重大变化的", "法律、行政法规规定的其他情形"]⟩
theorem rule_5d7268523e8a_36 (e : Evidence) :
    confirmed check_5d7268523e8a_36 e = true ↔ e.sameCase = true ∧ e.common check_5d7268523e8a_36.head = .yes ∧
      (∃ s ∈ check_5d7268523e8a_36.items, matched check_5d7268523e8a_36 e s = true) ∧
      (requiresAll check_5d7268523e8a_36.mode = true → ∀ s ∈ check_5d7268523e8a_36.items, accounted check_5d7268523e8a_36 e s = true) :=
  confirmed_iff check_5d7268523e8a_36 e
set_option maxRecDepth 4096 in
example : tests check_5d7268523e8a_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十六条（节选）　司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门依法办理注销登记并向社会公告：（一）依法申请终止司法鉴定活动；（二）自愿解散、停业；（三）登记事项发生变化，不符合设立条件；（四）司法鉴定许可证有效期届满未申请延续登记，或者未通过延续审核；（五）被依法撤销登记；（六）法律、法规、规章规定的其他情形。
择一事由的触发
-/
def check_4a59f2d6ac94_26 : Rule :=
  ⟨"司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门依法办理注销登记并向社会公告：", .reason, ["依法申请终止司法鉴定活动", "自愿解散、停业", "登记事项发生变化，不符合设立条件", "司法鉴定许可证有效期届满未申请延续登记，或者未通过延续审核", "被依法撤销登记", "法律、法规、规章规定的其他情形"]⟩
theorem rule_4a59f2d6ac94_26 (e : Evidence) :
    confirmed check_4a59f2d6ac94_26 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_26.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_26.items, matched check_4a59f2d6ac94_26 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_26.mode = true → ∀ s ∈ check_4a59f2d6ac94_26.items, accounted check_4a59f2d6ac94_26 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_26 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十六条（节选）　司法鉴定人有下列情形之一的，应当回避：（一）是案件当事人或者当事人近亲属；（二）本人或者其近亲属与诉讼当事人、鉴定事项涉及的案件有利害关系；（三）曾参加过同一鉴定事项鉴定的，或者曾作为专家提供过咨询意见；（四）曾被聘为有专门知识的人或者专家辅助人参与过同一鉴定事项法庭质证；（五）法律、法规、规章规定应当回避的其他情形。
择一事由的触发
-/
def check_4a59f2d6ac94_36 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，应当回避：", .reason, ["是案件当事人或者当事人近亲属", "本人或者其近亲属与诉讼当事人、鉴定事项涉及的案件有利害关系", "曾参加过同一鉴定事项鉴定的，或者曾作为专家提供过咨询意见", "曾被聘为有专门知识的人或者专家辅助人参与过同一鉴定事项法庭质证", "法律、法规、规章规定应当回避的其他情形"]⟩
theorem rule_4a59f2d6ac94_36 (e : Evidence) :
    confirmed check_4a59f2d6ac94_36 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_36.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_36.items, matched check_4a59f2d6ac94_36 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_36.mode = true → ∀ s ∈ check_4a59f2d6ac94_36.items, accounted check_4a59f2d6ac94_36 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_36 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十二条（节选）　有下列情形之一的，司法鉴定机构可以终止鉴定：（一）发现有本条例第三十五条第二项至第九项规定情形；（二）鉴定材料发生耗损，委托人不能补充提供；（三）委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行；（四）委托人主动撤销鉴定委托或者委托人、诉讼当事人拒绝支付鉴定费用；（五）因不可抗力致使鉴定无法继续进行；（六）法律、法规、规章规定的其他情形。
择一事由的触发
-/
def check_4a59f2d6ac94_42 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构可以终止鉴定：", .reason, ["发现有本条例第三十五条第二项至第九项规定情形", "鉴定材料发生耗损，委托人不能补充提供", "委托人拒不履行司法鉴定委托书规定的义务、被鉴定人拒不配合或者鉴定活动受到严重干扰，致使鉴定无法继续进行", "委托人主动撤销鉴定委托或者委托人、诉讼当事人拒绝支付鉴定费用", "因不可抗力致使鉴定无法继续进行", "法律、法规、规章规定的其他情形"]⟩
theorem rule_4a59f2d6ac94_42 (e : Evidence) :
    confirmed check_4a59f2d6ac94_42 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_42.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_42.items, matched check_4a59f2d6ac94_42 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_42.mode = true → ∀ s ∈ check_4a59f2d6ac94_42.items, accounted check_4a59f2d6ac94_42 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_42 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十三条（节选）　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：（一）原委托鉴定事项有遗漏；（二）委托人就原委托鉴定事项提供新的鉴定材料；（三）其他需要补充鉴定的情形。
择一事由的触发
-/
def check_4a59f2d6ac94_43 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：", .reason, ["原委托鉴定事项有遗漏", "委托人就原委托鉴定事项提供新的鉴定材料", "其他需要补充鉴定的情形"]⟩
theorem rule_4a59f2d6ac94_43 (e : Evidence) :
    confirmed check_4a59f2d6ac94_43 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_43.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_43.items, matched check_4a59f2d6ac94_43 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_43.mode = true → ∀ s ∈ check_4a59f2d6ac94_43.items, accounted check_4a59f2d6ac94_43 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_43 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十六条（节选）　司法鉴定意见书出具后，发现有下列情形之一的，司法鉴定机构可以进行补正：（一）图像、谱图、表格不清晰；（二）签名、盖章或者编号不符合制作要求；（三）文字表达有瑕疵或者错别字，但是不影响司法鉴定意见。
择一事由的触发
-/
def check_4a59f2d6ac94_46 : Rule :=
  ⟨"司法鉴定意见书出具后，发现有下列情形之一的，司法鉴定机构可以进行补正：", .reason, ["图像、谱图、表格不清晰", "签名、盖章或者编号不符合制作要求", "文字表达有瑕疵或者错别字，但是不影响司法鉴定意见"]⟩
theorem rule_4a59f2d6ac94_46 (e : Evidence) :
    confirmed check_4a59f2d6ac94_46 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_46.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_46.items, matched check_4a59f2d6ac94_46 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_46.mode = true → ∀ s ∈ check_4a59f2d6ac94_46.items, accounted check_4a59f2d6ac94_46 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_46 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十七条（节选）　有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：（一）原司法鉴定人不具有从事委托鉴定事项执业资格；（二）原司法鉴定机构超出登记的业务范围组织鉴定；（三）原司法鉴定人应当回避没有回避；（四）办案机关认为需要重新鉴定；（五）法律、法规、规章规定的其他情形。
择一事由的触发
-/
def check_4a59f2d6ac94_47 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构可以接受办案机关委托进行重新鉴定：", .reason, ["原司法鉴定人不具有从事委托鉴定事项执业资格", "原司法鉴定机构超出登记的业务范围组织鉴定", "原司法鉴定人应当回避没有回避", "办案机关认为需要重新鉴定", "法律、法规、规章规定的其他情形"]⟩
theorem rule_4a59f2d6ac94_47 (e : Evidence) :
    confirmed check_4a59f2d6ac94_47 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_47.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_47.items, matched check_4a59f2d6ac94_47 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_47.mode = true → ∀ s ∈ check_4a59f2d6ac94_47.items, accounted check_4a59f2d6ac94_47 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_47 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十三条（节选）　自治区，州、市（地）人民政府（行政公署）司法行政部门应当建立健全司法鉴定监督、检查制度，采取随机抽取检查对象、随机选派检查人员等方式，依法对司法鉴定机构和司法鉴定人的下列事项进行监督、检查，并向社会公开检查结果：（一）遵守司法鉴定法律、法规和规章的情况；（二）制定和执行司法鉴定管理制度的情况；（三）遵守司法鉴定程序和执行相关技术标准、技术规范的情况；（四）遵守司法鉴定职业道德和职业纪律的情况；（五）执行鉴定收费项目和收费标准情况；（六）内部管理和投诉受理查处情况；（七）法律、法规、规章规定的其他事项。
列举事项的分项归属
-/
def check_4a59f2d6ac94_53 : Rule :=
  ⟨"自治区，州、市（地）人民政府（行政公署）司法行政部门应当建立健全司法鉴定监督、检查制度，采取随机抽取检查对象、随机选派检查人员等方式，依法对司法鉴定机构和司法鉴定人的下列事项进行监督、检查，并向社会公开检查结果：", .candidate, ["遵守司法鉴定法律、法规和规章的情况", "制定和执行司法鉴定管理制度的情况", "遵守司法鉴定程序和执行相关技术标准、技术规范的情况", "遵守司法鉴定职业道德和职业纪律的情况", "执行鉴定收费项目和收费标准情况", "内部管理和投诉受理查处情况", "法律、法规、规章规定的其他事项"]⟩
theorem rule_4a59f2d6ac94_53 (e : Evidence) :
    confirmed check_4a59f2d6ac94_53 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_53.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_53.items, matched check_4a59f2d6ac94_53 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_53.mode = true → ∀ s ∈ check_4a59f2d6ac94_53.items, accounted check_4a59f2d6ac94_53 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_53 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）自治区、设区的市、自治州人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的行政规范性文件；（三）县级以上监察委员会制定的监察规范性文件；（四）各级人民法院、人民检察院制定的司法规范性文件；（五）其他应当报送备案的规范性文件。
列举事项的分项归属
-/
def check_b10fe4d451d5_10 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案：", .candidate, ["自治区、设区的市、自治州人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的行政规范性文件", "县级以上监察委员会制定的监察规范性文件", "各级人民法院、人民检察院制定的司法规范性文件", "其他应当报送备案的规范性文件"]⟩
theorem rule_b10fe4d451d5_10 (e : Evidence) :
    confirmed check_b10fe4d451d5_10 e = true ↔ e.sameCase = true ∧ e.common check_b10fe4d451d5_10.head = .yes ∧
      (∃ s ∈ check_b10fe4d451d5_10.items, matched check_b10fe4d451d5_10 e s = true) ∧
      (requiresAll check_b10fe4d451d5_10.mode = true → ∀ s ∈ check_b10fe4d451d5_10.items, accounted check_b10fe4d451d5_10 e s = true) :=
  confirmed_iff check_b10fe4d451d5_10 e
set_option maxRecDepth 4096 in
example : tests check_b10fe4d451d5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十一条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）设区的市、自治州人民政府制定的规章；（二）各级人民代表大会及其常务委员会作出的决议、决定等规范性文件；（三）其他应当报送备案的规范性文件。
列举事项的分项归属
-/
def check_b10fe4d451d5_11 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案：", .candidate, ["设区的市、自治州人民政府制定的规章", "各级人民代表大会及其常务委员会作出的决议、决定等规范性文件", "其他应当报送备案的规范性文件"]⟩
theorem rule_b10fe4d451d5_11 (e : Evidence) :
    confirmed check_b10fe4d451d5_11 e = true ↔ e.sameCase = true ∧ e.common check_b10fe4d451d5_11.head = .yes ∧
      (∃ s ∈ check_b10fe4d451d5_11.items, matched check_b10fe4d451d5_11 e s = true) ∧
      (requiresAll check_b10fe4d451d5_11.mode = true → ∀ s ∈ check_b10fe4d451d5_11.items, accounted check_b10fe4d451d5_11 e s = true) :=
  confirmed_iff check_b10fe4d451d5_11 e
set_option maxRecDepth 4096 in
example : tests check_b10fe4d451d5_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十三条（节选）　报送备案的规范性文件材料包括下列内容：（一）备案报告；（二）规范性文件文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明；（三）其他有关资料。
列举事项的分项归属
-/
def check_b10fe4d451d5_13 : Rule :=
  ⟨"报送备案的规范性文件材料包括下列内容：", .candidate, ["备案报告", "规范性文件文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明", "其他有关资料"]⟩
theorem rule_b10fe4d451d5_13 (e : Evidence) :
    confirmed check_b10fe4d451d5_13 e = true ↔ e.sameCase = true ∧ e.common check_b10fe4d451d5_13.head = .yes ∧
      (∃ s ∈ check_b10fe4d451d5_13.items, matched check_b10fe4d451d5_13 e s = true) ∧
      (requiresAll check_b10fe4d451d5_13.mode = true → ∀ s ∈ check_b10fe4d451d5_13.items, accounted check_b10fe4d451d5_13 e s = true) :=
  confirmed_iff check_b10fe4d451d5_13 e
set_option maxRecDepth 4096 in
example : tests check_b10fe4d451d5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十八条（节选）　有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：（一）涉及党中央决策部署、国家重大改革和政策调整；（二）涉及重要法律、法规实施；（三）涉及自治区党委贯彻党中央决策部署安排；（四）涉及人民群众切身利益和社会普遍关注的重大问题；（五）上级人大常委会要求开展的专项审查；（六）发现特定领域或者相关类别的规范性文件存在共性问题；（七）其他需要进行专项审查的情形。
择一事由的触发
-/
def check_b10fe4d451d5_18 : Rule :=
  ⟨"有下列情形之一的，人大常委会可以对相关规范性文件进行专项审查：", .reason, ["涉及党中央决策部署、国家重大改革和政策调整", "涉及重要法律、法规实施", "涉及自治区党委贯彻党中央决策部署安排", "涉及人民群众切身利益和社会普遍关注的重大问题", "上级人大常委会要求开展的专项审查", "发现特定领域或者相关类别的规范性文件存在共性问题", "其他需要进行专项审查的情形"]⟩
theorem rule_b10fe4d451d5_18 (e : Evidence) :
    confirmed check_b10fe4d451d5_18 e = true ↔ e.sameCase = true ∧ e.common check_b10fe4d451d5_18.head = .yes ∧
      (∃ s ∈ check_b10fe4d451d5_18.items, matched check_b10fe4d451d5_18 e s = true) ∧
      (requiresAll check_b10fe4d451d5_18.mode = true → ∀ s ∈ check_b10fe4d451d5_18.items, accounted check_b10fe4d451d5_18 e s = true) :=
  confirmed_iff check_b10fe4d451d5_18 e
set_option maxRecDepth 4096 in
example : tests check_b10fe4d451d5_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第十五条（节选）　交河故城遗址保护范围内禁止下列活动：（一）放牧、耕种、取土等危害文物安全；（二）非法采集地表文物；（三）在文物建筑物、构筑物或者保护设施上涂污、刻划、攀登、张贴；（四）在未开放的区域进行参观旅游；（五）在禁止拍摄的区域或者对禁止拍照的文物进行拍照、拍摄。
列举禁令的行为命中
-/
def check_06d78f834f30_15 : Rule :=
  ⟨"交河故城遗址保护范围内禁止下列活动：", .prohibited, ["放牧、耕种、取土等危害文物安全", "非法采集地表文物", "在文物建筑物、构筑物或者保护设施上涂污、刻划、攀登、张贴", "在未开放的区域进行参观旅游", "在禁止拍摄的区域或者对禁止拍照的文物进行拍照、拍摄"]⟩
theorem rule_06d78f834f30_15 (e : Evidence) :
    confirmed check_06d78f834f30_15 e = true ↔ e.sameCase = true ∧ e.common check_06d78f834f30_15.head = .yes ∧
      (∃ s ∈ check_06d78f834f30_15.items, matched check_06d78f834f30_15 e s = true) ∧
      (requiresAll check_06d78f834f30_15.mode = true → ∀ s ∈ check_06d78f834f30_15.items, accounted check_06d78f834f30_15 e s = true) :=
  confirmed_iff check_06d78f834f30_15 e
set_option maxRecDepth 4096 in
example : tests check_06d78f834f30_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十条（节选）　开办市场应当具备下列条件：（一）符合城镇建设规划和市场布局规划；（二）具有与开办市场的规模相适应的资金、场地、设施；（三）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_d1a373923578_10 : Rule :=
  ⟨"开办市场应当具备下列条件：", .duty, ["符合城镇建设规划和市场布局规划", "具有与开办市场的规模相适应的资金、场地、设施", "法律、法规规定的其他条件"]⟩
theorem rule_d1a373923578_10 (e : Evidence) :
    confirmed check_d1a373923578_10 e = true ↔ e.sameCase = true ∧ e.common check_d1a373923578_10.head = .yes ∧
      (∃ s ∈ check_d1a373923578_10.items, matched check_d1a373923578_10 e s = true) ∧
      (requiresAll check_d1a373923578_10.mode = true → ∀ s ∈ check_d1a373923578_10.items, accounted check_d1a373923578_10 e s = true) :=
  confirmed_iff check_d1a373923578_10 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十六条（节选）　市场开办者依法享有以下权利：（一）依法自主经营；（二）按照与经营者的约定收取场地、设施租金和其他相关服务费用；（三）拒绝法律、法规和自治区人民政府规定之外的收费和各种形式的摊派；（四）法律、法规赋予的其他权利。
列举事项的分项归属
-/
def check_d1a373923578_16 : Rule :=
  ⟨"市场开办者依法享有以下权利：", .candidate, ["依法自主经营", "按照与经营者的约定收取场地、设施租金和其他相关服务费用", "拒绝法律、法规和自治区人民政府规定之外的收费和各种形式的摊派", "法律、法规赋予的其他权利"]⟩
theorem rule_d1a373923578_16 (e : Evidence) :
    confirmed check_d1a373923578_16 e = true ↔ e.sameCase = true ∧ e.common check_d1a373923578_16.head = .yes ∧
      (∃ s ∈ check_d1a373923578_16.items, matched check_d1a373923578_16 e s = true) ∧
      (requiresAll check_d1a373923578_16.mode = true → ∀ s ∈ check_d1a373923578_16.items, accounted check_d1a373923578_16 e s = true) :=
  confirmed_iff check_d1a373923578_16 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十三条（节选）　经营者有权自主决定入场经营，并享有下列权利：（一）提出开业、变更、停业、歇业申请；（二）在核准的经营方式、经营范围内依法自主经营；（三）依法自主决定商品价格和服务收费标准；（四）对核准的市场名称享有与市场开办者约定的使用权；（五）拒绝法律、法规和自治区人民政府规定之外的收费和各种形式的摊派；（六）法律、法规赋予的其他权利。
列举事项的分项归属
-/
def check_d1a373923578_23 : Rule :=
  ⟨"经营者有权自主决定入场经营，并享有下列权利：", .candidate, ["提出开业、变更、停业、歇业申请", "在核准的经营方式、经营范围内依法自主经营", "依法自主决定商品价格和服务收费标准", "对核准的市场名称享有与市场开办者约定的使用权", "拒绝法律、法规和自治区人民政府规定之外的收费和各种形式的摊派", "法律、法规赋予的其他权利"]⟩
theorem rule_d1a373923578_23 (e : Evidence) :
    confirmed check_d1a373923578_23 e = true ↔ e.sameCase = true ∧ e.common check_d1a373923578_23.head = .yes ∧
      (∃ s ∈ check_d1a373923578_23.items, matched check_d1a373923578_23 e s = true) ∧
      (requiresAll check_d1a373923578_23.mode = true → ∀ s ∈ check_d1a373923578_23.items, accounted check_d1a373923578_23 e s = true) :=
  confirmed_iff check_d1a373923578_23 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十一条（节选）　商品交易市场禁止下列行为：（一）掺杂、掺假，以假充真，以次充好；（二）欺行霸市、强买强卖、迫使他人接受不平等或者不合法的交易条件；（三）哄抬物价或者串通操纵商品价格；（四）使用不规范、不合格的计量器具销售商品或者销售商品数量不足；（五）使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客；（六）以虚假广告等欺诈方式销售商品；（七）法律、法规规定禁止的其他行为。
列举禁令的行为命中
-/
def check_d1a373923578_31 : Rule :=
  ⟨"商品交易市场禁止下列行为：", .prohibited, ["掺杂、掺假，以假充真，以次充好", "欺行霸市、强买强卖、迫使他人接受不平等或者不合法的交易条件", "哄抬物价或者串通操纵商品价格", "使用不规范、不合格的计量器具销售商品或者销售商品数量不足", "使用高音广播喇叭或者采用其他发出高噪声的方法招揽顾客", "以虚假广告等欺诈方式销售商品", "法律、法规规定禁止的其他行为"]⟩
theorem rule_d1a373923578_31 (e : Evidence) :
    confirmed check_d1a373923578_31 e = true ↔ e.sameCase = true ∧ e.common check_d1a373923578_31.head = .yes ∧
      (∃ s ∈ check_d1a373923578_31.items, matched check_d1a373923578_31 e s = true) ∧
      (requiresAll check_d1a373923578_31.mode = true → ∀ s ∈ check_d1a373923578_31.items, accounted check_d1a373923578_31 e s = true) :=
  confirmed_iff check_d1a373923578_31 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十三条（节选）　工商行政管理部门对商品交易市场监督管理履行下列职责：（一）宣传贯彻有关市场管理的法律、法规；（二）监督市场开办者和市场服务管理机构建立市场管理和市场统计制度，并指导实施；（三）受理消费者投诉，规范市场交易活动，依法查处违法经营行为；（四）依法对合同实施监督，应争议双方要求调解市场内的经济纠纷；（五）组织开展创建文明市场活动；（六）履行对市场开办者、经营者实施监督管理的其他职责。
职责清单中适用项目的记录
-/
def check_d1a373923578_33 : Rule :=
  ⟨"工商行政管理部门对商品交易市场监督管理履行下列职责：", .role, ["宣传贯彻有关市场管理的法律、法规", "监督市场开办者和市场服务管理机构建立市场管理和市场统计制度，并指导实施", "受理消费者投诉，规范市场交易活动，依法查处违法经营行为", "依法对合同实施监督，应争议双方要求调解市场内的经济纠纷", "组织开展创建文明市场活动", "履行对市场开办者、经营者实施监督管理的其他职责"]⟩
theorem rule_d1a373923578_33 (e : Evidence) :
    confirmed check_d1a373923578_33 e = true ↔ e.sameCase = true ∧ e.common check_d1a373923578_33.head = .yes ∧
      (∃ s ∈ check_d1a373923578_33.items, matched check_d1a373923578_33 e s = true) ∧
      (requiresAll check_d1a373923578_33.mode = true → ∀ s ∈ check_d1a373923578_33.items, accounted check_d1a373923578_33 e s = true) :=
  confirmed_iff check_d1a373923578_33 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_33 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第九条（节选）　喀什古城保护规划应当包括下列内容：（一）保护原则、保护内容和保护范围；（二）保护措施、开发强度和建设控制要求；（三）传统格局和历史风貌保护要求；（四）核心保护范围和建设控制地带；（五）保护规划实施方案。
逐项要求的履行记录
-/
def check_57cd084872b5_9 : Rule :=
  ⟨"喀什古城保护规划应当包括下列内容：", .duty, ["保护原则、保护内容和保护范围", "保护措施、开发强度和建设控制要求", "传统格局和历史风貌保护要求", "核心保护范围和建设控制地带", "保护规划实施方案"]⟩
theorem rule_57cd084872b5_9 (e : Evidence) :
    confirmed check_57cd084872b5_9 e = true ↔ e.sameCase = true ∧ e.common check_57cd084872b5_9.head = .yes ∧
      (∃ s ∈ check_57cd084872b5_9.items, matched check_57cd084872b5_9 e s = true) ∧
      (requiresAll check_57cd084872b5_9.mode = true → ∀ s ∈ check_57cd084872b5_9.items, accounted check_57cd084872b5_9 e s = true) :=
  confirmed_iff check_57cd084872b5_9 e
set_option maxRecDepth 4096 in
example : tests check_57cd084872b5_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十条（节选）　喀什古城保护对象包括：（一）古城整体历史风貌、传统格局和空间尺度以及与其相互依存的自然、人文景观和生态环境；（二）不可移动文物、历史建筑和古树名木；（三）传统街巷、传统院落、传统民居、传统作坊、传统店铺的建筑高度、立面形式、院落布局、空间结构、建筑造型、古道特色、老墙风貌；（四）与重大历史事件、重要历史人物有关的重要史迹、实物、代表性建筑；（五）传统手工艺、传统技艺、传统民俗、传统礼仪节庆等非物质文化遗产；（六）其他需要保护的对象。
列举事项的分项归属
-/
def check_57cd084872b5_10 : Rule :=
  ⟨"喀什古城保护对象包括：", .candidate, ["古城整体历史风貌、传统格局和空间尺度以及与其相互依存的自然、人文景观和生态环境", "不可移动文物、历史建筑和古树名木", "传统街巷、传统院落、传统民居、传统作坊、传统店铺的建筑高度、立面形式、院落布局、空间结构、建筑造型、古道特色、老墙风貌", "与重大历史事件、重要历史人物有关的重要史迹、实物、代表性建筑", "传统手工艺、传统技艺、传统民俗、传统礼仪节庆等非物质文化遗产", "其他需要保护的对象"]⟩
theorem rule_57cd084872b5_10 (e : Evidence) :
    confirmed check_57cd084872b5_10 e = true ↔ e.sameCase = true ∧ e.common check_57cd084872b5_10.head = .yes ∧
      (∃ s ∈ check_57cd084872b5_10.items, matched check_57cd084872b5_10 e s = true) ∧
      (requiresAll check_57cd084872b5_10.mode = true → ∀ s ∈ check_57cd084872b5_10.items, accounted check_57cd084872b5_10 e s = true) :=
  confirmed_iff check_57cd084872b5_10 e
set_option maxRecDepth 4096 in
example : tests check_57cd084872b5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十五条（节选）　鼓励公民、法人和其他组织合理利用喀什古城资源，从事下列有利于喀什古城保护的活动：（一）发展以商、学、研、养、闲为特色的旅游新业态；（二）组织文艺活动、旅游演艺、民俗和旅游节事；（三）发展传统特色产业和现代文化创意产业；（四）研发、收藏、展示、交易民间工艺品；（五）经营主题酒店、民俗客栈、特色餐饮；（六）其他有利于喀什古城保护和历史文化传承、传播的活动。
列举事项的分项归属
-/
def check_57cd084872b5_25 : Rule :=
  ⟨"鼓励公民、法人和其他组织合理利用喀什古城资源，从事下列有利于喀什古城保护的活动：", .candidate, ["发展以商、学、研、养、闲为特色的旅游新业态", "组织文艺活动、旅游演艺、民俗和旅游节事", "发展传统特色产业和现代文化创意产业", "研发、收藏、展示、交易民间工艺品", "经营主题酒店、民俗客栈、特色餐饮", "其他有利于喀什古城保护和历史文化传承、传播的活动"]⟩
theorem rule_57cd084872b5_25 (e : Evidence) :
    confirmed check_57cd084872b5_25 e = true ↔ e.sameCase = true ∧ e.common check_57cd084872b5_25.head = .yes ∧
      (∃ s ∈ check_57cd084872b5_25.items, matched check_57cd084872b5_25 e s = true) ∧
      (requiresAll check_57cd084872b5_25.mode = true → ∀ s ∈ check_57cd084872b5_25.items, accounted check_57cd084872b5_25 e s = true) :=
  confirmed_iff check_57cd084872b5_25 e
set_option maxRecDepth 4096 in
example : tests check_57cd084872b5_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十一条（节选）　国家建设项目预算或者概算执行情况审计的主要内容：（一）概算批准及调整情况；（二）资金来源、到位和使用情况；（三）成本及其他财务收支情况；（四）设备、材料的采购及管理情况；（五）税、费缴纳情况；（六）勘察、设计、咨询费用的支付情况；（七）施工和工程价款结算情况；（八）法律、法规规定应当审计的其他事项。
列举事项的分项归属
-/
def check_4d7b8990ed61_11 : Rule :=
  ⟨"国家建设项目预算或者概算执行情况审计的主要内容：", .candidate, ["概算批准及调整情况", "资金来源、到位和使用情况", "成本及其他财务收支情况", "设备、材料的采购及管理情况", "税、费缴纳情况", "勘察、设计、咨询费用的支付情况", "施工和工程价款结算情况", "法律、法规规定应当审计的其他事项"]⟩
theorem rule_4d7b8990ed61_11 (e : Evidence) :
    confirmed check_4d7b8990ed61_11 e = true ↔ e.sameCase = true ∧ e.common check_4d7b8990ed61_11.head = .yes ∧
      (∃ s ∈ check_4d7b8990ed61_11.items, matched check_4d7b8990ed61_11 e s = true) ∧
      (requiresAll check_4d7b8990ed61_11.mode = true → ∀ s ∈ check_4d7b8990ed61_11.items, accounted check_4d7b8990ed61_11 e s = true) :=
  confirmed_iff check_4d7b8990ed61_11 e
set_option maxRecDepth 4096 in
example : tests check_4d7b8990ed61_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十二条（节选）　国家建设项目竣工决算审计的主要内容：（一）竣工决算报表和竣工决算说明书情况；（二）建设规模及总投资控制情况；（三）建筑安装工程核算、设备投资核算、待摊投资的列支内容和分摊及其他投资列支的情况；（四）交付使用资产的情况；（五）基建收入的来源、分配、上缴和留成使用的情况；（六）税、费缴纳情况；（七）收尾工程未完工程量和预留投资资金的情况；（八）法律、法规规定应当审计的其他事项。
列举事项的分项归属
-/
def check_4d7b8990ed61_12 : Rule :=
  ⟨"国家建设项目竣工决算审计的主要内容：", .candidate, ["竣工决算报表和竣工决算说明书情况", "建设规模及总投资控制情况", "建筑安装工程核算、设备投资核算、待摊投资的列支内容和分摊及其他投资列支的情况", "交付使用资产的情况", "基建收入的来源、分配、上缴和留成使用的情况", "税、费缴纳情况", "收尾工程未完工程量和预留投资资金的情况", "法律、法规规定应当审计的其他事项"]⟩
theorem rule_4d7b8990ed61_12 (e : Evidence) :
    confirmed check_4d7b8990ed61_12 e = true ↔ e.sameCase = true ∧ e.common check_4d7b8990ed61_12.head = .yes ∧
      (∃ s ∈ check_4d7b8990ed61_12.items, matched check_4d7b8990ed61_12 e s = true) ∧
      (requiresAll check_4d7b8990ed61_12.mode = true → ∀ s ∈ check_4d7b8990ed61_12.items, accounted check_4d7b8990ed61_12 e s = true) :=
  confirmed_iff check_4d7b8990ed61_12 e
set_option maxRecDepth 4096 in
example : tests check_4d7b8990ed61_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十五条（节选）　任何单位和个人不得从事下列行为：（一）破坏或者擅自移动地质遗迹保护区标识、界标；（二）在地质遗迹保护区内或者可能对地质遗迹造成影响的范围内进行采石、取土、开矿、放牧、砍伐；（三）在地质遗迹保护区内修建与地质遗迹保护不相符的工程建设；（四）其他违反地质遗迹管理规定的行为。
列举禁令的行为命中
-/
def check_5338eb723ebe_25 : Rule :=
  ⟨"任何单位和个人不得从事下列行为：", .prohibited, ["破坏或者擅自移动地质遗迹保护区标识、界标", "在地质遗迹保护区内或者可能对地质遗迹造成影响的范围内进行采石、取土、开矿、放牧、砍伐", "在地质遗迹保护区内修建与地质遗迹保护不相符的工程建设", "其他违反地质遗迹管理规定的行为"]⟩
theorem rule_5338eb723ebe_25 (e : Evidence) :
    confirmed check_5338eb723ebe_25 e = true ↔ e.sameCase = true ∧ e.common check_5338eb723ebe_25.head = .yes ∧
      (∃ s ∈ check_5338eb723ebe_25.items, matched check_5338eb723ebe_25 e s = true) ∧
      (requiresAll check_5338eb723ebe_25.mode = true → ∀ s ∈ check_5338eb723ebe_25.items, accounted check_5338eb723ebe_25 e s = true) :=
  confirmed_iff check_5338eb723ebe_25 e
set_option maxRecDepth 4096 in
example : tests check_5338eb723ebe_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第九条（节选）　有下列情形之一的，登记机构可以直接办理房屋权属登记：（一）房产管理部门代管房屋登记；（二）依法确认为无主房屋登记；（三）限制处分登记；（四）法律、法规规定的其他情形。
择一事由的触发
-/
def check_9305dbd0e8f0_9 : Rule :=
  ⟨"有下列情形之一的，登记机构可以直接办理房屋权属登记：", .reason, ["房产管理部门代管房屋登记", "依法确认为无主房屋登记", "限制处分登记", "法律、法规规定的其他情形"]⟩
theorem rule_9305dbd0e8f0_9 (e : Evidence) :
    confirmed check_9305dbd0e8f0_9 e = true ↔ e.sameCase = true ∧ e.common check_9305dbd0e8f0_9.head = .yes ∧
      (∃ s ∈ check_9305dbd0e8f0_9.items, matched check_9305dbd0e8f0_9 e s = true) ∧
      (requiresAll check_9305dbd0e8f0_9.mode = true → ∀ s ∈ check_9305dbd0e8f0_9.items, accounted check_9305dbd0e8f0_9 e s = true) :=
  confirmed_iff check_9305dbd0e8f0_9 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十一条（节选）　登记机构受理登记申请后，应当出具书面接受凭证，并履行下列职责：（一）查验登记要件、核实登记事项，留存原件或者制留复印件；（二）就有关登记事项进行询问或者发布公告；（三）将确认的房屋权属状况记载于房屋权属登记簿，发放房屋权属证书或者出具登记证明。
职责清单中适用项目的记录
-/
def check_9305dbd0e8f0_11 : Rule :=
  ⟨"登记机构受理登记申请后，应当出具书面接受凭证，并履行下列职责：", .role, ["查验登记要件、核实登记事项，留存原件或者制留复印件", "就有关登记事项进行询问或者发布公告", "将确认的房屋权属状况记载于房屋权属登记簿，发放房屋权属证书或者出具登记证明"]⟩
theorem rule_9305dbd0e8f0_11 (e : Evidence) :
    confirmed check_9305dbd0e8f0_11 e = true ↔ e.sameCase = true ∧ e.common check_9305dbd0e8f0_11.head = .yes ∧
      (∃ s ∈ check_9305dbd0e8f0_11.items, matched check_9305dbd0e8f0_11 e s = true) ∧
      (requiresAll check_9305dbd0e8f0_11.mode = true → ∀ s ∈ check_9305dbd0e8f0_11.items, accounted check_9305dbd0e8f0_11 e s = true) :=
  confirmed_iff check_9305dbd0e8f0_11 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十八条（节选）　登记申请有下列情形之一的，登记机构应当作出暂缓登记的决定：（一）登记方式或者要件不符合规定要求的；（二）公告期内有人提交书面异议申请的；（三）法律、法规规定的其他情形。
择一事由的触发
-/
def check_9305dbd0e8f0_18 : Rule :=
  ⟨"登记申请有下列情形之一的，登记机构应当作出暂缓登记的决定：", .reason, ["登记方式或者要件不符合规定要求的", "公告期内有人提交书面异议申请的", "法律、法规规定的其他情形"]⟩
theorem rule_9305dbd0e8f0_18 (e : Evidence) :
    confirmed check_9305dbd0e8f0_18 e = true ↔ e.sameCase = true ∧ e.common check_9305dbd0e8f0_18.head = .yes ∧
      (∃ s ∈ check_9305dbd0e8f0_18.items, matched check_9305dbd0e8f0_18 e s = true) ∧
      (requiresAll check_9305dbd0e8f0_18.mode = true → ∀ s ∈ check_9305dbd0e8f0_18.items, accounted check_9305dbd0e8f0_18 e s = true) :=
  confirmed_iff check_9305dbd0e8f0_18 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十六条（节选）　房屋权属登记有下列情形之一的，由登记机构出具登记证明：（一）预告登记；（二）在建房屋抵押登记；（三）异议登记；（四）直接登记；（五）法律、法规规定的其他情形。
择一事由的触发
-/
def check_9305dbd0e8f0_26 : Rule :=
  ⟨"房屋权属登记有下列情形之一的，由登记机构出具登记证明：", .reason, ["预告登记", "在建房屋抵押登记", "异议登记", "直接登记", "法律、法规规定的其他情形"]⟩
theorem rule_9305dbd0e8f0_26 (e : Evidence) :
    confirmed check_9305dbd0e8f0_26 e = true ↔ e.sameCase = true ∧ e.common check_9305dbd0e8f0_26.head = .yes ∧
      (∃ s ∈ check_9305dbd0e8f0_26.items, matched check_9305dbd0e8f0_26 e s = true) ∧
      (requiresAll check_9305dbd0e8f0_26.mode = true → ∀ s ∈ check_9305dbd0e8f0_26.items, accounted check_9305dbd0e8f0_26 e s = true) :=
  confirmed_iff check_9305dbd0e8f0_26 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十四条（节选）　有下列情形之一的，房屋权利人应当自事实发生或者法律文件生效之日起30日内，向登记机构申请办理注销登记，并提交原房屋权属证书或者登记证明，以及相关合同、协议和证明文件：（一）房屋灭失的；（二）土地使用年限届满未取得延长使用期限的；（三）他项权终止或者预告登记权利终止的；（四）法律、法规规定的其他情形的。
择一事由的触发
-/
def check_9305dbd0e8f0_44 : Rule :=
  ⟨"有下列情形之一的，房屋权利人应当自事实发生或者法律文件生效之日起30日内，向登记机构申请办理注销登记，并提交原房屋权属证书或者登记证明，以及相关合同、协议和证明文件：", .reason, ["房屋灭失的", "土地使用年限届满未取得延长使用期限的", "他项权终止或者预告登记权利终止的", "法律、法规规定的其他情形的"]⟩
theorem rule_9305dbd0e8f0_44 (e : Evidence) :
    confirmed check_9305dbd0e8f0_44 e = true ↔ e.sameCase = true ∧ e.common check_9305dbd0e8f0_44.head = .yes ∧
      (∃ s ∈ check_9305dbd0e8f0_44.items, matched check_9305dbd0e8f0_44 e s = true) ∧
      (requiresAll check_9305dbd0e8f0_44.mode = true → ∀ s ∈ check_9305dbd0e8f0_44.items, accounted check_9305dbd0e8f0_44 e s = true) :=
  confirmed_iff check_9305dbd0e8f0_44 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十条（节选）　自治区塔里木河流域管理机构（以下简称塔管局）是塔委会的办事机构，同时也是自治区水行政主管部门派出的流域管理机构，受自治区水行政主管部门的行政领导，在流域内履行下列综合治理和水资源统一管理职责：（一）负责管辖范围内的水行政执法、水政监察和水事纠纷调处工作；（二）组织编制塔里木河流域综合规划和专业规划并监督实施；（三）负责塔里木河流域水资源统一管理，统筹协调塔里木河流域用水，实施取用水总量控制；（四）负责塔里木河流域水资源保护工作；（五）负责管辖范围内的河道管理；（六）组织编制塔里木河流域防洪方案；（七）研究提出直管工程的水价以及其他有关收费项目的立项、调整建议方案；（八）负责开展塔里木河流域水利科技、统计和信息化建设工作；（九）承担塔委会、执行委员会和自治区水行政主管部门交办的其他工作。
职责清单中适用项目的记录
-/
def check_8786994bacf9_10 : Rule :=
  ⟨"自治区塔里木河流域管理机构（以下简称塔管局）是塔委会的办事机构，同时也是自治区水行政主管部门派出的流域管理机构，受自治区水行政主管部门的行政领导，在流域内履行下列综合治理和水资源统一管理职责：", .role, ["负责管辖范围内的水行政执法、水政监察和水事纠纷调处工作", "组织编制塔里木河流域综合规划和专业规划并监督实施", "负责塔里木河流域水资源统一管理，统筹协调塔里木河流域用水，实施取用水总量控制", "负责塔里木河流域水资源保护工作", "负责管辖范围内的河道管理", "组织编制塔里木河流域防洪方案", "研究提出直管工程的水价以及其他有关收费项目的立项、调整建议方案", "负责开展塔里木河流域水利科技、统计和信息化建设工作", "承担塔委会、执行委员会和自治区水行政主管部门交办的其他工作"]⟩
theorem rule_8786994bacf9_10 (e : Evidence) :
    confirmed check_8786994bacf9_10 e = true ↔ e.sameCase = true ∧ e.common check_8786994bacf9_10.head = .yes ∧
      (∃ s ∈ check_8786994bacf9_10.items, matched check_8786994bacf9_10 e s = true) ∧
      (requiresAll check_8786994bacf9_10.mode = true → ∀ s ∈ check_8786994bacf9_10.items, accounted check_8786994bacf9_10 e s = true) :=
  confirmed_iff check_8786994bacf9_10 e
set_option maxRecDepth 4096 in
example : tests check_8786994bacf9_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十五条（节选）　有下列情形之一的，自治区人民政府生态环境主管部门应当会同有关部门约谈该地区人民政府（行政公署）的主要负责人：（一）未按时完成大气环境质量改善目标的；（二）超过重点大气污染物排放总量控制指标的；（三）未按时完成大气污染防治重点任务的；（四）法律法规规定的其他情形。
择一事由的触发
-/
def check_651d17aa03ad_15 : Rule :=
  ⟨"有下列情形之一的，自治区人民政府生态环境主管部门应当会同有关部门约谈该地区人民政府（行政公署）的主要负责人：", .reason, ["未按时完成大气环境质量改善目标的", "超过重点大气污染物排放总量控制指标的", "未按时完成大气污染防治重点任务的", "法律法规规定的其他情形"]⟩
theorem rule_651d17aa03ad_15 (e : Evidence) :
    confirmed check_651d17aa03ad_15 e = true ↔ e.sameCase = true ∧ e.common check_651d17aa03ad_15.head = .yes ∧
      (∃ s ∈ check_651d17aa03ad_15.items, matched check_651d17aa03ad_15 e s = true) ∧
      (requiresAll check_651d17aa03ad_15.mode = true → ∀ s ∈ check_651d17aa03ad_15.items, accounted check_651d17aa03ad_15 e s = true) :=
  confirmed_iff check_651d17aa03ad_15 e
set_option maxRecDepth 4096 in
example : tests check_651d17aa03ad_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十八条（节选）　禁止在下列场所新建、改建、扩建排放油烟的餐饮服务项目：（一）居民住宅楼等非商用建筑；（二）未配套设立专用烟道的商住综合楼；（三）商住综合楼内与居住层相邻的楼层。
列举禁令的行为命中
-/
def check_651d17aa03ad_48 : Rule :=
  ⟨"禁止在下列场所新建、改建、扩建排放油烟的餐饮服务项目：", .prohibited, ["居民住宅楼等非商用建筑", "未配套设立专用烟道的商住综合楼", "商住综合楼内与居住层相邻的楼层"]⟩
theorem rule_651d17aa03ad_48 (e : Evidence) :
    confirmed check_651d17aa03ad_48 e = true ↔ e.sameCase = true ∧ e.common check_651d17aa03ad_48.head = .yes ∧
      (∃ s ∈ check_651d17aa03ad_48.items, matched check_651d17aa03ad_48 e s = true) ∧
      (requiresAll check_651d17aa03ad_48.mode = true → ∀ s ∈ check_651d17aa03ad_48.items, accounted check_651d17aa03ad_48 e s = true) :=
  confirmed_iff check_651d17aa03ad_48 e
set_option maxRecDepth 4096 in
example : tests check_651d17aa03ad_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十条（节选）　设立宗教活动场所，应当具备下列条件：（一）设立宗旨不违背本条例第五条、第六条的规定；（二）当地信教公民有经常进行集体宗教活动的需要；（三）有拟主持宗教活动的宗教教职人员或者符合本宗教规定的其他人员；（四）有必要的资金，资金来源渠道合法；（五）布局合理，符合国土空间规划要求，不妨碍周围单位和居民的正常生产、生活。
逐项要求的履行记录
-/
def check_bffa01816302_20 : Rule :=
  ⟨"设立宗教活动场所，应当具备下列条件：", .duty, ["设立宗旨不违背本条例第五条、第六条的规定", "当地信教公民有经常进行集体宗教活动的需要", "有拟主持宗教活动的宗教教职人员或者符合本宗教规定的其他人员", "有必要的资金，资金来源渠道合法", "布局合理，符合国土空间规划要求，不妨碍周围单位和居民的正常生产、生活"]⟩
theorem rule_bffa01816302_20 (e : Evidence) :
    confirmed check_bffa01816302_20 e = true ↔ e.sameCase = true ∧ e.common check_bffa01816302_20.head = .yes ∧
      (∃ s ∈ check_bffa01816302_20.items, matched check_bffa01816302_20 e s = true) ∧
      (requiresAll check_bffa01816302_20.mode = true → ∀ s ∈ check_bffa01816302_20.items, accounted check_bffa01816302_20 e s = true) :=
  confirmed_iff check_bffa01816302_20 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十八条（节选）　宗教教职人员不得有下列行为：（一）“放口唤”、派宗教主持、恢复或者变相恢复宗教封建特权；（二）接受境外组织或者个人的册封、委任、荣誉称号；（三）接受境外组织或者个人的指令从事宗教教务活动；（四）私设聚会点，建立非法宗教组织；（五）擅自进行“活佛转世”活动；（六）法律、法规和规章禁止的其他行为。
列举禁令的行为命中
-/
def check_bffa01816302_38 : Rule :=
  ⟨"宗教教职人员不得有下列行为：", .prohibited, ["“放口唤”、派宗教主持、恢复或者变相恢复宗教封建特权", "接受境外组织或者个人的册封、委任、荣誉称号", "接受境外组织或者个人的指令从事宗教教务活动", "私设聚会点，建立非法宗教组织", "擅自进行“活佛转世”活动", "法律、法规和规章禁止的其他行为"]⟩
theorem rule_bffa01816302_38 (e : Evidence) :
    confirmed check_bffa01816302_38 e = true ↔ e.sameCase = true ∧ e.common check_bffa01816302_38.head = .yes ∧
      (∃ s ∈ check_bffa01816302_38.items, matched check_bffa01816302_38 e s = true) ∧
      (requiresAll check_bffa01816302_38.mode = true → ∀ s ∈ check_bffa01816302_38.items, accounted check_bffa01816302_38 e s = true) :=
  confirmed_iff check_bffa01816302_38 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三十九条（节选）　宗教教职人员有下列情形之一的，宗教团体应当按程序办理注销备案手续，收回其宗教教职人员证书，并予以公告：（一）按照法律、法规和规章或者本宗教有关规定解除宗教教职人员资格；（二）自愿放弃宗教教职人员资格；（三）因其他原因丧失宗教教职人员资格。
择一事由的触发
-/
def check_bffa01816302_39 : Rule :=
  ⟨"宗教教职人员有下列情形之一的，宗教团体应当按程序办理注销备案手续，收回其宗教教职人员证书，并予以公告：", .reason, ["按照法律、法规和规章或者本宗教有关规定解除宗教教职人员资格", "自愿放弃宗教教职人员资格", "因其他原因丧失宗教教职人员资格"]⟩
theorem rule_bffa01816302_39 (e : Evidence) :
    confirmed check_bffa01816302_39 e = true ↔ e.sameCase = true ∧ e.common check_bffa01816302_39.head = .yes ∧
      (∃ s ∈ check_bffa01816302_39.items, matched check_bffa01816302_39 e s = true) ∧
      (requiresAll check_bffa01816302_39.mode = true → ∀ s ∈ check_bffa01816302_39.items, accounted check_bffa01816302_39 e s = true) :=
  confirmed_iff check_bffa01816302_39 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十条（节选）　公路建设资金的筹集渠道和方式：（一）国家对重点公路项目的补助；（二）县级以上人民政府安排的公共财政预算资金；（三）国内外金融机构或者外国政府贷款、赠款；（四）国内外企业或者其他组织、社会资本的投资、捐款；（五）开发、经营公路的公司依法发行股票、公司债券筹集的资金；（六）通过冠名、广告经营等方式筹集的资金；（七）国家和自治区规定的其他方式。
列举事项的分项归属
-/
def check_abedd4760fa5_10 : Rule :=
  ⟨"公路建设资金的筹集渠道和方式：", .candidate, ["国家对重点公路项目的补助", "县级以上人民政府安排的公共财政预算资金", "国内外金融机构或者外国政府贷款、赠款", "国内外企业或者其他组织、社会资本的投资、捐款", "开发、经营公路的公司依法发行股票、公司债券筹集的资金", "通过冠名、广告经营等方式筹集的资金", "国家和自治区规定的其他方式"]⟩
theorem rule_abedd4760fa5_10 (e : Evidence) :
    confirmed check_abedd4760fa5_10 e = true ↔ e.sameCase = true ∧ e.common check_abedd4760fa5_10.head = .yes ∧
      (∃ s ∈ check_abedd4760fa5_10.items, matched check_abedd4760fa5_10 e s = true) ∧
      (requiresAll check_abedd4760fa5_10.mode = true → ∀ s ∈ check_abedd4760fa5_10.items, accounted check_abedd4760fa5_10 e s = true) :=
  confirmed_iff check_abedd4760fa5_10 e
set_option maxRecDepth 4096 in
example : tests check_abedd4760fa5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第八条（节选）　符合下列条件之一的人员，应当确认为本集体经济组织成员:（一）农村土地二轮承包时取得土地承包经营权，且户口一直在本集体经济组织所在村的；（二）父母双方或者一方为本集体经济组织成员，且户口一直在本集体经济组织所在村的;（三）因合法的婚姻、收养关系，户口迁入本集体经济组织所在村的;（四）根据国家有关政策，户口迁入本集体经济组织所在村的;（五）原户口在本集体经济组织所在村的现役义务兵、符合国家有关规定的士官以及高等院校、中等职业技术学校的在校学生；（六）原户口在本集体经济组织所在村的服刑和刑满释放的人员；（七）经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，接纳为本集体经济组织成员的；（八）其他经本集体经济组织依法确认的人员。
择一事由的触发
-/
def check_1a0bd231b1a7_8 : Rule :=
  ⟨"符合下列条件之一的人员，应当确认为本集体经济组织成员:", .reason, ["农村土地二轮承包时取得土地承包经营权，且户口一直在本集体经济组织所在村的", "父母双方或者一方为本集体经济组织成员，且户口一直在本集体经济组织所在村的", "因合法的婚姻、收养关系，户口迁入本集体经济组织所在村的", "根据国家有关政策，户口迁入本集体经济组织所在村的", "原户口在本集体经济组织所在村的现役义务兵、符合国家有关规定的士官以及高等院校、中等职业技术学校的在校学生", "原户口在本集体经济组织所在村的服刑和刑满释放的人员", "经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，接纳为本集体经济组织成员的", "其他经本集体经济组织依法确认的人员"]⟩
theorem rule_1a0bd231b1a7_8 (e : Evidence) :
    confirmed check_1a0bd231b1a7_8 e = true ↔ e.sameCase = true ∧ e.common check_1a0bd231b1a7_8.head = .yes ∧
      (∃ s ∈ check_1a0bd231b1a7_8.items, matched check_1a0bd231b1a7_8 e s = true) ∧
      (requiresAll check_1a0bd231b1a7_8.mode = true → ∀ s ∈ check_1a0bd231b1a7_8.items, accounted check_1a0bd231b1a7_8 e s = true) :=
  confirmed_iff check_1a0bd231b1a7_8 e
set_option maxRecDepth 4096 in
example : tests check_1a0bd231b1a7_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第五条（节选）　农民专业合作社应当遵循下列原则：（一）成员以农（牧）民为主体；（二）以服务成员为宗旨，谋求全体成员的共同利益；（三）入社自愿、退社自由；（四）成员地位平等，按照章程开展活动，实行民主管理；（五）盈余主要按照成员与农民专业合作社的交易量（额）比例返还；（六）利益共享，风险共担。
逐项要求的履行记录
-/
def check_1bb28c7ffae0_5 : Rule :=
  ⟨"农民专业合作社应当遵循下列原则：", .duty, ["成员以农（牧）民为主体", "以服务成员为宗旨，谋求全体成员的共同利益", "入社自愿、退社自由", "成员地位平等，按照章程开展活动，实行民主管理", "盈余主要按照成员与农民专业合作社的交易量（额）比例返还", "利益共享，风险共担"]⟩
theorem rule_1bb28c7ffae0_5 (e : Evidence) :
    confirmed check_1bb28c7ffae0_5 e = true ↔ e.sameCase = true ∧ e.common check_1bb28c7ffae0_5.head = .yes ∧
      (∃ s ∈ check_1bb28c7ffae0_5.items, matched check_1bb28c7ffae0_5 e s = true) ∧
      (requiresAll check_1bb28c7ffae0_5.mode = true → ∀ s ∈ check_1bb28c7ffae0_5.items, accounted check_1bb28c7ffae0_5 e s = true) :=
  confirmed_iff check_1bb28c7ffae0_5 e
set_option maxRecDepth 4096 in
example : tests check_1bb28c7ffae0_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第十八条（节选）　常务委员会对下列财政经济工作事项进行监督：（一）审查和批准本级决算、预算调整方案，国民经济和社会发展五年规划纲要调整方案、计划调整方案及报告；（二）听取和审议国民经济和社会发展五年规划纲要实施情况、国民经济和社会发展计划执行情况、预算执行情况、国有资产管理情况、政府债务管理情况、金融工作情况、预算执行和其他财政收支的审计工作情况、审计查出问题整改情况的报告；（三）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_6b08f83b555a_18 : Rule :=
  ⟨"常务委员会对下列财政经济工作事项进行监督：", .candidate, ["审查和批准本级决算、预算调整方案，国民经济和社会发展五年规划纲要调整方案、计划调整方案及报告", "听取和审议国民经济和社会发展五年规划纲要实施情况、国民经济和社会发展计划执行情况、预算执行情况、国有资产管理情况、政府债务管理情况、金融工作情况、预算执行和其他财政收支的审计工作情况、审计查出问题整改情况的报告", "财政经济领域其他重要事项"]⟩
theorem rule_6b08f83b555a_18 (e : Evidence) :
    confirmed check_6b08f83b555a_18 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_18.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_18.items, matched check_6b08f83b555a_18 e s = true) ∧
      (requiresAll check_6b08f83b555a_18.mode = true → ∀ s ∈ check_6b08f83b555a_18.items, accounted check_6b08f83b555a_18 e s = true) :=
  confirmed_iff check_6b08f83b555a_18 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十条（节选）　常务委员会对本级决算草案重点审查下列内容：（一）预算收入情况；（二）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（三）结转资金的使用情况；（四）资金结余情况；（五）本级预算调整及执行情况；（六）财政转移支付安排执行情况；（七）经批准举借债务的规模、结构、使用、偿还等情况；（八）本级预算周转金规模和使用情况；（九）本级预备费使用情况；（十）超收收入安排情况，预算稳定调节基金的规模和使用情况；（十一）本级人民代表大会批准的预算决议执行情况；（十二）其他与决算有关的重要情况。
列举事项的分项归属
-/
def check_6b08f83b555a_20 : Rule :=
  ⟨"常务委员会对本级决算草案重点审查下列内容：", .candidate, ["预算收入情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "结转资金的使用情况", "资金结余情况", "本级预算调整及执行情况", "财政转移支付安排执行情况", "经批准举借债务的规模、结构、使用、偿还等情况", "本级预算周转金规模和使用情况", "本级预备费使用情况", "超收收入安排情况，预算稳定调节基金的规模和使用情况", "本级人民代表大会批准的预算决议执行情况", "其他与决算有关的重要情况"]⟩
theorem rule_6b08f83b555a_20 (e : Evidence) :
    confirmed check_6b08f83b555a_20 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_20.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_20.items, matched check_6b08f83b555a_20 e s = true) ∧
      (requiresAll check_6b08f83b555a_20.mode = true → ∀ s ∈ check_6b08f83b555a_20.items, accounted check_6b08f83b555a_20 e s = true) :=
  confirmed_iff check_6b08f83b555a_20 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十五条（节选）　常务委员会对五年规划纲要实施中期评估报告重点监督下列内容：（一）执行有关法律、法规和本级人民代表大会决议情况；（二）主要目标、重点任务和重大工程项目进度与五年规划纲要进度符合情况；（三）规划纲要实施中存在的问题及其原因分析，对未达到预期进度的指标和任务应当作出说明，提出具有针对性的措施；（四）其他与规划纲要实施有关的事项。
列举事项的分项归属
-/
def check_6b08f83b555a_25 : Rule :=
  ⟨"常务委员会对五年规划纲要实施中期评估报告重点监督下列内容：", .candidate, ["执行有关法律、法规和本级人民代表大会决议情况", "主要目标、重点任务和重大工程项目进度与五年规划纲要进度符合情况", "规划纲要实施中存在的问题及其原因分析，对未达到预期进度的指标和任务应当作出说明，提出具有针对性的措施", "其他与规划纲要实施有关的事项"]⟩
theorem rule_6b08f83b555a_25 (e : Evidence) :
    confirmed check_6b08f83b555a_25 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_25.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_25.items, matched check_6b08f83b555a_25 e s = true) ∧
      (requiresAll check_6b08f83b555a_25.mode = true → ∀ s ∈ check_6b08f83b555a_25.items, accounted check_6b08f83b555a_25 e s = true) :=
  confirmed_iff check_6b08f83b555a_25 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十条（节选）　执法检查方案包括下列内容：（一）检查的总体要求；（二）检查的重点内容；（三）检查的时间和地点；（四）检查的方法和步骤；（五）检查组的组成。
列举事项的分项归属
-/
def check_6b08f83b555a_40 : Rule :=
  ⟨"执法检查方案包括下列内容：", .candidate, ["检查的总体要求", "检查的重点内容", "检查的时间和地点", "检查的方法和步骤", "检查组的组成"]⟩
theorem rule_6b08f83b555a_40 (e : Evidence) :
    confirmed check_6b08f83b555a_40 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_40.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_40.items, matched check_6b08f83b555a_40 e s = true) ∧
      (requiresAll check_6b08f83b555a_40.mode = true → ∀ s ∈ check_6b08f83b555a_40.items, accounted check_6b08f83b555a_40 e s = true) :=
  confirmed_iff check_6b08f83b555a_40 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十四条（节选）　执法检查报告包括下列内容：（一）对所检查的法律、法规或者相关法律制度实施情况的总体评价；（二）有关法律、法规或者相关法律制度实施中存在的问题；（三）推进有关法律、法规或者相关法律制度有效实施的建议；（四）对有关法律、法规或者相关法律制度修改完善的建议。
列举事项的分项归属
-/
def check_6b08f83b555a_44 : Rule :=
  ⟨"执法检查报告包括下列内容：", .candidate, ["对所检查的法律、法规或者相关法律制度实施情况的总体评价", "有关法律、法规或者相关法律制度实施中存在的问题", "推进有关法律、法规或者相关法律制度有效实施的建议", "对有关法律、法规或者相关法律制度修改完善的建议"]⟩
theorem rule_6b08f83b555a_44 (e : Evidence) :
    confirmed check_6b08f83b555a_44 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_44.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_44.items, matched check_6b08f83b555a_44 e s = true) ∧
      (requiresAll check_6b08f83b555a_44.mode = true → ∀ s ∈ check_6b08f83b555a_44.items, accounted check_6b08f83b555a_44 e s = true) :=
  confirmed_iff check_6b08f83b555a_44 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第六十五条（节选）　下列机关和人员可以向本级人民代表大会常务委员会提出对本办法第六十四条所列国家机关工作人员的撤职案：（一）人民政府、监察委员会、人民法院、人民检察院；（二）常务委员会主任会议；（三）常务委员会五分之一以上的组成人员书面联名。
列举事项的分项归属
-/
def check_6b08f83b555a_65 : Rule :=
  ⟨"下列机关和人员可以向本级人民代表大会常务委员会提出对本办法第六十四条所列国家机关工作人员的撤职案：", .candidate, ["人民政府、监察委员会、人民法院、人民检察院", "常务委员会主任会议", "常务委员会五分之一以上的组成人员书面联名"]⟩
theorem rule_6b08f83b555a_65 (e : Evidence) :
    confirmed check_6b08f83b555a_65 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_65.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_65.items, matched check_6b08f83b555a_65 e s = true) ∧
      (requiresAll check_6b08f83b555a_65.mode = true → ∀ s ∈ check_6b08f83b555a_65.items, accounted check_6b08f83b555a_65 e s = true) :=
  confirmed_iff check_6b08f83b555a_65 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_65 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十二条（节选）　国有建设用地供应，应当符合下列要求：（一）土地权利清晰；（二）安置补偿到位；（三）不涉及法律经济纠纷；（四）地块位置、使用性质、开发强度等规划条件明确；（五）具备动工开发所必需的其他基本条件。
逐项要求的履行记录
-/
def check_07312b78c923_42 : Rule :=
  ⟨"国有建设用地供应，应当符合下列要求：", .duty, ["土地权利清晰", "安置补偿到位", "不涉及法律经济纠纷", "地块位置、使用性质、开发强度等规划条件明确", "具备动工开发所必需的其他基本条件"]⟩
theorem rule_07312b78c923_42 (e : Evidence) :
    confirmed check_07312b78c923_42 e = true ↔ e.sameCase = true ∧ e.common check_07312b78c923_42.head = .yes ∧
      (∃ s ∈ check_07312b78c923_42.items, matched check_07312b78c923_42 e s = true) ∧
      (requiresAll check_07312b78c923_42.mode = true → ∀ s ∈ check_07312b78c923_42.items, accounted check_07312b78c923_42 e s = true) :=
  confirmed_iff check_07312b78c923_42 e
set_option maxRecDepth 4096 in
example : tests check_07312b78c923_42 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十七条（节选）　近期建设规划的备案机关应当对近期建设规划是否符合下列内容进行审查：（一）城市、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，明确五年期建设发展时序、发展方向和空间布局；（二）优先安排基础设施、公共服务设施和保障性住房建设、生态环境保护项目；（三）确定的近期建设项目、拆迁范围和规模适应本地经济社会发展水平，并尊重群众意愿；（四）保护自然资源和生态环境，保护历史文化街区、建筑和民族特色、传统风貌。
列举事项的分项归属
-/
def check_751548831eca_27 : Rule :=
  ⟨"近期建设规划的备案机关应当对近期建设规划是否符合下列内容进行审查：", .candidate, ["城市、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，明确五年期建设发展时序、发展方向和空间布局", "优先安排基础设施、公共服务设施和保障性住房建设、生态环境保护项目", "确定的近期建设项目、拆迁范围和规模适应本地经济社会发展水平，并尊重群众意愿", "保护自然资源和生态环境，保护历史文化街区、建筑和民族特色、传统风貌"]⟩
theorem rule_751548831eca_27 (e : Evidence) :
    confirmed check_751548831eca_27 e = true ↔ e.sameCase = true ∧ e.common check_751548831eca_27.head = .yes ∧
      (∃ s ∈ check_751548831eca_27.items, matched check_751548831eca_27 e s = true) ∧
      (requiresAll check_751548831eca_27.mode = true → ∀ s ∈ check_751548831eca_27.items, accounted check_751548831eca_27 e s = true) :=
  confirmed_iff check_751548831eca_27 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十五条（节选）　被确定行使建设工程规划许可权的镇，应当具备以下条件：（一）是独立的建制镇或者处在城市规划控制区边缘地带的镇；（二）镇总体规划和控制性详细规划已经审批机关依法批准；（三）具有规划管理机构或者专职规划管理人员。
逐项要求的履行记录
-/
def check_751548831eca_35 : Rule :=
  ⟨"被确定行使建设工程规划许可权的镇，应当具备以下条件：", .duty, ["是独立的建制镇或者处在城市规划控制区边缘地带的镇", "镇总体规划和控制性详细规划已经审批机关依法批准", "具有规划管理机构或者专职规划管理人员"]⟩
theorem rule_751548831eca_35 (e : Evidence) :
    confirmed check_751548831eca_35 e = true ↔ e.sameCase = true ∧ e.common check_751548831eca_35.head = .yes ∧
      (∃ s ∈ check_751548831eca_35.items, matched check_751548831eca_35 e s = true) ∧
      (requiresAll check_751548831eca_35.mode = true → ∀ s ∈ check_751548831eca_35.items, accounted check_751548831eca_35 e s = true) :=
  confirmed_iff check_751548831eca_35 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十六条（节选）　城市、县人民政府城乡规划行政主管部门或者自治区人民政府确定的镇人民政府，受理建设工程规划许可申请的，应当对下列内容进行审查：（一）工程性质、规模、标高、体量、体型、高度、朝向、间距、建筑密度、容积率、建筑色彩和风格等；（二）各类管道走向、坐标和标高，道路宽度、等级、交叉口与横断面设计、附属设施等；（三）各类管线工程的性质、断面、走向、坐标、标高、架埋方式、架设高度或者埋置深度、管线间水平垂直距离及交叉点处理等；（四）避难场所，疏散通道和保障性住房建设要求，汽车停车位、车库以及公共场所、公用设施和物业用房等要求的落实；（五）法律、法规、规章的其他规定和有关规范、标准的强制性内容。
列举事项的分项归属
-/
def check_751548831eca_36 : Rule :=
  ⟨"城市、县人民政府城乡规划行政主管部门或者自治区人民政府确定的镇人民政府，受理建设工程规划许可申请的，应当对下列内容进行审查：", .candidate, ["工程性质、规模、标高、体量、体型、高度、朝向、间距、建筑密度、容积率、建筑色彩和风格等", "各类管道走向、坐标和标高，道路宽度、等级、交叉口与横断面设计、附属设施等", "各类管线工程的性质、断面、走向、坐标、标高、架埋方式、架设高度或者埋置深度、管线间水平垂直距离及交叉点处理等", "避难场所，疏散通道和保障性住房建设要求，汽车停车位、车库以及公共场所、公用设施和物业用房等要求的落实", "法律、法规、规章的其他规定和有关规范、标准的强制性内容"]⟩
theorem rule_751548831eca_36 (e : Evidence) :
    confirmed check_751548831eca_36 e = true ↔ e.sameCase = true ∧ e.common check_751548831eca_36.head = .yes ∧
      (∃ s ∈ check_751548831eca_36.items, matched check_751548831eca_36 e s = true) ∧
      (requiresAll check_751548831eca_36.mode = true → ∀ s ∈ check_751548831eca_36.items, accounted check_751548831eca_36 e s = true) :=
  confirmed_iff check_751548831eca_36 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十九条（节选）　申请办理乡村建设规划许可证应当具备下列条件：（一）在乡规划、村庄规划确定的建设用地范围以内，符合乡规划、村庄规划的要求；（二）确需占用农用地的，应当依法取得农用地转用审批手续；（三）法律、法规、规章规定的其他条件。
逐项要求的履行记录
-/
def check_751548831eca_39 : Rule :=
  ⟨"申请办理乡村建设规划许可证应当具备下列条件：", .duty, ["在乡规划、村庄规划确定的建设用地范围以内，符合乡规划、村庄规划的要求", "确需占用农用地的，应当依法取得农用地转用审批手续", "法律、法规、规章规定的其他条件"]⟩
theorem rule_751548831eca_39 (e : Evidence) :
    confirmed check_751548831eca_39 e = true ↔ e.sameCase = true ∧ e.common check_751548831eca_39.head = .yes ∧
      (∃ s ∈ check_751548831eca_39.items, matched check_751548831eca_39 e s = true) ∧
      (requiresAll check_751548831eca_39.mode = true → ∀ s ∈ check_751548831eca_39.items, accounted check_751548831eca_39 e s = true) :=
  confirmed_iff check_751548831eca_39 e
set_option maxRecDepth 4096 in
example : tests check_751548831eca_39 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十条（节选）　居民会议行使下列职权：（一）听取和审议居民委员会的工作报告；（二）讨论决定本居住地区公共事务和公益事业发展规划；（三）撤换、补选居民委员会成员；（四）讨论制定居民公约；（五）监督本居民委员会财产的管理和使用；（六）否决或者改变居民委员会不适应的决定；（七）讨论、决定涉及本居住地区居民利益的其他重要问题。
列举事项的分项归属
-/
def check_e7cb6bfaa6d1_20 : Rule :=
  ⟨"居民会议行使下列职权：", .candidate, ["听取和审议居民委员会的工作报告", "讨论决定本居住地区公共事务和公益事业发展规划", "撤换、补选居民委员会成员", "讨论制定居民公约", "监督本居民委员会财产的管理和使用", "否决或者改变居民委员会不适应的决定", "讨论、决定涉及本居住地区居民利益的其他重要问题"]⟩
theorem rule_e7cb6bfaa6d1_20 (e : Evidence) :
    confirmed check_e7cb6bfaa6d1_20 e = true ↔ e.sameCase = true ∧ e.common check_e7cb6bfaa6d1_20.head = .yes ∧
      (∃ s ∈ check_e7cb6bfaa6d1_20.items, matched check_e7cb6bfaa6d1_20 e s = true) ∧
      (requiresAll check_e7cb6bfaa6d1_20.mode = true → ∀ s ∈ check_e7cb6bfaa6d1_20.items, accounted check_e7cb6bfaa6d1_20 e s = true) :=
  confirmed_iff check_e7cb6bfaa6d1_20 e
set_option maxRecDepth 4096 in
example : tests check_e7cb6bfaa6d1_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十二条（节选）　村民会议行使下列职权：（一）讨论决定《中华人民共和国村民委员会组织法》规定的有关事项；（二）审议村民委员会年度工作报告和财务收支情况报告、本村经济和社会发展规划和年度计划；（三）选举、罢免和补选村民委员会成员；（四）制定和修改村民自治章程、村规民约，报乡（镇）人民政府备案；（五）撤销或者变更村民委员会不适当的决定；（六）撤销或者变更村民代表会议不适当的决定；（七）评议村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员的工作；（八）法律、法规规定的其他职权。
列举事项的分项归属
-/
def check_e86281f5d44d_12 : Rule :=
  ⟨"村民会议行使下列职权：", .candidate, ["讨论决定《中华人民共和国村民委员会组织法》规定的有关事项", "审议村民委员会年度工作报告和财务收支情况报告、本村经济和社会发展规划和年度计划", "选举、罢免和补选村民委员会成员", "制定和修改村民自治章程、村规民约，报乡（镇）人民政府备案", "撤销或者变更村民委员会不适当的决定", "撤销或者变更村民代表会议不适当的决定", "评议村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员的工作", "法律、法规规定的其他职权"]⟩
theorem rule_e86281f5d44d_12 (e : Evidence) :
    confirmed check_e86281f5d44d_12 e = true ↔ e.sameCase = true ∧ e.common check_e86281f5d44d_12.head = .yes ∧
      (∃ s ∈ check_e86281f5d44d_12.items, matched check_e86281f5d44d_12 e s = true) ∧
      (requiresAll check_e86281f5d44d_12.mode = true → ∀ s ∈ check_e86281f5d44d_12.items, accounted check_e86281f5d44d_12 e s = true) :=
  confirmed_iff check_e86281f5d44d_12 e
set_option maxRecDepth 4096 in
example : tests check_e86281f5d44d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第十九条（节选）　村应当建立村务监督委员会，履行下列监督职责：（一）村民委员会成员履行职责和廉洁自律情况；（二）村民会议、村民代表会议决定事项的执行情况；（三）村集体资金管理使用及村集体资产和资源的承包、租赁、担保、出让和工程项目招标等村务管理执行情况；（四）村务公开方案，监督村务公开的内容、程序、方式和时间，向村民会议和村民代表会议报告村务公开、民主理财情况；（五）参与制定村民主理财制度；（六）向村民委员会反映村民的合理意见、建议，并督促村民委员会及时办理；（七）其他依法应当履行的监督职责。
职责清单中适用项目的记录
-/
def check_e86281f5d44d_19 : Rule :=
  ⟨"村应当建立村务监督委员会，履行下列监督职责：", .role, ["村民委员会成员履行职责和廉洁自律情况", "村民会议、村民代表会议决定事项的执行情况", "村集体资金管理使用及村集体资产和资源的承包、租赁、担保、出让和工程项目招标等村务管理执行情况", "村务公开方案，监督村务公开的内容、程序、方式和时间，向村民会议和村民代表会议报告村务公开、民主理财情况", "参与制定村民主理财制度", "向村民委员会反映村民的合理意见、建议，并督促村民委员会及时办理", "其他依法应当履行的监督职责"]⟩
theorem rule_e86281f5d44d_19 (e : Evidence) :
    confirmed check_e86281f5d44d_19 e = true ↔ e.sameCase = true ∧ e.common check_e86281f5d44d_19.head = .yes ∧
      (∃ s ∈ check_e86281f5d44d_19.items, matched check_e86281f5d44d_19 e s = true) ∧
      (requiresAll check_e86281f5d44d_19.mode = true → ∀ s ∈ check_e86281f5d44d_19.items, accounted check_e86281f5d44d_19 e s = true) :=
  confirmed_iff check_e86281f5d44d_19 e
set_option maxRecDepth 4096 in
example : tests check_e86281f5d44d_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十二条（节选）　生产建设项目中的水土保持设施建设，应当与主体工程同时设计、同时施工、同时投产使用，具体应当遵守下列规定：（一）在主体工程初步设计和施工设计阶段，生产建设单位应当按照水土保持方案及其批复规定，同时完成水土保持设施相应阶段的设计；（二）在项目建设阶段，生产建设单位应当按照水土保持设施设计，将水土保持设施建设纳入工程实施计划，与主体工程同时建设；（三）水土保持设施应当与主体工程同时投入使用。
逐项要求的履行记录
-/
def check_8e3612cdba1d_22 : Rule :=
  ⟨"生产建设项目中的水土保持设施建设，应当与主体工程同时设计、同时施工、同时投产使用，具体应当遵守下列规定：", .duty, ["在主体工程初步设计和施工设计阶段，生产建设单位应当按照水土保持方案及其批复规定，同时完成水土保持设施相应阶段的设计", "在项目建设阶段，生产建设单位应当按照水土保持设施设计，将水土保持设施建设纳入工程实施计划，与主体工程同时建设", "水土保持设施应当与主体工程同时投入使用"]⟩
theorem rule_8e3612cdba1d_22 (e : Evidence) :
    confirmed check_8e3612cdba1d_22 e = true ↔ e.sameCase = true ∧ e.common check_8e3612cdba1d_22.head = .yes ∧
      (∃ s ∈ check_8e3612cdba1d_22.items, matched check_8e3612cdba1d_22 e s = true) ∧
      (requiresAll check_8e3612cdba1d_22.mode = true → ∀ s ∈ check_8e3612cdba1d_22.items, accounted check_8e3612cdba1d_22 e s = true) :=
  confirmed_iff check_8e3612cdba1d_22 e
set_option maxRecDepth 4096 in
example : tests check_8e3612cdba1d_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十七条（节选）　公共汽车驶入停靠站点应当遵守下列规定：（一）没有港湾式车站的，在停靠站一侧单排靠边停车，前、后车轮右侧紧靠道路边缘线（侧石、道牙），不得超过0.5米；（二）不得在停靠站以外的地点停靠车、上下乘客；（三）几辆公共汽车同时进入同一站点停靠时，应当依次进站，并按停靠的先后顺序依次离站，不得滞留在停靠站内待客、揽客；（四）停靠站内没有其他车辆时，进站的车辆不得停在停靠站进口处。
逐项要求的履行记录
-/
def check_bed1f4886268_37 : Rule :=
  ⟨"公共汽车驶入停靠站点应当遵守下列规定：", .duty, ["没有港湾式车站的，在停靠站一侧单排靠边停车，前、后车轮右侧紧靠道路边缘线（侧石、道牙），不得超过0.5米", "不得在停靠站以外的地点停靠车、上下乘客", "几辆公共汽车同时进入同一站点停靠时，应当依次进站，并按停靠的先后顺序依次离站，不得滞留在停靠站内待客、揽客", "停靠站内没有其他车辆时，进站的车辆不得停在停靠站进口处"]⟩
theorem rule_bed1f4886268_37 (e : Evidence) :
    confirmed check_bed1f4886268_37 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_37.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_37.items, matched check_bed1f4886268_37 e s = true) ∧
      (requiresAll check_bed1f4886268_37.mode = true → ∀ s ∈ check_bed1f4886268_37.items, accounted check_bed1f4886268_37 e s = true) :=
  confirmed_iff check_bed1f4886268_37 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十九条（节选）　行人在道路上应当遵守下列规定：（一）不得在机动车道上实施拦车、兜售、发送物品、乞讨等妨碍交通安全的行为；（二）不得进入城市快速路或者其他封闭的机动车专用道路；（三）遇有交通信号放行机动车时，未被放行的行人不得进入路口。
逐项要求的履行记录
-/
def check_bed1f4886268_39 : Rule :=
  ⟨"行人在道路上应当遵守下列规定：", .duty, ["不得在机动车道上实施拦车、兜售、发送物品、乞讨等妨碍交通安全的行为", "不得进入城市快速路或者其他封闭的机动车专用道路", "遇有交通信号放行机动车时，未被放行的行人不得进入路口"]⟩
theorem rule_bed1f4886268_39 (e : Evidence) :
    confirmed check_bed1f4886268_39 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_39.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_39.items, matched check_bed1f4886268_39 e s = true) ∧
      (requiresAll check_bed1f4886268_39.mode = true → ∀ s ∈ check_bed1f4886268_39.items, accounted check_bed1f4886268_39 e s = true) :=
  confirmed_iff check_bed1f4886268_39 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_39 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十条（节选）　乘车人应当遵守下列规定：（一）乘坐公共汽车和长途汽车应当在站台或者指定地点依次候车，待车停稳后，先下后上；（二）车辆未停稳，不得开车门和上下车；开车门时不得妨碍其他车辆和行人通行；（三）不得有妨碍驾驶人安全驾驶的行为。
逐项要求的履行记录
-/
def check_bed1f4886268_40 : Rule :=
  ⟨"乘车人应当遵守下列规定：", .duty, ["乘坐公共汽车和长途汽车应当在站台或者指定地点依次候车，待车停稳后，先下后上", "车辆未停稳，不得开车门和上下车；开车门时不得妨碍其他车辆和行人通行", "不得有妨碍驾驶人安全驾驶的行为"]⟩
theorem rule_bed1f4886268_40 (e : Evidence) :
    confirmed check_bed1f4886268_40 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_40.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_40.items, matched check_bed1f4886268_40 e s = true) ∧
      (requiresAll check_bed1f4886268_40.mode = true → ∀ s ∈ check_bed1f4886268_40.items, accounted check_bed1f4886268_40 e s = true) :=
  confirmed_iff check_bed1f4886268_40 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_40 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十三条（节选）　家庭教育指导机构具体承担下列职责：（一）指导村（社区）家长学校、学校家长学校及其他家庭教育指导服务站点开展家庭教育指导服务；（二）开展家庭教育研究，普及推广家庭教育理念、知识和方法；（三）开展家庭教育服务人员队伍建设和培训；（四）开展家庭教育业务交流、合作；（五）研发家庭教育公共服务产品；（六）其他依法应当承担的职责。
职责清单中适用项目的记录
-/
def check_fc88c3d63b66_13 : Rule :=
  ⟨"家庭教育指导机构具体承担下列职责：", .role, ["指导村（社区）家长学校、学校家长学校及其他家庭教育指导服务站点开展家庭教育指导服务", "开展家庭教育研究，普及推广家庭教育理念、知识和方法", "开展家庭教育服务人员队伍建设和培训", "开展家庭教育业务交流、合作", "研发家庭教育公共服务产品", "其他依法应当承担的职责"]⟩
theorem rule_fc88c3d63b66_13 (e : Evidence) :
    confirmed check_fc88c3d63b66_13 e = true ↔ e.sameCase = true ∧ e.common check_fc88c3d63b66_13.head = .yes ∧
      (∃ s ∈ check_fc88c3d63b66_13.items, matched check_fc88c3d63b66_13 e s = true) ∧
      (requiresAll check_fc88c3d63b66_13.mode = true → ∀ s ∈ check_fc88c3d63b66_13.items, accounted check_fc88c3d63b66_13 e s = true) :=
  confirmed_iff check_fc88c3d63b66_13 e
set_option maxRecDepth 4096 in
example : tests check_fc88c3d63b66_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第九条（节选）　建筑工程勘察、设计和施工发包应当具备下列条件：（一）勘察、设计发包1、取得建筑工程项目的有关批准文件；2、具备勘察、设计所需的基础资料；3、取得建设工程用地规划许可；4、法律、法规规定的其他条件。（二）施工发包1、初步设计和概算已经批准；2、取得建设工程规划许可；3、具备施工所需的图纸和技术资料；4、取得有关部门对跨年建筑工程资金基本落实、当年竣工建筑工程资金全部落实的审核文件；5、法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_3ed6fe051900_9 : Rule :=
  ⟨"建筑工程勘察、设计和施工发包应当具备下列条件：", .duty, ["勘察、设计发包1、取得建筑工程项目的有关批准文件；2、具备勘察、设计所需的基础资料；3、取得建设工程用地规划许可；4、法律、法规规定的其他条件", "施工发包1、初步设计和概算已经批准；2、取得建设工程规划许可；3、具备施工所需的图纸和技术资料；4、取得有关部门对跨年建筑工程资金基本落实、当年竣工建筑工程资金全部落实的审核文件；5、法律、法规规定的其他条件"]⟩
theorem rule_3ed6fe051900_9 (e : Evidence) :
    confirmed check_3ed6fe051900_9 e = true ↔ e.sameCase = true ∧ e.common check_3ed6fe051900_9.head = .yes ∧
      (∃ s ∈ check_3ed6fe051900_9.items, matched check_3ed6fe051900_9 e s = true) ∧
      (requiresAll check_3ed6fe051900_9.mode = true → ∀ s ∈ check_3ed6fe051900_9.items, accounted check_3ed6fe051900_9 e s = true) :=
  confirmed_iff check_3ed6fe051900_9 e
set_option maxRecDepth 4096 in
example : tests check_3ed6fe051900_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十六条（节选）　发包方不得实施下列行为：（一）将建筑工程发包给不具有相应资质等级和业务范围的承包单位；（二）索要、收受贿赂、回扣或者其他好处，要求承包方垫资承包或者附加其他不合理条件发包工程；（三）将应当招标发包的工程直接发包或者采取化整为零的方式规避招标；将应当公开招标发包的工程邀请招标发包；（四）将投标人的设计方案和有关资料泄漏或提供给其他投标人，或者与投标人串通进行虚假招标；（五）强令总承包单位实施分包，或者限定总承包单位将工程发包给指定的分包单位；（六）擅自修改勘察设计文件、图纸，明示或者暗示承包方、中介服务机构违反法律、法规和工程建设标准、规范进行勘察、设计、施工和中介服务；（七）违反合同约定，明示或者暗示承包单位购入指定的建筑材料、构配件和设备或者指定生产、供应厂商；（八）以部门、系统、地域划分，或者超出法律、法规规定设定审查条件，限制、排斥潜在投标人投标，或者对潜在投标人实行歧视待遇；（九）法律、法规禁止实施的其他行为。
列举禁令的行为命中
-/
def check_3ed6fe051900_16 : Rule :=
  ⟨"发包方不得实施下列行为：", .prohibited, ["将建筑工程发包给不具有相应资质等级和业务范围的承包单位", "索要、收受贿赂、回扣或者其他好处，要求承包方垫资承包或者附加其他不合理条件发包工程", "将应当招标发包的工程直接发包或者采取化整为零的方式规避招标；将应当公开招标发包的工程邀请招标发包", "将投标人的设计方案和有关资料泄漏或提供给其他投标人，或者与投标人串通进行虚假招标", "强令总承包单位实施分包，或者限定总承包单位将工程发包给指定的分包单位", "擅自修改勘察设计文件、图纸，明示或者暗示承包方、中介服务机构违反法律、法规和工程建设标准、规范进行勘察、设计、施工和中介服务", "违反合同约定，明示或者暗示承包单位购入指定的建筑材料、构配件和设备或者指定生产、供应厂商", "以部门、系统、地域划分，或者超出法律、法规规定设定审查条件，限制、排斥潜在投标人投标，或者对潜在投标人实行歧视待遇", "法律、法规禁止实施的其他行为"]⟩
theorem rule_3ed6fe051900_16 (e : Evidence) :
    confirmed check_3ed6fe051900_16 e = true ↔ e.sameCase = true ∧ e.common check_3ed6fe051900_16.head = .yes ∧
      (∃ s ∈ check_3ed6fe051900_16.items, matched check_3ed6fe051900_16 e s = true) ∧
      (requiresAll check_3ed6fe051900_16.mode = true → ∀ s ∈ check_3ed6fe051900_16.items, accounted check_3ed6fe051900_16 e s = true) :=
  confirmed_iff check_3ed6fe051900_16 e
set_option maxRecDepth 4096 in
example : tests check_3ed6fe051900_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十一条（节选）　承包方不得实施下列行为：（一）超越资质等级许可的业务范围承揽工程，或者使用其他单位的资质等级证书承揽工程，以及允许他人以本单位名义承揽工程；（二）违反法律、法规规定分包工程或者将承包的工程全部转包他人；（三）分包单位将其承包的工程再分包；（四）勘察设计单位指定建筑材料、建筑构配件和设备的生产厂、供应商；（五）串通投标，哄抬或压低标价，或者采用贿赂、给回扣和其他好处等可能影响公平竞争的手段承揽建筑工程；（六）不按建筑工程质量、安全标准进行设计或者不按工程设计图纸、施工技术标准施工；（七）擅自修改、变更原设计，偷工减料，或者使用不符合质量标准的建筑材料、建筑构配件和设备；（八）擅自进行涉及建筑主体或承重结构变动的改建、扩建、装饰装修活动；（九）法律、法规禁止实施的其他行为。
列举禁令的行为命中
-/
def check_3ed6fe051900_21 : Rule :=
  ⟨"承包方不得实施下列行为：", .prohibited, ["超越资质等级许可的业务范围承揽工程，或者使用其他单位的资质等级证书承揽工程，以及允许他人以本单位名义承揽工程", "违反法律、法规规定分包工程或者将承包的工程全部转包他人", "分包单位将其承包的工程再分包", "勘察设计单位指定建筑材料、建筑构配件和设备的生产厂、供应商", "串通投标，哄抬或压低标价，或者采用贿赂、给回扣和其他好处等可能影响公平竞争的手段承揽建筑工程", "不按建筑工程质量、安全标准进行设计或者不按工程设计图纸、施工技术标准施工", "擅自修改、变更原设计，偷工减料，或者使用不符合质量标准的建筑材料、建筑构配件和设备", "擅自进行涉及建筑主体或承重结构变动的改建、扩建、装饰装修活动", "法律、法规禁止实施的其他行为"]⟩
theorem rule_3ed6fe051900_21 (e : Evidence) :
    confirmed check_3ed6fe051900_21 e = true ↔ e.sameCase = true ∧ e.common check_3ed6fe051900_21.head = .yes ∧
      (∃ s ∈ check_3ed6fe051900_21.items, matched check_3ed6fe051900_21 e s = true) ∧
      (requiresAll check_3ed6fe051900_21.mode = true → ∀ s ∈ check_3ed6fe051900_21.items, accounted check_3ed6fe051900_21 e s = true) :=
  confirmed_iff check_3ed6fe051900_21 e
set_option maxRecDepth 4096 in
example : tests check_3ed6fe051900_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第六条（节选）　县级以上人民政府未成年人保护机构，依法履行下列职责：（一）全面贯彻落实未成年人保护的法律法规及国家和自治区有关决策部署；（二）统筹、协调、督促和指导有关部门、下级未成年人保护机构以及有关单位和组织，在各自职责范围内共同做好未成年人保护工作；（三）协调本行政区域内的未成年人保护工作，讨论和决定未成年人保护的重大事项；（四）建立完善未成年人保护工作机制，协调推进有关单位制定和实施未成年人保护规划、政策、措施等；（五）研究未成年人保护工作，总结、推广未成年人保护工作经验，组织开展统计调查、宣传教育和表彰奖励工作；（六）接受涉及未成年人保护的求助、投诉、举报及相关意见建议，转交并督促有关部门处理；（七）未成年人保护的其他工作。
职责清单中适用项目的记录
-/
def check_5206f77c34a1_6 : Rule :=
  ⟨"县级以上人民政府未成年人保护机构，依法履行下列职责：", .role, ["全面贯彻落实未成年人保护的法律法规及国家和自治区有关决策部署", "统筹、协调、督促和指导有关部门、下级未成年人保护机构以及有关单位和组织，在各自职责范围内共同做好未成年人保护工作", "协调本行政区域内的未成年人保护工作，讨论和决定未成年人保护的重大事项", "建立完善未成年人保护工作机制，协调推进有关单位制定和实施未成年人保护规划、政策、措施等", "研究未成年人保护工作，总结、推广未成年人保护工作经验，组织开展统计调查、宣传教育和表彰奖励工作", "接受涉及未成年人保护的求助、投诉、举报及相关意见建议，转交并督促有关部门处理", "未成年人保护的其他工作"]⟩
theorem rule_5206f77c34a1_6 (e : Evidence) :
    confirmed check_5206f77c34a1_6 e = true ↔ e.sameCase = true ∧ e.common check_5206f77c34a1_6.head = .yes ∧
      (∃ s ∈ check_5206f77c34a1_6.items, matched check_5206f77c34a1_6 e s = true) ∧
      (requiresAll check_5206f77c34a1_6.mode = true → ∀ s ∈ check_5206f77c34a1_6.items, accounted check_5206f77c34a1_6 e s = true) :=
  confirmed_iff check_5206f77c34a1_6 e
set_option maxRecDepth 4096 in
example : tests check_5206f77c34a1_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十一条（节选）　选举工作机构履行下列职责：（一）宣传村民委员会选举的法律、法规和政策；（二）制定选举工作方案，部署选举工作，确定选举时间；（三）指导村民选举委员会、村民委员会、村民小组长、村民代表的选举工作；（四）培训选举工作人员；（五）依法受理选举工作中的申诉、检举、控告和来信来访，督促县级或者乡级人民政府查处选举工作中的违法行为；（六）统计汇总选举工作情况，总结和交流选举工作经验，建立、健全选举工作档案；（七）承办换届选举工作的其他事项。
职责清单中适用项目的记录
-/
def check_dbf913d3f972_11 : Rule :=
  ⟨"选举工作机构履行下列职责：", .role, ["宣传村民委员会选举的法律、法规和政策", "制定选举工作方案，部署选举工作，确定选举时间", "指导村民选举委员会、村民委员会、村民小组长、村民代表的选举工作", "培训选举工作人员", "依法受理选举工作中的申诉、检举、控告和来信来访，督促县级或者乡级人民政府查处选举工作中的违法行为", "统计汇总选举工作情况，总结和交流选举工作经验，建立、健全选举工作档案", "承办换届选举工作的其他事项"]⟩
theorem rule_dbf913d3f972_11 (e : Evidence) :
    confirmed check_dbf913d3f972_11 e = true ↔ e.sameCase = true ∧ e.common check_dbf913d3f972_11.head = .yes ∧
      (∃ s ∈ check_dbf913d3f972_11.items, matched check_dbf913d3f972_11 e s = true) ∧
      (requiresAll check_dbf913d3f972_11.mode = true → ∀ s ∈ check_dbf913d3f972_11.items, accounted check_dbf913d3f972_11 e s = true) :=
  confirmed_iff check_dbf913d3f972_11 e
set_option maxRecDepth 4096 in
example : tests check_dbf913d3f972_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二十九条（节选）　推荐性标准有下列情形之一的，应当执行：（一）强制性标准引用的；（二）合同约定采用的；（三）社会团体、企业事业单位以及其他组织明示采用的；（四）法律、法规、规章规定应当执行的其他情形。
择一事由的触发
-/
def check_6faa9a96f8e2_29 : Rule :=
  ⟨"推荐性标准有下列情形之一的，应当执行：", .reason, ["强制性标准引用的", "合同约定采用的", "社会团体、企业事业单位以及其他组织明示采用的", "法律、法规、规章规定应当执行的其他情形"]⟩
theorem rule_6faa9a96f8e2_29 (e : Evidence) :
    confirmed check_6faa9a96f8e2_29 e = true ↔ e.sameCase = true ∧ e.common check_6faa9a96f8e2_29.head = .yes ∧
      (∃ s ∈ check_6faa9a96f8e2_29.items, matched check_6faa9a96f8e2_29 e s = true) ∧
      (requiresAll check_6faa9a96f8e2_29.mode = true → ∀ s ∈ check_6faa9a96f8e2_29.items, accounted check_6faa9a96f8e2_29 e s = true) :=
  confirmed_iff check_6faa9a96f8e2_29 e
set_option maxRecDepth 4096 in
example : tests check_6faa9a96f8e2_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第二十五条（节选）　在气候可行性论证活动中禁止实施下列行为：（一）伪造气象资料或者其他原始资料的；（二）出具虚假论证报告的；（三）法律法规规定的其他禁止行为。
列举禁令的行为命中
-/
def check_23e9330b4222_25 : Rule :=
  ⟨"在气候可行性论证活动中禁止实施下列行为：", .prohibited, ["伪造气象资料或者其他原始资料的", "出具虚假论证报告的", "法律法规规定的其他禁止行为"]⟩
theorem rule_23e9330b4222_25 (e : Evidence) :
    confirmed check_23e9330b4222_25 e = true ↔ e.sameCase = true ∧ e.common check_23e9330b4222_25.head = .yes ∧
      (∃ s ∈ check_23e9330b4222_25.items, matched check_23e9330b4222_25 e s = true) ∧
      (requiresAll check_23e9330b4222_25.mode = true → ∀ s ∈ check_23e9330b4222_25.items, accounted check_23e9330b4222_25 e s = true) :=
  confirmed_iff check_23e9330b4222_25 e
set_option maxRecDepth 4096 in
example : tests check_23e9330b4222_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第九条（节选）　司法行政部门主管法治宣传教育工作，并履行下列职责：（一）贯彻执行有关法治宣传教育的法律、法规、规章，建立健全法治宣传教育工作制度；（二）制定、组织实施法治宣传教育年度工作计划；（三）组织、指导、协调和检查法治宣传教育工作；（四）推进法治实践和法治示范城市、法治示范县（市、区）、民主法治示范村（社区）等创建活动；（五）组织开展法治宣传教育培训、考试，以及法治宣传教育工作验收考核、评估及表彰等相关工作；（六）总结推广法治宣传教育先进典型和经验；（七）开展法治宣传教育其他工作。
职责清单中适用项目的记录
-/
def check_ac328a986f09_9 : Rule :=
  ⟨"司法行政部门主管法治宣传教育工作，并履行下列职责：", .role, ["贯彻执行有关法治宣传教育的法律、法规、规章，建立健全法治宣传教育工作制度", "制定、组织实施法治宣传教育年度工作计划", "组织、指导、协调和检查法治宣传教育工作", "推进法治实践和法治示范城市、法治示范县（市、区）、民主法治示范村（社区）等创建活动", "组织开展法治宣传教育培训、考试，以及法治宣传教育工作验收考核、评估及表彰等相关工作", "总结推广法治宣传教育先进典型和经验", "开展法治宣传教育其他工作"]⟩
theorem rule_ac328a986f09_9 (e : Evidence) :
    confirmed check_ac328a986f09_9 e = true ↔ e.sameCase = true ∧ e.common check_ac328a986f09_9.head = .yes ∧
      (∃ s ∈ check_ac328a986f09_9.items, matched check_ac328a986f09_9 e s = true) ∧
      (requiresAll check_ac328a986f09_9.mode = true → ∀ s ∈ check_ac328a986f09_9.items, accounted check_ac328a986f09_9 e s = true) :=
  confirmed_iff check_ac328a986f09_9 e
set_option maxRecDepth 4096 in
example : tests check_ac328a986f09_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第九条（节选）　价格认定协助书应当载明以下内容：（一）价格认定机构的名称；（二）价格认定的目的和要求；（三）价格认定的范围和价格认定基准日；（四）涉案财物的品名、规格、型号、数量、来源、购置时间、使用时间、新旧程度、购入价格等；（五）价格内涵；（六）提出协助的日期；（七）提出机关名称、联系地址、联系人、联系方式；（八）其他需要说明的事项和资料。
逐项要求的履行记录
-/
def check_597bb242d9a8_9 : Rule :=
  ⟨"价格认定协助书应当载明以下内容：", .duty, ["价格认定机构的名称", "价格认定的目的和要求", "价格认定的范围和价格认定基准日", "涉案财物的品名、规格、型号、数量、来源、购置时间、使用时间、新旧程度、购入价格等", "价格内涵", "提出协助的日期", "提出机关名称、联系地址、联系人、联系方式", "其他需要说明的事项和资料"]⟩
theorem rule_597bb242d9a8_9 (e : Evidence) :
    confirmed check_597bb242d9a8_9 e = true ↔ e.sameCase = true ∧ e.common check_597bb242d9a8_9.head = .yes ∧
      (∃ s ∈ check_597bb242d9a8_9.items, matched check_597bb242d9a8_9 e s = true) ∧
      (requiresAll check_597bb242d9a8_9.mode = true → ∀ s ∈ check_597bb242d9a8_9.items, accounted check_597bb242d9a8_9 e s = true) :=
  confirmed_iff check_597bb242d9a8_9 e
set_option maxRecDepth 4096 in
example : tests check_597bb242d9a8_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十四条（节选）　价格认定人员对涉案财物进行价格认定时，有下列情形之一的，应当回避：（一）属于本案当事人或者与当事人为近亲属；（二）本人或者其近亲属与价格认定事项有利害关系；（三）与本案当事人有其他利害关系，可能影响价格认定公正。
择一事由的触发
-/
def check_597bb242d9a8_14 : Rule :=
  ⟨"价格认定人员对涉案财物进行价格认定时，有下列情形之一的，应当回避：", .reason, ["属于本案当事人或者与当事人为近亲属", "本人或者其近亲属与价格认定事项有利害关系", "与本案当事人有其他利害关系，可能影响价格认定公正"]⟩
theorem rule_597bb242d9a8_14 (e : Evidence) :
    confirmed check_597bb242d9a8_14 e = true ↔ e.sameCase = true ∧ e.common check_597bb242d9a8_14.head = .yes ∧
      (∃ s ∈ check_597bb242d9a8_14.items, matched check_597bb242d9a8_14 e s = true) ∧
      (requiresAll check_597bb242d9a8_14.mode = true → ∀ s ∈ check_597bb242d9a8_14.items, accounted check_597bb242d9a8_14 e s = true) :=
  confirmed_iff check_597bb242d9a8_14 e
set_option maxRecDepth 4096 in
example : tests check_597bb242d9a8_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十八条（节选）　有下列情形之一的，价格认定机构应当中止涉案财物价格认定：（一）提出机关书面提出中止价格认定；（二）提出机关不能按照规定、约定时间提供相关材料或者因不可抗力等原因导致价格认定暂时无法正常进行。
择一事由的触发
-/
def check_597bb242d9a8_18 : Rule :=
  ⟨"有下列情形之一的，价格认定机构应当中止涉案财物价格认定：", .reason, ["提出机关书面提出中止价格认定", "提出机关不能按照规定、约定时间提供相关材料或者因不可抗力等原因导致价格认定暂时无法正常进行"]⟩
theorem rule_597bb242d9a8_18 (e : Evidence) :
    confirmed check_597bb242d9a8_18 e = true ↔ e.sameCase = true ∧ e.common check_597bb242d9a8_18.head = .yes ∧
      (∃ s ∈ check_597bb242d9a8_18.items, matched check_597bb242d9a8_18 e s = true) ∧
      (requiresAll check_597bb242d9a8_18.mode = true → ∀ s ∈ check_597bb242d9a8_18.items, accounted check_597bb242d9a8_18 e s = true) :=
  confirmed_iff check_597bb242d9a8_18 e
set_option maxRecDepth 4096 in
example : tests check_597bb242d9a8_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十九条（节选）　有下列情形之一的，价格认定机构应当终止涉案财物价格认定：（一）提出机关书面提出终止价格认定；（二）提出机关提供的材料不完整、不充分，且不能补正；（三）因不可抗力导致价格认定无法继续进行；（四）其他原因导致价格认定需要终止。
择一事由的触发
-/
def check_597bb242d9a8_19 : Rule :=
  ⟨"有下列情形之一的，价格认定机构应当终止涉案财物价格认定：", .reason, ["提出机关书面提出终止价格认定", "提出机关提供的材料不完整、不充分，且不能补正", "因不可抗力导致价格认定无法继续进行", "其他原因导致价格认定需要终止"]⟩
theorem rule_597bb242d9a8_19 (e : Evidence) :
    confirmed check_597bb242d9a8_19 e = true ↔ e.sameCase = true ∧ e.common check_597bb242d9a8_19.head = .yes ∧
      (∃ s ∈ check_597bb242d9a8_19.items, matched check_597bb242d9a8_19 e s = true) ∧
      (requiresAll check_597bb242d9a8_19.mode = true → ∀ s ∈ check_597bb242d9a8_19.items, accounted check_597bb242d9a8_19 e s = true) :=
  confirmed_iff check_597bb242d9a8_19 e
set_option maxRecDepth 4096 in
example : tests check_597bb242d9a8_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
