import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十二条（节选）　二级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：（一）本条例第十一条规定可以建设的项目；（二）市人民政府依法批准的其他项目。
连续编号分项核对·列举事项的分项归属
-/
def check_3672ba66ac04_12 : Rule :=
  ⟨"二级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：", .candidate, ["本条例第十一条规定可以建设的项目", "市人民政府依法批准的其他项目"]⟩
theorem rule_3672ba66ac04_12 (e : Evidence) :
    confirmed check_3672ba66ac04_12 e = true ↔ e.sameCase = true ∧ e.common check_3672ba66ac04_12.head = .yes ∧
      (∃ s ∈ check_3672ba66ac04_12.items, matched check_3672ba66ac04_12 e s = true) ∧
      (requiresAll check_3672ba66ac04_12.mode = true → ∀ s ∈ check_3672ba66ac04_12.items, accounted check_3672ba66ac04_12 e s = true) :=
  confirmed_iff check_3672ba66ac04_12 e
set_option maxRecDepth 4096 in
example : tests check_3672ba66ac04_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第四条（节选）　下列重大事项，应当经市人大常委会讨论，并作出决定、决议：（一）保证宪法、法律、法规和上级人大及其常委会、本级人大及其常委会的决定、决议在本行政区域内得到遵守和执行的重大措施；（二）中共本溪市委建议由市人大常委会作出决定、决议的重大事项；（三）市人民代表大会交付审议并需要作出决议、决定的事项；（四）推进依法治市，加强社会主义民主法治建设的重大决策和部署；（五）全市经济社会发展和涉及人民群众切身利益的重要改革方案；（六）本级国民经济和社会发展规划计划、预算的调整方案，本级决算；（七）涉及教育、科技、文化、卫生、体育、人口、民政、民族、宗教、生态环境、资源保护、公共安全、社会保障等方面的重大措施；（八）撤销市人民政府不适当的决定、命令或者县（区）人大及其常委会不适当的决定、决议；（九）在市人民代表大会闭会期间，对市人大代表逮捕或者刑事审判以及采取法律规定的其他限制人身自由措施的事项；（十）授予或撤销地方荣誉称号；（十一）全市性节日、市花、市树等确定和变更；（十二）市人民政府、市监察委员会、市中级人民法院、市人民检察院提请审议并作出决定、决议的其他事项；（十三）法律、法规规定应当由市人大常委会审议并作出决议、决定的其他事项；（十四）市人大常委会认为应当讨论、决定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e38eebb4a9e8_4 : Rule :=
  ⟨"下列重大事项，应当经市人大常委会讨论，并作出决定、决议：", .candidate, ["保证宪法、法律、法规和上级人大及其常委会、本级人大及其常委会的决定、决议在本行政区域内得到遵守和执行的重大措施", "中共本溪市委建议由市人大常委会作出决定、决议的重大事项", "市人民代表大会交付审议并需要作出决议、决定的事项", "推进依法治市，加强社会主义民主法治建设的重大决策和部署", "全市经济社会发展和涉及人民群众切身利益的重要改革方案", "本级国民经济和社会发展规划计划、预算的调整方案，本级决算", "涉及教育、科技、文化、卫生、体育、人口、民政、民族、宗教、生态环境、资源保护、公共安全、社会保障等方面的重大措施", "撤销市人民政府不适当的决定、命令或者县（区）人大及其常委会不适当的决定、决议", "在市人民代表大会闭会期间，对市人大代表逮捕或者刑事审判以及采取法律规定的其他限制人身自由措施的事项", "授予或撤销地方荣誉称号", "全市性节日、市花、市树等确定和变更", "市人民政府、市监察委员会、市中级人民法院、市人民检察院提请审议并作出决定、决议的其他事项", "法律、法规规定应当由市人大常委会审议并作出决议、决定的其他事项", "市人大常委会认为应当讨论、决定的其他事项"]⟩
theorem rule_e38eebb4a9e8_4 (e : Evidence) :
    confirmed check_e38eebb4a9e8_4 e = true ↔ e.sameCase = true ∧ e.common check_e38eebb4a9e8_4.head = .yes ∧
      (∃ s ∈ check_e38eebb4a9e8_4.items, matched check_e38eebb4a9e8_4 e s = true) ∧
      (requiresAll check_e38eebb4a9e8_4.mode = true → ∀ s ∈ check_e38eebb4a9e8_4.items, accounted check_e38eebb4a9e8_4 e s = true) :=
  confirmed_iff check_e38eebb4a9e8_4 e
set_option maxRecDepth 4096 in
example : tests check_e38eebb4a9e8_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第五条（节选）　下列重大事项，应当向市人大常委会报告，市人大常委会会议审议后可以依法作出决定、决议，也可以提出审议意见并转送有关国家机关研究办理：（一）执行市人大及其常委会决定、决议的情况；（二）执行法律、法规和开展重要的执法检查的情况；（三）办理市人大代表提出的建议、批评和意见的情况；（四）市国民经济和社会发展计划、预算执行情况；（五）实施国民经济和社会发展五年规划中期评估情况；（六）市本级财政预算执行和其他财政收支的审计情况及查出问题整改情况；（七）市本级财政性资金投入的重大或者重要公共设施建设项目工程的立项前期决策和建设情况；（八）地方政府债务管理情况；（九）国有资产监督管理的重要情况；（十）城市总体规划、环境保护规划等重要规划的编制、修改和实施情况；（十一）环境状况和环境保护目标完成情况以及重大环境事件；（十二）重大突发事件，给国家、集体和人民生命财产造成重大损害的事故，严重自然灾害及其处理情况；（十三）地方国家机关廉政建设情况以及对市人大及其常委会选举或者任命人员违法违纪的处理情况；（十四）市人民政府、市监察委员会、市中级人民法院、市人民检察院认为需要向市人大常委会报告的其他事项；（十五）市人大常委会认为需要报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e38eebb4a9e8_5 : Rule :=
  ⟨"下列重大事项，应当向市人大常委会报告，市人大常委会会议审议后可以依法作出决定、决议，也可以提出审议意见并转送有关国家机关研究办理：", .candidate, ["执行市人大及其常委会决定、决议的情况", "执行法律、法规和开展重要的执法检查的情况", "办理市人大代表提出的建议、批评和意见的情况", "市国民经济和社会发展计划、预算执行情况", "实施国民经济和社会发展五年规划中期评估情况", "市本级财政预算执行和其他财政收支的审计情况及查出问题整改情况", "市本级财政性资金投入的重大或者重要公共设施建设项目工程的立项前期决策和建设情况", "地方政府债务管理情况", "国有资产监督管理的重要情况", "城市总体规划、环境保护规划等重要规划的编制、修改和实施情况", "环境状况和环境保护目标完成情况以及重大环境事件", "重大突发事件，给国家、集体和人民生命财产造成重大损害的事故，严重自然灾害及其处理情况", "地方国家机关廉政建设情况以及对市人大及其常委会选举或者任命人员违法违纪的处理情况", "市人民政府、市监察委员会、市中级人民法院、市人民检察院认为需要向市人大常委会报告的其他事项", "市人大常委会认为需要报告的其他事项"]⟩
theorem rule_e38eebb4a9e8_5 (e : Evidence) :
    confirmed check_e38eebb4a9e8_5 e = true ↔ e.sameCase = true ∧ e.common check_e38eebb4a9e8_5.head = .yes ∧
      (∃ s ∈ check_e38eebb4a9e8_5.items, matched check_e38eebb4a9e8_5 e s = true) ∧
      (requiresAll check_e38eebb4a9e8_5.mode = true → ∀ s ∈ check_e38eebb4a9e8_5.items, accounted check_e38eebb4a9e8_5 e s = true) :=
  confirmed_iff check_e38eebb4a9e8_5 e
set_option maxRecDepth 4096 in
example : tests check_e38eebb4a9e8_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文节选
第二条（节选）　本规定所指公共场所是指下列场所：（一）影剧院（俱乐部）的观众厅，录像厅（室）、游艺厅（室）、歌舞厅（室）、音乐茶座（室）；（二）室内体育馆（场）的观众厅和比赛厅；（三）图书馆的阅览室，博物馆、美术馆和展览馆的展示厅；（四）会议室（厅）；（五）大、中、小学校的教室、宿舍及其他未成年人集中活动的室内场所；（六）幼儿园、托儿所园区；（七）医疗单位的候诊室、诊疗室、病房区；（八）车站的候车厅（室）、售票厅（室）及公共汽（电）车等公共交通工具内；（九）商店（场）、书店、邮电局和银行的营业场所；（十）法律、法规规定不准吸烟的其他公共场所。
连续编号分项核对·列举事项的分项归属
-/
def check_00c9a1bca066_2 : Rule :=
  ⟨"本规定所指公共场所是指下列场所：", .candidate, ["影剧院（俱乐部）的观众厅，录像厅（室）、游艺厅（室）、歌舞厅（室）、音乐茶座（室）", "室内体育馆（场）的观众厅和比赛厅", "图书馆的阅览室，博物馆、美术馆和展览馆的展示厅", "会议室（厅）", "大、中、小学校的教室、宿舍及其他未成年人集中活动的室内场所", "幼儿园、托儿所园区", "医疗单位的候诊室、诊疗室、病房区", "车站的候车厅（室）、售票厅（室）及公共汽（电）车等公共交通工具内", "商店（场）、书店、邮电局和银行的营业场所", "法律、法规规定不准吸烟的其他公共场所"]⟩
theorem rule_00c9a1bca066_2 (e : Evidence) :
    confirmed check_00c9a1bca066_2 e = true ↔ e.sameCase = true ∧ e.common check_00c9a1bca066_2.head = .yes ∧
      (∃ s ∈ check_00c9a1bca066_2.items, matched check_00c9a1bca066_2 e s = true) ∧
      (requiresAll check_00c9a1bca066_2.mode = true → ∀ s ∈ check_00c9a1bca066_2.items, accounted check_00c9a1bca066_2 e s = true) :=
  confirmed_iff check_00c9a1bca066_2 e
set_option maxRecDepth 4096 in
example : tests check_00c9a1bca066_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第四十五条（节选）　禁止擅自改变用水性质和用途、转供城市公共供水及下列盗用城市公共供水的行为：（一）擅自在城市公共供水管道及附属设施上打孔、连接管道取水；（二）在水表前取水；（三）故意损坏或者擅自更换、拆除水表（含开启铅封）取水；（四）故意干扰水表的正常运行，致使计量减少或不计量取水；（五）非消防需要动用公共消防供水设施取水；（六）非法充值结算水表磁卡；（七）其他盗用城市公共供水的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_2e50890532d3_45 : Rule :=
  ⟨"禁止擅自改变用水性质和用途、转供城市公共供水及下列盗用城市公共供水的行为：", .prohibited, ["擅自在城市公共供水管道及附属设施上打孔、连接管道取水", "在水表前取水", "故意损坏或者擅自更换、拆除水表（含开启铅封）取水", "故意干扰水表的正常运行，致使计量减少或不计量取水", "非消防需要动用公共消防供水设施取水", "非法充值结算水表磁卡", "其他盗用城市公共供水的行为"]⟩
theorem rule_2e50890532d3_45 (e : Evidence) :
    confirmed check_2e50890532d3_45 e = true ↔ e.sameCase = true ∧ e.common check_2e50890532d3_45.head = .yes ∧
      (∃ s ∈ check_2e50890532d3_45.items, matched check_2e50890532d3_45 e s = true) ∧
      (requiresAll check_2e50890532d3_45.mode = true → ∀ s ∈ check_2e50890532d3_45.items, accounted check_2e50890532d3_45 e s = true) :=
  confirmed_iff check_2e50890532d3_45 e
set_option maxRecDepth 4096 in
example : tests check_2e50890532d3_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第六条（节选）　权利人（申请人）按下列规定申请房屋权属登记：（一）权利人（申请人）为法人、其他组织的，应当使用其法定名称，由其法定代表人申请；（二）权利人（申请人）为自然人的，应当使用其身份证件上的姓名；（三）权利人（申请人）委托代理人申请房屋权属登记时，代理人除向登记机关交验代理人的有效证件外，还应当向登记机关提交权利人（申请人）经过公证的书面委托书；（四）共有的房屋，由其共有人共同申请。
连续编号分项核对·列举事项的分项归属
-/
def check_20d1ccc376ad_6 : Rule :=
  ⟨"权利人（申请人）按下列规定申请房屋权属登记：", .candidate, ["权利人（申请人）为法人、其他组织的，应当使用其法定名称，由其法定代表人申请", "权利人（申请人）为自然人的，应当使用其身份证件上的姓名", "权利人（申请人）委托代理人申请房屋权属登记时，代理人除向登记机关交验代理人的有效证件外，还应当向登记机关提交权利人（申请人）经过公证的书面委托书", "共有的房屋，由其共有人共同申请"]⟩
theorem rule_20d1ccc376ad_6 (e : Evidence) :
    confirmed check_20d1ccc376ad_6 e = true ↔ e.sameCase = true ∧ e.common check_20d1ccc376ad_6.head = .yes ∧
      (∃ s ∈ check_20d1ccc376ad_6.items, matched check_20d1ccc376ad_6 e s = true) ∧
      (requiresAll check_20d1ccc376ad_6.mode = true → ∀ s ∈ check_20d1ccc376ad_6.items, accounted check_20d1ccc376ad_6 e s = true) :=
  confirmed_iff check_20d1ccc376ad_6 e
set_option maxRecDepth 4096 in
example : tests check_20d1ccc376ad_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十一条（节选）　绿地建设按照下列规定分工负责：（一）城市人民政府投资的公园绿地、道路广场绿地、市政设施绿地、防护绿地等，由城市绿化行政主管部门或者区人民政府组织建设；（二）单位附属绿地，由该单位建设；（三）居住区绿地，由建设单位建设；（四）铁路、公路、河道等管理范围内的防护绿地，由相应的主管部门组织建设；（五）生产绿地，由经营单位建设。
连续编号分项核对·列举事项的分项归属
-/
def check_ccc165c7283c_11 : Rule :=
  ⟨"绿地建设按照下列规定分工负责：", .candidate, ["城市人民政府投资的公园绿地、道路广场绿地、市政设施绿地、防护绿地等，由城市绿化行政主管部门或者区人民政府组织建设", "单位附属绿地，由该单位建设", "居住区绿地，由建设单位建设", "铁路、公路、河道等管理范围内的防护绿地，由相应的主管部门组织建设", "生产绿地，由经营单位建设"]⟩
theorem rule_ccc165c7283c_11 (e : Evidence) :
    confirmed check_ccc165c7283c_11 e = true ↔ e.sameCase = true ∧ e.common check_ccc165c7283c_11.head = .yes ∧
      (∃ s ∈ check_ccc165c7283c_11.items, matched check_ccc165c7283c_11 e s = true) ∧
      (requiresAll check_ccc165c7283c_11.mode = true → ∀ s ∈ check_ccc165c7283c_11.items, accounted check_ccc165c7283c_11 e s = true) :=
  confirmed_iff check_ccc165c7283c_11 e
set_option maxRecDepth 4096 in
example : tests check_ccc165c7283c_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第十八条（节选）　在景区内从事下列活动，应当依法报请市水行政主管部门批准：（一）设置公共设施和修建休闲娱乐设施的；（二）因建设、修缮、养护等需要进行施工作业的；（三）除少量取水和应急取水外，从景区河段内引水、取水（取冰）的；（四）设置游船码头，摆放游船、充气船的。
连续编号分项核对·列举事项的分项归属
-/
def check_a96037fe70b4_18 : Rule :=
  ⟨"在景区内从事下列活动，应当依法报请市水行政主管部门批准：", .candidate, ["设置公共设施和修建休闲娱乐设施的", "因建设、修缮、养护等需要进行施工作业的", "除少量取水和应急取水外，从景区河段内引水、取水（取冰）的", "设置游船码头，摆放游船、充气船的"]⟩
theorem rule_a96037fe70b4_18 (e : Evidence) :
    confirmed check_a96037fe70b4_18 e = true ↔ e.sameCase = true ∧ e.common check_a96037fe70b4_18.head = .yes ∧
      (∃ s ∈ check_a96037fe70b4_18.items, matched check_a96037fe70b4_18 e s = true) ∧
      (requiresAll check_a96037fe70b4_18.mode = true → ∀ s ∈ check_a96037fe70b4_18.items, accounted check_a96037fe70b4_18 e s = true) :=
  confirmed_iff check_a96037fe70b4_18 e
set_option maxRecDepth 4096 in
example : tests check_a96037fe70b4_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十四条（节选）　市、县（区）人民政府有关部门应当按照职责做好下列文明行为促进工作：（一）财政部门应当在公共财政支出中统筹各类资金支持文明行为促进工作；（二）公安机关交通管理部门应当加强道路交通管理和文明出行宣传，有效制止交通不文明行为；（三）交通运输部门应当加强对公共汽车、出租车等客运经营单位的监督管理，提高从业人员职业道德和文明素质，提升文明服务水平；（四）住房和城乡建设、生态环境、自然资源等部门，应当对损害市政基础设施、市容环境、生态环境、城乡绿化等不文明行为加强监管，及时有效制止；（五）民政部门应当建立健全志愿服务登记注册、服务记录等机制，规范志愿服务管理。
连续编号分项核对·列举事项的分项归属
-/
def check_757fea11c5aa_14 : Rule :=
  ⟨"市、县（区）人民政府有关部门应当按照职责做好下列文明行为促进工作：", .candidate, ["财政部门应当在公共财政支出中统筹各类资金支持文明行为促进工作", "公安机关交通管理部门应当加强道路交通管理和文明出行宣传，有效制止交通不文明行为", "交通运输部门应当加强对公共汽车、出租车等客运经营单位的监督管理，提高从业人员职业道德和文明素质，提升文明服务水平", "住房和城乡建设、生态环境、自然资源等部门，应当对损害市政基础设施、市容环境、生态环境、城乡绿化等不文明行为加强监管，及时有效制止", "民政部门应当建立健全志愿服务登记注册、服务记录等机制，规范志愿服务管理"]⟩
theorem rule_757fea11c5aa_14 (e : Evidence) :
    confirmed check_757fea11c5aa_14 e = true ↔ e.sameCase = true ∧ e.common check_757fea11c5aa_14.head = .yes ∧
      (∃ s ∈ check_757fea11c5aa_14.items, matched check_757fea11c5aa_14 e s = true) ∧
      (requiresAll check_757fea11c5aa_14.mode = true → ∀ s ∈ check_757fea11c5aa_14.items, accounted check_757fea11c5aa_14 e s = true) :=
  confirmed_iff check_757fea11c5aa_14 e
set_option maxRecDepth 4096 in
example : tests check_757fea11c5aa_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十二条（节选）　残疾人持《残疾人证》享受以下优惠或照顾：（一）优先挂号、就诊、化验、取药；（二）优先购买车、船、机票，优先检票进站；乘坐公共交通工具免费携带随身必备的辅助器具；凭《残疾人证》办理免费乘坐市内公交汽车相关证件；（三）免费使用收费公共厕所；（四）残疾人安装使用有线和数字电视、固定和移动电话按照规定予以优惠；（五）免费进入公共文化体育场所；免收风景区、公园第一门票，实行联票参观游览的景区、公园减半收取门票；盲人、双下（上）肢残疾人和重度智力残疾、精神残疾人进入上述场所，允许一名陪护人员免费进入陪护。
连续编号分项核对·列举事项的分项归属
-/
def check_c08150552c65_12 : Rule :=
  ⟨"残疾人持《残疾人证》享受以下优惠或照顾：", .candidate, ["优先挂号、就诊、化验、取药", "优先购买车、船、机票，优先检票进站；乘坐公共交通工具免费携带随身必备的辅助器具；凭《残疾人证》办理免费乘坐市内公交汽车相关证件", "免费使用收费公共厕所", "残疾人安装使用有线和数字电视、固定和移动电话按照规定予以优惠", "免费进入公共文化体育场所；免收风景区、公园第一门票，实行联票参观游览的景区、公园减半收取门票；盲人、双下（上）肢残疾人和重度智力残疾、精神残疾人进入上述场所，允许一名陪护人员免费进入陪护"]⟩
theorem rule_c08150552c65_12 (e : Evidence) :
    confirmed check_c08150552c65_12 e = true ↔ e.sameCase = true ∧ e.common check_c08150552c65_12.head = .yes ∧
      (∃ s ∈ check_c08150552c65_12.items, matched check_c08150552c65_12 e s = true) ∧
      (requiresAll check_c08150552c65_12.mode = true → ∀ s ∈ check_c08150552c65_12.items, accounted check_c08150552c65_12 e s = true) :=
  confirmed_iff check_c08150552c65_12 e
set_option maxRecDepth 4096 in
example : tests check_c08150552c65_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十五条（节选）　各级人民政府应当将符合国家规定的下列医疗康复项目纳入社会基本医疗保险范围：（一）运动疗法；（二）偏瘫肢体综合训练；（三）脑瘫肢体综合训练；（四）截瘫肢体综合训练；（五）作业疗法；（六）认知知觉功能障碍训练；（七）言语训练；（八）吞咽功能障碍训练；（九）日常生活能力评定；（十）孤独症儿童康复训练。
连续编号分项核对·列举事项的分项归属
-/
def check_c08150552c65_15 : Rule :=
  ⟨"各级人民政府应当将符合国家规定的下列医疗康复项目纳入社会基本医疗保险范围：", .candidate, ["运动疗法", "偏瘫肢体综合训练", "脑瘫肢体综合训练", "截瘫肢体综合训练", "作业疗法", "认知知觉功能障碍训练", "言语训练", "吞咽功能障碍训练", "日常生活能力评定", "孤独症儿童康复训练"]⟩
theorem rule_c08150552c65_15 (e : Evidence) :
    confirmed check_c08150552c65_15 e = true ↔ e.sameCase = true ∧ e.common check_c08150552c65_15.head = .yes ∧
      (∃ s ∈ check_c08150552c65_15.items, matched check_c08150552c65_15 e s = true) ∧
      (requiresAll check_c08150552c65_15.mode = true → ∀ s ∈ check_c08150552c65_15.items, accounted check_c08150552c65_15 e s = true) :=
  confirmed_iff check_c08150552c65_15 e
set_option maxRecDepth 4096 in
example : tests check_c08150552c65_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第二十五条（节选）　残疾人从事个体生产经营的，除享受国家税收和金融服务方面的优惠政策外，还享受以下优惠：（一）工商部门予以优先办理个体营业执照，并免收相关费用；（二）从事劳务、加工、修理、服务的，按国家规定标准，免收行政事业性收费；从事盲人按摩、服装剪裁、美容美发、家电维修、信息中介等低能耗社会服务的个体经营所发生的水、暖、燃气、通讯等费用可按居民生活价格标准收取；（三）纳入低保范围的残疾人从事个体生产经营，家庭月（年）人均收入不超过低保救助额一倍的，可根据家庭情况保留其低保待遇24个月；（四）有关部门在生产经营场地、技术指导、物资供应、产品销售和采购等方面给予帮助。
连续编号分项核对·列举事项的分项归属
-/
def check_c08150552c65_25 : Rule :=
  ⟨"残疾人从事个体生产经营的，除享受国家税收和金融服务方面的优惠政策外，还享受以下优惠：", .candidate, ["工商部门予以优先办理个体营业执照，并免收相关费用", "从事劳务、加工、修理、服务的，按国家规定标准，免收行政事业性收费；从事盲人按摩、服装剪裁、美容美发、家电维修、信息中介等低能耗社会服务的个体经营所发生的水、暖、燃气、通讯等费用可按居民生活价格标准收取", "纳入低保范围的残疾人从事个体生产经营，家庭月（年）人均收入不超过低保救助额一倍的，可根据家庭情况保留其低保待遇24个月", "有关部门在生产经营场地、技术指导、物资供应、产品销售和采购等方面给予帮助"]⟩
theorem rule_c08150552c65_25 (e : Evidence) :
    confirmed check_c08150552c65_25 e = true ↔ e.sameCase = true ∧ e.common check_c08150552c65_25.head = .yes ∧
      (∃ s ∈ check_c08150552c65_25.items, matched check_c08150552c65_25 e s = true) ∧
      (requiresAll check_c08150552c65_25.mode = true → ∀ s ∈ check_c08150552c65_25.items, accounted check_c08150552c65_25 e s = true) :=
  confirmed_iff check_c08150552c65_25 e
set_option maxRecDepth 4096 in
example : tests check_c08150552c65_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第二十九条（节选）　有关部门和单位应该采取下列措施，满足残疾人文化生活需求：（一）县级以上公共图书馆设立盲人有声读物阅览室，配备盲人专用电脑；（二）公园、图书馆、美术馆、展览馆、博物馆、纪念馆、文化馆、体育场馆等公共文体活动场所，应当建设配套的无障碍设施；（三）新闻媒体设置反映残疾人事业发展、残疾人生活的栏目，刊播促进残疾人事业发展的公益广告；开办电视手语节目，推进电视栏目、影视作品加配字幕和解说；（四）开展残疾人群众性文体活动，举办特殊艺术演出和残疾人运动会。
连续编号分项核对·列举事项的分项归属
-/
def check_c08150552c65_29 : Rule :=
  ⟨"有关部门和单位应该采取下列措施，满足残疾人文化生活需求：", .candidate, ["县级以上公共图书馆设立盲人有声读物阅览室，配备盲人专用电脑", "公园、图书馆、美术馆、展览馆、博物馆、纪念馆、文化馆、体育场馆等公共文体活动场所，应当建设配套的无障碍设施", "新闻媒体设置反映残疾人事业发展、残疾人生活的栏目，刊播促进残疾人事业发展的公益广告；开办电视手语节目，推进电视栏目、影视作品加配字幕和解说", "开展残疾人群众性文体活动，举办特殊艺术演出和残疾人运动会"]⟩
theorem rule_c08150552c65_29 (e : Evidence) :
    confirmed check_c08150552c65_29 e = true ↔ e.sameCase = true ∧ e.common check_c08150552c65_29.head = .yes ∧
      (∃ s ∈ check_c08150552c65_29.items, matched check_c08150552c65_29 e s = true) ∧
      (requiresAll check_c08150552c65_29.mode = true → ∀ s ∈ check_c08150552c65_29.items, accounted check_c08150552c65_29 e s = true) :=
  confirmed_iff check_c08150552c65_29 e
set_option maxRecDepth 4096 in
example : tests check_c08150552c65_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第二十一条（节选）　丧事承办人办理遗体火化手续应当提交有效身份证件并提供下列证明：（一）正常死亡的，凭医疗机构出具的《死亡医学证明书》，因故无法取得《死亡医学证明书》的，由社区居民委员会或村民委员会出具死亡证明书；（二）非正常死亡的（含无人认领尸体），凭公安机关和相关部门出具的死亡证明。
连续编号分项核对·逐项要求的履行记录
-/
def check_8e4aec44149c_21 : Rule :=
  ⟨"丧事承办人办理遗体火化手续应当提交有效身份证件并提供下列证明：", .duty, ["正常死亡的，凭医疗机构出具的《死亡医学证明书》，因故无法取得《死亡医学证明书》的，由社区居民委员会或村民委员会出具死亡证明书", "非正常死亡的（含无人认领尸体），凭公安机关和相关部门出具的死亡证明"]⟩
theorem rule_8e4aec44149c_21 (e : Evidence) :
    confirmed check_8e4aec44149c_21 e = true ↔ e.sameCase = true ∧ e.common check_8e4aec44149c_21.head = .yes ∧
      (∃ s ∈ check_8e4aec44149c_21.items, matched check_8e4aec44149c_21 e s = true) ∧
      (requiresAll check_8e4aec44149c_21.mode = true → ∀ s ∈ check_8e4aec44149c_21.items, accounted check_8e4aec44149c_21 e s = true) :=
  confirmed_iff check_8e4aec44149c_21 e
set_option maxRecDepth 4096 in
example : tests check_8e4aec44149c_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十八条（节选）　坚持矿产资源开发和矿山生态环境恢复治理并重，按照下列规定，合理开发矿产资源：（一）新建、扩建、改建矿山项目，应当符合国家有关生态保护、矿产资源规划以及产业政策等规定；（二）按照绿色开发、节约集约、技术创新的要求，加快矿山企业技术、工艺和装备改造，促进传统矿山产业结构战略性调整和优化升级；（三）实施矿山地质环境动态监测，按照矿山地质环境保护与治理规划实施矿山恢复治理；（四）法律、法规规定的其他矿山综合治理规定。
连续编号分项核对·列举事项的分项归属
-/
def check_bc8565d3c73d_28 : Rule :=
  ⟨"坚持矿产资源开发和矿山生态环境恢复治理并重，按照下列规定，合理开发矿产资源：", .candidate, ["新建、扩建、改建矿山项目，应当符合国家有关生态保护、矿产资源规划以及产业政策等规定", "按照绿色开发、节约集约、技术创新的要求，加快矿山企业技术、工艺和装备改造，促进传统矿山产业结构战略性调整和优化升级", "实施矿山地质环境动态监测，按照矿山地质环境保护与治理规划实施矿山恢复治理", "法律、法规规定的其他矿山综合治理规定"]⟩
theorem rule_bc8565d3c73d_28 (e : Evidence) :
    confirmed check_bc8565d3c73d_28 e = true ↔ e.sameCase = true ∧ e.common check_bc8565d3c73d_28.head = .yes ∧
      (∃ s ∈ check_bc8565d3c73d_28.items, matched check_bc8565d3c73d_28 e s = true) ∧
      (requiresAll check_bc8565d3c73d_28.mode = true → ∀ s ∈ check_bc8565d3c73d_28.items, accounted check_bc8565d3c73d_28 e s = true) :=
  confirmed_iff check_bc8565d3c73d_28 e
set_option maxRecDepth 4096 in
example : tests check_bc8565d3c73d_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十条（节选）　生活垃圾按照下列规定依法依规分类处置：（一）可回收物应当由再生资源回收利用企业，采取资源化回收、利用等方式处置；（二）有害垃圾应当进行无害化处置，其中经过分类的危险废物，由取得危险废物经营许可证的单位进行无害化处置；（三）厨余垃圾应当采取资源化利用或者无害化处置；（四）其他垃圾应当通过焚烧、填埋等方式实施无害化处置。
连续编号分项核对·列举事项的分项归属
-/
def check_b347e2929cd9_20 : Rule :=
  ⟨"生活垃圾按照下列规定依法依规分类处置：", .candidate, ["可回收物应当由再生资源回收利用企业，采取资源化回收、利用等方式处置", "有害垃圾应当进行无害化处置，其中经过分类的危险废物，由取得危险废物经营许可证的单位进行无害化处置", "厨余垃圾应当采取资源化利用或者无害化处置", "其他垃圾应当通过焚烧、填埋等方式实施无害化处置"]⟩
theorem rule_b347e2929cd9_20 (e : Evidence) :
    confirmed check_b347e2929cd9_20 e = true ↔ e.sameCase = true ∧ e.common check_b347e2929cd9_20.head = .yes ∧
      (∃ s ∈ check_b347e2929cd9_20.items, matched check_b347e2929cd9_20 e s = true) ∧
      (requiresAll check_b347e2929cd9_20.mode = true → ∀ s ∈ check_b347e2929cd9_20.items, accounted check_b347e2929cd9_20 e s = true) :=
  confirmed_iff check_b347e2929cd9_20 e
set_option maxRecDepth 4096 in
example : tests check_b347e2929cd9_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第三条（节选）　本条例所称非税收入，是指下列除税收以外，由各级政府、国家机关、事业单位、代行政府职能的社会团体及其他组织依法利用政府权力、政府信誉、国家资源、国有资产或者提供特定公共服务、准公共服务取得并用于满足社会公共需要或者准公共需要的财政资金：（一）行政事业性收费；（二）政府性基金；（三）罚没收入；（四）国有资源和国有资产有偿使用收入；（五）国有资本经营收益；（六）彩票公益金；（七）以政府名义接受的捐赠收入；（八）政府财政资金产生的利息收入；（九）主管部门集中收入；（十）其他非税收入。
连续编号分项核对·列举事项的分项归属
-/
def check_2626df5d829c_3 : Rule :=
  ⟨"本条例所称非税收入，是指下列除税收以外，由各级政府、国家机关、事业单位、代行政府职能的社会团体及其他组织依法利用政府权力、政府信誉、国家资源、国有资产或者提供特定公共服务、准公共服务取得并用于满足社会公共需要或者准公共需要的财政资金：", .candidate, ["行政事业性收费", "政府性基金", "罚没收入", "国有资源和国有资产有偿使用收入", "国有资本经营收益", "彩票公益金", "以政府名义接受的捐赠收入", "政府财政资金产生的利息收入", "主管部门集中收入", "其他非税收入"]⟩
theorem rule_2626df5d829c_3 (e : Evidence) :
    confirmed check_2626df5d829c_3 e = true ↔ e.sameCase = true ∧ e.common check_2626df5d829c_3.head = .yes ∧
      (∃ s ∈ check_2626df5d829c_3.items, matched check_2626df5d829c_3 e s = true) ∧
      (requiresAll check_2626df5d829c_3.mode = true → ∀ s ∈ check_2626df5d829c_3.items, accounted check_2626df5d829c_3 e s = true) :=
  confirmed_iff check_2626df5d829c_3 e
set_option maxRecDepth 4096 in
example : tests check_2626df5d829c_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
