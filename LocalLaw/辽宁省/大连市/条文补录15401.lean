import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第三条（节选）　本条例所称不可移动文物，是指文物主管部门依法认定的下列文物：（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；（二）与重大历史事件、革命运动、社会和生产发展变迁或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、代表性建筑；（三）法律、法规规定的其他不可移动文物。
连续编号分项核对·列举事项的分项归属
-/
def check_6d93b3acc809_3 : Rule :=
  ⟨"本条例所称不可移动文物，是指文物主管部门依法认定的下列文物：", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画", "与重大历史事件、革命运动、社会和生产发展变迁或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近现代重要史迹、代表性建筑", "法律、法规规定的其他不可移动文物"]⟩
theorem rule_6d93b3acc809_3 (e : Evidence) :
    confirmed check_6d93b3acc809_3 e = true ↔ e.sameCase = true ∧ e.common check_6d93b3acc809_3.head = .yes ∧
      (∃ s ∈ check_6d93b3acc809_3.items, matched check_6d93b3acc809_3 e s = true) ∧
      (requiresAll check_6d93b3acc809_3.mode = true → ∀ s ∈ check_6d93b3acc809_3.items, accounted check_6d93b3acc809_3 e s = true) :=
  confirmed_iff check_6d93b3acc809_3 e
set_option maxRecDepth 4096 in
example : tests check_6d93b3acc809_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十八条（节选）　对报送备案的市政府规章，主要审查是否存在下列情形：（一）与党中央的重大决策部署不相符或者与国家重大改革方向不一致的；（二）违反《中华人民共和国立法法》规定，对只能由法律规定的事项作出规定的；（三）违法设定公民、法人和其他组织的权利与义务，或者违法设定国家机关的权力与责任的；（四）违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变的；（五）与法律法规的规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规的规定的；（六）同上级或者本级人民代表大会及其常务委员会的决议、决定等规范性文件相抵触的；（七）违反法定程序的；（八）明显违背社会主义核心价值观和公序良俗的；（九）对公民、法人或者其他组织的权利和义务的规定明显不合理，或者所规定的措施与其制定目的明显不符合比例原则的；（十）因现实情况发生重大变化而不宜继续施行的；（十一）其他违背法律法规规定或者明显不适当的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_36c6976a8d08_88 : Rule :=
  ⟨"对报送备案的市政府规章，主要审查是否存在下列情形：", .candidate, ["与党中央的重大决策部署不相符或者与国家重大改革方向不一致的", "违反《中华人民共和国立法法》规定，对只能由法律规定的事项作出规定的", "违法设定公民、法人和其他组织的权利与义务，或者违法设定国家机关的权力与责任的", "违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变的", "与法律法规的规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规的规定的", "同上级或者本级人民代表大会及其常务委员会的决议、决定等规范性文件相抵触的", "违反法定程序的", "明显违背社会主义核心价值观和公序良俗的", "对公民、法人或者其他组织的权利和义务的规定明显不合理，或者所规定的措施与其制定目的明显不符合比例原则的", "因现实情况发生重大变化而不宜继续施行的", "其他违背法律法规规定或者明显不适当的情形"]⟩
theorem rule_36c6976a8d08_88 (e : Evidence) :
    confirmed check_36c6976a8d08_88 e = true ↔ e.sameCase = true ∧ e.common check_36c6976a8d08_88.head = .yes ∧
      (∃ s ∈ check_36c6976a8d08_88.items, matched check_36c6976a8d08_88 e s = true) ∧
      (requiresAll check_36c6976a8d08_88.mode = true → ∀ s ∈ check_36c6976a8d08_88.items, accounted check_36c6976a8d08_88 e s = true) :=
  confirmed_iff check_36c6976a8d08_88 e
set_option maxRecDepth 4096 in
example : tests check_36c6976a8d08_88 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第四条（节选）　下列重大事项，应当由市人大常委会审议，并作出决定、决议：（一）保证宪法、法律、法规，上级人民代表大会及其常务委员会、市人民代表大会及其常务委员会的决定、决议遵守和执行的重大措施；（二）中共大连市委建议市人大常委会讨论决定的重大事项；（三）市人民代表大会交付审议并作出决定、决议的事项；（四）加强社会主义民主法治建设、推进改革和经济社会发展的重大事项；（五）涉及人民群众切身利益的重要改革方案；（六）维护公共安全和社会稳定的重大措施；（七）教育、科学、文化、卫生等社会事业发展的重大措施；（八）城镇建设、人口、环境、资源方面的重大措施；（九）民政、民族工作的重大措施；（十）国民经济和社会发展规划计划的调整方案；（十一）市本级预算的调整方案，市本级决算；（十二）市人民政府债务限额；（十三）市人民政府通过举债融资的重大建设项目；（十四）市人民政府年度重点民生工程项目；（十五）授予或者撤销地方的荣誉称号；（十六）与外国城市（地区）建立友好关系；（十七）撤销下一级人民代表大会及其常务委员会不适当的决议；（十八）撤销市人民政府不适当的决定和命令；（十九）市人大常委会主任会议、市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院提请审议并作出决定、决议的其他事项；（二十）法律、法规规定应当由市人大常委会审议并作出决定、决议的其他事项；（二十一）市人大常委会认为应当讨论决定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_99d4e1d7223e_4 : Rule :=
  ⟨"下列重大事项，应当由市人大常委会审议，并作出决定、决议：", .candidate, ["保证宪法、法律、法规，上级人民代表大会及其常务委员会、市人民代表大会及其常务委员会的决定、决议遵守和执行的重大措施", "中共大连市委建议市人大常委会讨论决定的重大事项", "市人民代表大会交付审议并作出决定、决议的事项", "加强社会主义民主法治建设、推进改革和经济社会发展的重大事项", "涉及人民群众切身利益的重要改革方案", "维护公共安全和社会稳定的重大措施", "教育、科学、文化、卫生等社会事业发展的重大措施", "城镇建设、人口、环境、资源方面的重大措施", "民政、民族工作的重大措施", "国民经济和社会发展规划计划的调整方案", "市本级预算的调整方案，市本级决算", "市人民政府债务限额", "市人民政府通过举债融资的重大建设项目", "市人民政府年度重点民生工程项目", "授予或者撤销地方的荣誉称号", "与外国城市（地区）建立友好关系", "撤销下一级人民代表大会及其常务委员会不适当的决议", "撤销市人民政府不适当的决定和命令", "市人大常委会主任会议、市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院提请审议并作出决定、决议的其他事项", "法律、法规规定应当由市人大常委会审议并作出决定、决议的其他事项", "市人大常委会认为应当讨论决定的其他事项"]⟩
theorem rule_99d4e1d7223e_4 (e : Evidence) :
    confirmed check_99d4e1d7223e_4 e = true ↔ e.sameCase = true ∧ e.common check_99d4e1d7223e_4.head = .yes ∧
      (∃ s ∈ check_99d4e1d7223e_4.items, matched check_99d4e1d7223e_4 e s = true) ∧
      (requiresAll check_99d4e1d7223e_4.mode = true → ∀ s ∈ check_99d4e1d7223e_4.items, accounted check_99d4e1d7223e_4 e s = true) :=
  confirmed_iff check_99d4e1d7223e_4 e
set_option maxRecDepth 4096 in
example : tests check_99d4e1d7223e_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第五条（节选）　下列重大事项，应当向市人大常委会报告，市人大常委会会议审议后可以依法作出决定、决议，也可以将审议中的意见建议转送有关国家机关研究办理：（一）执行市人民代表大会及其常务委员会决定、决议的情况；（二）办理市人民代表大会代表议案以及代表提出的建议、批评和意见的情况；（三）执行法律、法规和开展重要的执法检查的情况；（四）全市重大发展战略的确定和实施情况；（五）实施国民经济和社会发展五年规划的中期评估；（六）市本级预算执行和其他财政收支的审计情况及审计查出问题的整改情况；（七）由市本级财政性资金投入的重大或者重要公共设施建设项目工程的立项前期决策和建设情况；（八）市级统筹管理的社会保险基金和住房公积金收支管理及环境保护资金的征集使用情况；（九）全市扶贫、救助、特大灾害赈灾等专项资金的使用情况；（十）国有资产监督、管理的重要情况；（十一）城市总体规划、土地利用规划、海洋功能区划的实施情况；（十二）环境状况和环境保护目标完成情况以及重大环境事件；（十三）重大突发事件的应对处置情况；（十四）水资源保护利用情况；（十五）对全市经济和社会发展有重大影响的外事交往活动；（十六）市人大常委会主任会议、市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院认为需要报告的其他重大事项；（十七）市人大常委会认为应当报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_99d4e1d7223e_5 : Rule :=
  ⟨"下列重大事项，应当向市人大常委会报告，市人大常委会会议审议后可以依法作出决定、决议，也可以将审议中的意见建议转送有关国家机关研究办理：", .candidate, ["执行市人民代表大会及其常务委员会决定、决议的情况", "办理市人民代表大会代表议案以及代表提出的建议、批评和意见的情况", "执行法律、法规和开展重要的执法检查的情况", "全市重大发展战略的确定和实施情况", "实施国民经济和社会发展五年规划的中期评估", "市本级预算执行和其他财政收支的审计情况及审计查出问题的整改情况", "由市本级财政性资金投入的重大或者重要公共设施建设项目工程的立项前期决策和建设情况", "市级统筹管理的社会保险基金和住房公积金收支管理及环境保护资金的征集使用情况", "全市扶贫、救助、特大灾害赈灾等专项资金的使用情况", "国有资产监督、管理的重要情况", "城市总体规划、土地利用规划、海洋功能区划的实施情况", "环境状况和环境保护目标完成情况以及重大环境事件", "重大突发事件的应对处置情况", "水资源保护利用情况", "对全市经济和社会发展有重大影响的外事交往活动", "市人大常委会主任会议、市人民代表大会各专门委员会、市人民政府、市监察委员会、市中级人民法院、市人民检察院、大连海事法院认为需要报告的其他重大事项", "市人大常委会认为应当报告的其他事项"]⟩
theorem rule_99d4e1d7223e_5 (e : Evidence) :
    confirmed check_99d4e1d7223e_5 e = true ↔ e.sameCase = true ∧ e.common check_99d4e1d7223e_5.head = .yes ∧
      (∃ s ∈ check_99d4e1d7223e_5.items, matched check_99d4e1d7223e_5 e s = true) ∧
      (requiresAll check_99d4e1d7223e_5.mode = true → ∀ s ∈ check_99d4e1d7223e_5.items, accounted check_99d4e1d7223e_5 e s = true) :=
  confirmed_iff check_99d4e1d7223e_5 e
set_option maxRecDepth 4096 in
example : tests check_99d4e1d7223e_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第十条（节选）　城市社区卫生服务中心、乡镇卫生院、村卫生室等基层医疗卫生机构应当选择交通便利、人口密集、居民方便就医的区域统筹规划，并符合下列要求：（一）每个街道办事处辖区或者每三万到十万城市人口区域内规划一所由政府举办的社区卫生服务中心；（二）每个乡镇至少规划一所由政府举办的乡镇卫生院；（三）每个行政村至少规划一所由政府举办的或者集体所有制的村卫生室。
连续编号分项核对·列举事项的分项归属
-/
def check_4aac768808f1_10 : Rule :=
  ⟨"城市社区卫生服务中心、乡镇卫生院、村卫生室等基层医疗卫生机构应当选择交通便利、人口密集、居民方便就医的区域统筹规划，并符合下列要求：", .candidate, ["每个街道办事处辖区或者每三万到十万城市人口区域内规划一所由政府举办的社区卫生服务中心", "每个乡镇至少规划一所由政府举办的乡镇卫生院", "每个行政村至少规划一所由政府举办的或者集体所有制的村卫生室"]⟩
theorem rule_4aac768808f1_10 (e : Evidence) :
    confirmed check_4aac768808f1_10 e = true ↔ e.sameCase = true ∧ e.common check_4aac768808f1_10.head = .yes ∧
      (∃ s ∈ check_4aac768808f1_10.items, matched check_4aac768808f1_10 e s = true) ∧
      (requiresAll check_4aac768808f1_10.mode = true → ∀ s ∈ check_4aac768808f1_10.items, accounted check_4aac768808f1_10 e s = true) :=
  confirmed_iff check_4aac768808f1_10 e
set_option maxRecDepth 4096 in
example : tests check_4aac768808f1_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十二条（节选）　下列情形可以认定为本条例第十一条第四项规定的不能取得患者近亲属意见：（一）近亲属不明的；（二）不能及时联系到近亲属的；（三）近亲属拒绝发表意见的；（四）近亲属达不成一致意见的；（五）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_f52d7f10f5c5_12 : Rule :=
  ⟨"下列情形可以认定为本条例第十一条第四项规定的不能取得患者近亲属意见：", .candidate, ["近亲属不明的", "不能及时联系到近亲属的", "近亲属拒绝发表意见的", "近亲属达不成一致意见的", "法律、法规规定的其他情形"]⟩
theorem rule_f52d7f10f5c5_12 (e : Evidence) :
    confirmed check_f52d7f10f5c5_12 e = true ↔ e.sameCase = true ∧ e.common check_f52d7f10f5c5_12.head = .yes ∧
      (∃ s ∈ check_f52d7f10f5c5_12.items, matched check_f52d7f10f5c5_12 e s = true) ∧
      (requiresAll check_f52d7f10f5c5_12.mode = true → ∀ s ∈ check_f52d7f10f5c5_12.items, accounted check_f52d7f10f5c5_12 e s = true) :=
  confirmed_iff check_f52d7f10f5c5_12 e
set_option maxRecDepth 4096 in
example : tests check_f52d7f10f5c5_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十七条（节选）　发生医疗纠纷，医患双方可以通过下列途径解决：（一）双方自愿协商；（二）申请人民调解；（三）向医疗纠纷发生地的区（市）县人民政府卫生健康主管部门申请行政调解；（四）向人民法院提起诉讼；（五）法律、法规规定的其他途径。
连续编号分项核对·列举事项的分项归属
-/
def check_f52d7f10f5c5_17 : Rule :=
  ⟨"发生医疗纠纷，医患双方可以通过下列途径解决：", .candidate, ["双方自愿协商", "申请人民调解", "向医疗纠纷发生地的区（市）县人民政府卫生健康主管部门申请行政调解", "向人民法院提起诉讼", "法律、法规规定的其他途径"]⟩
theorem rule_f52d7f10f5c5_17 (e : Evidence) :
    confirmed check_f52d7f10f5c5_17 e = true ↔ e.sameCase = true ∧ e.common check_f52d7f10f5c5_17.head = .yes ∧
      (∃ s ∈ check_f52d7f10f5c5_17.items, matched check_f52d7f10f5c5_17 e s = true) ∧
      (requiresAll check_f52d7f10f5c5_17.mode = true → ∀ s ∈ check_f52d7f10f5c5_17.items, accounted check_f52d7f10f5c5_17 e s = true) :=
  confirmed_iff check_f52d7f10f5c5_17 e
set_option maxRecDepth 4096 in
example : tests check_f52d7f10f5c5_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十八条（节选）　发生医疗纠纷，医疗机构应当采取下列处理措施：（一）安排处理医疗纠纷的工作人员接待患方，听取意见，告知患者或者其近亲属解决医疗纠纷的合法途径及其工作流程、期限等必要信息，回答相关咨询和疑问；（二）告知患者或者其近亲属有关病历资料查阅、复制以及病历资料、现场实物封存和启封的规定；患者死亡的，告知其近亲属有关尸体存放和尸检的规定，并按照国家有关规定进行处理；（三）根据需要组织专家会诊或者讨论，并及时将会诊、讨论意见告知患者或者其近亲属；（四）按照规定与患者或者其近亲属共同对疑似引起不良后果的现场实物和病历资料进行封存和启封，妥善保管封存的实物及病历资料；（五）配合卫生健康、公安等部门做好调查处理工作；（六）法律、法规规定的其他处理措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_f52d7f10f5c5_18 : Rule :=
  ⟨"发生医疗纠纷，医疗机构应当采取下列处理措施：", .duty, ["安排处理医疗纠纷的工作人员接待患方，听取意见，告知患者或者其近亲属解决医疗纠纷的合法途径及其工作流程、期限等必要信息，回答相关咨询和疑问", "告知患者或者其近亲属有关病历资料查阅、复制以及病历资料、现场实物封存和启封的规定；患者死亡的，告知其近亲属有关尸体存放和尸检的规定，并按照国家有关规定进行处理", "根据需要组织专家会诊或者讨论，并及时将会诊、讨论意见告知患者或者其近亲属", "按照规定与患者或者其近亲属共同对疑似引起不良后果的现场实物和病历资料进行封存和启封，妥善保管封存的实物及病历资料", "配合卫生健康、公安等部门做好调查处理工作", "法律、法规规定的其他处理措施"]⟩
theorem rule_f52d7f10f5c5_18 (e : Evidence) :
    confirmed check_f52d7f10f5c5_18 e = true ↔ e.sameCase = true ∧ e.common check_f52d7f10f5c5_18.head = .yes ∧
      (∃ s ∈ check_f52d7f10f5c5_18.items, matched check_f52d7f10f5c5_18 e s = true) ∧
      (requiresAll check_f52d7f10f5c5_18.mode = true → ∀ s ∈ check_f52d7f10f5c5_18.items, accounted check_f52d7f10f5c5_18 e s = true) :=
  confirmed_iff check_f52d7f10f5c5_18 e
set_option maxRecDepth 4096 in
example : tests check_f52d7f10f5c5_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第九条（节选）　下列场所的室外区域禁止吸烟：（一）托幼机构、儿童福利机构、中小学校、中等职业学校、青少年活动中心、教育培训机构等以未成年人为主要服务对象的场所；（二）妇幼保健机构、妇产医院、儿童医院以及主要为孕妇和儿童提供医疗服务的医疗卫生机构；（三）有观众坐席、赛场区的体育和健身场馆；（四）公共汽车、长途客车、出租汽车、地铁、火车、船舶、民用航空器等人群聚集的公共交通工具等候区；（五）对社会开放的文物保护单位；（六）图书馆、博物馆、文化馆（站）、美术馆等公共文化设施；（七）法律、法规规定的其他场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_5201e509f8de_9 : Rule :=
  ⟨"下列场所的室外区域禁止吸烟：", .prohibited, ["托幼机构、儿童福利机构、中小学校、中等职业学校、青少年活动中心、教育培训机构等以未成年人为主要服务对象的场所", "妇幼保健机构、妇产医院、儿童医院以及主要为孕妇和儿童提供医疗服务的医疗卫生机构", "有观众坐席、赛场区的体育和健身场馆", "公共汽车、长途客车、出租汽车、地铁、火车、船舶、民用航空器等人群聚集的公共交通工具等候区", "对社会开放的文物保护单位", "图书馆、博物馆、文化馆（站）、美术馆等公共文化设施", "法律、法规规定的其他场所"]⟩
theorem rule_5201e509f8de_9 (e : Evidence) :
    confirmed check_5201e509f8de_9 e = true ↔ e.sameCase = true ∧ e.common check_5201e509f8de_9.head = .yes ∧
      (∃ s ∈ check_5201e509f8de_9.items, matched check_5201e509f8de_9 e s = true) ∧
      (requiresAll check_5201e509f8de_9.mode = true → ∀ s ∈ check_5201e509f8de_9.items, accounted check_5201e509f8de_9 e s = true) :=
  confirmed_iff check_5201e509f8de_9 e
set_option maxRecDepth 4096 in
example : tests check_5201e509f8de_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第二十条（节选）　控制吸烟工作的监督执法按照下列规定实施：（一）教育、人力资源和社会保障主管部门负责学校、学前教育机构、教育培训机构的监督执法；（二）公安机关负责旅馆、酒店、洗浴等特种行业经营场所和互联网上网服务营业场所的监督执法；（三）民政主管部门负责社会福利机构的监督执法；（四）承担城市管理职责的部门负责园林公园的监督执法；（五）交通主管部门负责公共交通工具的监督执法；（六）文化旅游主管部门负责文化娱乐场所的监督执法；（七）体育主管部门负责体育场馆的监督执法；（八）市场监督主管部门负责餐饮服务场所和商品批发零售经营场所的监督执法；（九）卫生健康主管部门负责医疗卫生机构的监督执法。
连续编号分项核对·列举事项的分项归属
-/
def check_5201e509f8de_20 : Rule :=
  ⟨"控制吸烟工作的监督执法按照下列规定实施：", .candidate, ["教育、人力资源和社会保障主管部门负责学校、学前教育机构、教育培训机构的监督执法", "公安机关负责旅馆、酒店、洗浴等特种行业经营场所和互联网上网服务营业场所的监督执法", "民政主管部门负责社会福利机构的监督执法", "承担城市管理职责的部门负责园林公园的监督执法", "交通主管部门负责公共交通工具的监督执法", "文化旅游主管部门负责文化娱乐场所的监督执法", "体育主管部门负责体育场馆的监督执法", "市场监督主管部门负责餐饮服务场所和商品批发零售经营场所的监督执法", "卫生健康主管部门负责医疗卫生机构的监督执法"]⟩
theorem rule_5201e509f8de_20 (e : Evidence) :
    confirmed check_5201e509f8de_20 e = true ↔ e.sameCase = true ∧ e.common check_5201e509f8de_20.head = .yes ∧
      (∃ s ∈ check_5201e509f8de_20.items, matched check_5201e509f8de_20 e s = true) ∧
      (requiresAll check_5201e509f8de_20.mode = true → ∀ s ∈ check_5201e509f8de_20.items, accounted check_5201e509f8de_20 e s = true) :=
  confirmed_iff check_5201e509f8de_20 e
set_option maxRecDepth 4096 in
example : tests check_5201e509f8de_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第十八条（节选）　禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的活动：（一）容易发生水土流失的沟壑边坡、沟头上部及山脊地带；（二）水库库区周边地带；（三）严重沙化区；（四）崩塌、滑坡危险区及泥石流易发区；（五）重大基础设施管理和保护范围；（六）海岸带严格保护区域；（七）湿地区域；（八）法律、法规规定的其他禁止区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_fe93f5db987d_18 : Rule :=
  ⟨"禁止在下列区域从事取土、挖砂、采石等可能造成水土流失的活动：", .prohibited, ["容易发生水土流失的沟壑边坡、沟头上部及山脊地带", "水库库区周边地带", "严重沙化区", "崩塌、滑坡危险区及泥石流易发区", "重大基础设施管理和保护范围", "海岸带严格保护区域", "湿地区域", "法律、法规规定的其他禁止区域"]⟩
theorem rule_fe93f5db987d_18 (e : Evidence) :
    confirmed check_fe93f5db987d_18 e = true ↔ e.sameCase = true ∧ e.common check_fe93f5db987d_18.head = .yes ∧
      (∃ s ∈ check_fe93f5db987d_18.items, matched check_fe93f5db987d_18 e s = true) ∧
      (requiresAll check_fe93f5db987d_18.mode = true → ∀ s ∈ check_fe93f5db987d_18.items, accounted check_fe93f5db987d_18 e s = true) :=
  confirmed_iff check_fe93f5db987d_18 e
set_option maxRecDepth 4096 in
example : tests check_fe93f5db987d_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十八条（节选）　下列区域不得设置弃渣场或者专门存放地：（一）饮用水水源保护区、自然保护区、地质公园、森林公园、湿地公园、泥石流易发区和崩塌、滑坡危险区；（二）河道及水库、大型塘坝等水利工程项目管理范围；（三）危及基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域；（四）其他依法不能设置弃渣场或者专门存放地的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_fe93f5db987d_28 : Rule :=
  ⟨"下列区域不得设置弃渣场或者专门存放地：", .prohibited, ["饮用水水源保护区、自然保护区、地质公园、森林公园、湿地公园、泥石流易发区和崩塌、滑坡危险区", "河道及水库、大型塘坝等水利工程项目管理范围", "危及基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域", "其他依法不能设置弃渣场或者专门存放地的区域"]⟩
theorem rule_fe93f5db987d_28 (e : Evidence) :
    confirmed check_fe93f5db987d_28 e = true ↔ e.sameCase = true ∧ e.common check_fe93f5db987d_28.head = .yes ∧
      (∃ s ∈ check_fe93f5db987d_28.items, matched check_fe93f5db987d_28 e s = true) ∧
      (requiresAll check_fe93f5db987d_28.mode = true → ∀ s ∈ check_fe93f5db987d_28.items, accounted check_fe93f5db987d_28 e s = true) :=
  confirmed_iff check_fe93f5db987d_28 e
set_option maxRecDepth 4096 in
example : tests check_fe93f5db987d_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四十五条（节选）　生活垃圾应当按照下列方式进行分类处理：（一）可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处理；（二）厨余垃圾采用生化处置方式及其他工艺进行无害化处理或者资源化利用；（三）有害垃圾按照相关技术规范，由具有相应处置资质的单位进行无害化处置；属于危险废物的，由取得危险废物经营许可证的单位进行无害化处置；（四）其他垃圾采用焚烧等方式进行无害化处置。
连续编号分项核对·列举事项的分项归属
-/
def check_4f9a76a581cd_45 : Rule :=
  ⟨"生活垃圾应当按照下列方式进行分类处理：", .candidate, ["可回收物由再生资源回收利用企业，采取资源化回收、利用等方式处理", "厨余垃圾采用生化处置方式及其他工艺进行无害化处理或者资源化利用", "有害垃圾按照相关技术规范，由具有相应处置资质的单位进行无害化处置；属于危险废物的，由取得危险废物经营许可证的单位进行无害化处置", "其他垃圾采用焚烧等方式进行无害化处置"]⟩
theorem rule_4f9a76a581cd_45 (e : Evidence) :
    confirmed check_4f9a76a581cd_45 e = true ↔ e.sameCase = true ∧ e.common check_4f9a76a581cd_45.head = .yes ∧
      (∃ s ∈ check_4f9a76a581cd_45.items, matched check_4f9a76a581cd_45 e s = true) ∧
      (requiresAll check_4f9a76a581cd_45.mode = true → ∀ s ∈ check_4f9a76a581cd_45.items, accounted check_4f9a76a581cd_45 e s = true) :=
  confirmed_iff check_4f9a76a581cd_45 e
set_option maxRecDepth 4096 in
example : tests check_4f9a76a581cd_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第六十六条（节选）　以下垃圾的投放、收集、运输、处理按照下列规定执行：（一）废旧家具等体积大、整体性强的大件垃圾，可以预约可回收物回收经营者进行回收，或者投放至管理责任人指定的场所，经分类收集、运输并拆分再处理后，实行资源化利用或者无害化处理；（二）绿化养护过程中产生的树木、枝叶、杂草等垃圾，应当集中堆放，并由绿化养护单位及时清运至指定的投放地点，不得混入其他生活垃圾。
连续编号分项核对·列举事项的分项归属
-/
def check_4f9a76a581cd_66 : Rule :=
  ⟨"以下垃圾的投放、收集、运输、处理按照下列规定执行：", .candidate, ["废旧家具等体积大、整体性强的大件垃圾，可以预约可回收物回收经营者进行回收，或者投放至管理责任人指定的场所，经分类收集、运输并拆分再处理后，实行资源化利用或者无害化处理", "绿化养护过程中产生的树木、枝叶、杂草等垃圾，应当集中堆放，并由绿化养护单位及时清运至指定的投放地点，不得混入其他生活垃圾"]⟩
theorem rule_4f9a76a581cd_66 (e : Evidence) :
    confirmed check_4f9a76a581cd_66 e = true ↔ e.sameCase = true ∧ e.common check_4f9a76a581cd_66.head = .yes ∧
      (∃ s ∈ check_4f9a76a581cd_66.items, matched check_4f9a76a581cd_66 e s = true) ∧
      (requiresAll check_4f9a76a581cd_66.mode = true → ∀ s ∈ check_4f9a76a581cd_66.items, accounted check_4f9a76a581cd_66 e s = true) :=
  confirmed_iff check_4f9a76a581cd_66 e
set_option maxRecDepth 4096 in
example : tests check_4f9a76a581cd_66 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第二十四条（节选）　公共信用信息工作机构、公共信用信息提供主体应当履行下列信息安全管理职责：（一）建立信息安全管理机制，确定责任人员；（二）建立信息管理保密审查制度；（三）建立信息查询制度规范，明确本单位工作人员的查询权限和查询程序；（四）遵守国家和省有关信息安全的其他规定。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d15e3820234d_24 : Rule :=
  ⟨"公共信用信息工作机构、公共信用信息提供主体应当履行下列信息安全管理职责：", .role, ["建立信息安全管理机制，确定责任人员", "建立信息管理保密审查制度", "建立信息查询制度规范，明确本单位工作人员的查询权限和查询程序", "遵守国家和省有关信息安全的其他规定"]⟩
theorem rule_d15e3820234d_24 (e : Evidence) :
    confirmed check_d15e3820234d_24 e = true ↔ e.sameCase = true ∧ e.common check_d15e3820234d_24.head = .yes ∧
      (∃ s ∈ check_d15e3820234d_24.items, matched check_d15e3820234d_24 e s = true) ∧
      (requiresAll check_d15e3820234d_24.mode = true → ∀ s ∈ check_d15e3820234d_24.items, accounted check_d15e3820234d_24 e s = true) :=
  confirmed_iff check_d15e3820234d_24 e
set_option maxRecDepth 4096 in
example : tests check_d15e3820234d_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十一条（节选）　轨道交通下列范围为控制保护区：（一）地下车站与隧道外边线外侧五十米内；（二）地面和高架车站以及线路轨道外边线外侧三十米内；（三）出入口、通风亭、变电站等建筑物、构筑物外边线外侧十米内。
连续编号分项核对·列举事项的分项归属
-/
def check_146540e08c10_41 : Rule :=
  ⟨"轨道交通下列范围为控制保护区：", .candidate, ["地下车站与隧道外边线外侧五十米内", "地面和高架车站以及线路轨道外边线外侧三十米内", "出入口、通风亭、变电站等建筑物、构筑物外边线外侧十米内"]⟩
theorem rule_146540e08c10_41 (e : Evidence) :
    confirmed check_146540e08c10_41 e = true ↔ e.sameCase = true ∧ e.common check_146540e08c10_41.head = .yes ∧
      (∃ s ∈ check_146540e08c10_41.items, matched check_146540e08c10_41 e s = true) ∧
      (requiresAll check_146540e08c10_41.mode = true → ∀ s ∈ check_146540e08c10_41.items, accounted check_146540e08c10_41 e s = true) :=
  confirmed_iff check_146540e08c10_41 e
set_option maxRecDepth 4096 in
example : tests check_146540e08c10_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第六条（节选）　高新区管委会依法行使下列职权：（一）贯彻执行法律、法规和上级国家行政机关的决定、命令，制定和实施高新区的具体管理规定；（二）编制高新区发展规划，经市人民政府批准后组织实施；（三）负责高新区内的投资、经济综合、财政、建设、农业、水利、林业、海域、渔业、商务、审计、统计、价格、国有资产监管、旅游等经济方面的行政管理工作；（四）负责高新区内的教育、科学、民族宗教、民政、司法行政、人力资源和社会保障、城市管理、文化、知识产权、卫生、食品药品监管、人口计生、外事、体育、安全生产监管等社会事务方面的行政管理工作；（五）市人民政府交办的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_6a15cea3ea74_6 : Rule :=
  ⟨"高新区管委会依法行使下列职权：", .candidate, ["贯彻执行法律、法规和上级国家行政机关的决定、命令，制定和实施高新区的具体管理规定", "编制高新区发展规划，经市人民政府批准后组织实施", "负责高新区内的投资、经济综合、财政、建设、农业、水利、林业、海域、渔业、商务、审计、统计、价格、国有资产监管、旅游等经济方面的行政管理工作", "负责高新区内的教育、科学、民族宗教、民政、司法行政、人力资源和社会保障、城市管理、文化、知识产权、卫生、食品药品监管、人口计生、外事、体育、安全生产监管等社会事务方面的行政管理工作", "市人民政府交办的其他事项"]⟩
theorem rule_6a15cea3ea74_6 (e : Evidence) :
    confirmed check_6a15cea3ea74_6 e = true ↔ e.sameCase = true ∧ e.common check_6a15cea3ea74_6.head = .yes ∧
      (∃ s ∈ check_6a15cea3ea74_6.items, matched check_6a15cea3ea74_6 e s = true) ∧
      (requiresAll check_6a15cea3ea74_6.mode = true → ∀ s ∈ check_6a15cea3ea74_6.items, accounted check_6a15cea3ea74_6 e s = true) :=
  confirmed_iff check_6a15cea3ea74_6 e
set_option maxRecDepth 4096 in
example : tests check_6a15cea3ea74_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十七条（节选）　高新区统一为区内相关单位和个人提供下列服务：（一）协助申请认定高新技术企业、技术先进型服务企业的单位收集、完善有关材料，按规定程序统一报送市级认定机构认定，并按认定机构的要求，组织开展高新技术企业、技术先进型企业认定工作的推荐、培训工作；（二）组团出境初审，以及为高新技术企业中经常因公出境的人员办理一次审批多次有效的出境任务批件；（三）代为办理从事建设工程所需要的各种手续，根据建设行政主管部门委托颁发相关证件。
连续编号分项核对·列举事项的分项归属
-/
def check_6a15cea3ea74_27 : Rule :=
  ⟨"高新区统一为区内相关单位和个人提供下列服务：", .candidate, ["协助申请认定高新技术企业、技术先进型服务企业的单位收集、完善有关材料，按规定程序统一报送市级认定机构认定，并按认定机构的要求，组织开展高新技术企业、技术先进型企业认定工作的推荐、培训工作", "组团出境初审，以及为高新技术企业中经常因公出境的人员办理一次审批多次有效的出境任务批件", "代为办理从事建设工程所需要的各种手续，根据建设行政主管部门委托颁发相关证件"]⟩
theorem rule_6a15cea3ea74_27 (e : Evidence) :
    confirmed check_6a15cea3ea74_27 e = true ↔ e.sameCase = true ∧ e.common check_6a15cea3ea74_27.head = .yes ∧
      (∃ s ∈ check_6a15cea3ea74_27.items, matched check_6a15cea3ea74_27 e s = true) ∧
      (requiresAll check_6a15cea3ea74_27.mode = true → ∀ s ∈ check_6a15cea3ea74_27.items, accounted check_6a15cea3ea74_27 e s = true) :=
  confirmed_iff check_6a15cea3ea74_27 e
set_option maxRecDepth 4096 in
example : tests check_6a15cea3ea74_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
