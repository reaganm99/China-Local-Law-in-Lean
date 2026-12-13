import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第四十三条（节选）　常务委员会办公室主要职责：（一）为常务委员会会议、主任会议讨论、决定问题提供法律依据和有关参考资料；（二）负责市人民代表大会会议、常务委员会会议、主任会议服务工作；（三）起草常务委员会综合性文件，编印市人民代表大会及其常务委员会刊物；（四）负责文书处理，机要保密、资料管理工作，收集、整理人大工作信息；（五）征集、整理向常务委员会提出的议案，负责对议案、建议、批评和意见处理的催办工作；（六）承办常务委员会任免常务委员会机关工作人员的具体工作；承办人大代表和人民群众对市人民政府、市监察委员会、市中级人民法院、市人民检察院及国家机关工作人员的申诉和意见的具体工作；承办人民群众的来信来访；（七）负责常务委员会机关行政工作、人事保卫工作、离退休干部职工工作；（八）承办常务委员会会议、主任会议、秘书长会议交办的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_1e6d29cf4ee6_43 : Rule :=
  ⟨"常务委员会办公室主要职责：", .role, ["为常务委员会会议、主任会议讨论、决定问题提供法律依据和有关参考资料", "负责市人民代表大会会议、常务委员会会议、主任会议服务工作", "起草常务委员会综合性文件，编印市人民代表大会及其常务委员会刊物", "负责文书处理，机要保密、资料管理工作，收集、整理人大工作信息", "征集、整理向常务委员会提出的议案，负责对议案、建议、批评和意见处理的催办工作", "承办常务委员会任免常务委员会机关工作人员的具体工作；承办人大代表和人民群众对市人民政府、市监察委员会、市中级人民法院、市人民检察院及国家机关工作人员的申诉和意见的具体工作；承办人民群众的来信来访", "负责常务委员会机关行政工作、人事保卫工作、离退休干部职工工作", "承办常务委员会会议、主任会议、秘书长会议交办的其他事项"]⟩
theorem rule_1e6d29cf4ee6_43 (e : Evidence) :
    confirmed check_1e6d29cf4ee6_43 e = true ↔ e.sameCase = true ∧ e.common check_1e6d29cf4ee6_43.head = .yes ∧
      (∃ s ∈ check_1e6d29cf4ee6_43.items, matched check_1e6d29cf4ee6_43 e s = true) ∧
      (requiresAll check_1e6d29cf4ee6_43.mode = true → ∀ s ∈ check_1e6d29cf4ee6_43.items, accounted check_1e6d29cf4ee6_43 e s = true) :=
  confirmed_iff check_1e6d29cf4ee6_43 e
set_option maxRecDepth 4096 in
example : tests check_1e6d29cf4ee6_43 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第五条（节选）　下列重大事项应当向市人大常委会报告，市人大常委会可以提出审议意见，必要时也可以作出决议或者决定：（一）加强社会主义民主法治建设、推进依法治市的重大措施；（二）涉及民族团结、宗教事务和维护社会稳定的重大措施；（三）国民经济建设布局、产业结构调整的重要情况；（四）本级预算执行和其他财政收支的审计情况及查出问题的整改情况；（五）教育、卫生、扶贫、救灾和地方病防治等专项资金的使用、管理情况；（六）国有资产监督管理运营情况；国有企业改革发展情况及市人民政府履行出资人职责情况；（七）环境状况、环境保护目标完成情况、重大环境事件以及对环境和资源有影响的重大建设工程的立项和建设情况；（八）城市总体规划和涉及城市性质、规模、发展方向的总体布局的重大变更；（九）土地利用总体规划、年度利用计划和城镇体系规划、城市规划的执行情况；（十）与人民群众利益密切相关的教育、救灾等政府性基金的使用和管理情况，养老、失业、医疗等社会保障基金以及住房公积金的收缴、使用、管理情况；（十一）名胜古迹保护方面的重大措施；（十二）文物保护工作情况；（十三）市辖行政区域的划分、调整和行政区域名称变更的情况；（十四）食品药品安全、社会治安、城市交通、文化体育等涉及全市群众切身利益的重大决策和重大项目的实施；（十五）给国家、集体和人民生命财产造成重大损失的事故及其他重大突发性事件的处理情况；（十六）市人民政府、市监察委员会、市中级人民法院、市人民检察院提请审议的其他重大事项；（十七）法律、法规规定或者市人大常委会认为需要报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_ae071b282b93_5 : Rule :=
  ⟨"下列重大事项应当向市人大常委会报告，市人大常委会可以提出审议意见，必要时也可以作出决议或者决定：", .candidate, ["加强社会主义民主法治建设、推进依法治市的重大措施", "涉及民族团结、宗教事务和维护社会稳定的重大措施", "国民经济建设布局、产业结构调整的重要情况", "本级预算执行和其他财政收支的审计情况及查出问题的整改情况", "教育、卫生、扶贫、救灾和地方病防治等专项资金的使用、管理情况", "国有资产监督管理运营情况；国有企业改革发展情况及市人民政府履行出资人职责情况", "环境状况、环境保护目标完成情况、重大环境事件以及对环境和资源有影响的重大建设工程的立项和建设情况", "城市总体规划和涉及城市性质、规模、发展方向的总体布局的重大变更", "土地利用总体规划、年度利用计划和城镇体系规划、城市规划的执行情况", "与人民群众利益密切相关的教育、救灾等政府性基金的使用和管理情况，养老、失业、医疗等社会保障基金以及住房公积金的收缴、使用、管理情况", "名胜古迹保护方面的重大措施", "文物保护工作情况", "市辖行政区域的划分、调整和行政区域名称变更的情况", "食品药品安全、社会治安、城市交通、文化体育等涉及全市群众切身利益的重大决策和重大项目的实施", "给国家、集体和人民生命财产造成重大损失的事故及其他重大突发性事件的处理情况", "市人民政府、市监察委员会、市中级人民法院、市人民检察院提请审议的其他重大事项", "法律、法规规定或者市人大常委会认为需要报告的其他重大事项"]⟩
theorem rule_ae071b282b93_5 (e : Evidence) :
    confirmed check_ae071b282b93_5 e = true ↔ e.sameCase = true ∧ e.common check_ae071b282b93_5.head = .yes ∧
      (∃ s ∈ check_ae071b282b93_5.items, matched check_ae071b282b93_5 e s = true) ∧
      (requiresAll check_ae071b282b93_5.mode = true → ∀ s ∈ check_ae071b282b93_5.items, accounted check_ae071b282b93_5 e s = true) :=
  confirmed_iff check_ae071b282b93_5 e
set_option maxRecDepth 4096 in
example : tests check_ae071b282b93_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第二十一条（节选）　养犬人应当遵守下列规定：（一）除携带导盲犬、扶助犬外，不得携犬进入广场、公园、市场、商店、饭店、学校、托幼园所、医院、展览馆、文物保护单位、影剧院、体育场馆、游乐场、候车室、浴池等公共场所；（二）除携带导盲犬、扶助犬外，不得携犬乘坐公共交通工具。
连续编号分项核对·逐项要求的履行记录
-/
def check_56534298c201_21 : Rule :=
  ⟨"养犬人应当遵守下列规定：", .duty, ["除携带导盲犬、扶助犬外，不得携犬进入广场、公园、市场、商店、饭店、学校、托幼园所、医院、展览馆、文物保护单位、影剧院、体育场馆、游乐场、候车室、浴池等公共场所", "除携带导盲犬、扶助犬外，不得携犬乘坐公共交通工具"]⟩
theorem rule_56534298c201_21 (e : Evidence) :
    confirmed check_56534298c201_21 e = true ↔ e.sameCase = true ∧ e.common check_56534298c201_21.head = .yes ∧
      (∃ s ∈ check_56534298c201_21.items, matched check_56534298c201_21 e s = true) ∧
      (requiresAll check_56534298c201_21.mode = true → ∀ s ∈ check_56534298c201_21.items, accounted check_56534298c201_21 e s = true) :=
  confirmed_iff check_56534298c201_21 e
set_option maxRecDepth 4096 in
example : tests check_56534298c201_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第十三条（节选）　城市绿化建设按照下列规定分工负责：（一）公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地按照建设养管责任分工，由城市绿化主管部门负责；（二）居住区绿地由开发建设单位负责，老旧居住区需要建设的绿地由业主或者其委托的物业公司负责；（三）单位附属绿地由本单位负责；（四）公路、铁路在规划控制范围内的绿地由公路、铁路管理单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_e4c762e9c138_13 : Rule :=
  ⟨"城市绿化建设按照下列规定分工负责：", .candidate, ["公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地按照建设养管责任分工，由城市绿化主管部门负责", "居住区绿地由开发建设单位负责，老旧居住区需要建设的绿地由业主或者其委托的物业公司负责", "单位附属绿地由本单位负责", "公路、铁路在规划控制范围内的绿地由公路、铁路管理单位负责"]⟩
theorem rule_e4c762e9c138_13 (e : Evidence) :
    confirmed check_e4c762e9c138_13 e = true ↔ e.sameCase = true ∧ e.common check_e4c762e9c138_13.head = .yes ∧
      (∃ s ∈ check_e4c762e9c138_13.items, matched check_e4c762e9c138_13 e s = true) ∧
      (requiresAll check_e4c762e9c138_13.mode = true → ∀ s ∈ check_e4c762e9c138_13.items, accounted check_e4c762e9c138_13 e s = true) :=
  confirmed_iff check_e4c762e9c138_13 e
set_option maxRecDepth 4096 in
example : tests check_e4c762e9c138_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二十一条（节选）　各类城市绿地按照下列规定进行保护管理：（一）公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地按照建设养管责任分工，由城市绿化主管部门负责；（二）居住区绿地由物业公司负责。
连续编号分项核对·列举事项的分项归属
-/
def check_e4c762e9c138_21 : Rule :=
  ⟨"各类城市绿地按照下列规定进行保护管理：", .candidate, ["公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地按照建设养管责任分工，由城市绿化主管部门负责", "居住区绿地由物业公司负责"]⟩
theorem rule_e4c762e9c138_21 (e : Evidence) :
    confirmed check_e4c762e9c138_21 e = true ↔ e.sameCase = true ∧ e.common check_e4c762e9c138_21.head = .yes ∧
      (∃ s ∈ check_e4c762e9c138_21.items, matched check_e4c762e9c138_21 e s = true) ∧
      (requiresAll check_e4c762e9c138_21.mode = true → ∀ s ∈ check_e4c762e9c138_21.items, accounted check_e4c762e9c138_21 e s = true) :=
  confirmed_iff check_e4c762e9c138_21 e
set_option maxRecDepth 4096 in
example : tests check_e4c762e9c138_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第四十条（节选）　下列区域应当界定城市绿线：（一）现有的公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地；（二）规划的公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地；（三）中心城区城镇开发边界内的河流、湖泊的周边绿地、山坡、林地以及不宜建设的荒地、湿地等生态区域；（四）中心城区城镇开发边界内的风景名胜区、原生林植被、园林文物及古树名木规定的保护范围；（五）其他对城市生态和景观产生重大影响的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_e4c762e9c138_40 : Rule :=
  ⟨"下列区域应当界定城市绿线：", .candidate, ["现有的公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地", "规划的公园绿地、防护绿地、广场用地、附属绿地及其他对城市生态和景观起重要作用的绿地", "中心城区城镇开发边界内的河流、湖泊的周边绿地、山坡、林地以及不宜建设的荒地、湿地等生态区域", "中心城区城镇开发边界内的风景名胜区、原生林植被、园林文物及古树名木规定的保护范围", "其他对城市生态和景观产生重大影响的区域"]⟩
theorem rule_e4c762e9c138_40 (e : Evidence) :
    confirmed check_e4c762e9c138_40 e = true ↔ e.sameCase = true ∧ e.common check_e4c762e9c138_40.head = .yes ∧
      (∃ s ∈ check_e4c762e9c138_40.items, matched check_e4c762e9c138_40 e s = true) ∧
      (requiresAll check_e4c762e9c138_40.mode = true → ∀ s ∈ check_e4c762e9c138_40.items, accounted check_e4c762e9c138_40 e s = true) :=
  confirmed_iff check_e4c762e9c138_40 e
set_option maxRecDepth 4096 in
example : tests check_e4c762e9c138_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第九条（节选）　房屋使用安全责任人承担下列责任：（一）按照规划、设计要求和房屋权属证明记载的用途使用房屋；（二）定期检查、维修房屋，及时消除房屋使用安全隐患；（三）按照规定委托房屋安全鉴定；（四）治理危险房屋；（五）法律、法规规定的其他责任。
连续编号分项核对·列举事项的分项归属
-/
def check_c6254c05db57_9 : Rule :=
  ⟨"房屋使用安全责任人承担下列责任：", .candidate, ["按照规划、设计要求和房屋权属证明记载的用途使用房屋", "定期检查、维修房屋，及时消除房屋使用安全隐患", "按照规定委托房屋安全鉴定", "治理危险房屋", "法律、法规规定的其他责任"]⟩
theorem rule_c6254c05db57_9 (e : Evidence) :
    confirmed check_c6254c05db57_9 e = true ↔ e.sameCase = true ∧ e.common check_c6254c05db57_9.head = .yes ∧
      (∃ s ∈ check_c6254c05db57_9.items, matched check_c6254c05db57_9 e s = true) ∧
      (requiresAll check_c6254c05db57_9.mode = true → ∀ s ∈ check_c6254c05db57_9.items, accounted check_c6254c05db57_9 e s = true) :=
  confirmed_iff check_c6254c05db57_9 e
set_option maxRecDepth 4096 in
example : tests check_c6254c05db57_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第四十九条（节选）　本条例中下列用语的含义：（一）房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定；（二）危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证使用安全的房屋；（三）抗震功能，是指除地震作用计算和抗力计算以外的抗震设计内容，包括抗震构造；（四）建筑主体，是指房屋实体的结构构造，包括屋盖、楼盖、梁、柱、支撑、墙体、连接点和基础等；（五）承重结构，是指直接将本身自重与各种外加作用力系统地传递给基础地基的主要结构构件和其连接接点，包括承重墙体、立杆、柱、框架柱、支墩、楼盖、屋盖、基础、梁、屋架、悬索等；（六）设计使用年限，是指设计规定的结构或者结构构件不需进行大修即可按其预定目的使用的时期；房屋没有设计文件或者设计文件没有规定使用年限的，参照现行的设计使用年限标准确定使用年限；（七）房屋出现异常，是指房屋结构出现重大损伤、损坏或者地基基础处于不稳定状态。
连续编号分项核对·列举事项的分项归属
-/
def check_c6254c05db57_49 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定", "危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证使用安全的房屋", "抗震功能，是指除地震作用计算和抗力计算以外的抗震设计内容，包括抗震构造", "建筑主体，是指房屋实体的结构构造，包括屋盖、楼盖、梁、柱、支撑、墙体、连接点和基础等", "承重结构，是指直接将本身自重与各种外加作用力系统地传递给基础地基的主要结构构件和其连接接点，包括承重墙体、立杆、柱、框架柱、支墩、楼盖、屋盖、基础、梁、屋架、悬索等", "设计使用年限，是指设计规定的结构或者结构构件不需进行大修即可按其预定目的使用的时期；房屋没有设计文件或者设计文件没有规定使用年限的，参照现行的设计使用年限标准确定使用年限", "房屋出现异常，是指房屋结构出现重大损伤、损坏或者地基基础处于不稳定状态"]⟩
theorem rule_c6254c05db57_49 (e : Evidence) :
    confirmed check_c6254c05db57_49 e = true ↔ e.sameCase = true ∧ e.common check_c6254c05db57_49.head = .yes ∧
      (∃ s ∈ check_c6254c05db57_49.items, matched check_c6254c05db57_49 e s = true) ∧
      (requiresAll check_c6254c05db57_49.mode = true → ∀ s ∈ check_c6254c05db57_49.items, accounted check_c6254c05db57_49 e s = true) :=
  confirmed_iff check_c6254c05db57_49 e
set_option maxRecDepth 4096 in
example : tests check_c6254c05db57_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第十六条（节选）　在旅游区(点)及其规划控制区内禁止下列行为:(一)随意摆摊设点，乱堆杂物;(二)倾倒垃圾、污水，超标准排放污染物;(三)采石、开矿、挖沙、毁林、烧荒、捕猎、放牧、筑坟;(四)其他破坏旅游资源和生态环境的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_664afed4335e_16 : Rule :=
  ⟨"在旅游区(点)及其规划控制区内禁止下列行为:", .prohibited, ["随意摆摊设点，乱堆杂物", "倾倒垃圾、污水，超标准排放污染物", "采石、开矿、挖沙、毁林、烧荒、捕猎、放牧、筑坟", "其他破坏旅游资源和生态环境的行为"]⟩
theorem rule_664afed4335e_16 (e : Evidence) :
    confirmed check_664afed4335e_16 e = true ↔ e.sameCase = true ∧ e.common check_664afed4335e_16.head = .yes ∧
      (∃ s ∈ check_664afed4335e_16.items, matched check_664afed4335e_16 e s = true) ∧
      (requiresAll check_664afed4335e_16.mode = true → ∀ s ∈ check_664afed4335e_16.items, accounted check_664afed4335e_16 e s = true) :=
  confirmed_iff check_664afed4335e_16 e
set_option maxRecDepth 4096 in
example : tests check_664afed4335e_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第三十一条（节选）　旅游者在旅游活动中享有下列权利:(一)了解旅游经营者提供服务的内容、标准、费用等方面的真实情况;(二)自主选择旅游经营者及其提供服务的方式和内容；(三)按照旅游合同获得质价相符的服务，拒绝旅游经营者的强制交易行为和合同以外的收费服务；(四)获得符合保障人身、财产安全的服务；(五)人格尊严、宗教信仰和民族风俗习惯受到尊重；(六)合法权益受到损害时，获得相应赔偿；(七)法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_664afed4335e_31 : Rule :=
  ⟨"旅游者在旅游活动中享有下列权利:", .candidate, ["了解旅游经营者提供服务的内容、标准、费用等方面的真实情况", "自主选择旅游经营者及其提供服务的方式和内容", "按照旅游合同获得质价相符的服务，拒绝旅游经营者的强制交易行为和合同以外的收费服务", "获得符合保障人身、财产安全的服务", "人格尊严、宗教信仰和民族风俗习惯受到尊重", "合法权益受到损害时，获得相应赔偿", "法律、法规规定的其他权利"]⟩
theorem rule_664afed4335e_31 (e : Evidence) :
    confirmed check_664afed4335e_31 e = true ↔ e.sameCase = true ∧ e.common check_664afed4335e_31.head = .yes ∧
      (∃ s ∈ check_664afed4335e_31.items, matched check_664afed4335e_31 e s = true) ∧
      (requiresAll check_664afed4335e_31.mode = true → ∀ s ∈ check_664afed4335e_31.items, accounted check_664afed4335e_31 e s = true) :=
  confirmed_iff check_664afed4335e_31 e
set_option maxRecDepth 4096 in
example : tests check_664afed4335e_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第三十四条（节选）　旅游经营者在旅游活动中应当履行下列义务:(一)遵守法律、法规和职业道德，遵循自愿、平等、公平、诚实信用的原则;(二)公开服务项目和收费标准，不以任何手段欺骗或者误导旅游者，不经营国家明令禁止的服务项目;(三)保护旅游者生命财产安全，配合国家有关部门，做好旅游接待工作中的国家安全和保密工作;(四)法律、法规规定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_664afed4335e_34 : Rule :=
  ⟨"旅游经营者在旅游活动中应当履行下列义务:", .duty, ["遵守法律、法规和职业道德，遵循自愿、平等、公平、诚实信用的原则", "公开服务项目和收费标准，不以任何手段欺骗或者误导旅游者，不经营国家明令禁止的服务项目", "保护旅游者生命财产安全，配合国家有关部门，做好旅游接待工作中的国家安全和保密工作", "法律、法规规定的其他义务"]⟩
theorem rule_664afed4335e_34 (e : Evidence) :
    confirmed check_664afed4335e_34 e = true ↔ e.sameCase = true ∧ e.common check_664afed4335e_34.head = .yes ∧
      (∃ s ∈ check_664afed4335e_34.items, matched check_664afed4335e_34 e s = true) ∧
      (requiresAll check_664afed4335e_34.mode = true → ∀ s ∈ check_664afed4335e_34.items, accounted check_664afed4335e_34 e s = true) :=
  confirmed_iff check_664afed4335e_34 e
set_option maxRecDepth 4096 in
example : tests check_664afed4335e_34 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第四十五条（节选）　燃气管理部门应当加强对燃气经营者的日常监管，规范燃气市场，并遵守下列规定：（一）协助有关部门监督燃气经营成本，提出价格调整意见；（二）监督燃气经营者履行定期入户检测以及其他法定义务；（三）对燃气经营者的经营计划实施、产品质量、服务质量、安全生产、服务供应进行监督，定期评估安全生产、服务质量；（四）定期向社会征询对燃气经营者的意见或者建议，受理公众对燃气经营者的投诉；（五）向政府提交年度监督检查报告；（六）在危急或者可能危及公众利益、公共安全等紧急情况下，组织临时接管经营许可项目；（七）依法查处违法经营行为；（八）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_88d370355f8e_45 : Rule :=
  ⟨"燃气管理部门应当加强对燃气经营者的日常监管，规范燃气市场，并遵守下列规定：", .duty, ["协助有关部门监督燃气经营成本，提出价格调整意见", "监督燃气经营者履行定期入户检测以及其他法定义务", "对燃气经营者的经营计划实施、产品质量、服务质量、安全生产、服务供应进行监督，定期评估安全生产、服务质量", "定期向社会征询对燃气经营者的意见或者建议，受理公众对燃气经营者的投诉", "向政府提交年度监督检查报告", "在危急或者可能危及公众利益、公共安全等紧急情况下，组织临时接管经营许可项目", "依法查处违法经营行为", "法律、法规的其他规定"]⟩
theorem rule_88d370355f8e_45 (e : Evidence) :
    confirmed check_88d370355f8e_45 e = true ↔ e.sameCase = true ∧ e.common check_88d370355f8e_45.head = .yes ∧
      (∃ s ∈ check_88d370355f8e_45.items, matched check_88d370355f8e_45 e s = true) ∧
      (requiresAll check_88d370355f8e_45.mode = true → ∀ s ∈ check_88d370355f8e_45.items, accounted check_88d370355f8e_45 e s = true) :=
  confirmed_iff check_88d370355f8e_45 e
set_option maxRecDepth 4096 in
example : tests check_88d370355f8e_45 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第二十九条（节选）　具备下列条件之一的单位或者个人，由各级人民政府给予表彰和奖励：（一）社会治安综合治理工作成绩突出的；（二）预防、制止重大案件和治安灾害事故发生的；（三）检举、揭发、制止违法犯罪活动有功的；（四）见义勇为，与违法犯罪分子斗争有功的；（五）维护治安秩序和公共安全有贡献的。
连续编号分项核对·择一事由的触发
-/
def check_6763d18b9d4d_29 : Rule :=
  ⟨"具备下列条件之一的单位或者个人，由各级人民政府给予表彰和奖励：", .reason, ["社会治安综合治理工作成绩突出的", "预防、制止重大案件和治安灾害事故发生的", "检举、揭发、制止违法犯罪活动有功的", "见义勇为，与违法犯罪分子斗争有功的", "维护治安秩序和公共安全有贡献的"]⟩
theorem rule_6763d18b9d4d_29 (e : Evidence) :
    confirmed check_6763d18b9d4d_29 e = true ↔ e.sameCase = true ∧ e.common check_6763d18b9d4d_29.head = .yes ∧
      (∃ s ∈ check_6763d18b9d4d_29.items, matched check_6763d18b9d4d_29 e s = true) ∧
      (requiresAll check_6763d18b9d4d_29.mode = true → ∀ s ∈ check_6763d18b9d4d_29.items, accounted check_6763d18b9d4d_29 e s = true) :=
  confirmed_iff check_6763d18b9d4d_29 e
set_option maxRecDepth 4096 in
example : tests check_6763d18b9d4d_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第三十条（节选）　违反本条例有下列行为之一的单位或者直接当事人、责任人、负责人，视其情节，分别给予行政处罚或者行政处分：（一）在社会治安综合治理工作中有失职行为，造成后果或者损失的；（二）违反本条例规定发生重大治安问题的；（三）发生可防性刑事案件和治安灾害事故，造成严重后果或者重大损失的；（四）因本部门工作失职，影响和扰乱社会治安秩序的；（五）对刑事、治安案件故意隐匿不报，弄虚作假的。
连续编号分项核对·择一事由的触发
-/
def check_6763d18b9d4d_30 : Rule :=
  ⟨"违反本条例有下列行为之一的单位或者直接当事人、责任人、负责人，视其情节，分别给予行政处罚或者行政处分：", .reason, ["在社会治安综合治理工作中有失职行为，造成后果或者损失的", "违反本条例规定发生重大治安问题的", "发生可防性刑事案件和治安灾害事故，造成严重后果或者重大损失的", "因本部门工作失职，影响和扰乱社会治安秩序的", "对刑事、治安案件故意隐匿不报，弄虚作假的"]⟩
theorem rule_6763d18b9d4d_30 (e : Evidence) :
    confirmed check_6763d18b9d4d_30 e = true ↔ e.sameCase = true ∧ e.common check_6763d18b9d4d_30.head = .yes ∧
      (∃ s ∈ check_6763d18b9d4d_30.items, matched check_6763d18b9d4d_30 e s = true) ∧
      (requiresAll check_6763d18b9d4d_30.mode = true → ∀ s ∈ check_6763d18b9d4d_30.items, accounted check_6763d18b9d4d_30 e s = true) :=
  confirmed_iff check_6763d18b9d4d_30 e
set_option maxRecDepth 4096 in
example : tests check_6763d18b9d4d_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
