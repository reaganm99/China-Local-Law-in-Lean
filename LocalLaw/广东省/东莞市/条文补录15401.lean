import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第三十九条（节选）　违反本条例第二十五条第二款第一项至第三项，有下列情形之一的，由公安机关对携犬人处以警告，警告后不改正的，处以二百元罚款：（一）未为犬只佩戴犬牌的；（二）未用长度两米以内的牵引带牵领或者装入笼内或者袋内的；（三）除装入笼内或者袋内外，未为犬只佩戴口嚼或者嘴套的。
连续编号分项核对·择一事由的触发
-/
def check_f7977615917f_39 : Rule :=
  ⟨"违反本条例第二十五条第二款第一项至第三项，有下列情形之一的，由公安机关对携犬人处以警告，警告后不改正的，处以二百元罚款：", .reason, ["未为犬只佩戴犬牌的", "未用长度两米以内的牵引带牵领或者装入笼内或者袋内的", "除装入笼内或者袋内外，未为犬只佩戴口嚼或者嘴套的"]⟩
theorem rule_f7977615917f_39 (e : Evidence) :
    confirmed check_f7977615917f_39 e = true ↔ e.sameCase = true ∧ e.common check_f7977615917f_39.head = .yes ∧
      (∃ s ∈ check_f7977615917f_39.items, matched check_f7977615917f_39 e s = true) ∧
      (requiresAll check_f7977615917f_39.mode = true → ∀ s ∈ check_f7977615917f_39.items, accounted check_f7977615917f_39 e s = true) :=
  confirmed_iff check_f7977615917f_39 e
set_option maxRecDepth 4096 in
example : tests check_f7977615917f_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第三条（节选）　城中村改造应当增进公共利益，推进实现下列目标：（一）加强基础设施和公共设施建设，消除公共卫生和城市安全风险隐患；（二）提升整体居住品质，改善人居综合环境；（三）提升土地利用效率，促进产业转型升级；（四）加强历史文化保护，塑造城市特色风貌；（五）夯实基层治理基础，提高社会综合治理水平。
连续编号分项核对·列举事项的分项归属
-/
def check_6f9e7ad19338_3 : Rule :=
  ⟨"城中村改造应当增进公共利益，推进实现下列目标：", .candidate, ["加强基础设施和公共设施建设，消除公共卫生和城市安全风险隐患", "提升整体居住品质，改善人居综合环境", "提升土地利用效率，促进产业转型升级", "加强历史文化保护，塑造城市特色风貌", "夯实基层治理基础，提高社会综合治理水平"]⟩
theorem rule_6f9e7ad19338_3 (e : Evidence) :
    confirmed check_6f9e7ad19338_3 e = true ↔ e.sameCase = true ∧ e.common check_6f9e7ad19338_3.head = .yes ∧
      (∃ s ∈ check_6f9e7ad19338_3.items, matched check_6f9e7ad19338_3 e s = true) ∧
      (requiresAll check_6f9e7ad19338_3.mode = true → ∀ s ∈ check_6f9e7ad19338_3.items, accounted check_6f9e7ad19338_3 e s = true) :=
  confirmed_iff check_6f9e7ad19338_3 e
set_option maxRecDepth 4096 in
example : tests check_6f9e7ad19338_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十三条（节选）　市容和环境卫生责任区的责任人应当在责任区范围内履行下列责任：（一）保持市容整洁，无乱摆卖、乱拉挂、乱张贴、乱堆放、乱扔吐、乱搭建等行为；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，无鼠蝇蚊蟑等病媒生物孳生地；（三）保持水域卫生整洁，不得将废弃物排入水体，及时清除漂浮废弃物；（四）配合环境卫生作业单位作业；（五）发现责任区内有影响市容和环境卫生或者损坏环境卫生设施行为的，予以制止；不听劝阻或者可能产生严重后果的，及时向城市管理综合执法部门报告；（六）在道路清扫、城市绿化、车辆清洗等作业中，鼓励优先使用符合标准要求的再生水；（七）法律、法规规定的其他市容和环境卫生责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_fa0e74f8f417_13 : Rule :=
  ⟨"市容和环境卫生责任区的责任人应当在责任区范围内履行下列责任：", .duty, ["保持市容整洁，无乱摆卖、乱拉挂、乱张贴、乱堆放、乱扔吐、乱搭建等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，无鼠蝇蚊蟑等病媒生物孳生地", "保持水域卫生整洁，不得将废弃物排入水体，及时清除漂浮废弃物", "配合环境卫生作业单位作业", "发现责任区内有影响市容和环境卫生或者损坏环境卫生设施行为的，予以制止；不听劝阻或者可能产生严重后果的，及时向城市管理综合执法部门报告", "在道路清扫、城市绿化、车辆清洗等作业中，鼓励优先使用符合标准要求的再生水", "法律、法规规定的其他市容和环境卫生责任"]⟩
theorem rule_fa0e74f8f417_13 (e : Evidence) :
    confirmed check_fa0e74f8f417_13 e = true ↔ e.sameCase = true ∧ e.common check_fa0e74f8f417_13.head = .yes ∧
      (∃ s ∈ check_fa0e74f8f417_13.items, matched check_fa0e74f8f417_13 e s = true) ∧
      (requiresAll check_fa0e74f8f417_13.mode = true → ∀ s ∈ check_fa0e74f8f417_13.items, accounted check_fa0e74f8f417_13 e s = true) :=
  confirmed_iff check_fa0e74f8f417_13 e
set_option maxRecDepth 4096 in
example : tests check_fa0e74f8f417_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第三十二条（节选）　政务服务单位以及医疗、供水、供电、燃气、金融、邮政、通信、交通、旅游等公共服务机构工作人员应当自觉遵守以下行为规范：（一）着装整洁，举止得体，语言文明规范，服务热情周到；（二）遵守职业规范和服务管理规定，不得违法、违规泄露服务对象的个人信息。
连续编号分项核对·逐项要求的履行记录
-/
def check_c6ed0a405891_32 : Rule :=
  ⟨"政务服务单位以及医疗、供水、供电、燃气、金融、邮政、通信、交通、旅游等公共服务机构工作人员应当自觉遵守以下行为规范：", .duty, ["着装整洁，举止得体，语言文明规范，服务热情周到", "遵守职业规范和服务管理规定，不得违法、违规泄露服务对象的个人信息"]⟩
theorem rule_c6ed0a405891_32 (e : Evidence) :
    confirmed check_c6ed0a405891_32 e = true ↔ e.sameCase = true ∧ e.common check_c6ed0a405891_32.head = .yes ∧
      (∃ s ∈ check_c6ed0a405891_32.items, matched check_c6ed0a405891_32 e s = true) ∧
      (requiresAll check_c6ed0a405891_32.mode = true → ∀ s ∈ check_c6ed0a405891_32.items, accounted check_c6ed0a405891_32 e s = true) :=
  confirmed_iff check_c6ed0a405891_32 e
set_option maxRecDepth 4096 in
example : tests check_c6ed0a405891_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第三十五条（节选）　加强流动人口服务与管理，做好以下促进工作：（一）公安机关负责流动人口的居住登记、居住变更登记和居住证管理工作；（二）文化广电旅游体育部门根据流动人口群体的特点与需求，提供相应的公共文化服务，组织开展各类文化活动，满足流动人口精神文化需求；（三）教育部门将流动人口子女教育纳入教育事业发展规划，督促和指导中小学校做好流动人口子女教育工作；（四）人力资源和社会保障部门为具有就业意愿的流动人口开展就业技能培训；（五）鼓励行业协会、商会等社会力量建立流动人口服务机制，为流动人口的生活、教育、劳动就业、职业病防治等提供指导和帮助；（六）其他与流动人口服务与管理相关的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_c6ed0a405891_35 : Rule :=
  ⟨"加强流动人口服务与管理，做好以下促进工作：", .candidate, ["公安机关负责流动人口的居住登记、居住变更登记和居住证管理工作", "文化广电旅游体育部门根据流动人口群体的特点与需求，提供相应的公共文化服务，组织开展各类文化活动，满足流动人口精神文化需求", "教育部门将流动人口子女教育纳入教育事业发展规划，督促和指导中小学校做好流动人口子女教育工作", "人力资源和社会保障部门为具有就业意愿的流动人口开展就业技能培训", "鼓励行业协会、商会等社会力量建立流动人口服务机制，为流动人口的生活、教育、劳动就业、职业病防治等提供指导和帮助", "其他与流动人口服务与管理相关的工作"]⟩
theorem rule_c6ed0a405891_35 (e : Evidence) :
    confirmed check_c6ed0a405891_35 e = true ↔ e.sameCase = true ∧ e.common check_c6ed0a405891_35.head = .yes ∧
      (∃ s ∈ check_c6ed0a405891_35.items, matched check_c6ed0a405891_35 e s = true) ∧
      (requiresAll check_c6ed0a405891_35.mode = true → ∀ s ∈ check_c6ed0a405891_35.items, accounted check_c6ed0a405891_35 e s = true) :=
  confirmed_iff check_c6ed0a405891_35 e
set_option maxRecDepth 4096 in
example : tests check_c6ed0a405891_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第三十九条（节选）　有关部门应当加大不文明行为治理力度，依据各自职责对以下重点领域不文明行为进行治理：（一）发展改革部门应当会同其他行业主管部门共同健全诚信建设长效机制，加强社会信用体系建设和诚信宣传教育体系建设，宣传诚信理念，弘扬诚信文化，褒扬诚信典型，依法实施失信惩戒，提高全社会文明诚信意识；（二）公安机关应当及时制止和规范治安、交通等领域的不文明行为，提高社会文明程度；（三）交通运输部门应当开展公共交通运输文明出行法治宣传和公路交通出行信息服务工作，加强对公共交通工具运营单位的监督管理，提高从业者的职业道德和文明素质，提升服务水平；（四）网络信息安全部门应当会同公安、教育等部门推动网络文明建设，制定互联网文明行为规范，加强网络空间治理、净化网络环境；完善互联网信息监测管理机制，加强对网络不文明行为的监测、预警和治理；（五）卫生健康部门应当开展公共卫生文明治理活动，组织全社会采取以环境治理为主的病媒生物综合预防控制措施，制止公共卫生方面的不文明行为，消除病媒生物孳生条件，提高城乡环境卫生整体水平；监督医疗卫生机构内的公共厕所、垃圾收集、下水道等易孳生病媒生物的场所，完善和落实病媒生物预防控制措施；（六）教育、商务、文化广电旅游体育、市场监管、农业农村等部门应当按照各自职能认真履行行政监督管理职责，及时发现、制止、查处相关领域不文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_c6ed0a405891_39 : Rule :=
  ⟨"有关部门应当加大不文明行为治理力度，依据各自职责对以下重点领域不文明行为进行治理：", .candidate, ["发展改革部门应当会同其他行业主管部门共同健全诚信建设长效机制，加强社会信用体系建设和诚信宣传教育体系建设，宣传诚信理念，弘扬诚信文化，褒扬诚信典型，依法实施失信惩戒，提高全社会文明诚信意识", "公安机关应当及时制止和规范治安、交通等领域的不文明行为，提高社会文明程度", "交通运输部门应当开展公共交通运输文明出行法治宣传和公路交通出行信息服务工作，加强对公共交通工具运营单位的监督管理，提高从业者的职业道德和文明素质，提升服务水平", "网络信息安全部门应当会同公安、教育等部门推动网络文明建设，制定互联网文明行为规范，加强网络空间治理、净化网络环境；完善互联网信息监测管理机制，加强对网络不文明行为的监测、预警和治理", "卫生健康部门应当开展公共卫生文明治理活动，组织全社会采取以环境治理为主的病媒生物综合预防控制措施，制止公共卫生方面的不文明行为，消除病媒生物孳生条件，提高城乡环境卫生整体水平；监督医疗卫生机构内的公共厕所、垃圾收集、下水道等易孳生病媒生物的场所，完善和落实病媒生物预防控制措施", "教育、商务、文化广电旅游体育、市场监管、农业农村等部门应当按照各自职能认真履行行政监督管理职责，及时发现、制止、查处相关领域不文明行为"]⟩
theorem rule_c6ed0a405891_39 (e : Evidence) :
    confirmed check_c6ed0a405891_39 e = true ↔ e.sameCase = true ∧ e.common check_c6ed0a405891_39.head = .yes ∧
      (∃ s ∈ check_c6ed0a405891_39.items, matched check_c6ed0a405891_39 e s = true) ∧
      (requiresAll check_c6ed0a405891_39.mode = true → ∀ s ∈ check_c6ed0a405891_39.items, accounted check_c6ed0a405891_39 e s = true) :=
  confirmed_iff check_c6ed0a405891_39 e
set_option maxRecDepth 4096 in
example : tests check_c6ed0a405891_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第十五条（节选）　下列区域不得设置消纳场或者专门存放地：（一）饮用水源保护区、自然保护区、自然公园、泥石流易发区和崩塌、滑坡危险区；（二）河道、湖泊、滩涂和水利工程管理范围；（三）危及铁路、公路、桥梁、隧道等设施安全的区域；（四）危及基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域；（五）港口和航道保护区范围；（六）其他依法不能设置消纳场或者专门存放地的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_de37a1221e66_15 : Rule :=
  ⟨"下列区域不得设置消纳场或者专门存放地：", .prohibited, ["饮用水源保护区、自然保护区、自然公园、泥石流易发区和崩塌、滑坡危险区", "河道、湖泊、滩涂和水利工程管理范围", "危及铁路、公路、桥梁、隧道等设施安全的区域", "危及基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域", "港口和航道保护区范围", "其他依法不能设置消纳场或者专门存放地的区域"]⟩
theorem rule_de37a1221e66_15 (e : Evidence) :
    confirmed check_de37a1221e66_15 e = true ↔ e.sameCase = true ∧ e.common check_de37a1221e66_15.head = .yes ∧
      (∃ s ∈ check_de37a1221e66_15.items, matched check_de37a1221e66_15 e s = true) ∧
      (requiresAll check_de37a1221e66_15.mode = true → ∀ s ∈ check_de37a1221e66_15.items, accounted check_de37a1221e66_15 e s = true) :=
  confirmed_iff check_de37a1221e66_15 e
set_option maxRecDepth 4096 in
example : tests check_de37a1221e66_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第十六条（节选）　禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的生产建设活动：（一）容易发生水土流失的沟壑边坡、沟头上部及山脊地带；（二）河道、山塘及其周边地带；（三）重大基础设施管理和保护范围；（四）湿地区域；（五）其他崩塌、滑坡危险区及泥石流易发区。
连续编号分项核对·列举禁令的行为命中
-/
def check_de37a1221e66_16 : Rule :=
  ⟨"禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的生产建设活动：", .prohibited, ["容易发生水土流失的沟壑边坡、沟头上部及山脊地带", "河道、山塘及其周边地带", "重大基础设施管理和保护范围", "湿地区域", "其他崩塌、滑坡危险区及泥石流易发区"]⟩
theorem rule_de37a1221e66_16 (e : Evidence) :
    confirmed check_de37a1221e66_16 e = true ↔ e.sameCase = true ∧ e.common check_de37a1221e66_16.head = .yes ∧
      (∃ s ∈ check_de37a1221e66_16.items, matched check_de37a1221e66_16 e s = true) ∧
      (requiresAll check_de37a1221e66_16.mode = true → ∀ s ∈ check_de37a1221e66_16.items, accounted check_de37a1221e66_16 e s = true) :=
  confirmed_iff check_de37a1221e66_16 e
set_option maxRecDepth 4096 in
example : tests check_de37a1221e66_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第二十一条（节选）　零散工业废水处理单位检测或者转移废水时，发现零散工业废水产生单位有下列情形的，应当及时向所在辖区生态环境部门报告：（一）零散工业废水收集、储存设施存在滴、漏、渗、溢现象的；（二）将危险废物与零散工业废水进行混合收集、储存的；（三）将危险废物加注零散工业废水或者清水后当作废水进行委托转移的；（四）未办理环境影响评价文件、排污许可证或者未在排污许可登记表载明零散工业废水的转移量和转移去向的；（五）法律、法规禁止的其他对环境有损害的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_5075cc15ef91_21 : Rule :=
  ⟨"零散工业废水处理单位检测或者转移废水时，发现零散工业废水产生单位有下列情形的，应当及时向所在辖区生态环境部门报告：", .candidate, ["零散工业废水收集、储存设施存在滴、漏、渗、溢现象的", "将危险废物与零散工业废水进行混合收集、储存的", "将危险废物加注零散工业废水或者清水后当作废水进行委托转移的", "未办理环境影响评价文件、排污许可证或者未在排污许可登记表载明零散工业废水的转移量和转移去向的", "法律、法规禁止的其他对环境有损害的行为"]⟩
theorem rule_5075cc15ef91_21 (e : Evidence) :
    confirmed check_5075cc15ef91_21 e = true ↔ e.sameCase = true ∧ e.common check_5075cc15ef91_21.head = .yes ∧
      (∃ s ∈ check_5075cc15ef91_21.items, matched check_5075cc15ef91_21 e s = true) ∧
      (requiresAll check_5075cc15ef91_21.mode = true → ∀ s ∈ check_5075cc15ef91_21.items, accounted check_5075cc15ef91_21 e s = true) :=
  confirmed_iff check_5075cc15ef91_21 e
set_option maxRecDepth 4096 in
example : tests check_5075cc15ef91_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第十四条（节选）　市人民政府、镇人民政府（街道办事处）根据非物质文化遗产代表性项目的属性、特点以及存续状况实行下列分类保护方式：（一）对体现优秀传统文化，具有历史、文学、艺术、科学价值，但已丧失传承人、客观存续条件已消失或者基本消失的非物质文化遗产代表性项目实行记忆性保护，通过收集文字、图片、音像等相关资料和实物，建立档案库；（二）对急需保护、活态传承较为困难的非物质文化遗产代表性项目实行抢救性保护，制定抢救保护方案，优先安排非物质文化遗产保护经费，收集、收藏和修缮非物质文化遗产实物、资料、场所，并采用技术手段，记录、整理代表性项目的历史、表现形式、技艺流程以及代表性传承人掌握的相关知识和技艺等；（三）对具有生产性技艺和社会需求，能够转化为文化产品或者文化服务的传统技艺、传统美术、传统医药等非物质文化遗产代表性项目，引导和支持发展传统工艺、文化创意等产业，并应当通过培育和开发市场、完善和创新产品或者服务、建立生产性保护示范基地、引导金融机构提供金融支持等方式，实行生产性保护；（四）对受众较为广泛，活态传承基础较好的非物质文化遗产代表性项目，指导项目保护单位通过培养后继人才，提供必要场所和资金，开展项目保护优秀实践案例和创新案例遴选，记录、整理、出版有关技艺资料，加强宣传推广等方式，实行传承性保护。
连续编号分项核对·列举事项的分项归属
-/
def check_3dc571c50201_14 : Rule :=
  ⟨"市人民政府、镇人民政府（街道办事处）根据非物质文化遗产代表性项目的属性、特点以及存续状况实行下列分类保护方式：", .candidate, ["对体现优秀传统文化，具有历史、文学、艺术、科学价值，但已丧失传承人、客观存续条件已消失或者基本消失的非物质文化遗产代表性项目实行记忆性保护，通过收集文字、图片、音像等相关资料和实物，建立档案库", "对急需保护、活态传承较为困难的非物质文化遗产代表性项目实行抢救性保护，制定抢救保护方案，优先安排非物质文化遗产保护经费，收集、收藏和修缮非物质文化遗产实物、资料、场所，并采用技术手段，记录、整理代表性项目的历史、表现形式、技艺流程以及代表性传承人掌握的相关知识和技艺等", "对具有生产性技艺和社会需求，能够转化为文化产品或者文化服务的传统技艺、传统美术、传统医药等非物质文化遗产代表性项目，引导和支持发展传统工艺、文化创意等产业，并应当通过培育和开发市场、完善和创新产品或者服务、建立生产性保护示范基地、引导金融机构提供金融支持等方式，实行生产性保护", "对受众较为广泛，活态传承基础较好的非物质文化遗产代表性项目，指导项目保护单位通过培养后继人才，提供必要场所和资金，开展项目保护优秀实践案例和创新案例遴选，记录、整理、出版有关技艺资料，加强宣传推广等方式，实行传承性保护"]⟩
theorem rule_3dc571c50201_14 (e : Evidence) :
    confirmed check_3dc571c50201_14 e = true ↔ e.sameCase = true ∧ e.common check_3dc571c50201_14.head = .yes ∧
      (∃ s ∈ check_3dc571c50201_14.items, matched check_3dc571c50201_14 e s = true) ∧
      (requiresAll check_3dc571c50201_14.mode = true → ∀ s ∈ check_3dc571c50201_14.items, accounted check_3dc571c50201_14 e s = true) :=
  confirmed_iff check_3dc571c50201_14 e
set_option maxRecDepth 4096 in
example : tests check_3dc571c50201_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
