import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三十条（节选）　有下列事迹的单位和个人，由各级人民政府及其文物行政部门或者敦煌莫高窟保护管理机构给予表彰奖励：（一）长期从事敦煌莫高窟保护管理工作成绩突出的；（二）在敦煌莫高窟文物和科学保护技术的研究、应用中成绩突出的；（三）与损毁、破坏、盗窃敦煌莫高窟文物等违法犯罪行为作坚决斗争的；（四）在自然灾害和突发事件中抢救、保护敦煌莫高窟文物有功的；（五）将敦煌莫高窟文物捐献给国家，或者在敦煌莫高窟文物归还国家的过程中成绩突出的。
连续编号分项核对·列举事项的分项归属
-/
def check_5c4892e7d977_30 : Rule :=
  ⟨"有下列事迹的单位和个人，由各级人民政府及其文物行政部门或者敦煌莫高窟保护管理机构给予表彰奖励：", .candidate, ["长期从事敦煌莫高窟保护管理工作成绩突出的", "在敦煌莫高窟文物和科学保护技术的研究、应用中成绩突出的", "与损毁、破坏、盗窃敦煌莫高窟文物等违法犯罪行为作坚决斗争的", "在自然灾害和突发事件中抢救、保护敦煌莫高窟文物有功的", "将敦煌莫高窟文物捐献给国家，或者在敦煌莫高窟文物归还国家的过程中成绩突出的"]⟩
theorem rule_5c4892e7d977_30 (e : Evidence) :
    confirmed check_5c4892e7d977_30 e = true ↔ e.sameCase = true ∧ e.common check_5c4892e7d977_30.head = .yes ∧
      (∃ s ∈ check_5c4892e7d977_30.items, matched check_5c4892e7d977_30 e s = true) ∧
      (requiresAll check_5c4892e7d977_30.mode = true → ∀ s ∈ check_5c4892e7d977_30.items, accounted check_5c4892e7d977_30 e s = true) :=
  confirmed_iff check_5c4892e7d977_30 e
set_option maxRecDepth 4096 in
example : tests check_5c4892e7d977_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第十二条（节选）　专业技术人员通过下列方式参加继续教育的，计入本人当年继续教育学时：（一）参加培训班、研修班或者进修班学习；（二）参加相关的继续教育实践活动；（三）参加远程教育；（四）参加学术会议、学术讲座、学术访问等活动；（五）符合规定的其他方式。
连续编号分项核对·列举事项的分项归属
-/
def check_01d800fe30f9_12 : Rule :=
  ⟨"专业技术人员通过下列方式参加继续教育的，计入本人当年继续教育学时：", .candidate, ["参加培训班、研修班或者进修班学习", "参加相关的继续教育实践活动", "参加远程教育", "参加学术会议、学术讲座、学术访问等活动", "符合规定的其他方式"]⟩
theorem rule_01d800fe30f9_12 (e : Evidence) :
    confirmed check_01d800fe30f9_12 e = true ↔ e.sameCase = true ∧ e.common check_01d800fe30f9_12.head = .yes ∧
      (∃ s ∈ check_01d800fe30f9_12.items, matched check_01d800fe30f9_12 e s = true) ∧
      (requiresAll check_01d800fe30f9_12.mode = true → ∀ s ∈ check_01d800fe30f9_12.items, accounted check_01d800fe30f9_12 e s = true) :=
  confirmed_iff check_01d800fe30f9_12 e
set_option maxRecDepth 4096 in
example : tests check_01d800fe30f9_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第八条（节选）　县级以上人民政府应当统筹安排资金支持专利工作，用于下列事项：（一）促进专利实施；（二）建设专利公共服务平台；（三）支持企业事业单位制定并实施专利战略；（四）建立专利保护预警机制；（五）援助专利维权；（六）开展专利宣传教育和专利工作人才培养；（七）进行专利国际国内交流合作；（八）其他促进专利事业发展的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a8fc664d59d5_8 : Rule :=
  ⟨"县级以上人民政府应当统筹安排资金支持专利工作，用于下列事项：", .candidate, ["促进专利实施", "建设专利公共服务平台", "支持企业事业单位制定并实施专利战略", "建立专利保护预警机制", "援助专利维权", "开展专利宣传教育和专利工作人才培养", "进行专利国际国内交流合作", "其他促进专利事业发展的事项"]⟩
theorem rule_a8fc664d59d5_8 (e : Evidence) :
    confirmed check_a8fc664d59d5_8 e = true ↔ e.sameCase = true ∧ e.common check_a8fc664d59d5_8.head = .yes ∧
      (∃ s ∈ check_a8fc664d59d5_8.items, matched check_a8fc664d59d5_8 e s = true) ∧
      (requiresAll check_a8fc664d59d5_8.mode = true → ∀ s ∈ check_a8fc664d59d5_8.items, accounted check_a8fc664d59d5_8 e s = true) :=
  confirmed_iff check_a8fc664d59d5_8 e
set_option maxRecDepth 4096 in
example : tests check_a8fc664d59d5_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十八条（节选）　年初召开的乡镇人民代表大会会议，主要安排下列议程：（一）听取和审议乡镇人民政府的工作报告；（二）听取和审议本级预算执行情况的报告，审查和批准本级预算；（三）根据实际需要，可以安排听取和审议乡镇人民政府年度民生实事项目完成情况的报告，讨论决定当年民生实事项目；（四）听取和审议乡镇人民代表大会主席团的工作报告；（五）根据国家计划，讨论决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（六）讨论决定本行政区域内的民政工作的实施计划；（七）听取和审议代表建议、批评和意见办理情况的报告；（八）选举及其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_1c91a4cc3275_18 : Rule :=
  ⟨"年初召开的乡镇人民代表大会会议，主要安排下列议程：", .candidate, ["听取和审议乡镇人民政府的工作报告", "听取和审议本级预算执行情况的报告，审查和批准本级预算", "根据实际需要，可以安排听取和审议乡镇人民政府年度民生实事项目完成情况的报告，讨论决定当年民生实事项目", "听取和审议乡镇人民代表大会主席团的工作报告", "根据国家计划，讨论决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "讨论决定本行政区域内的民政工作的实施计划", "听取和审议代表建议、批评和意见办理情况的报告", "选举及其他事项"]⟩
theorem rule_1c91a4cc3275_18 (e : Evidence) :
    confirmed check_1c91a4cc3275_18 e = true ↔ e.sameCase = true ∧ e.common check_1c91a4cc3275_18.head = .yes ∧
      (∃ s ∈ check_1c91a4cc3275_18.items, matched check_1c91a4cc3275_18 e s = true) ∧
      (requiresAll check_1c91a4cc3275_18.mode = true → ∀ s ∈ check_1c91a4cc3275_18.items, accounted check_1c91a4cc3275_18 e s = true) :=
  confirmed_iff check_1c91a4cc3275_18 e
set_option maxRecDepth 4096 in
example : tests check_1c91a4cc3275_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第四条（节选）　下列事项应当提请常务委员会审议，并作出相应的决议、决定：（一）保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定的遵守和执行所采取的重大措施；（二）省人民代表大会交由常务委员会审议并作出决定的事项；（三）推进依法治省，加强民主法制建设的重大举措；（四）全省国民经济和社会发展计划的部分变更、省级财政预算的调整和部分变更以及省级财政决算；（五）组成特定问题调查委员会，根据特定问题调查委员会的报告作出相应的决议；（六）省人民检察院检察长在重大问题上不同意检察委员会多数人的决定的事项；（七）在省人民代表大会闭会期间，对省人民代表大会代表实行逮捕或者刑事审判的申请的许可；（八）确定设区的市、自治州和县级的人民代表大会代表的名额和常务委员会组成人员的名额；（九）撤销下一级人民代表大会及其常务委员会的不适当的决议和省人民政府的不适当的决定、命令；（十）法律、法规规定或常务委员会认为应当由常务委员会讨论、决定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b167f1712d38_4 : Rule :=
  ⟨"下列事项应当提请常务委员会审议，并作出相应的决议、决定：", .candidate, ["保证宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定的遵守和执行所采取的重大措施", "省人民代表大会交由常务委员会审议并作出决定的事项", "推进依法治省，加强民主法制建设的重大举措", "全省国民经济和社会发展计划的部分变更、省级财政预算的调整和部分变更以及省级财政决算", "组成特定问题调查委员会，根据特定问题调查委员会的报告作出相应的决议", "省人民检察院检察长在重大问题上不同意检察委员会多数人的决定的事项", "在省人民代表大会闭会期间，对省人民代表大会代表实行逮捕或者刑事审判的申请的许可", "确定设区的市、自治州和县级的人民代表大会代表的名额和常务委员会组成人员的名额", "撤销下一级人民代表大会及其常务委员会的不适当的决议和省人民政府的不适当的决定、命令", "法律、法规规定或常务委员会认为应当由常务委员会讨论、决定的其他事项"]⟩
theorem rule_b167f1712d38_4 (e : Evidence) :
    confirmed check_b167f1712d38_4 e = true ↔ e.sameCase = true ∧ e.common check_b167f1712d38_4.head = .yes ∧
      (∃ s ∈ check_b167f1712d38_4.items, matched check_b167f1712d38_4 e s = true) ∧
      (requiresAll check_b167f1712d38_4.mode = true → ∀ s ∈ check_b167f1712d38_4.items, accounted check_b167f1712d38_4 e s = true) :=
  confirmed_iff check_b167f1712d38_4 e
set_option maxRecDepth 4096 in
example : tests check_b167f1712d38_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第五条（节选）　下列事项应当向常务委员会报告，常务委员会可以提出意见、建议，必要时也可作出相应的决议、决定：（一）执行法律、法规、全国人民代表大会及其常务委员会以及省人民代表大会及其常务委员会决议、决定的情况；（二）办理省人民代表大会议案、省人民代表大会代表提出的建议、批评、意见的情况；（三）在西部大开发战略的实施和我省改革开放过程中，采取改善投资环境，建立法制秩序等措施的情况；（四）计划生育、人口控制及其依法管理情况；（五）省政府确定的重大工程项目建设情况，全省扶贫、救灾等重大专项资金的使用情况；（六）省级财政预算执行情况以及预算执行和其他财政收支的审计情况；（七）省级教育基金的使用、管理情况；省级养老保险、失业保险、医疗保险等社会保险基金和住房公积金等的收支管理情况；（八）涉及环境、资源、文物、名胜古迹等方面的保护建设情况；（九）在全省范围内有重大影响的突发事件和对人民生命财产造成重大损失的特大事故、重大自然灾害的处理情况；（十）法律、行政法规规定或常务委员会认为需要报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b167f1712d38_5 : Rule :=
  ⟨"下列事项应当向常务委员会报告，常务委员会可以提出意见、建议，必要时也可作出相应的决议、决定：", .candidate, ["执行法律、法规、全国人民代表大会及其常务委员会以及省人民代表大会及其常务委员会决议、决定的情况", "办理省人民代表大会议案、省人民代表大会代表提出的建议、批评、意见的情况", "在西部大开发战略的实施和我省改革开放过程中，采取改善投资环境，建立法制秩序等措施的情况", "计划生育、人口控制及其依法管理情况", "省政府确定的重大工程项目建设情况，全省扶贫、救灾等重大专项资金的使用情况", "省级财政预算执行情况以及预算执行和其他财政收支的审计情况", "省级教育基金的使用、管理情况；省级养老保险、失业保险、医疗保险等社会保险基金和住房公积金等的收支管理情况", "涉及环境、资源、文物、名胜古迹等方面的保护建设情况", "在全省范围内有重大影响的突发事件和对人民生命财产造成重大损失的特大事故、重大自然灾害的处理情况", "法律、行政法规规定或常务委员会认为需要报告的其他事项"]⟩
theorem rule_b167f1712d38_5 (e : Evidence) :
    confirmed check_b167f1712d38_5 e = true ↔ e.sameCase = true ∧ e.common check_b167f1712d38_5.head = .yes ∧
      (∃ s ∈ check_b167f1712d38_5.items, matched check_b167f1712d38_5 e s = true) ∧
      (requiresAll check_b167f1712d38_5.mode = true → ∀ s ∈ check_b167f1712d38_5.items, accounted check_b167f1712d38_5 e s = true) :=
  confirmed_iff check_b167f1712d38_5 e
set_option maxRecDepth 4096 in
example : tests check_b167f1712d38_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十二条（节选）　常务委员会举行会议时，下列人员应当列席会议：（一）省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人；（二）不是常务委员会委员的省人民代表大会专门委员会组成人员，常务委员会副秘书长和工作机构负责人；（三）与会议议程相关的部门和单位的负责人。
连续编号分项核对·列举事项的分项归属
-/
def check_98e040e8498d_12 : Rule :=
  ⟨"常务委员会举行会议时，下列人员应当列席会议：", .candidate, ["省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人", "不是常务委员会委员的省人民代表大会专门委员会组成人员，常务委员会副秘书长和工作机构负责人", "与会议议程相关的部门和单位的负责人"]⟩
theorem rule_98e040e8498d_12 (e : Evidence) :
    confirmed check_98e040e8498d_12 e = true ↔ e.sameCase = true ∧ e.common check_98e040e8498d_12.head = .yes ∧
      (∃ s ∈ check_98e040e8498d_12.items, matched check_98e040e8498d_12 e s = true) ∧
      (requiresAll check_98e040e8498d_12.mode = true → ∀ s ∈ check_98e040e8498d_12.items, accounted check_98e040e8498d_12 e s = true) :=
  confirmed_iff check_98e040e8498d_12 e
set_option maxRecDepth 4096 in
example : tests check_98e040e8498d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十条（节选）　经营者不得有下列不正当价格行为：（一）相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益；（二）在依法降价处理鲜活商品、季节性商品、积压商品等商品外，为了排挤竞争对手或者独占市场，以低于成本的价格倾销，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益；（三）捏造、散布涨价信息，哄抬价格，推动商品价格过高上涨的；（四）利用虚假的或者使人误解的价格手段，诱骗消费者或者其他经营者与其进行交易；（五）提供相同商品或者服务，对具有同等交易条件的其他经营者实行价格歧视；（六）采取抬高等级或者压低等级等手段收购、销售商品或者提供服务，变相提高或者压低价格；（七）违反法律、法规的规定牟取暴利；（八）法律、行政法规禁止的其他不正当价格行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_1773282985a8_10 : Rule :=
  ⟨"经营者不得有下列不正当价格行为：", .prohibited, ["相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益", "在依法降价处理鲜活商品、季节性商品、积压商品等商品外，为了排挤竞争对手或者独占市场，以低于成本的价格倾销，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益", "捏造、散布涨价信息，哄抬价格，推动商品价格过高上涨的", "利用虚假的或者使人误解的价格手段，诱骗消费者或者其他经营者与其进行交易", "提供相同商品或者服务，对具有同等交易条件的其他经营者实行价格歧视", "采取抬高等级或者压低等级等手段收购、销售商品或者提供服务，变相提高或者压低价格", "违反法律、法规的规定牟取暴利", "法律、行政法规禁止的其他不正当价格行为"]⟩
theorem rule_1773282985a8_10 (e : Evidence) :
    confirmed check_1773282985a8_10 e = true ↔ e.sameCase = true ∧ e.common check_1773282985a8_10.head = .yes ∧
      (∃ s ∈ check_1773282985a8_10.items, matched check_1773282985a8_10 e s = true) ∧
      (requiresAll check_1773282985a8_10.mode = true → ∀ s ∈ check_1773282985a8_10.items, accounted check_1773282985a8_10 e s = true) :=
  confirmed_iff check_1773282985a8_10 e
set_option maxRecDepth 4096 in
example : tests check_1773282985a8_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第二十七条（节选）　县级以上人民政府采取下列措施，保持本行政区域市场价格总水平的基本稳定：（一）按照国家和省人民政府的规定使用价格调节资金；（二）健全粮食、棉花、食油、肉类、食糖及主要农业生产资料等重要商品的储备制度；（三）建设与居民消费相适应的农副产品生产基地和批发零售市场网络；（四）加强价格监督检查；（五）国家规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_1773282985a8_27 : Rule :=
  ⟨"县级以上人民政府采取下列措施，保持本行政区域市场价格总水平的基本稳定：", .candidate, ["按照国家和省人民政府的规定使用价格调节资金", "健全粮食、棉花、食油、肉类、食糖及主要农业生产资料等重要商品的储备制度", "建设与居民消费相适应的农副产品生产基地和批发零售市场网络", "加强价格监督检查", "国家规定的其他措施"]⟩
theorem rule_1773282985a8_27 (e : Evidence) :
    confirmed check_1773282985a8_27 e = true ↔ e.sameCase = true ∧ e.common check_1773282985a8_27.head = .yes ∧
      (∃ s ∈ check_1773282985a8_27.items, matched check_1773282985a8_27 e s = true) ∧
      (requiresAll check_1773282985a8_27.mode = true → ∀ s ∈ check_1773282985a8_27.items, accounted check_1773282985a8_27 e s = true) :=
  confirmed_iff check_1773282985a8_27 e
set_option maxRecDepth 4096 in
example : tests check_1773282985a8_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第二十九条（节选）　省人民政府在重要商品和服务价格显著上涨或者有可能显著上涨时，可采取下列干预措施：（一）提价申报制度；（二）调价备案制度；（三）限定差价率、利润率；（四）规定限价。
连续编号分项核对·列举事项的分项归属
-/
def check_1773282985a8_29 : Rule :=
  ⟨"省人民政府在重要商品和服务价格显著上涨或者有可能显著上涨时，可采取下列干预措施：", .candidate, ["提价申报制度", "调价备案制度", "限定差价率、利润率", "规定限价"]⟩
theorem rule_1773282985a8_29 (e : Evidence) :
    confirmed check_1773282985a8_29 e = true ↔ e.sameCase = true ∧ e.common check_1773282985a8_29.head = .yes ∧
      (∃ s ∈ check_1773282985a8_29.items, matched check_1773282985a8_29 e s = true) ∧
      (requiresAll check_1773282985a8_29.mode = true → ∀ s ∈ check_1773282985a8_29.items, accounted check_1773282985a8_29 e s = true) :=
  confirmed_iff check_1773282985a8_29 e
set_option maxRecDepth 4096 in
example : tests check_1773282985a8_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十六条（节选）　电力用户不得有下列危害供电、用电安全，扰乱正常供电、用电秩序的行为：（一）擅自改变用电类别；（二）擅自超过合同约定的容量用电；（三）擅自超过计划分配的用电指标；（四）擅自使用已经在供电企业办理暂停使用手续的电力设备，或者擅自启用已经被供电企业加封的电力设备；（五）擅自迁移、变动或者操作供电企业的用电计量装置、电力负荷控制装置、供电设施以及约定由供电企业调度的电力用户受电设备；（六）未经供电企业许可，擅自引入、供出电源或者将自备电源并网；（七）无正当理由拒不执行政府批准的负荷管理方案和事故限电序位表。
连续编号分项核对·列举禁令的行为命中
-/
def check_ceb74e470c72_36 : Rule :=
  ⟨"电力用户不得有下列危害供电、用电安全，扰乱正常供电、用电秩序的行为：", .prohibited, ["擅自改变用电类别", "擅自超过合同约定的容量用电", "擅自超过计划分配的用电指标", "擅自使用已经在供电企业办理暂停使用手续的电力设备，或者擅自启用已经被供电企业加封的电力设备", "擅自迁移、变动或者操作供电企业的用电计量装置、电力负荷控制装置、供电设施以及约定由供电企业调度的电力用户受电设备", "未经供电企业许可，擅自引入、供出电源或者将自备电源并网", "无正当理由拒不执行政府批准的负荷管理方案和事故限电序位表"]⟩
theorem rule_ceb74e470c72_36 (e : Evidence) :
    confirmed check_ceb74e470c72_36 e = true ↔ e.sameCase = true ∧ e.common check_ceb74e470c72_36.head = .yes ∧
      (∃ s ∈ check_ceb74e470c72_36.items, matched check_ceb74e470c72_36 e s = true) ∧
      (requiresAll check_ceb74e470c72_36.mode = true → ∀ s ∈ check_ceb74e470c72_36.items, accounted check_ceb74e470c72_36 e s = true) :=
  confirmed_iff check_ceb74e470c72_36 e
set_option maxRecDepth 4096 in
example : tests check_ceb74e470c72_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第二十七条（节选）　符合下列条件的中小企业，根据国家和本省的规定享受税收优惠和收费减免：（一）失业人员、高等学校毕业生、退役军人、残疾人员创办的；（二）吸纳符合国家规定条件的失业人员达到规定要求的；（三）符合国家、省支持和鼓励发展政策并属于高新技术企业的；（四）在少数民族地区创办的；（五）安置残疾人员达到规定比例或者集中使用残疾人的；（六）其他符合法律、法规和国家有关规定的。
连续编号分项核对·列举事项的分项归属
-/
def check_8feb23118829_27 : Rule :=
  ⟨"符合下列条件的中小企业，根据国家和本省的规定享受税收优惠和收费减免：", .candidate, ["失业人员、高等学校毕业生、退役军人、残疾人员创办的", "吸纳符合国家规定条件的失业人员达到规定要求的", "符合国家、省支持和鼓励发展政策并属于高新技术企业的", "在少数民族地区创办的", "安置残疾人员达到规定比例或者集中使用残疾人的", "其他符合法律、法规和国家有关规定的"]⟩
theorem rule_8feb23118829_27 (e : Evidence) :
    confirmed check_8feb23118829_27 e = true ↔ e.sameCase = true ∧ e.common check_8feb23118829_27.head = .yes ∧
      (∃ s ∈ check_8feb23118829_27.items, matched check_8feb23118829_27 e s = true) ∧
      (requiresAll check_8feb23118829_27.mode = true → ∀ s ∈ check_8feb23118829_27.items, accounted check_8feb23118829_27 e s = true) :=
  confirmed_iff check_8feb23118829_27 e
set_option maxRecDepth 4096 in
example : tests check_8feb23118829_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十七条（节选）　符合下列条件的人员，可以在警务辅助人员招聘中优先招聘：（一）公安烈士和因公牺牲人民警察的配偶、子女；（二）见义勇为先进分子；（三）退役士兵；（四）政法、公安类院校毕业生；（五）法律法规和国家有关规定所规定的具有其他优先聘用情形的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_0038ef84349d_17 : Rule :=
  ⟨"符合下列条件的人员，可以在警务辅助人员招聘中优先招聘：", .candidate, ["公安烈士和因公牺牲人民警察的配偶、子女", "见义勇为先进分子", "退役士兵", "政法、公安类院校毕业生", "法律法规和国家有关规定所规定的具有其他优先聘用情形的人员"]⟩
theorem rule_0038ef84349d_17 (e : Evidence) :
    confirmed check_0038ef84349d_17 e = true ↔ e.sameCase = true ∧ e.common check_0038ef84349d_17.head = .yes ∧
      (∃ s ∈ check_0038ef84349d_17.items, matched check_0038ef84349d_17 e s = true) ∧
      (requiresAll check_0038ef84349d_17.mode = true → ∀ s ∈ check_0038ef84349d_17.items, accounted check_0038ef84349d_17 e s = true) :=
  confirmed_iff check_0038ef84349d_17 e
set_option maxRecDepth 4096 in
example : tests check_0038ef84349d_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十九条（节选）　警务辅助人员享有下列权利：（一）获得履行职责必需的工作条件；（二）依法获得劳动报酬，享受福利、社会保险待遇；（三）参加警务技能培训和业务知识培训；（四）对所在单位的工作提出意见和建议；（五）依法对侵害自身合法权益的行为提出申诉；（六）依法解除劳动关系；（七）法律法规和国家有关规定所规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_0038ef84349d_19 : Rule :=
  ⟨"警务辅助人员享有下列权利：", .candidate, ["获得履行职责必需的工作条件", "依法获得劳动报酬，享受福利、社会保险待遇", "参加警务技能培训和业务知识培训", "对所在单位的工作提出意见和建议", "依法对侵害自身合法权益的行为提出申诉", "依法解除劳动关系", "法律法规和国家有关规定所规定的其他权利"]⟩
theorem rule_0038ef84349d_19 (e : Evidence) :
    confirmed check_0038ef84349d_19 e = true ↔ e.sameCase = true ∧ e.common check_0038ef84349d_19.head = .yes ∧
      (∃ s ∈ check_0038ef84349d_19.items, matched check_0038ef84349d_19 e s = true) ∧
      (requiresAll check_0038ef84349d_19.mode = true → ∀ s ∈ check_0038ef84349d_19.items, accounted check_0038ef84349d_19 e s = true) :=
  confirmed_iff check_0038ef84349d_19 e
set_option maxRecDepth 4096 in
example : tests check_0038ef84349d_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十八条（节选）　县级以上人民政府农业农村行政主管部门应当加强农产品质量安全监督管理工作，制定例行监测和监督抽查计划，其所属农产品质量安全监督管理机构，具体行使下列职权：(一)对农产品生产、初加工、包装、贮运、经营等活动进行现场检查；(二)依法对违反农产品质量安全的行为进行调查；(三)实施农产品质量安全例行监测、监督抽查和日常监测；(四)查阅、复制有关的证书、票据、账簿、协议、函电以及其他资料；(五)监督当事人对不符合质量安全标准的农产品进行无害化处理或者予以销毁；(六)对农产品质量安全事故进行调查；(七)法律法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_f553e5b81196_38 : Rule :=
  ⟨"县级以上人民政府农业农村行政主管部门应当加强农产品质量安全监督管理工作，制定例行监测和监督抽查计划，其所属农产品质量安全监督管理机构，具体行使下列职权：", .candidate, ["对农产品生产、初加工、包装、贮运、经营等活动进行现场检查", "依法对违反农产品质量安全的行为进行调查", "实施农产品质量安全例行监测、监督抽查和日常监测", "查阅、复制有关的证书、票据、账簿、协议、函电以及其他资料", "监督当事人对不符合质量安全标准的农产品进行无害化处理或者予以销毁", "对农产品质量安全事故进行调查", "法律法规规定的其他职权"]⟩
theorem rule_f553e5b81196_38 (e : Evidence) :
    confirmed check_f553e5b81196_38 e = true ↔ e.sameCase = true ∧ e.common check_f553e5b81196_38.head = .yes ∧
      (∃ s ∈ check_f553e5b81196_38.items, matched check_f553e5b81196_38 e s = true) ∧
      (requiresAll check_f553e5b81196_38.mode = true → ∀ s ∈ check_f553e5b81196_38.items, accounted check_f553e5b81196_38 e s = true) :=
  confirmed_iff check_f553e5b81196_38 e
set_option maxRecDepth 4096 in
example : tests check_f553e5b81196_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第十一条（节选）　鼓励开发利用下列农村能源技术、产品：（一）生物天然气、大中型沼气集中供气、沼气沼渣沼液综合利用、农村生产生活污水净化和粪污的厌氧发酵处理；（二）秸秆等生物质的气化、液化、固化、炭化；（三）能源作物的种植及其合理利用；（四）高效低排节能炉、炕、灶；（五）太阳能热水、采暖、干燥、种植、养殖以及太阳能光伏电源利用；（六）地热能、微水能和风能利用；（七）其他先进适用的新能源、可再生能源。
连续编号分项核对·列举事项的分项归属
-/
def check_81a17cc5c82d_11 : Rule :=
  ⟨"鼓励开发利用下列农村能源技术、产品：", .candidate, ["生物天然气、大中型沼气集中供气、沼气沼渣沼液综合利用、农村生产生活污水净化和粪污的厌氧发酵处理", "秸秆等生物质的气化、液化、固化、炭化", "能源作物的种植及其合理利用", "高效低排节能炉、炕、灶", "太阳能热水、采暖、干燥、种植、养殖以及太阳能光伏电源利用", "地热能、微水能和风能利用", "其他先进适用的新能源、可再生能源"]⟩
theorem rule_81a17cc5c82d_11 (e : Evidence) :
    confirmed check_81a17cc5c82d_11 e = true ↔ e.sameCase = true ∧ e.common check_81a17cc5c82d_11.head = .yes ∧
      (∃ s ∈ check_81a17cc5c82d_11.items, matched check_81a17cc5c82d_11 e s = true) ∧
      (requiresAll check_81a17cc5c82d_11.mode = true → ∀ s ∈ check_81a17cc5c82d_11.items, accounted check_81a17cc5c82d_11 e s = true) :=
  confirmed_iff check_81a17cc5c82d_11 e
set_option maxRecDepth 4096 in
example : tests check_81a17cc5c82d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十条（节选）　下列人员普通话水平应当达到相应的等级:（一）国家机关、人民团体、事业单位工作人员达到三级甲等以上，其中民族自治地区的少数民族工作人员达到三级乙等以上；（二）教师达到二级乙等以上，其中汉语文教师达到二级甲等以上，普通话语音教师达到一级乙等以上；民族自治地区用民族语言授课的教师达到三级乙等以上;（三）高等学校、中等职业学校学生达到三级甲等以上，其中师范类专业学生达到二级乙等以上，与汉语口语表达密切相关专业的学生达到二级甲等以上；（四）播音员、节目主持人、影视话剧演员达到一级乙等以上，其中省广播电台和电视台的播音员、节目主持人达到一级甲等;（五）公共服务行业中的广播员、解说员、讲解员、话务员、导游等特定岗位人员达到二级甲等以上。
连续编号分项核对·列举事项的分项归属
-/
def check_539e7d7ce588_10 : Rule :=
  ⟨"下列人员普通话水平应当达到相应的等级:", .candidate, ["国家机关、人民团体、事业单位工作人员达到三级甲等以上，其中民族自治地区的少数民族工作人员达到三级乙等以上", "教师达到二级乙等以上，其中汉语文教师达到二级甲等以上，普通话语音教师达到一级乙等以上；民族自治地区用民族语言授课的教师达到三级乙等以上", "高等学校、中等职业学校学生达到三级甲等以上，其中师范类专业学生达到二级乙等以上，与汉语口语表达密切相关专业的学生达到二级甲等以上", "播音员、节目主持人、影视话剧演员达到一级乙等以上，其中省广播电台和电视台的播音员、节目主持人达到一级甲等", "公共服务行业中的广播员、解说员、讲解员、话务员、导游等特定岗位人员达到二级甲等以上"]⟩
theorem rule_539e7d7ce588_10 (e : Evidence) :
    confirmed check_539e7d7ce588_10 e = true ↔ e.sameCase = true ∧ e.common check_539e7d7ce588_10.head = .yes ∧
      (∃ s ∈ check_539e7d7ce588_10.items, matched check_539e7d7ce588_10 e s = true) ∧
      (requiresAll check_539e7d7ce588_10.mode = true → ∀ s ∈ check_539e7d7ce588_10.items, accounted check_539e7d7ce588_10 e s = true) :=
  confirmed_iff check_539e7d7ce588_10 e
set_option maxRecDepth 4096 in
example : tests check_539e7d7ce588_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第十九条（节选）　省人民政府地震工作主管部门负责本省行政区域内除下列工程以外的地震安全性评价报告的审定：（一）国家重大建设工程；（二）跨省、自治区、直辖市行政区域的建设工程；（三）核电站和核设施建设工程。
连续编号分项核对·列举事项的分项归属
-/
def check_d934c067feff_19 : Rule :=
  ⟨"省人民政府地震工作主管部门负责本省行政区域内除下列工程以外的地震安全性评价报告的审定：", .candidate, ["国家重大建设工程", "跨省、自治区、直辖市行政区域的建设工程", "核电站和核设施建设工程"]⟩
theorem rule_d934c067feff_19 (e : Evidence) :
    confirmed check_d934c067feff_19 e = true ↔ e.sameCase = true ∧ e.common check_d934c067feff_19.head = .yes ∧
      (∃ s ∈ check_d934c067feff_19.items, matched check_d934c067feff_19 e s = true) ∧
      (requiresAll check_d934c067feff_19.mode = true → ∀ s ∈ check_d934c067feff_19.items, accounted check_d934c067feff_19 e s = true) :=
  confirmed_iff check_d934c067feff_19 e
set_option maxRecDepth 4096 in
example : tests check_d934c067feff_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第十七条（节选）　根据国家和本省有关规定，对见义勇为人员给予下列单项或者多项奖励：（一）授予见义勇为称号；（二）颁发一次性奖金；（三）予以记功奖励；（四）其他奖励。
连续编号分项核对·列举事项的分项归属
-/
def check_17d1838a5481_17 : Rule :=
  ⟨"根据国家和本省有关规定，对见义勇为人员给予下列单项或者多项奖励：", .candidate, ["授予见义勇为称号", "颁发一次性奖金", "予以记功奖励", "其他奖励"]⟩
theorem rule_17d1838a5481_17 (e : Evidence) :
    confirmed check_17d1838a5481_17 e = true ↔ e.sameCase = true ∧ e.common check_17d1838a5481_17.head = .yes ∧
      (∃ s ∈ check_17d1838a5481_17.items, matched check_17d1838a5481_17 e s = true) ∧
      (requiresAll check_17d1838a5481_17.mode = true → ∀ s ∈ check_17d1838a5481_17.items, accounted check_17d1838a5481_17 e s = true) :=
  confirmed_iff check_17d1838a5481_17 e
set_option maxRecDepth 4096 in
example : tests check_17d1838a5481_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十二条（节选）　生产经营单位的从业人员，依法享有下列安全生产权利：（一）要求在集体合同、劳动合同中载明保障劳动安全、防止职业危害和依法办理工伤保险等事项；（二）知悉其作业场所、工作岗位存在的危险因素及防范、应急措施；（三）对本单位安全生产工作提出建议，并对存在的问题提出批评、检举和控告；（四）拒绝违章指挥、强令冒险作业的要求；（五）因生产安全事故受到损害后，有权提出赔偿要求；（六）获得生产经营单位提供的符合国家和行业标准的劳动条件和劳动防护用品；（七）法律法规规定的其他安全生产权利。
连续编号分项核对·列举事项的分项归属
-/
def check_2c9bd9d35166_42 : Rule :=
  ⟨"生产经营单位的从业人员，依法享有下列安全生产权利：", .candidate, ["要求在集体合同、劳动合同中载明保障劳动安全、防止职业危害和依法办理工伤保险等事项", "知悉其作业场所、工作岗位存在的危险因素及防范、应急措施", "对本单位安全生产工作提出建议，并对存在的问题提出批评、检举和控告", "拒绝违章指挥、强令冒险作业的要求", "因生产安全事故受到损害后，有权提出赔偿要求", "获得生产经营单位提供的符合国家和行业标准的劳动条件和劳动防护用品", "法律法规规定的其他安全生产权利"]⟩
theorem rule_2c9bd9d35166_42 (e : Evidence) :
    confirmed check_2c9bd9d35166_42 e = true ↔ e.sameCase = true ∧ e.common check_2c9bd9d35166_42.head = .yes ∧
      (∃ s ∈ check_2c9bd9d35166_42.items, matched check_2c9bd9d35166_42 e s = true) ∧
      (requiresAll check_2c9bd9d35166_42.mode = true → ∀ s ∈ check_2c9bd9d35166_42.items, accounted check_2c9bd9d35166_42 e s = true) :=
  confirmed_iff check_2c9bd9d35166_42 e
set_option maxRecDepth 4096 in
example : tests check_2c9bd9d35166_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十九条（节选）　县级以上人民政府负有安全生产监督管理职责的部门按照分类分级监督管理的要求，依法对本行业、本领域生产经营单位执行有关安全生产法律法规和国家标准、行业标准的情况进行监督管理，并履行下列行业监督管理职责：（一）建立安全生产监督管理和行政执法责任制，并指导、监督、检查生产经营单位建立、健全和落实安全生产管理制度；（二）对生产经营单位执行国家标准、行业标准的情况和落实安全生产管理机构及人员、按规定提取使用安全生产费用的情况进行重点检查；（三）对涉及安全生产的事项实施审查批准和行政执法工作；（四）对监督检查中发现的事故隐患，应当责令立即排除；（五）法律法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_2c9bd9d35166_49 : Rule :=
  ⟨"县级以上人民政府负有安全生产监督管理职责的部门按照分类分级监督管理的要求，依法对本行业、本领域生产经营单位执行有关安全生产法律法规和国家标准、行业标准的情况进行监督管理，并履行下列行业监督管理职责：", .role, ["建立安全生产监督管理和行政执法责任制，并指导、监督、检查生产经营单位建立、健全和落实安全生产管理制度", "对生产经营单位执行国家标准、行业标准的情况和落实安全生产管理机构及人员、按规定提取使用安全生产费用的情况进行重点检查", "对涉及安全生产的事项实施审查批准和行政执法工作", "对监督检查中发现的事故隐患，应当责令立即排除", "法律法规规定的其他职责"]⟩
theorem rule_2c9bd9d35166_49 (e : Evidence) :
    confirmed check_2c9bd9d35166_49 e = true ↔ e.sameCase = true ∧ e.common check_2c9bd9d35166_49.head = .yes ∧
      (∃ s ∈ check_2c9bd9d35166_49.items, matched check_2c9bd9d35166_49 e s = true) ∧
      (requiresAll check_2c9bd9d35166_49.mode = true → ∀ s ∈ check_2c9bd9d35166_49.items, accounted check_2c9bd9d35166_49 e s = true) :=
  confirmed_iff check_2c9bd9d35166_49 e
set_option maxRecDepth 4096 in
example : tests check_2c9bd9d35166_49 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第五十一条（节选）　县级以上人民政府应当对具有下列情形的下级人民政府、负有安全生产监督管理职责的部门和生产经营单位主要负责人进行约谈：（一）不履行或者未正确履行安全生产监督管理职责的；（二）未及时排查治理重大安全隐患的；（三）发生较大、重大或者特别重大生产安全事故的；（四）安全生产责任制考核不合格的；（五）其他需要约谈的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_2c9bd9d35166_51 : Rule :=
  ⟨"县级以上人民政府应当对具有下列情形的下级人民政府、负有安全生产监督管理职责的部门和生产经营单位主要负责人进行约谈：", .candidate, ["不履行或者未正确履行安全生产监督管理职责的", "未及时排查治理重大安全隐患的", "发生较大、重大或者特别重大生产安全事故的", "安全生产责任制考核不合格的", "其他需要约谈的情形"]⟩
theorem rule_2c9bd9d35166_51 (e : Evidence) :
    confirmed check_2c9bd9d35166_51 e = true ↔ e.sameCase = true ∧ e.common check_2c9bd9d35166_51.head = .yes ∧
      (∃ s ∈ check_2c9bd9d35166_51.items, matched check_2c9bd9d35166_51 e s = true) ∧
      (requiresAll check_2c9bd9d35166_51.mode = true → ∀ s ∈ check_2c9bd9d35166_51.items, accounted check_2c9bd9d35166_51 e s = true) :=
  confirmed_iff check_2c9bd9d35166_51 e
set_option maxRecDepth 4096 in
example : tests check_2c9bd9d35166_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十六条（节选）　选区可以按照下列办法划分：（一）选举县级人民代表大会代表，农村可以几个村民委员会联合划为一个选区，人口少的乡或者人口多的村民委员会也可以单独划分一个选区；城镇一般按照街道或者居民委员会划分选区，人口多的生产单位、事业单位、工作单位也可以单独划分一个选区；（二）选举乡级人民代表大会代表，农村可以几个村民小组联合划为一个选区，人口少的村民委员会或者人口多的村民小组也可以单独划分一个选区；镇一般按照居民委员会划分选区，人口多的乡、镇机关和所属单位也可以单独划分一个选区；（三）人口稀疏、地域辽阔的山区、牧区，可以根据当地实际情况划分选区；（四）本行政区域内各选区每一代表所代表的人口数应当大体相等。
连续编号分项核对·列举事项的分项归属
-/
def check_c41837ddbaee_26 : Rule :=
  ⟨"选区可以按照下列办法划分：", .candidate, ["选举县级人民代表大会代表，农村可以几个村民委员会联合划为一个选区，人口少的乡或者人口多的村民委员会也可以单独划分一个选区；城镇一般按照街道或者居民委员会划分选区，人口多的生产单位、事业单位、工作单位也可以单独划分一个选区", "选举乡级人民代表大会代表，农村可以几个村民小组联合划为一个选区，人口少的村民委员会或者人口多的村民小组也可以单独划分一个选区；镇一般按照居民委员会划分选区，人口多的乡、镇机关和所属单位也可以单独划分一个选区", "人口稀疏、地域辽阔的山区、牧区，可以根据当地实际情况划分选区", "本行政区域内各选区每一代表所代表的人口数应当大体相等"]⟩
theorem rule_c41837ddbaee_26 (e : Evidence) :
    confirmed check_c41837ddbaee_26 e = true ↔ e.sameCase = true ∧ e.common check_c41837ddbaee_26.head = .yes ∧
      (∃ s ∈ check_c41837ddbaee_26.items, matched check_c41837ddbaee_26 e s = true) ∧
      (requiresAll check_c41837ddbaee_26.mode = true → ∀ s ∈ check_c41837ddbaee_26.items, accounted check_c41837ddbaee_26 e s = true) :=
  confirmed_iff check_c41837ddbaee_26 e
set_option maxRecDepth 4096 in
example : tests check_c41837ddbaee_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第七条（节选）　常务委员会对本级人民政府、监察委员会、人民法院和人民检察院的下列工作实施监督：（一）本级人民政府、监察委员会、人民法院、人民检察院遵守执行宪法和法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况；（二）本级人民代表大会批准的国民经济和社会发展五年规划纲要和计划、预算以及本级人民代表大会常务委员会对其作出调整的决定的执行情况；（三）本行政区域内政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族、社会保障等工作的重大事项；（四）本级监察委员会、人民法院、人民检察院履行监察职能、审判职能、检察职能的重要情况；（五）本级人民代表大会代表提出的建议、批评和意见的办理情况；（六）来信来访反映的重大或者普遍的问题；（七）本级人民政府发布的规章或者决定、命令以及其他规范性文件；（八）法律规定应当由常务委员会实施监督的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e774851a4655_7 : Rule :=
  ⟨"常务委员会对本级人民政府、监察委员会、人民法院和人民检察院的下列工作实施监督：", .candidate, ["本级人民政府、监察委员会、人民法院、人民检察院遵守执行宪法和法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况", "本级人民代表大会批准的国民经济和社会发展五年规划纲要和计划、预算以及本级人民代表大会常务委员会对其作出调整的决定的执行情况", "本行政区域内政治、经济、教育、科学、文化、卫生、环境和资源保护、民政、民族、社会保障等工作的重大事项", "本级监察委员会、人民法院、人民检察院履行监察职能、审判职能、检察职能的重要情况", "本级人民代表大会代表提出的建议、批评和意见的办理情况", "来信来访反映的重大或者普遍的问题", "本级人民政府发布的规章或者决定、命令以及其他规范性文件", "法律规定应当由常务委员会实施监督的其他事项"]⟩
theorem rule_e774851a4655_7 (e : Evidence) :
    confirmed check_e774851a4655_7 e = true ↔ e.sameCase = true ∧ e.common check_e774851a4655_7.head = .yes ∧
      (∃ s ∈ check_e774851a4655_7.items, matched check_e774851a4655_7 e s = true) ∧
      (requiresAll check_e774851a4655_7.mode = true → ∀ s ∈ check_e774851a4655_7.items, accounted check_e774851a4655_7 e s = true) :=
  confirmed_iff check_e774851a4655_7 e
set_option maxRecDepth 4096 in
example : tests check_e774851a4655_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十二条（节选）　执法检查的议题，根据下列情况确定：（一）本级人民代表大会常务委员会在听取和审议专项工作报告中发现的突出问题；（二）本级人民代表大会代表对人民政府、监察委员会、人民法院和人民检察院工作提出的建议、批评和意见集中反映的问题；（三）本级人民代表大会常务委员会组成人员提出的比较集中的问题；（四）本级人民代表大会专门委员会、常务委员会工作机构在调查研究中发现的突出问题；（五）来信来访反映集中的问题；（六）社会普遍关注的其他问题。
连续编号分项核对·列举事项的分项归属
-/
def check_e774851a4655_42 : Rule :=
  ⟨"执法检查的议题，根据下列情况确定：", .candidate, ["本级人民代表大会常务委员会在听取和审议专项工作报告中发现的突出问题", "本级人民代表大会代表对人民政府、监察委员会、人民法院和人民检察院工作提出的建议、批评和意见集中反映的问题", "本级人民代表大会常务委员会组成人员提出的比较集中的问题", "本级人民代表大会专门委员会、常务委员会工作机构在调查研究中发现的突出问题", "来信来访反映集中的问题", "社会普遍关注的其他问题"]⟩
theorem rule_e774851a4655_42 (e : Evidence) :
    confirmed check_e774851a4655_42 e = true ↔ e.sameCase = true ∧ e.common check_e774851a4655_42.head = .yes ∧
      (∃ s ∈ check_e774851a4655_42.items, matched check_e774851a4655_42 e s = true) ∧
      (requiresAll check_e774851a4655_42.mode = true → ∀ s ∈ check_e774851a4655_42.items, accounted check_e774851a4655_42 e s = true) :=
  confirmed_iff check_e774851a4655_42 e
set_option maxRecDepth 4096 in
example : tests check_e774851a4655_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十一条（节选）　常务委员会根据下列情况可以组织执法情况跟踪检查：（一）本级人民政府、监察委员会、人民法院或者人民检察院整改工作措施不力，常务委员会组成人员的过半数不满意的；（二）本级人民政府、监察委员会、人民法院或者人民检察院已经采取整改措施，但有必要对整改目标的实现情况进行跟踪检查的；（三）执法检查中发现的重大问题以及其他情况需要进行跟踪检查的。
连续编号分项核对·列举事项的分项归属
-/
def check_e774851a4655_51 : Rule :=
  ⟨"常务委员会根据下列情况可以组织执法情况跟踪检查：", .candidate, ["本级人民政府、监察委员会、人民法院或者人民检察院整改工作措施不力，常务委员会组成人员的过半数不满意的", "本级人民政府、监察委员会、人民法院或者人民检察院已经采取整改措施，但有必要对整改目标的实现情况进行跟踪检查的", "执法检查中发现的重大问题以及其他情况需要进行跟踪检查的"]⟩
theorem rule_e774851a4655_51 (e : Evidence) :
    confirmed check_e774851a4655_51 e = true ↔ e.sameCase = true ∧ e.common check_e774851a4655_51.head = .yes ∧
      (∃ s ∈ check_e774851a4655_51.items, matched check_e774851a4655_51 e s = true) ∧
      (requiresAll check_e774851a4655_51.mode = true → ∀ s ∈ check_e774851a4655_51.items, accounted check_e774851a4655_51 e s = true) :=
  confirmed_iff check_e774851a4655_51 e
set_option maxRecDepth 4096 in
example : tests check_e774851a4655_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十六条（节选）　旅馆、宾馆、酒店等住宿经营者接待未成年人入住或者接待未成年人和成年人共同入住时，应当履行下列义务：（一）查验、如实登记入住未成年人身份，并向公安机关报送相关信息；（二）询问未成年人父母或者其他监护人的联系方式，并记录备查；（三）询问同住人员身份关系等情况，并记录备查；（四）加强安全巡查和访客管理，预防针对未成年人的不法侵害；（五）发现有违法犯罪嫌疑的，应当立即向公安机关报告，并及时联系未成年人的父母或者其他监护人，同时采取相应安全保护措施;(六)法律、法规规定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_48f5db816f89_46 : Rule :=
  ⟨"旅馆、宾馆、酒店等住宿经营者接待未成年人入住或者接待未成年人和成年人共同入住时，应当履行下列义务：", .duty, ["查验、如实登记入住未成年人身份，并向公安机关报送相关信息", "询问未成年人父母或者其他监护人的联系方式，并记录备查", "询问同住人员身份关系等情况，并记录备查", "加强安全巡查和访客管理，预防针对未成年人的不法侵害", "发现有违法犯罪嫌疑的，应当立即向公安机关报告，并及时联系未成年人的父母或者其他监护人，同时采取相应安全保护措施", "法律、法规规定的其他义务"]⟩
theorem rule_48f5db816f89_46 (e : Evidence) :
    confirmed check_48f5db816f89_46 e = true ↔ e.sameCase = true ∧ e.common check_48f5db816f89_46.head = .yes ∧
      (∃ s ∈ check_48f5db816f89_46.items, matched check_48f5db816f89_46 e s = true) ∧
      (requiresAll check_48f5db816f89_46.mode = true → ∀ s ∈ check_48f5db816f89_46.items, accounted check_48f5db816f89_46 e s = true) :=
  confirmed_iff check_48f5db816f89_46 e
set_option maxRecDepth 4096 in
example : tests check_48f5db816f89_46 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第二十一条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依照本办法规定申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_2076942d25df_21 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：", .reason, ["未依照本办法规定申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_2076942d25df_21 (e : Evidence) :
    confirmed check_2076942d25df_21 e = true ↔ e.sameCase = true ∧ e.common check_2076942d25df_21.head = .yes ∧
      (∃ s ∈ check_2076942d25df_21.items, matched check_2076942d25df_21 e s = true) ∧
      (requiresAll check_2076942d25df_21.mode = true → ∀ s ∈ check_2076942d25df_21.items, accounted check_2076942d25df_21 e s = true) :=
  confirmed_iff check_2076942d25df_21 e
set_option maxRecDepth 4096 in
example : tests check_2076942d25df_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第八条（节选）　下列广告，除符合《中华人民共和国广告法》规定外，还应当明示以下内容：（一）涉及优惠内容或者措施的广告，应当具体标明优惠的商品品种或者服务项目的时限、幅度、数额;（二）推销的商品或者服务附带赠送的，应当明示所附带赠送商品或者服务的名称、性能、功能、用途、质量、成分等内容；（三）以邮购方式销售商品或者提供服务的广告，应当在显著的位置标明广告主的真实姓名或者名称、详细地址、联系时间、方式以及收到汇款后寄出邮购商品或者提供服务的时限;（四）所宣传的商品或者服务涉及新工艺、新技术的，应当标明认定机构。
连续编号分项核对·列举事项的分项归属
-/
def check_78669e779933_8 : Rule :=
  ⟨"下列广告，除符合《中华人民共和国广告法》规定外，还应当明示以下内容：", .candidate, ["涉及优惠内容或者措施的广告，应当具体标明优惠的商品品种或者服务项目的时限、幅度、数额", "推销的商品或者服务附带赠送的，应当明示所附带赠送商品或者服务的名称、性能、功能、用途、质量、成分等内容", "以邮购方式销售商品或者提供服务的广告，应当在显著的位置标明广告主的真实姓名或者名称、详细地址、联系时间、方式以及收到汇款后寄出邮购商品或者提供服务的时限", "所宣传的商品或者服务涉及新工艺、新技术的，应当标明认定机构"]⟩
theorem rule_78669e779933_8 (e : Evidence) :
    confirmed check_78669e779933_8 e = true ↔ e.sameCase = true ∧ e.common check_78669e779933_8.head = .yes ∧
      (∃ s ∈ check_78669e779933_8.items, matched check_78669e779933_8 e s = true) ∧
      (requiresAll check_78669e779933_8.mode = true → ∀ s ∈ check_78669e779933_8.items, accounted check_78669e779933_8 e s = true) :=
  confirmed_iff check_78669e779933_8 e
set_option maxRecDepth 4096 in
example : tests check_78669e779933_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十五条（节选）　保健食品广告不得含有下列内容：(一)表示功效、安全性的断言或者保证;(二)涉及疾病预防、治疗功能;(三)声称或者暗示广告商品为保障健康所必需;(四)与药品、其他保健食品进行比较;(五)利用广告代言人作推荐、证明;(六)法律、行政法规规定禁止的其他内容。
连续编号分项核对·列举禁令的行为命中
-/
def check_78669e779933_15 : Rule :=
  ⟨"保健食品广告不得含有下列内容：", .prohibited, ["表示功效、安全性的断言或者保证", "涉及疾病预防、治疗功能", "声称或者暗示广告商品为保障健康所必需", "与药品、其他保健食品进行比较", "利用广告代言人作推荐、证明", "法律、行政法规规定禁止的其他内容"]⟩
theorem rule_78669e779933_15 (e : Evidence) :
    confirmed check_78669e779933_15 e = true ↔ e.sameCase = true ∧ e.common check_78669e779933_15.head = .yes ∧
      (∃ s ∈ check_78669e779933_15.items, matched check_78669e779933_15 e s = true) ∧
      (requiresAll check_78669e779933_15.mode = true → ∀ s ∈ check_78669e779933_15.items, accounted check_78669e779933_15 e s = true) :=
  confirmed_iff check_78669e779933_15 e
set_option maxRecDepth 4096 in
example : tests check_78669e779933_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十四条（节选）　县级以上人民政府住房和城乡建设主管部门和其他有关部门、建设工程质量安全监督机构履行监督检查职责时，可以采取下列措施：（一）进入施工现场进行检查；（二）要求建设、勘察、设计、施工、监理等责任主体及相关单位提供有关建设工程质量和建设工程安全生产的文件和资料；（三）纠正施工中违反安全生产要求的行为；（四）发现质量和安全隐患，责令立即整改或者暂时停止施工；发现违法违规行为，按照权限实施行政处罚或者移交有关部门处理；（五）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_40eb5e28222a_44 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门和其他有关部门、建设工程质量安全监督机构履行监督检查职责时，可以采取下列措施：", .candidate, ["进入施工现场进行检查", "要求建设、勘察、设计、施工、监理等责任主体及相关单位提供有关建设工程质量和建设工程安全生产的文件和资料", "纠正施工中违反安全生产要求的行为", "发现质量和安全隐患，责令立即整改或者暂时停止施工；发现违法违规行为，按照权限实施行政处罚或者移交有关部门处理", "法律、法规规定的其他措施"]⟩
theorem rule_40eb5e28222a_44 (e : Evidence) :
    confirmed check_40eb5e28222a_44 e = true ↔ e.sameCase = true ∧ e.common check_40eb5e28222a_44.head = .yes ∧
      (∃ s ∈ check_40eb5e28222a_44.items, matched check_40eb5e28222a_44 e s = true) ∧
      (requiresAll check_40eb5e28222a_44.mode = true → ∀ s ∈ check_40eb5e28222a_44.items, accounted check_40eb5e28222a_44 e s = true) :=
  confirmed_iff check_40eb5e28222a_44 e
set_option maxRecDepth 4096 in
example : tests check_40eb5e28222a_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第五条（节选）　执法机构依法履行下列建设行政执法职责：(一)对辖区内的建设活动进行定期检查、随机抽查；(二)受理对违法建设活动的投诉、举报；(三)对违法建设行为进行调查取证；(四)制止违法建设行为，对事实清楚、证据确凿、情节轻微的违法行为，可以当场处罚；(五)对已查明的违法建设行为作出行政处罚决定；(六)法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_92de523f6f46_5 : Rule :=
  ⟨"执法机构依法履行下列建设行政执法职责：", .role, ["对辖区内的建设活动进行定期检查、随机抽查", "受理对违法建设活动的投诉、举报", "对违法建设行为进行调查取证", "制止违法建设行为，对事实清楚、证据确凿、情节轻微的违法行为，可以当场处罚", "对已查明的违法建设行为作出行政处罚决定", "法律、法规规定的其他职责"]⟩
theorem rule_92de523f6f46_5 (e : Evidence) :
    confirmed check_92de523f6f46_5 e = true ↔ e.sameCase = true ∧ e.common check_92de523f6f46_5.head = .yes ∧
      (∃ s ∈ check_92de523f6f46_5.items, matched check_92de523f6f46_5 e s = true) ∧
      (requiresAll check_92de523f6f46_5.mode = true → ∀ s ∈ check_92de523f6f46_5.items, accounted check_92de523f6f46_5 e s = true) :=
  confirmed_iff check_92de523f6f46_5 e
set_option maxRecDepth 4096 in
example : tests check_92de523f6f46_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十二条（节选）　有下列情形之一的，可以不进行招标：（一）涉及国家安全、国家秘密或者抢险救灾而不适宜招标的；（二）利用扶贫资金实行以工代赈、需要使用农民工的；（三）需要采用不可替代的专利或者专有技术的；（四）采购人依法能够自行建设、生产或者提供的；（五）已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供的；（六）需要向原中标人采购工程、货物或者服务，否则将影响施工或者功能配套要求的；（七）法律、法规规定的其他特殊情形。
连续编号分项核对·择一事由的触发
-/
def check_bbe0c75b8c95_12 : Rule :=
  ⟨"有下列情形之一的，可以不进行招标：", .reason, ["涉及国家安全、国家秘密或者抢险救灾而不适宜招标的", "利用扶贫资金实行以工代赈、需要使用农民工的", "需要采用不可替代的专利或者专有技术的", "采购人依法能够自行建设、生产或者提供的", "已通过招标方式选定的特许经营项目投资人依法能够自行建设、生产或者提供的", "需要向原中标人采购工程、货物或者服务，否则将影响施工或者功能配套要求的", "法律、法规规定的其他特殊情形"]⟩
theorem rule_bbe0c75b8c95_12 (e : Evidence) :
    confirmed check_bbe0c75b8c95_12 e = true ↔ e.sameCase = true ∧ e.common check_bbe0c75b8c95_12.head = .yes ∧
      (∃ s ∈ check_bbe0c75b8c95_12.items, matched check_bbe0c75b8c95_12 e s = true) ∧
      (requiresAll check_bbe0c75b8c95_12.mode = true → ∀ s ∈ check_bbe0c75b8c95_12.items, accounted check_bbe0c75b8c95_12 e s = true) :=
  confirmed_iff check_bbe0c75b8c95_12 e
set_option maxRecDepth 4096 in
example : tests check_bbe0c75b8c95_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第九条（节选）　下列行为属为生产、销售假冒伪劣商品提供条件和服务的行为：（一）为生产、销售假冒伪劣商品者出租、出借、转让营业执照、许可证、银行账户、票据以及提供其他证明材料的；（二）为生产、销售假冒伪劣商品提供中介服务的；（三）知道或者应当知道他人生产、销售假冒伪劣商品而为其提供场地、设备、物资、资金等生产经营条件或者仓储、保管、运输及网络平台服务等便利条件的；（四）传授生产、销售假冒伪劣商品的技术和方法的；（五）知道或者应当知道他人生产、销售假冒伪劣商品而为其提供广告代理、设计、制作、发布、宣传的；（六）代印代制假冒伪劣商品的商标标识、认证标志、铭牌和包装的；（七）隐匿、转移、变卖、损毁被查封、扣押的假冒伪劣商品的；（八）知道或者应当知道他人生产、销售假冒伪劣商品而为其提供其他条件和服务的。
连续编号分项核对·列举事项的分项归属
-/
def check_bcf33b333e4e_9 : Rule :=
  ⟨"下列行为属为生产、销售假冒伪劣商品提供条件和服务的行为：", .candidate, ["为生产、销售假冒伪劣商品者出租、出借、转让营业执照、许可证、银行账户、票据以及提供其他证明材料的", "为生产、销售假冒伪劣商品提供中介服务的", "知道或者应当知道他人生产、销售假冒伪劣商品而为其提供场地、设备、物资、资金等生产经营条件或者仓储、保管、运输及网络平台服务等便利条件的", "传授生产、销售假冒伪劣商品的技术和方法的", "知道或者应当知道他人生产、销售假冒伪劣商品而为其提供广告代理、设计、制作、发布、宣传的", "代印代制假冒伪劣商品的商标标识、认证标志、铭牌和包装的", "隐匿、转移、变卖、损毁被查封、扣押的假冒伪劣商品的", "知道或者应当知道他人生产、销售假冒伪劣商品而为其提供其他条件和服务的"]⟩
theorem rule_bcf33b333e4e_9 (e : Evidence) :
    confirmed check_bcf33b333e4e_9 e = true ↔ e.sameCase = true ∧ e.common check_bcf33b333e4e_9.head = .yes ∧
      (∃ s ∈ check_bcf33b333e4e_9.items, matched check_bcf33b333e4e_9 e s = true) ∧
      (requiresAll check_bcf33b333e4e_9.mode = true → ∀ s ∈ check_bcf33b333e4e_9.items, accounted check_bcf33b333e4e_9 e s = true) :=
  confirmed_iff check_bcf33b333e4e_9 e
set_option maxRecDepth 4096 in
example : tests check_bcf33b333e4e_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第十条（节选）　生产、销售下列商品，有下列情形的，视为生产、销售假冒伪劣商品的行为：（一）无检验合格证、无执行标准或者无有关许可销售证明的；（二）未用中文标明商品名称、商品产地、商品生产企业名称或者地址的；（三）限期使用的商品未在显著位置清晰标明生产日期和安全使用期或者失效日期的；（四）实施生产许可证管理的商品未标明许可证编号和标志的；（五）未按照有关规定用中文标明规格、等级、主要技术指标、成份、含量或者内在质量、数量与其明示的质量、数量不相符的；（六）对使用不当，可能危及人身、财产安全的商品，未按法律、法规规定提供中文警示标志或者警示说明的。
连续编号分项核对·列举事项的分项归属
-/
def check_bcf33b333e4e_10 : Rule :=
  ⟨"生产、销售下列商品，有下列情形的，视为生产、销售假冒伪劣商品的行为：", .candidate, ["无检验合格证、无执行标准或者无有关许可销售证明的", "未用中文标明商品名称、商品产地、商品生产企业名称或者地址的", "限期使用的商品未在显著位置清晰标明生产日期和安全使用期或者失效日期的", "实施生产许可证管理的商品未标明许可证编号和标志的", "未按照有关规定用中文标明规格、等级、主要技术指标、成份、含量或者内在质量、数量与其明示的质量、数量不相符的", "对使用不当，可能危及人身、财产安全的商品，未按法律、法规规定提供中文警示标志或者警示说明的"]⟩
theorem rule_bcf33b333e4e_10 (e : Evidence) :
    confirmed check_bcf33b333e4e_10 e = true ↔ e.sameCase = true ∧ e.common check_bcf33b333e4e_10.head = .yes ∧
      (∃ s ∈ check_bcf33b333e4e_10.items, matched check_bcf33b333e4e_10 e s = true) ∧
      (requiresAll check_bcf33b333e4e_10.mode = true → ∀ s ∈ check_bcf33b333e4e_10.items, accounted check_bcf33b333e4e_10 e s = true) :=
  confirmed_iff check_bcf33b333e4e_10 e
set_option maxRecDepth 4096 in
example : tests check_bcf33b333e4e_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十八条（节选）　对保管条件不符合要求或者存在其他原因可能导致档案严重损毁或者不安全的，按照下列规定办理：（一）列入档案馆收集范围的档案，经县级以上档案主管部门同意，提前接收入馆；（二）非国有企业、社会服务机构等单位和个人形成的对国家和社会具有重要保存价值或者应当保密的档案，由档案主管部门督促档案保管者改善保管条件，或者征得其同意后指定档案馆代为保管；必要时，可以依法收购或者征购。
连续编号分项核对·列举事项的分项归属
-/
def check_bc9a48e43f00_28 : Rule :=
  ⟨"对保管条件不符合要求或者存在其他原因可能导致档案严重损毁或者不安全的，按照下列规定办理：", .candidate, ["列入档案馆收集范围的档案，经县级以上档案主管部门同意，提前接收入馆", "非国有企业、社会服务机构等单位和个人形成的对国家和社会具有重要保存价值或者应当保密的档案，由档案主管部门督促档案保管者改善保管条件，或者征得其同意后指定档案馆代为保管；必要时，可以依法收购或者征购"]⟩
theorem rule_bc9a48e43f00_28 (e : Evidence) :
    confirmed check_bc9a48e43f00_28 e = true ↔ e.sameCase = true ∧ e.common check_bc9a48e43f00_28.head = .yes ∧
      (∃ s ∈ check_bc9a48e43f00_28.items, matched check_bc9a48e43f00_28 e s = true) ∧
      (requiresAll check_bc9a48e43f00_28.mode = true → ∀ s ∈ check_bc9a48e43f00_28.items, accounted check_bc9a48e43f00_28 e s = true) :=
  confirmed_iff check_bc9a48e43f00_28 e
set_option maxRecDepth 4096 in
example : tests check_bc9a48e43f00_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十九条（节选）　下列河道管理范围内的建设项目，由省人民政府水行政主管部门审查：（一）黄河干流及湟水（含大通河）、渭河（含泾河）干流河道管理范围内的小型建设项目；（二）除湟水（含大通河）、渭河（含泾河）外的黄河一级支流河道管理范围内的大中型建设项目；（三）嘉陵江、白龙江、西汉水、黑河、石羊河、疏勒河、讨赖河干流河道管理范围内的大中型建设项目；（四）市（州）边界河道管理范围内的建设项目；（五）跨市（州）的同一线性工程河道管理范围内的建设项目；（六）大型水库及下游有城市的中型水库管理范围内的大中型建设项目。
连续编号分项核对·列举事项的分项归属
-/
def check_e2029201b2bb_29 : Rule :=
  ⟨"下列河道管理范围内的建设项目，由省人民政府水行政主管部门审查：", .candidate, ["黄河干流及湟水（含大通河）、渭河（含泾河）干流河道管理范围内的小型建设项目", "除湟水（含大通河）、渭河（含泾河）外的黄河一级支流河道管理范围内的大中型建设项目", "嘉陵江、白龙江、西汉水、黑河、石羊河、疏勒河、讨赖河干流河道管理范围内的大中型建设项目", "市（州）边界河道管理范围内的建设项目", "跨市（州）的同一线性工程河道管理范围内的建设项目", "大型水库及下游有城市的中型水库管理范围内的大中型建设项目"]⟩
theorem rule_e2029201b2bb_29 (e : Evidence) :
    confirmed check_e2029201b2bb_29 e = true ↔ e.sameCase = true ∧ e.common check_e2029201b2bb_29.head = .yes ∧
      (∃ s ∈ check_e2029201b2bb_29.items, matched check_e2029201b2bb_29 e s = true) ∧
      (requiresAll check_e2029201b2bb_29.mode = true → ∀ s ∈ check_e2029201b2bb_29.items, accounted check_e2029201b2bb_29 e s = true) :=
  confirmed_iff check_e2029201b2bb_29 e
set_option maxRecDepth 4096 in
example : tests check_e2029201b2bb_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第九条（节选）　法律援助服务采取下列形式：（一）法律咨询、代拟法律文书；（二）刑事辩护与代理；（三）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（四）劳动争议调解与仲裁代理；（五）办理法律援助案件所涉及的公证证明、司法鉴定；（六）值班律师法律帮助；（七）法律、法规、规章规定的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_a6b504e9dcdb_9 : Rule :=
  ⟨"法律援助服务采取下列形式：", .candidate, ["法律咨询、代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "劳动争议调解与仲裁代理", "办理法律援助案件所涉及的公证证明、司法鉴定", "值班律师法律帮助", "法律、法规、规章规定的其他形式"]⟩
theorem rule_a6b504e9dcdb_9 (e : Evidence) :
    confirmed check_a6b504e9dcdb_9 e = true ↔ e.sameCase = true ∧ e.common check_a6b504e9dcdb_9.head = .yes ∧
      (∃ s ∈ check_a6b504e9dcdb_9.items, matched check_a6b504e9dcdb_9 e s = true) ∧
      (requiresAll check_a6b504e9dcdb_9.mode = true → ∀ s ∈ check_a6b504e9dcdb_9.items, accounted check_a6b504e9dcdb_9 e s = true) :=
  confirmed_iff check_a6b504e9dcdb_9 e
set_option maxRecDepth 4096 in
example : tests check_a6b504e9dcdb_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第七条（节选）　消费者在购买、使用商品或者接受服务时，根据法律规定、行业规则和行业惯例，享有下列知情权：（一）要求商品的经营者提供价格、产地、生产者、用途、性能、规格、等级、主要成份、净含量、生产日期、有效期限、检验合格证明、使用方法说明、风险提示、售后服务等情况；（二）要求提供服务的经营者提供服务的内容、规格、费用、标准、检验检测报告或者维修服务记录等情况。
连续编号分项核对·列举事项的分项归属
-/
def check_f0d85173c229_7 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时，根据法律规定、行业规则和行业惯例，享有下列知情权：", .candidate, ["要求商品的经营者提供价格、产地、生产者、用途、性能、规格、等级、主要成份、净含量、生产日期、有效期限、检验合格证明、使用方法说明、风险提示、售后服务等情况", "要求提供服务的经营者提供服务的内容、规格、费用、标准、检验检测报告或者维修服务记录等情况"]⟩
theorem rule_f0d85173c229_7 (e : Evidence) :
    confirmed check_f0d85173c229_7 e = true ↔ e.sameCase = true ∧ e.common check_f0d85173c229_7.head = .yes ∧
      (∃ s ∈ check_f0d85173c229_7.items, matched check_f0d85173c229_7 e s = true) ∧
      (requiresAll check_f0d85173c229_7.mode = true → ∀ s ∈ check_f0d85173c229_7.items, accounted check_f0d85173c229_7 e s = true) :=
  confirmed_iff check_f0d85173c229_7 e
set_option maxRecDepth 4096 in
example : tests check_f0d85173c229_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第十九条（节选）　依法确定的消防安全重点单位除应当履行本条例第十八条规定的职责外，还应当履行下列消防安全职责：(一)确定消防安全管理人，组织实施本单位的消防安全管理工作；(二)建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；(三)实行每日防火巡查，并建立巡查记录；(四)对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练。
连续编号分项核对·逐项要求的履行记录
-/
def check_94c68ecf1065_19 : Rule :=
  ⟨"依法确定的消防安全重点单位除应当履行本条例第十八条规定的职责外，还应当履行下列消防安全职责：", .duty, ["确定消防安全管理人，组织实施本单位的消防安全管理工作", "建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理", "实行每日防火巡查，并建立巡查记录", "对职工进行岗前消防安全培训，定期组织消防安全培训和消防演练"]⟩
theorem rule_94c68ecf1065_19 (e : Evidence) :
    confirmed check_94c68ecf1065_19 e = true ↔ e.sameCase = true ∧ e.common check_94c68ecf1065_19.head = .yes ∧
      (∃ s ∈ check_94c68ecf1065_19.items, matched check_94c68ecf1065_19 e s = true) ∧
      (requiresAll check_94c68ecf1065_19.mode = true → ∀ s ∈ check_94c68ecf1065_19.items, accounted check_94c68ecf1065_19 e s = true) :=
  confirmed_iff check_94c68ecf1065_19 e
set_option maxRecDepth 4096 in
example : tests check_94c68ecf1065_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十四条（节选）　流域内各级人民政府应当鼓励和引导农民转变生产方式，采取以下措施发展高效节水型农业，提高农业用水效率：（一）调整种植结构，推广种植低耗水、高耐旱农作物；（二）合理控制养殖规模，推行舍饲圈养和节水型养殖；（三）因地制宜修整渠道、平田整地；（四）推进节水灌溉，普及农业高新节水技术。
连续编号分项核对·列举事项的分项归属
-/
def check_ae6cbba6408a_24 : Rule :=
  ⟨"流域内各级人民政府应当鼓励和引导农民转变生产方式，采取以下措施发展高效节水型农业，提高农业用水效率：", .candidate, ["调整种植结构，推广种植低耗水、高耐旱农作物", "合理控制养殖规模，推行舍饲圈养和节水型养殖", "因地制宜修整渠道、平田整地", "推进节水灌溉，普及农业高新节水技术"]⟩
theorem rule_ae6cbba6408a_24 (e : Evidence) :
    confirmed check_ae6cbba6408a_24 e = true ↔ e.sameCase = true ∧ e.common check_ae6cbba6408a_24.head = .yes ∧
      (∃ s ∈ check_ae6cbba6408a_24.items, matched check_ae6cbba6408a_24 e s = true) ∧
      (requiresAll check_ae6cbba6408a_24.mode = true → ∀ s ∈ check_ae6cbba6408a_24.items, accounted check_ae6cbba6408a_24 e s = true) :=
  confirmed_iff check_ae6cbba6408a_24 e
set_option maxRecDepth 4096 in
example : tests check_ae6cbba6408a_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第二十五条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织等，根据履行职责的需要，可以在下列工作中查询、使用社会信用信息：（一）实施行政许可、行政处罚、行政强制、行政给付等；（二）政府采购、招标投标、行政审批、市场准入、资金和项目支持、国有土地使用权出让、资质审核、科研管理、审计等；（三）公务员录用、调任以及职务职级确定、晋升；（四）表彰奖励；（五）人才引进；（六）其他需要依照法律、法规和国家有关规定查询社会信用信息的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_8569de9331d4_25 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织等，根据履行职责的需要，可以在下列工作中查询、使用社会信用信息：", .candidate, ["实施行政许可、行政处罚、行政强制、行政给付等", "政府采购、招标投标、行政审批、市场准入、资金和项目支持、国有土地使用权出让、资质审核、科研管理、审计等", "公务员录用、调任以及职务职级确定、晋升", "表彰奖励", "人才引进", "其他需要依照法律、法规和国家有关规定查询社会信用信息的工作"]⟩
theorem rule_8569de9331d4_25 (e : Evidence) :
    confirmed check_8569de9331d4_25 e = true ↔ e.sameCase = true ∧ e.common check_8569de9331d4_25.head = .yes ∧
      (∃ s ∈ check_8569de9331d4_25.items, matched check_8569de9331d4_25 e s = true) ∧
      (requiresAll check_8569de9331d4_25.mode = true → ∀ s ∈ check_8569de9331d4_25.items, accounted check_8569de9331d4_25 e s = true) :=
  confirmed_iff check_8569de9331d4_25 e
set_option maxRecDepth 4096 in
example : tests check_8569de9331d4_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第二十七条（节选）　社会信用信息提供单位以及管理和服务机构应当履行以下社会信用信息安全管理职责：（一）建立信息安全管理机制，确定责任人员；（二）建立信息查询制度规范，明确本单位工作人员的查询权限和程序；（三）建立信息管理保密审查制度；（四）遵守国家和本省有关信息安全的其他规定。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_8569de9331d4_27 : Rule :=
  ⟨"社会信用信息提供单位以及管理和服务机构应当履行以下社会信用信息安全管理职责：", .role, ["建立信息安全管理机制，确定责任人员", "建立信息查询制度规范，明确本单位工作人员的查询权限和程序", "建立信息管理保密审查制度", "遵守国家和本省有关信息安全的其他规定"]⟩
theorem rule_8569de9331d4_27 (e : Evidence) :
    confirmed check_8569de9331d4_27 e = true ↔ e.sameCase = true ∧ e.common check_8569de9331d4_27.head = .yes ∧
      (∃ s ∈ check_8569de9331d4_27.items, matched check_8569de9331d4_27 e s = true) ∧
      (requiresAll check_8569de9331d4_27.mode = true → ∀ s ∈ check_8569de9331d4_27.items, accounted check_8569de9331d4_27 e s = true) :=
  confirmed_iff check_8569de9331d4_27 e
set_option maxRecDepth 4096 in
example : tests check_8569de9331d4_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第六条（节选）　精神卫生服务机构包括：(一)疾病预防控制机构；(二)心理咨询机构；(三)精神卫生医疗机构；(四)乡镇卫生院，城市社区卫生服务机构，社区康复和托养服务等机构。
连续编号分项核对·列举事项的分项归属
-/
def check_306315bf40c7_6 : Rule :=
  ⟨"精神卫生服务机构包括：", .candidate, ["疾病预防控制机构", "心理咨询机构", "精神卫生医疗机构", "乡镇卫生院，城市社区卫生服务机构，社区康复和托养服务等机构"]⟩
theorem rule_306315bf40c7_6 (e : Evidence) :
    confirmed check_306315bf40c7_6 e = true ↔ e.sameCase = true ∧ e.common check_306315bf40c7_6.head = .yes ∧
      (∃ s ∈ check_306315bf40c7_6.items, matched check_306315bf40c7_6 e s = true) ∧
      (requiresAll check_306315bf40c7_6.mode = true → ∀ s ∈ check_306315bf40c7_6.items, accounted check_306315bf40c7_6 e s = true) :=
  confirmed_iff check_306315bf40c7_6 e
set_option maxRecDepth 4096 in
example : tests check_306315bf40c7_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第十条（节选）　心理咨询机构应当依法登记，按照执业范围开展下列心理健康咨询服务：(一)一般心理状态与功能的评估；(二)心理发展异常的咨询与干预；(三)认知、情绪或者行为问题的咨询与干预；(四)社会适应不良的咨询与干预。
连续编号分项核对·列举事项的分项归属
-/
def check_306315bf40c7_10 : Rule :=
  ⟨"心理咨询机构应当依法登记，按照执业范围开展下列心理健康咨询服务：", .candidate, ["一般心理状态与功能的评估", "心理发展异常的咨询与干预", "认知、情绪或者行为问题的咨询与干预", "社会适应不良的咨询与干预"]⟩
theorem rule_306315bf40c7_10 (e : Evidence) :
    confirmed check_306315bf40c7_10 e = true ↔ e.sameCase = true ∧ e.common check_306315bf40c7_10.head = .yes ∧
      (∃ s ∈ check_306315bf40c7_10.items, matched check_306315bf40c7_10 e s = true) ∧
      (requiresAll check_306315bf40c7_10.mode = true → ∀ s ∈ check_306315bf40c7_10.items, accounted check_306315bf40c7_10 e s = true) :=
  confirmed_iff check_306315bf40c7_10 e
set_option maxRecDepth 4096 in
example : tests check_306315bf40c7_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三条（节选）　本条例所称红色资源，是指中国共产党团结带领各族人民，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的下列物质资源和精神资源：（一）重要旧址、遗址、纪念设施或者场所等；（二）重要档案、文献、手稿、声像资料和有关实物等；（三）重大事件和重要事迹等；（四）有代表性的文学、艺术作品等；（五）其他具有历史价值、教育意义、纪念意义的物质资源和精神资源。
连续编号分项核对·列举事项的分项归属
-/
def check_746700117999_3 : Rule :=
  ⟨"本条例所称红色资源，是指中国共产党团结带领各族人民，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的下列物质资源和精神资源：", .candidate, ["重要旧址、遗址、纪念设施或者场所等", "重要档案、文献、手稿、声像资料和有关实物等", "重大事件和重要事迹等", "有代表性的文学、艺术作品等", "其他具有历史价值、教育意义、纪念意义的物质资源和精神资源"]⟩
theorem rule_746700117999_3 (e : Evidence) :
    confirmed check_746700117999_3 e = true ↔ e.sameCase = true ∧ e.common check_746700117999_3.head = .yes ∧
      (∃ s ∈ check_746700117999_3.items, matched check_746700117999_3 e s = true) ∧
      (requiresAll check_746700117999_3.mode = true → ∀ s ∈ check_746700117999_3.items, accounted check_746700117999_3 e s = true) :=
  confirmed_iff check_746700117999_3 e
set_option maxRecDepth 4096 in
example : tests check_746700117999_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第四十一条（节选）　老年人持身份证等有效证件，享受下列文体休闲优待：（一）尚未向社会免费的历史遗址类博物馆、地质公园、文物建筑、风景区应当向老年人免费开放；（二）政府兴办或者支持的体育场馆应当安排一定时段向老年人免费开放；（三）影剧院门票、旅游景区内的观光车、缆车等代步工具应当对老年人给予优惠；（四）鼓励社会力量投资兴办的文化、旅游等设施，对老年人实行免费或者半价优惠服务。
连续编号分项核对·列举事项的分项归属
-/
def check_7f384622ee36_41 : Rule :=
  ⟨"老年人持身份证等有效证件，享受下列文体休闲优待：", .candidate, ["尚未向社会免费的历史遗址类博物馆、地质公园、文物建筑、风景区应当向老年人免费开放", "政府兴办或者支持的体育场馆应当安排一定时段向老年人免费开放", "影剧院门票、旅游景区内的观光车、缆车等代步工具应当对老年人给予优惠", "鼓励社会力量投资兴办的文化、旅游等设施，对老年人实行免费或者半价优惠服务"]⟩
theorem rule_7f384622ee36_41 (e : Evidence) :
    confirmed check_7f384622ee36_41 e = true ↔ e.sameCase = true ∧ e.common check_7f384622ee36_41.head = .yes ∧
      (∃ s ∈ check_7f384622ee36_41.items, matched check_7f384622ee36_41 e s = true) ∧
      (requiresAll check_7f384622ee36_41.mode = true → ∀ s ∈ check_7f384622ee36_41.items, accounted check_7f384622ee36_41 e s = true) :=
  confirmed_iff check_7f384622ee36_41 e
set_option maxRecDepth 4096 in
example : tests check_7f384622ee36_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十四条（节选）　职业教育经费通过以下方式筹集：（一）各级人民政府财政拨款；（二）举办者自筹；（三）企业事业单位合理承担；（四）受教育者缴费；（五）社会捐助。
连续编号分项核对·列举事项的分项归属
-/
def check_19d7ba6ff740_24 : Rule :=
  ⟨"职业教育经费通过以下方式筹集：", .candidate, ["各级人民政府财政拨款", "举办者自筹", "企业事业单位合理承担", "受教育者缴费", "社会捐助"]⟩
theorem rule_19d7ba6ff740_24 (e : Evidence) :
    confirmed check_19d7ba6ff740_24 e = true ↔ e.sameCase = true ∧ e.common check_19d7ba6ff740_24.head = .yes ∧
      (∃ s ∈ check_19d7ba6ff740_24.items, matched check_19d7ba6ff740_24 e s = true) ∧
      (requiresAll check_19d7ba6ff740_24.mode = true → ∀ s ∈ check_19d7ba6ff740_24.items, accounted check_19d7ba6ff740_24 e s = true) :=
  confirmed_iff check_19d7ba6ff740_24 e
set_option maxRecDepth 4096 in
example : tests check_19d7ba6ff740_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第八条（节选）　下列事项应当向职工代表大会报告，接受职工代表大会审议，听取职工代表的意见建议：（一）企业、事业单位、社会组织的章程草案、发展规划、年度生产经营计划、重大隐患治理情况和其他重要决策；（二）企业、事业单位、社会组织制定、修改或者决定的有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项；（三）工会与企业、社会组织就职工工资调整、经济性裁员、群体性劳动纠纷和生产过程中发现的重大事故隐患或者职业危害等事项进行集体协商的情况；（四）职工代表大会工作机构的工作情况，职工代表团（组）长和专门委员会（小组）负责人联席会议决定的事项；（五）国有、集体及其控股企业改制破产、兼并重组、产权转让、对外投资和利益调配等方案，年度投资计划、大宗物资采购、重大技术改造、工程建设等项目安排，年度预算内大额度资金调动和使用、超预算资金调动和使用以及年度财务预决算，企业高级管理人员年薪实施方案、业务招待费使用、职务消费、廉洁自律等情况；（六）事业单位改革方案、重要资产处置方案、大宗物资采购、重大建设项目、年度财务预决算、年度预算内大额度资金调动和使用、超预算资金调动和使用、业务招待费使用等情况；（七）法律法规规定或者企业、事业单位、社会组织与工会协商确定应当向职工代表大会报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_90463e8bf2b2_8 : Rule :=
  ⟨"下列事项应当向职工代表大会报告，接受职工代表大会审议，听取职工代表的意见建议：", .candidate, ["企业、事业单位、社会组织的章程草案、发展规划、年度生产经营计划、重大隐患治理情况和其他重要决策", "企业、事业单位、社会组织制定、修改或者决定的有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度或者重大事项", "工会与企业、社会组织就职工工资调整、经济性裁员、群体性劳动纠纷和生产过程中发现的重大事故隐患或者职业危害等事项进行集体协商的情况", "职工代表大会工作机构的工作情况，职工代表团（组）长和专门委员会（小组）负责人联席会议决定的事项", "国有、集体及其控股企业改制破产、兼并重组、产权转让、对外投资和利益调配等方案，年度投资计划、大宗物资采购、重大技术改造、工程建设等项目安排，年度预算内大额度资金调动和使用、超预算资金调动和使用以及年度财务预决算，企业高级管理人员年薪实施方案、业务招待费使用、职务消费、廉洁自律等情况", "事业单位改革方案、重要资产处置方案、大宗物资采购、重大建设项目、年度财务预决算、年度预算内大额度资金调动和使用、超预算资金调动和使用、业务招待费使用等情况", "法律法规规定或者企业、事业单位、社会组织与工会协商确定应当向职工代表大会报告的其他事项"]⟩
theorem rule_90463e8bf2b2_8 (e : Evidence) :
    confirmed check_90463e8bf2b2_8 e = true ↔ e.sameCase = true ∧ e.common check_90463e8bf2b2_8.head = .yes ∧
      (∃ s ∈ check_90463e8bf2b2_8.items, matched check_90463e8bf2b2_8 e s = true) ∧
      (requiresAll check_90463e8bf2b2_8.mode = true → ∀ s ∈ check_90463e8bf2b2_8.items, accounted check_90463e8bf2b2_8 e s = true) :=
  confirmed_iff check_90463e8bf2b2_8 e
set_option maxRecDepth 4096 in
example : tests check_90463e8bf2b2_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十一条（节选）　下列人员应当由职工代表大会民主选举产生或者罢免：（一）职工代表大会主席团、专门委员会（小组）成员；（二）董事会和监事会中的职工代表；（三）法律法规规定或者企业、事业单位、社会组织与工会协商确定应当由职工代表大会民主选举产生的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_90463e8bf2b2_11 : Rule :=
  ⟨"下列人员应当由职工代表大会民主选举产生或者罢免：", .candidate, ["职工代表大会主席团、专门委员会（小组）成员", "董事会和监事会中的职工代表", "法律法规规定或者企业、事业单位、社会组织与工会协商确定应当由职工代表大会民主选举产生的其他人员"]⟩
theorem rule_90463e8bf2b2_11 (e : Evidence) :
    confirmed check_90463e8bf2b2_11 e = true ↔ e.sameCase = true ∧ e.common check_90463e8bf2b2_11.head = .yes ∧
      (∃ s ∈ check_90463e8bf2b2_11.items, matched check_90463e8bf2b2_11 e s = true) ∧
      (requiresAll check_90463e8bf2b2_11.mode = true → ∀ s ∈ check_90463e8bf2b2_11.items, accounted check_90463e8bf2b2_11 e s = true) :=
  confirmed_iff check_90463e8bf2b2_11 e
set_option maxRecDepth 4096 in
example : tests check_90463e8bf2b2_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十七条（节选）　计量行政执法人员依法进行计量监督检查时，应当出示执法证件，可以行使下列职权：（一）对当事人、证人和有关活动进行调查；（二）进入生产经营场地和物品存放地进行检查；（三）使用录音、摄像、照像等手段现场勘验；（四）查阅、复制有关的账簿、票据、凭证、函电、合同、协议等文件资料；（五）法律、行政法规和国家规定可以行使的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_93924bd2c634_17 : Rule :=
  ⟨"计量行政执法人员依法进行计量监督检查时，应当出示执法证件，可以行使下列职权：", .candidate, ["对当事人、证人和有关活动进行调查", "进入生产经营场地和物品存放地进行检查", "使用录音、摄像、照像等手段现场勘验", "查阅、复制有关的账簿、票据、凭证、函电、合同、协议等文件资料", "法律、行政法规和国家规定可以行使的其他职权"]⟩
theorem rule_93924bd2c634_17 (e : Evidence) :
    confirmed check_93924bd2c634_17 e = true ↔ e.sameCase = true ∧ e.common check_93924bd2c634_17.head = .yes ∧
      (∃ s ∈ check_93924bd2c634_17.items, matched check_93924bd2c634_17 e s = true) ∧
      (requiresAll check_93924bd2c634_17.mode = true → ∀ s ∈ check_93924bd2c634_17.items, accounted check_93924bd2c634_17 e s = true) :=
  confirmed_iff check_93924bd2c634_17 e
set_option maxRecDepth 4096 in
example : tests check_93924bd2c634_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百零八条（节选）　机动车驾驶人有下列行为之一的，处一百元罚款：（一）驾驶机动车未随车携带行驶证、驾驶证、保险标志、检验合格标志的；（二）驾驶证丢失、损毁期间驾驶机动车的；（三）驾驶摩托车手离车把或者车把上悬挂物品的；（四）在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶视线的物品的；（五）实习期内未粘贴或者悬挂实习标志的；（六）未按规定鸣喇叭示意或者使用灯光的；（七）行经漫水路或者漫水桥时未低速通过的；（八）在单位院内、居民居住区内不低速行驶或者不避让行人的；（九）在车门、车厢没有关好时行车的；（十）违反规定停放、临时停车且驾驶人不在现场或者驾驶人虽在现场拒绝立即驶离的；（十一）驾驶公路客运车辆以外的载客汽车载人超过核定人数不足百分之二十的；（十二）在没有划分机动车道、非机动车道和人行道的道路上，不在道路中间通行的；（十三）未按规定将故障车辆移到不妨碍交通的地方停放的；（十四）未使用专用清障车拖曳转向或者照明、信号装置失效的机动车的；（十五）行经渡口，不按指挥依次待渡或者上下渡船不低速行驶的；（十六）在夜间或者在容易发生危险的路段行驶，以及遇有沙尘、冰雹、雨、雪、雾、结冰等气象条件时，未按规定降低行驶速度的；（十七）货运机动车违反规定附载作业人员的；（十八）拖拉机载人或者牵引多辆挂车的。
连续编号分项核对·择一事由的触发
-/
def check_00d78b626194_108 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处一百元罚款：", .reason, ["驾驶机动车未随车携带行驶证、驾驶证、保险标志、检验合格标志的", "驾驶证丢失、损毁期间驾驶机动车的", "驾驶摩托车手离车把或者车把上悬挂物品的", "在机动车驾驶室的前后窗范围内悬挂、放置妨碍驾驶视线的物品的", "实习期内未粘贴或者悬挂实习标志的", "未按规定鸣喇叭示意或者使用灯光的", "行经漫水路或者漫水桥时未低速通过的", "在单位院内、居民居住区内不低速行驶或者不避让行人的", "在车门、车厢没有关好时行车的", "违反规定停放、临时停车且驾驶人不在现场或者驾驶人虽在现场拒绝立即驶离的", "驾驶公路客运车辆以外的载客汽车载人超过核定人数不足百分之二十的", "在没有划分机动车道、非机动车道和人行道的道路上，不在道路中间通行的", "未按规定将故障车辆移到不妨碍交通的地方停放的", "未使用专用清障车拖曳转向或者照明、信号装置失效的机动车的", "行经渡口，不按指挥依次待渡或者上下渡船不低速行驶的", "在夜间或者在容易发生危险的路段行驶，以及遇有沙尘、冰雹、雨、雪、雾、结冰等气象条件时，未按规定降低行驶速度的", "货运机动车违反规定附载作业人员的", "拖拉机载人或者牵引多辆挂车的"]⟩
theorem rule_00d78b626194_108 (e : Evidence) :
    confirmed check_00d78b626194_108 e = true ↔ e.sameCase = true ∧ e.common check_00d78b626194_108.head = .yes ∧
      (∃ s ∈ check_00d78b626194_108.items, matched check_00d78b626194_108 e s = true) ∧
      (requiresAll check_00d78b626194_108.mode = true → ∀ s ∈ check_00d78b626194_108.items, accounted check_00d78b626194_108 e s = true) :=
  confirmed_iff check_00d78b626194_108 e
set_option maxRecDepth 4096 in
example : tests check_00d78b626194_108 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第十二条（节选）　协商代表应当履行下列职责：(一)收集与集体协商有关的情况和资料;(二)征求本方人员意见，回答询问;(三)参加集体协商;(四)参加集体协商争议的处理;(五)监督集体合同的履行；(六)应当履行的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_b260650b176f_12 : Rule :=
  ⟨"协商代表应当履行下列职责：", .role, ["收集与集体协商有关的情况和资料", "征求本方人员意见，回答询问", "参加集体协商", "参加集体协商争议的处理", "监督集体合同的履行", "应当履行的其他职责"]⟩
theorem rule_b260650b176f_12 (e : Evidence) :
    confirmed check_b260650b176f_12 e = true ↔ e.sameCase = true ∧ e.common check_b260650b176f_12.head = .yes ∧
      (∃ s ∈ check_b260650b176f_12.items, matched check_b260650b176f_12 e s = true) ∧
      (requiresAll check_b260650b176f_12.mode = true → ∀ s ∈ check_b260650b176f_12.items, accounted check_b260650b176f_12 e s = true) :=
  confirmed_iff check_b260650b176f_12 e
set_option maxRecDepth 4096 in
example : tests check_b260650b176f_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第十七条（节选）　县级以上人民代表大会对预算草案及其报告、预算执行情况报告审查的重点是：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合有关法律法规的规定，是否贯彻国民经济和社会发展的方针政策；（三）财政政策是否贯彻落实国家方针政策和决策部署，与经济社会发展目标和总体要求是否相衔接，财政政策制定过程中是否充分听取人大代表和社会各界意见建议，是否合理、可行、可持续；（四）重点支出和重大投资项目的预算安排是否适当；（五）预算编制是否完整，是否符合本条例第十六条的规定；（六）一般公共预算收入安排是否与经济社会发展目标、国家宏观调控总体要求相适应，各项税收收入与对应税基是否相协调，预算收入是否依法依规征收且真实完整，是否实现了结构优化、质量提高的目标，非税收入是否规范。
连续编号分项核对·列举事项的分项归属
-/
def check_82d8b8c1f167_17 : Rule :=
  ⟨"县级以上人民代表大会对预算草案及其报告、预算执行情况报告审查的重点是：", .candidate, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合有关法律法规的规定，是否贯彻国民经济和社会发展的方针政策", "财政政策是否贯彻落实国家方针政策和决策部署，与经济社会发展目标和总体要求是否相衔接，财政政策制定过程中是否充分听取人大代表和社会各界意见建议，是否合理、可行、可持续", "重点支出和重大投资项目的预算安排是否适当", "预算编制是否完整，是否符合本条例第十六条的规定", "一般公共预算收入安排是否与经济社会发展目标、国家宏观调控总体要求相适应，各项税收收入与对应税基是否相协调，预算收入是否依法依规征收且真实完整，是否实现了结构优化、质量提高的目标，非税收入是否规范"]⟩
theorem rule_82d8b8c1f167_17 (e : Evidence) :
    confirmed check_82d8b8c1f167_17 e = true ↔ e.sameCase = true ∧ e.common check_82d8b8c1f167_17.head = .yes ∧
      (∃ s ∈ check_82d8b8c1f167_17.items, matched check_82d8b8c1f167_17 e s = true) ∧
      (requiresAll check_82d8b8c1f167_17.mode = true → ∀ s ∈ check_82d8b8c1f167_17.items, accounted check_82d8b8c1f167_17 e s = true) :=
  confirmed_iff check_82d8b8c1f167_17 e
set_option maxRecDepth 4096 in
example : tests check_82d8b8c1f167_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第二十七条（节选）　食品小摊点禁止经营下列食品：（一）散装白酒；（二）保健食品；（三）特殊医学用途配方食品；（四）婴幼儿配方食品；（五）食品添加剂；（六）裱花蛋糕；（七）其他不符合法律、法规或者食品安全标准的食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_7331dedaea1a_27 : Rule :=
  ⟨"食品小摊点禁止经营下列食品：", .prohibited, ["散装白酒", "保健食品", "特殊医学用途配方食品", "婴幼儿配方食品", "食品添加剂", "裱花蛋糕", "其他不符合法律、法规或者食品安全标准的食品"]⟩
theorem rule_7331dedaea1a_27 (e : Evidence) :
    confirmed check_7331dedaea1a_27 e = true ↔ e.sameCase = true ∧ e.common check_7331dedaea1a_27.head = .yes ∧
      (∃ s ∈ check_7331dedaea1a_27.items, matched check_7331dedaea1a_27 e s = true) ∧
      (requiresAll check_7331dedaea1a_27.mode = true → ∀ s ∈ check_7331dedaea1a_27.items, accounted check_7331dedaea1a_27 e s = true) :=
  confirmed_iff check_7331dedaea1a_27 e
set_option maxRecDepth 4096 in
example : tests check_7331dedaea1a_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
