import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第七条（节选）　专项工作评议的内容：（一）执行宪法、法律、法规的情况；（二）执行上一级和本级人民代表大会及其常务委员会决议、决定的情况；（三）执行国家方针、政策，依法履行职责的情况；（四）接受人大监督及办理人民代表大会提出的议案、建议、批评和意见的情况；（五）人民群众普遍关心的问题；（六）自治区人民代表大会常务委员会认为应当评议的其他事项。
列举事项的分项归属
-/
def check_015693da6be6_7 : Rule :=
  ⟨"专项工作评议的内容：", .candidate, ["执行宪法、法律、法规的情况", "执行上一级和本级人民代表大会及其常务委员会决议、决定的情况", "执行国家方针、政策，依法履行职责的情况", "接受人大监督及办理人民代表大会提出的议案、建议、批评和意见的情况", "人民群众普遍关心的问题", "自治区人民代表大会常务委员会认为应当评议的其他事项"]⟩
theorem rule_015693da6be6_7 (e : Evidence) :
    confirmed check_015693da6be6_7 e = true ↔ e.sameCase = true ∧ e.common check_015693da6be6_7.head = .yes ∧
      (∃ s ∈ check_015693da6be6_7.items, matched check_015693da6be6_7 e s = true) ∧
      (requiresAll check_015693da6be6_7.mode = true → ∀ s ∈ check_015693da6be6_7.items, accounted check_015693da6be6_7 e s = true) :=
  confirmed_iff check_015693da6be6_7 e
set_option maxRecDepth 4096 in
example : tests check_015693da6be6_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十四条（节选）　主席团常务主席的职责：（一）对属于主席团职责范围内的事项向主席团提出建议；（二）必要时对会议日程安排作出调整；（三）可以召开代表团团长会议，就议案和有关报告的重大问题听取各代表团审议意见并向主席团报告；（四）根据主席团的授权，处理主席团职责范围内的其他事项。
职责清单中适用项目的记录
-/
def check_e0f536742ce6_14 : Rule :=
  ⟨"主席团常务主席的职责：", .role, ["对属于主席团职责范围内的事项向主席团提出建议", "必要时对会议日程安排作出调整", "可以召开代表团团长会议，就议案和有关报告的重大问题听取各代表团审议意见并向主席团报告", "根据主席团的授权，处理主席团职责范围内的其他事项"]⟩
theorem rule_e0f536742ce6_14 (e : Evidence) :
    confirmed check_e0f536742ce6_14 e = true ↔ e.sameCase = true ∧ e.common check_e0f536742ce6_14.head = .yes ∧
      (∃ s ∈ check_e0f536742ce6_14.items, matched check_e0f536742ce6_14 e s = true) ∧
      (requiresAll check_e0f536742ce6_14.mode = true → ∀ s ∈ check_e0f536742ce6_14.items, accounted check_e0f536742ce6_14 e s = true) :=
  confirmed_iff check_e0f536742ce6_14 e
set_option maxRecDepth 4096 in
example : tests check_e0f536742ce6_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第四十二条（节选）　案件当事人或者其他利害关系人对司法鉴定机构、司法鉴定人的下列行为，可以向司法行政部门投诉：（一）超出登记的业务范围从事司法鉴定活动；（二）违反司法鉴定程序规则和技术规范；（三）因不负责任给当事人合法权益造成损失；（四）司法鉴定人经人民法院通知，无正当理由拒绝出庭作证；（五）司法鉴定人故意作出虚假鉴定；（六）违反司法鉴定管理规定的其他行为。
列举事项的分项归属
-/
def check_81acc089d611_42 : Rule :=
  ⟨"案件当事人或者其他利害关系人对司法鉴定机构、司法鉴定人的下列行为，可以向司法行政部门投诉：", .candidate, ["超出登记的业务范围从事司法鉴定活动", "违反司法鉴定程序规则和技术规范", "因不负责任给当事人合法权益造成损失", "司法鉴定人经人民法院通知，无正当理由拒绝出庭作证", "司法鉴定人故意作出虚假鉴定", "违反司法鉴定管理规定的其他行为"]⟩
theorem rule_81acc089d611_42 (e : Evidence) :
    confirmed check_81acc089d611_42 e = true ↔ e.sameCase = true ∧ e.common check_81acc089d611_42.head = .yes ∧
      (∃ s ∈ check_81acc089d611_42.items, matched check_81acc089d611_42 e s = true) ∧
      (requiresAll check_81acc089d611_42.mode = true → ∀ s ∈ check_81acc089d611_42.items, accounted check_81acc089d611_42 e s = true) :=
  confirmed_iff check_81acc089d611_42 e
set_option maxRecDepth 4096 in
example : tests check_81acc089d611_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第二条（节选）　自治区各级人民代表大会常务委员会的监督对象：(一)本级人民政府、人民法院、人民检察院；(二)本级人大及其常委会选举、任命的国家机关工作人员；(三)本级人民代表大会选出的上一级人民代表大会代表。
列举事项的分项归属
-/
def check_89497bbd3ef3_2 : Rule :=
  ⟨"自治区各级人民代表大会常务委员会的监督对象：", .candidate, ["本级人民政府、人民法院、人民检察院", "本级人大及其常委会选举、任命的国家机关工作人员", "本级人民代表大会选出的上一级人民代表大会代表"]⟩
theorem rule_89497bbd3ef3_2 (e : Evidence) :
    confirmed check_89497bbd3ef3_2 e = true ↔ e.sameCase = true ∧ e.common check_89497bbd3ef3_2.head = .yes ∧
      (∃ s ∈ check_89497bbd3ef3_2.items, matched check_89497bbd3ef3_2 e s = true) ∧
      (requiresAll check_89497bbd3ef3_2.mode = true → ∀ s ∈ check_89497bbd3ef3_2.items, accounted check_89497bbd3ef3_2 e s = true) :=
  confirmed_iff check_89497bbd3ef3_2 e
set_option maxRecDepth 4096 in
example : tests check_89497bbd3ef3_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第九条（节选）　监督的方式：(一)听取和审议工作汇报或专题工作报告；(二)审查规范性文件；(三)视察和调查；(四)质询和询问；(五)受理控告、申诉和意见；(六)其他方式。
列举事项的分项归属
-/
def check_89497bbd3ef3_9 : Rule :=
  ⟨"监督的方式：", .candidate, ["听取和审议工作汇报或专题工作报告", "审查规范性文件", "视察和调查", "质询和询问", "受理控告、申诉和意见", "其他方式"]⟩
theorem rule_89497bbd3ef3_9 (e : Evidence) :
    confirmed check_89497bbd3ef3_9 e = true ↔ e.sameCase = true ∧ e.common check_89497bbd3ef3_9.head = .yes ∧
      (∃ s ∈ check_89497bbd3ef3_9.items, matched check_89497bbd3ef3_9 e s = true) ∧
      (requiresAll check_89497bbd3ef3_9.mode = true → ∀ s ∈ check_89497bbd3ef3_9.items, accounted check_89497bbd3ef3_9 e s = true) :=
  confirmed_iff check_89497bbd3ef3_9 e
set_option maxRecDepth 4096 in
example : tests check_89497bbd3ef3_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十八条（节选）　人大常委会依法对下列财政经济工作事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_f88e84215aea_18 : Rule :=
  ⟨"人大常委会依法对下列财政经济工作事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_f88e84215aea_18 (e : Evidence) :
    confirmed check_f88e84215aea_18 e = true ↔ e.sameCase = true ∧ e.common check_f88e84215aea_18.head = .yes ∧
      (∃ s ∈ check_f88e84215aea_18.items, matched check_f88e84215aea_18 e s = true) ∧
      (requiresAll check_f88e84215aea_18.mode = true → ∀ s ∈ check_f88e84215aea_18.items, accounted check_f88e84215aea_18 e s = true) :=
  confirmed_iff check_f88e84215aea_18 e
set_option maxRecDepth 4096 in
example : tests check_f88e84215aea_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二十六条（节选）　村务监督委员会的主要职责：（一）督促村民委员会建立、健全村民自治的各项工作制度；（二）监督、检查村民委员会执行村民会议或者村民代表会议的决定、决议；（三）检查、审核财务账目及相关的经济活动事项；（四）监督集体经济组织负责人和财会人员执行财务制度、遵守财经纪律的情况；（五）监督、检查村务公开制度落实情况；（六）主持对村民委员会成员履行职责情况的民主评议；（七）向村民委员会反映村民的合理意见和建议，并监督村民委员会及时办理；（八）监督涉及本村村民利益，村民普遍关心的其他事项。
职责清单中适用项目的记录
-/
def check_d25459ebc595_26 : Rule :=
  ⟨"村务监督委员会的主要职责：", .role, ["督促村民委员会建立、健全村民自治的各项工作制度", "监督、检查村民委员会执行村民会议或者村民代表会议的决定、决议", "检查、审核财务账目及相关的经济活动事项", "监督集体经济组织负责人和财会人员执行财务制度、遵守财经纪律的情况", "监督、检查村务公开制度落实情况", "主持对村民委员会成员履行职责情况的民主评议", "向村民委员会反映村民的合理意见和建议，并监督村民委员会及时办理", "监督涉及本村村民利益，村民普遍关心的其他事项"]⟩
theorem rule_d25459ebc595_26 (e : Evidence) :
    confirmed check_d25459ebc595_26 e = true ↔ e.sameCase = true ∧ e.common check_d25459ebc595_26.head = .yes ∧
      (∃ s ∈ check_d25459ebc595_26.items, matched check_d25459ebc595_26 e s = true) ∧
      (requiresAll check_d25459ebc595_26.mode = true → ∀ s ∈ check_d25459ebc595_26.items, accounted check_d25459ebc595_26 e s = true) :=
  confirmed_iff check_d25459ebc595_26 e
set_option maxRecDepth 4096 in
example : tests check_d25459ebc595_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第四十六条（节选）　县级以上人民政府水行政主管部门及其水政监督检查人员在依法履行监督检查时，有权采取下列措施：（一）要求被检查单位提供有关文件、证照、资料；（二）要求被检查单位就有关问题依法作出说明；（三）进入被检查单位的生产场所进行调查取证；（四）责令被检查单位停止违法行为，并履行法定义务。
列举事项的分项归属
-/
def check_2a384ddce6c1_46 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及其水政监督检查人员在依法履行监督检查时，有权采取下列措施：", .candidate, ["要求被检查单位提供有关文件、证照、资料", "要求被检查单位就有关问题依法作出说明", "进入被检查单位的生产场所进行调查取证", "责令被检查单位停止违法行为，并履行法定义务"]⟩
theorem rule_2a384ddce6c1_46 (e : Evidence) :
    confirmed check_2a384ddce6c1_46 e = true ↔ e.sameCase = true ∧ e.common check_2a384ddce6c1_46.head = .yes ∧
      (∃ s ∈ check_2a384ddce6c1_46.items, matched check_2a384ddce6c1_46 e s = true) ∧
      (requiresAll check_2a384ddce6c1_46.mode = true → ∀ s ∈ check_2a384ddce6c1_46.items, accounted check_2a384ddce6c1_46 e s = true) :=
  confirmed_iff check_2a384ddce6c1_46 e
set_option maxRecDepth 4096 in
example : tests check_2a384ddce6c1_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第七条（节选）　村民委员会换届选举期间，各级人民政府应分别成立村民委员会选举工作指导小组，负责指导、帮助本行政区域内村民委员会选举工作，其主要职责：(一)宣传和执行有关村民委员会选举的法律、法规及政策；(二)制定和实施村民委员会换届选举工作计划；(三)指导和监督村民委员会选举工作；(四)制定村民委员会的选举方案；(五)受理村民在选举工作中的有关申诉；(六)印制选民证、选票、村民委员会组成人员当选证；(七)确定和培训选举工作人员；(八)总结交流选举工作经验；(九)承办选举工作中的其他事项。
职责清单中适用项目的记录
-/
def check_86caae73d734_7 : Rule :=
  ⟨"村民委员会换届选举期间，各级人民政府应分别成立村民委员会选举工作指导小组，负责指导、帮助本行政区域内村民委员会选举工作，其主要职责：", .role, ["宣传和执行有关村民委员会选举的法律、法规及政策", "制定和实施村民委员会换届选举工作计划", "指导和监督村民委员会选举工作", "制定村民委员会的选举方案", "受理村民在选举工作中的有关申诉", "印制选民证、选票、村民委员会组成人员当选证", "确定和培训选举工作人员", "总结交流选举工作经验", "承办选举工作中的其他事项"]⟩
theorem rule_86caae73d734_7 (e : Evidence) :
    confirmed check_86caae73d734_7 e = true ↔ e.sameCase = true ∧ e.common check_86caae73d734_7.head = .yes ∧
      (∃ s ∈ check_86caae73d734_7.items, matched check_86caae73d734_7 e s = true) ∧
      (requiresAll check_86caae73d734_7.mode = true → ∀ s ∈ check_86caae73d734_7.items, accounted check_86caae73d734_7 e s = true) :=
  confirmed_iff check_86caae73d734_7 e
set_option maxRecDepth 4096 in
example : tests check_86caae73d734_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第三十四条（节选）　民族团结进步宣传教育的主要内容是：（一）学习宣传贯彻落实习近平新时代中国特色社会主义思想，特别是习近平总书记关于加强和改进民族工作的重要思想、关于西藏工作的重要指示和新时代党的治藏方略；（二）以党史、新中国史、改革开放史、社会主义发展史、中华民族发展史以及西藏地方和祖国关系史为主要内容，引导各族群众深刻认识中华民族多元一体格局，树立各民族共同开拓祖国辽阔疆域、共同缔造统一多民族国家、共同书写辉煌中国历史、共同创造灿烂中华文化、共同培育伟大民族精神的中华民族历史观，树立正确的国家观、历史观、民族观、文化观、宗教观；（三）培育和践行社会主义核心价值观，弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，弘扬“两路”精神、老西藏精神、孔繁森精神、青藏铁路精神、援藏精神，宣传民族团结进步模范典型和先进事迹；（四）开展中国特色社会主义和中国梦宣传教育，引导各族群众坚守中国是共同家园、中华民族是共同身份、中国人是共同名字、实现中华民族伟大复兴是共同梦想；（五）开展宪法以及有关法律法规和民族宗教政策宣传教育；（六）开展其他有关民族团结进步的宣传教育。
列举事项的分项归属
-/
def check_a8e2555458c8_34 : Rule :=
  ⟨"民族团结进步宣传教育的主要内容是：", .candidate, ["学习宣传贯彻落实习近平新时代中国特色社会主义思想，特别是习近平总书记关于加强和改进民族工作的重要思想、关于西藏工作的重要指示和新时代党的治藏方略", "以党史、新中国史、改革开放史、社会主义发展史、中华民族发展史以及西藏地方和祖国关系史为主要内容，引导各族群众深刻认识中华民族多元一体格局，树立各民族共同开拓祖国辽阔疆域、共同缔造统一多民族国家、共同书写辉煌中国历史、共同创造灿烂中华文化、共同培育伟大民族精神的中华民族历史观，树立正确的国家观、历史观、民族观、文化观、宗教观", "培育和践行社会主义核心价值观，弘扬以爱国主义为核心的民族精神和以改革创新为核心的时代精神，弘扬“两路”精神、老西藏精神、孔繁森精神、青藏铁路精神、援藏精神，宣传民族团结进步模范典型和先进事迹", "开展中国特色社会主义和中国梦宣传教育，引导各族群众坚守中国是共同家园、中华民族是共同身份、中国人是共同名字、实现中华民族伟大复兴是共同梦想", "开展宪法以及有关法律法规和民族宗教政策宣传教育", "开展其他有关民族团结进步的宣传教育"]⟩
theorem rule_a8e2555458c8_34 (e : Evidence) :
    confirmed check_a8e2555458c8_34 e = true ↔ e.sameCase = true ∧ e.common check_a8e2555458c8_34.head = .yes ∧
      (∃ s ∈ check_a8e2555458c8_34.items, matched check_a8e2555458c8_34 e s = true) ∧
      (requiresAll check_a8e2555458c8_34.mode = true → ∀ s ∈ check_a8e2555458c8_34.items, accounted check_a8e2555458c8_34 e s = true) :=
  confirmed_iff check_a8e2555458c8_34 e
set_option maxRecDepth 4096 in
example : tests check_a8e2555458c8_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第十九条（节选）　水利工程管理和保护范围：（一）水库1.大型水库主坝坡脚和坝端外300米、副坝坡脚和坝端外100米为管理范围，主坝管理范围以外300米、副坝管理范围以外200米为保护范围；2.中型水库主、副坝坝脚和坝端外100米为管理范围，此范围以外200米为保护范围；3.小型水库主、副坝坝脚和坝端外50米为管理范围，此范围以外100米为保护范围。（二）河道堤防1.设计标准为100年一遇的防洪堤从外坡堤脚算起每侧50米为管理范围，此范围以外100米为保护范围；2.设计标准为50年一遇的防洪堤从外坡堤脚算起每侧30米为管理范围，此范围以外50米为保护范围；3.设计标准为20年至30年一遇的防洪堤从外坡堤脚算起每侧20米为管理范围，此范围以外30米为保护范围；4.设计标准为10年一遇的防洪堤从外坡堤脚算起每侧10米为保护范围。（三）灌区、水电站1.灌溉排水干渠的渠坡坡脚外1至3米为管理范围，此范围外5至10米为保护范围；2.挡水、泄水、引水、提水设施和水电站等水利工程建筑物的管理范围为工程边线以外5至10米，此范围外20米为保护范围；（四）水利工程的生产、生活区的管理范围，按照不少于房屋建筑面积的2倍划定。
列举事项的分项归属
-/
def check_f40b13485c62_19 : Rule :=
  ⟨"水利工程管理和保护范围：", .candidate, ["水库1.大型水库主坝坡脚和坝端外300米、副坝坡脚和坝端外100米为管理范围，主坝管理范围以外300米、副坝管理范围以外200米为保护范围；2.中型水库主、副坝坝脚和坝端外100米为管理范围，此范围以外200米为保护范围；3.小型水库主、副坝坝脚和坝端外50米为管理范围，此范围以外100米为保护范围", "河道堤防1.设计标准为100年一遇的防洪堤从外坡堤脚算起每侧50米为管理范围，此范围以外100米为保护范围；2.设计标准为50年一遇的防洪堤从外坡堤脚算起每侧30米为管理范围，此范围以外50米为保护范围；3.设计标准为20年至30年一遇的防洪堤从外坡堤脚算起每侧20米为管理范围，此范围以外30米为保护范围；4.设计标准为10年一遇的防洪堤从外坡堤脚算起每侧10米为保护范围", "灌区、水电站1.灌溉排水干渠的渠坡坡脚外1至3米为管理范围，此范围外5至10米为保护范围；2.挡水、泄水、引水、提水设施和水电站等水利工程建筑物的管理范围为工程边线以外5至10米，此范围外20米为保护范围", "水利工程的生产、生活区的管理范围，按照不少于房屋建筑面积的2倍划定"]⟩
theorem rule_f40b13485c62_19 (e : Evidence) :
    confirmed check_f40b13485c62_19 e = true ↔ e.sameCase = true ∧ e.common check_f40b13485c62_19.head = .yes ∧
      (∃ s ∈ check_f40b13485c62_19.items, matched check_f40b13485c62_19 e s = true) ∧
      (requiresAll check_f40b13485c62_19.mode = true → ∀ s ∈ check_f40b13485c62_19.items, accounted check_f40b13485c62_19 e s = true) :=
  confirmed_iff check_f40b13485c62_19 e
set_option maxRecDepth 4096 in
example : tests check_f40b13485c62_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第十八条（节选）　自治区人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：（一）建立、复测与维护自治区统一的平面控制网、高程控制网和现代空间定位基础框架；（二）统筹获取、处理和分发自治区级基础地理信息遥感影像数据；（三）测制和更新全区1∶10000、1∶5000国家基本比例尺地图、影像图和数字化产品；（四）建立、维护和更新自治区实景三维数据库和地理信息公共服务平台；（五）组织编制全区综合地图集（册）、标准地图、政务服务地图集（册）等公益性地图；（六）国务院测绘地理信息主管部门和自治区人民政府确定的其他基础测绘项目。
列举事项的分项归属
-/
def check_b60c080c7ac0_18 : Rule :=
  ⟨"自治区人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：", .candidate, ["建立、复测与维护自治区统一的平面控制网、高程控制网和现代空间定位基础框架", "统筹获取、处理和分发自治区级基础地理信息遥感影像数据", "测制和更新全区1∶10000、1∶5000国家基本比例尺地图、影像图和数字化产品", "建立、维护和更新自治区实景三维数据库和地理信息公共服务平台", "组织编制全区综合地图集（册）、标准地图、政务服务地图集（册）等公益性地图", "国务院测绘地理信息主管部门和自治区人民政府确定的其他基础测绘项目"]⟩
theorem rule_b60c080c7ac0_18 (e : Evidence) :
    confirmed check_b60c080c7ac0_18 e = true ↔ e.sameCase = true ∧ e.common check_b60c080c7ac0_18.head = .yes ∧
      (∃ s ∈ check_b60c080c7ac0_18.items, matched check_b60c080c7ac0_18 e s = true) ∧
      (requiresAll check_b60c080c7ac0_18.mode = true → ∀ s ∈ check_b60c080c7ac0_18.items, accounted check_b60c080c7ac0_18 e s = true) :=
  confirmed_iff check_b60c080c7ac0_18 e
set_option maxRecDepth 4096 in
example : tests check_b60c080c7ac0_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第十九条（节选）　设区的市（地区）、县（区、市）人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：（一）加密、复测与维护本行政区域内平面控制网、高程控制网和现代空间定位基础框架；（二）统筹获取、处理和分发自治区级以外的基础地理信息遥感影像数据；（三）测制和更新本级1∶2000、1∶1000、1∶500国家基本比例尺地图、影像图和数字化产品；（四）协助更新自治区实景三维数据库和地理信息公共服务平台，建立、维护和更新本行政区域实景三维数据库和地理信息公共服务平台；（五）上级人民政府测绘地理信息主管部门和同级人民政府确定的其他基础测绘项目。
列举事项的分项归属
-/
def check_b60c080c7ac0_19 : Rule :=
  ⟨"设区的市（地区）、县（区、市）人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：", .candidate, ["加密、复测与维护本行政区域内平面控制网、高程控制网和现代空间定位基础框架", "统筹获取、处理和分发自治区级以外的基础地理信息遥感影像数据", "测制和更新本级1∶2000、1∶1000、1∶500国家基本比例尺地图、影像图和数字化产品", "协助更新自治区实景三维数据库和地理信息公共服务平台，建立、维护和更新本行政区域实景三维数据库和地理信息公共服务平台", "上级人民政府测绘地理信息主管部门和同级人民政府确定的其他基础测绘项目"]⟩
theorem rule_b60c080c7ac0_19 (e : Evidence) :
    confirmed check_b60c080c7ac0_19 e = true ↔ e.sameCase = true ∧ e.common check_b60c080c7ac0_19.head = .yes ∧
      (∃ s ∈ check_b60c080c7ac0_19.items, matched check_b60c080c7ac0_19 e s = true) ∧
      (requiresAll check_b60c080c7ac0_19.mode = true → ∀ s ∈ check_b60c080c7ac0_19.items, accounted check_b60c080c7ac0_19 e s = true) :=
  confirmed_iff check_b60c080c7ac0_19 e
set_option maxRecDepth 4096 in
example : tests check_b60c080c7ac0_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第十四条（节选）　职工代表的权利：（一）对本单位涉及职工权益的事项有知情权、建议权、监督权，在职工代表大会上有选举权、被选举权和表决权；（二）参加职工代表大会及其工作机构对本单位执行职工代表大会决议、决定、办法、方案和落实提案情况的监督检查；（三）参加对本单位中层以上管理人员的民主评议和质询。
列举事项的分项归属
-/
def check_573444d651a1_14 : Rule :=
  ⟨"职工代表的权利：", .candidate, ["对本单位涉及职工权益的事项有知情权、建议权、监督权，在职工代表大会上有选举权、被选举权和表决权", "参加职工代表大会及其工作机构对本单位执行职工代表大会决议、决定、办法、方案和落实提案情况的监督检查", "参加对本单位中层以上管理人员的民主评议和质询"]⟩
theorem rule_573444d651a1_14 (e : Evidence) :
    confirmed check_573444d651a1_14 e = true ↔ e.sameCase = true ∧ e.common check_573444d651a1_14.head = .yes ∧
      (∃ s ∈ check_573444d651a1_14.items, matched check_573444d651a1_14 e s = true) ∧
      (requiresAll check_573444d651a1_14.mode = true → ∀ s ∈ check_573444d651a1_14.items, accounted check_573444d651a1_14 e s = true) :=
  confirmed_iff check_573444d651a1_14 e
set_option maxRecDepth 4096 in
example : tests check_573444d651a1_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
