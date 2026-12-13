import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十三条（节选）　专利管理部门处理专利侵权纠纷，依法行使下列职权：（一）询问有关当事人，调查与涉嫌侵犯他人专利权有关的情况；（二）查阅、复制当事人与涉嫌侵犯他人专利权有关的合同、发票、账簿以及其他有关资料；（三）对当事人涉嫌侵犯他人专利权行为的场所实施现场检查。
列举事项的分项归属
-/
def check_eff5ff5e8164_23 : Rule :=
  ⟨"专利管理部门处理专利侵权纠纷，依法行使下列职权：", .candidate, ["询问有关当事人，调查与涉嫌侵犯他人专利权有关的情况", "查阅、复制当事人与涉嫌侵犯他人专利权有关的合同、发票、账簿以及其他有关资料", "对当事人涉嫌侵犯他人专利权行为的场所实施现场检查"]⟩
theorem rule_eff5ff5e8164_23 (e : Evidence) :
    confirmed check_eff5ff5e8164_23 e = true ↔ e.sameCase = true ∧ e.common check_eff5ff5e8164_23.head = .yes ∧
      (∃ s ∈ check_eff5ff5e8164_23.items, matched check_eff5ff5e8164_23 e s = true) ∧
      (requiresAll check_eff5ff5e8164_23.mode = true → ∀ s ∈ check_eff5ff5e8164_23.items, accounted check_eff5ff5e8164_23 e s = true) :=
  confirmed_iff check_eff5ff5e8164_23 e
set_option maxRecDepth 4096 in
example : tests check_eff5ff5e8164_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第二十五条（节选）　有下列情形之一的，国有资产占有单位应当按照有关规定进行专利资产评估：（一）以专利资产作价出资成立有限责任公司或者股份有限公司；（二）许可他人使用专利权，市场没有参照价格；（三）改制、上市、合并、分立、清算、投资、转让、质押、置换、拍卖、偿还债务涉及专利资产；（四）引进专利技术；（五）其他需要进行专利资产评估的。
择一事由的触发
-/
def check_eff5ff5e8164_25 : Rule :=
  ⟨"有下列情形之一的，国有资产占有单位应当按照有关规定进行专利资产评估：", .reason, ["以专利资产作价出资成立有限责任公司或者股份有限公司", "许可他人使用专利权，市场没有参照价格", "改制、上市、合并、分立、清算、投资、转让、质押、置换、拍卖、偿还债务涉及专利资产", "引进专利技术", "其他需要进行专利资产评估的"]⟩
theorem rule_eff5ff5e8164_25 (e : Evidence) :
    confirmed check_eff5ff5e8164_25 e = true ↔ e.sameCase = true ∧ e.common check_eff5ff5e8164_25.head = .yes ∧
      (∃ s ∈ check_eff5ff5e8164_25.items, matched check_eff5ff5e8164_25 e s = true) ∧
      (requiresAll check_eff5ff5e8164_25.mode = true → ∀ s ∈ check_eff5ff5e8164_25.items, accounted check_eff5ff5e8164_25 e s = true) :=
  confirmed_iff check_eff5ff5e8164_25 e
set_option maxRecDepth 4096 in
example : tests check_eff5ff5e8164_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十三条（节选）　个体工商户在生产经营活动中应当履行下列义务:（一）按照市场监督管理部门核准的登记项目从事经营活动;（二）在规定时间内，通过企业信用信息公示系统或者直接向负责其登记的市场监督管理部门报送年度报告;（三）依法建立经营帐簿，缴纳税、费;（四）诚实守信、守法经营，对用户和消费者负责;（五）明码标价，亮证照经营，执行政府及其价格主管部门采取的价格干预措施和价格紧急措施;（六）保护员工、学徒的合法权益，按时足额支付员工劳动报酬;（七）接受有关行政主管部门依法实施的监督管理;（八）法律、法规规定的其他义务。
逐项要求的履行记录
-/
def check_7dfbe8463b86_13 : Rule :=
  ⟨"个体工商户在生产经营活动中应当履行下列义务:", .duty, ["按照市场监督管理部门核准的登记项目从事经营活动", "在规定时间内，通过企业信用信息公示系统或者直接向负责其登记的市场监督管理部门报送年度报告", "依法建立经营帐簿，缴纳税、费", "诚实守信、守法经营，对用户和消费者负责", "明码标价，亮证照经营，执行政府及其价格主管部门采取的价格干预措施和价格紧急措施", "保护员工、学徒的合法权益，按时足额支付员工劳动报酬", "接受有关行政主管部门依法实施的监督管理", "法律、法规规定的其他义务"]⟩
theorem rule_7dfbe8463b86_13 (e : Evidence) :
    confirmed check_7dfbe8463b86_13 e = true ↔ e.sameCase = true ∧ e.common check_7dfbe8463b86_13.head = .yes ∧
      (∃ s ∈ check_7dfbe8463b86_13.items, matched check_7dfbe8463b86_13 e s = true) ∧
      (requiresAll check_7dfbe8463b86_13.mode = true → ∀ s ∈ check_7dfbe8463b86_13.items, accounted check_7dfbe8463b86_13 e s = true) :=
  confirmed_iff check_7dfbe8463b86_13 e
set_option maxRecDepth 4096 in
example : tests check_7dfbe8463b86_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第九条（节选）　乡、民族乡、镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）在职权范围内通过和发布决议、决定；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目；（四）审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算；（五）决定本行政区域内的民政工作的实施计划；（六）选举本级人民代表大会主席、副主席；（七）选举乡长、副乡长，镇长、副镇长；（八）听取和审议本级人民代表大会主席团的工作报告；（九）听取和审议本级人民政府的工作报告；（十）撤销本级人民政府的不适当的决定和命令；（十一）保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利；（十二）保护各种经济组织的合法权益；（十三）铸牢中华民族共同体意识，推动铸牢中华民族共同体意识示范区建设，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益；（十四）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利。
列举事项的分项归属
-/
def check_d4a1151fe19d_9 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会行使下列职权：", .candidate, ["在本行政区域内，保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "在职权范围内通过和发布决议、决定", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划和项目", "审查和批准本行政区域内的预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算", "决定本行政区域内的民政工作的实施计划", "选举本级人民代表大会主席、副主席", "选举乡长、副乡长，镇长、副镇长", "听取和审议本级人民代表大会主席团的工作报告", "听取和审议本级人民政府的工作报告", "撤销本级人民政府的不适当的决定和命令", "保护社会主义的全民所有的财产和劳动群众集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保障公民的人身权利、民主权利和其他权利", "保护各种经济组织的合法权益", "铸牢中华民族共同体意识，推动铸牢中华民族共同体意识示范区建设，促进各民族广泛交往交流交融，保障少数民族的合法权利和利益", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利"]⟩
theorem rule_d4a1151fe19d_9 (e : Evidence) :
    confirmed check_d4a1151fe19d_9 e = true ↔ e.sameCase = true ∧ e.common check_d4a1151fe19d_9.head = .yes ∧
      (∃ s ∈ check_d4a1151fe19d_9.items, matched check_d4a1151fe19d_9 e s = true) ∧
      (requiresAll check_d4a1151fe19d_9.mode = true → ∀ s ∈ check_d4a1151fe19d_9.items, accounted check_d4a1151fe19d_9 e s = true) :=
  confirmed_iff check_d4a1151fe19d_9 e
set_option maxRecDepth 4096 in
example : tests check_d4a1151fe19d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十三条（节选）　乡、民族乡、镇人民代表大会会议举行前，由乡、民族乡、镇的上一次人民代表大会主席团负责下列准备工作：（一）提出会议议程草案；（二）提出会议主席团名单草案；（三）确定列席会议人员名单；（四）听取代表资格审查委员会关于代表资格审查结果的报告，确认代表资格是否有效，并予以公告；（五）必要时提出民生实事项目票决办法草案；（六）会议的其他准备事项。
列举事项的分项归属
-/
def check_d4a1151fe19d_13 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会会议举行前，由乡、民族乡、镇的上一次人民代表大会主席团负责下列准备工作：", .candidate, ["提出会议议程草案", "提出会议主席团名单草案", "确定列席会议人员名单", "听取代表资格审查委员会关于代表资格审查结果的报告，确认代表资格是否有效，并予以公告", "必要时提出民生实事项目票决办法草案", "会议的其他准备事项"]⟩
theorem rule_d4a1151fe19d_13 (e : Evidence) :
    confirmed check_d4a1151fe19d_13 e = true ↔ e.sameCase = true ∧ e.common check_d4a1151fe19d_13.head = .yes ∧
      (∃ s ∈ check_d4a1151fe19d_13.items, matched check_d4a1151fe19d_13 e s = true) ∧
      (requiresAll check_d4a1151fe19d_13.mode = true → ∀ s ∈ check_d4a1151fe19d_13.items, accounted check_d4a1151fe19d_13 e s = true) :=
  confirmed_iff check_d4a1151fe19d_13 e
set_option maxRecDepth 4096 in
example : tests check_d4a1151fe19d_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十七条（节选）　乡、民族乡、镇人民代表大会主席、副主席的职责：（一）实施主席团年度工作计划；（二）落实代表联络机制，联系本级人民代表大会代表，为代表履职提供服务保障；（三）根据主席团的安排组织代表开展活动；（四）反映代表和群众对本级人民政府工作的建议、批评和意见；（五）指导代表履职活动中心和代表联络站的建设、管理；（六）处理主席团的日常工作。
职责清单中适用项目的记录
-/
def check_d4a1151fe19d_37 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席的职责：", .role, ["实施主席团年度工作计划", "落实代表联络机制，联系本级人民代表大会代表，为代表履职提供服务保障", "根据主席团的安排组织代表开展活动", "反映代表和群众对本级人民政府工作的建议、批评和意见", "指导代表履职活动中心和代表联络站的建设、管理", "处理主席团的日常工作"]⟩
theorem rule_d4a1151fe19d_37 (e : Evidence) :
    confirmed check_d4a1151fe19d_37 e = true ↔ e.sameCase = true ∧ e.common check_d4a1151fe19d_37.head = .yes ∧
      (∃ s ∈ check_d4a1151fe19d_37.items, matched check_d4a1151fe19d_37 e s = true) ∧
      (requiresAll check_d4a1151fe19d_37.mode = true → ∀ s ∈ check_d4a1151fe19d_37.items, accounted check_d4a1151fe19d_37 e s = true) :=
  confirmed_iff check_d4a1151fe19d_37 e
set_option maxRecDepth 4096 in
example : tests check_d4a1151fe19d_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第七条（节选）　乡（镇）规划建设管理机构履行以下职责：（一）负责编制、修改乡村规划的具体工作；（二）负责乡、村庄规划区内的村民建房和其他各类建设工程的申请受理、审核上报工作；（三）负责乡村的房屋、公共设施和乡容村貌的管控工作；（四）承办查处违反乡村规划建设管理规定的行为。
职责清单中适用项目的记录
-/
def check_0506156c8070_7 : Rule :=
  ⟨"乡（镇）规划建设管理机构履行以下职责：", .role, ["负责编制、修改乡村规划的具体工作", "负责乡、村庄规划区内的村民建房和其他各类建设工程的申请受理、审核上报工作", "负责乡村的房屋、公共设施和乡容村貌的管控工作", "承办查处违反乡村规划建设管理规定的行为"]⟩
theorem rule_0506156c8070_7 (e : Evidence) :
    confirmed check_0506156c8070_7 e = true ↔ e.sameCase = true ∧ e.common check_0506156c8070_7.head = .yes ∧
      (∃ s ∈ check_0506156c8070_7.items, matched check_0506156c8070_7 e s = true) ∧
      (requiresAll check_0506156c8070_7.mode = true → ∀ s ∈ check_0506156c8070_7.items, accounted check_0506156c8070_7 e s = true) :=
  confirmed_iff check_0506156c8070_7 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十二条（节选）　申请办理乡村建设规划许可证应当具备下列条件：（一）属于使用集体土地进行乡镇企业、乡村公共设施、公益事业建设或者村民住宅建设；（二）在依法批准的乡村规划确定的建设用地范围以内，符合乡村规划的要求；（三）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_0506156c8070_22 : Rule :=
  ⟨"申请办理乡村建设规划许可证应当具备下列条件：", .duty, ["属于使用集体土地进行乡镇企业、乡村公共设施、公益事业建设或者村民住宅建设", "在依法批准的乡村规划确定的建设用地范围以内，符合乡村规划的要求", "法律、法规规定的其他条件"]⟩
theorem rule_0506156c8070_22 (e : Evidence) :
    confirmed check_0506156c8070_22 e = true ↔ e.sameCase = true ∧ e.common check_0506156c8070_22.head = .yes ∧
      (∃ s ∈ check_0506156c8070_22.items, matched check_0506156c8070_22 e s = true) ∧
      (requiresAll check_0506156c8070_22.mode = true → ∀ s ∈ check_0506156c8070_22.items, accounted check_0506156c8070_22 e s = true) :=
  confirmed_iff check_0506156c8070_22 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第二十四条（节选）　在乡、村庄规划区内进行村民住宅建设，村民应当向所在地乡（镇）人民政府提出书面申请，并提供以下材料：（一）房屋用地四至图；（二）附有简要设计说明的房屋设计方案或者拟采用的房屋建筑通用图集；（三）村民委员会签署的意见；（四）村民有效身份证件。
逐项要求的履行记录
-/
def check_0506156c8070_24 : Rule :=
  ⟨"在乡、村庄规划区内进行村民住宅建设，村民应当向所在地乡（镇）人民政府提出书面申请，并提供以下材料：", .duty, ["房屋用地四至图", "附有简要设计说明的房屋设计方案或者拟采用的房屋建筑通用图集", "村民委员会签署的意见", "村民有效身份证件"]⟩
theorem rule_0506156c8070_24 (e : Evidence) :
    confirmed check_0506156c8070_24 e = true ↔ e.sameCase = true ∧ e.common check_0506156c8070_24.head = .yes ∧
      (∃ s ∈ check_0506156c8070_24.items, matched check_0506156c8070_24 e s = true) ∧
      (requiresAll check_0506156c8070_24.mode = true → ∀ s ∈ check_0506156c8070_24.items, accounted check_0506156c8070_24 e s = true) :=
  confirmed_iff check_0506156c8070_24 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第四十一条（节选）　村民会议根据本村实际情况，将下列事项纳入村规民约的内容：（一）遵守和执行乡村规划的规范；（二）宅基地使用方案；（三）遵守和执行有关建设质量安全规定的规范；（四）维护公共设施的行为规范。
列举事项的分项归属
-/
def check_0506156c8070_41 : Rule :=
  ⟨"村民会议根据本村实际情况，将下列事项纳入村规民约的内容：", .candidate, ["遵守和执行乡村规划的规范", "宅基地使用方案", "遵守和执行有关建设质量安全规定的规范", "维护公共设施的行为规范"]⟩
theorem rule_0506156c8070_41 (e : Evidence) :
    confirmed check_0506156c8070_41 e = true ↔ e.sameCase = true ∧ e.common check_0506156c8070_41.head = .yes ∧
      (∃ s ∈ check_0506156c8070_41.items, matched check_0506156c8070_41 e s = true) ∧
      (requiresAll check_0506156c8070_41.mode = true → ∀ s ∈ check_0506156c8070_41.items, accounted check_0506156c8070_41 e s = true) :=
  confirmed_iff check_0506156c8070_41 e
set_option maxRecDepth 4096 in
example : tests check_0506156c8070_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十四条（节选）　用人单位招聘人员，不得有下列行为：（一）发布、提供虚假或者违法的招聘信息；（二）扣押求职者的居民身份证或者其他证件；（三）以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物；（四）非法招聘未满十六周岁的未成年人，招聘妇女和年满十六周岁不满十八周岁的劳动者从事国家规定禁忌从事的劳动；（五）招聘无合法身份证件人员；（六）泄露或者非法使用求职者个人信息；（七）以招聘人员为名牟取不正当利益或者进行其他违法活动；（八）法律、法规禁止的其他行为。
列举禁令的行为命中
-/
def check_9384ca51bc0b_34 : Rule :=
  ⟨"用人单位招聘人员，不得有下列行为：", .prohibited, ["发布、提供虚假或者违法的招聘信息", "扣押求职者的居民身份证或者其他证件", "以担保或者其他名义向求职者收取或者变相收取押金、保证金、风险金等财物", "非法招聘未满十六周岁的未成年人，招聘妇女和年满十六周岁不满十八周岁的劳动者从事国家规定禁忌从事的劳动", "招聘无合法身份证件人员", "泄露或者非法使用求职者个人信息", "以招聘人员为名牟取不正当利益或者进行其他违法活动", "法律、法规禁止的其他行为"]⟩
theorem rule_9384ca51bc0b_34 (e : Evidence) :
    confirmed check_9384ca51bc0b_34 e = true ↔ e.sameCase = true ∧ e.common check_9384ca51bc0b_34.head = .yes ∧
      (∃ s ∈ check_9384ca51bc0b_34.items, matched check_9384ca51bc0b_34 e s = true) ∧
      (requiresAll check_9384ca51bc0b_34.mode = true → ∀ s ∈ check_9384ca51bc0b_34.items, accounted check_9384ca51bc0b_34 e s = true) :=
  confirmed_iff check_9384ca51bc0b_34 e
set_option maxRecDepth 4096 in
example : tests check_9384ca51bc0b_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第四条（节选）　代表视察的主要内容是：（一）宪法、法律、法规的实施情况；（二）本级和上级人民代表大会及其常务委员会的决议、决定的贯彻落实情况；（三）自治区国民经济和社会发展规划纲要、计划和本级预算的执行情况；（四）自治区人民政府、自治区高级人民法院和自治区人民检察院的工作情况；（五）自治区人民代表大会及其常务委员会会议议题涉及的事项；（六）代表议案、建议、批评和意见的办理情况；（七）人民群众关注的重大问题；（八）自治区人民代表大会及其常务委员会职权范围内的其他事项。
列举事项的分项归属
-/
def check_617d30719cef_4 : Rule :=
  ⟨"代表视察的主要内容是：", .candidate, ["宪法、法律、法规的实施情况", "本级和上级人民代表大会及其常务委员会的决议、决定的贯彻落实情况", "自治区国民经济和社会发展规划纲要、计划和本级预算的执行情况", "自治区人民政府、自治区高级人民法院和自治区人民检察院的工作情况", "自治区人民代表大会及其常务委员会会议议题涉及的事项", "代表议案、建议、批评和意见的办理情况", "人民群众关注的重大问题", "自治区人民代表大会及其常务委员会职权范围内的其他事项"]⟩
theorem rule_617d30719cef_4 (e : Evidence) :
    confirmed check_617d30719cef_4 e = true ↔ e.sameCase = true ∧ e.common check_617d30719cef_4.head = .yes ∧
      (∃ s ∈ check_617d30719cef_4.items, matched check_617d30719cef_4 e s = true) ∧
      (requiresAll check_617d30719cef_4.mode = true → ∀ s ∈ check_617d30719cef_4.items, accounted check_617d30719cef_4 e s = true) :=
  confirmed_iff check_617d30719cef_4 e
set_option maxRecDepth 4096 in
example : tests check_617d30719cef_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会联系自治区人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181841e0f0401842c1d003b14fb
原文节选
第四条（节选）　常委会联系代表的主要内容：（一）听取代表对宪法、法律法规和全国人大及其常委会决议、决定在本行政区域内贯彻执行情况的意见建议；（二）听取代表对自治区人大及其常委会决议、决定贯彻执行情况的意见建议；（三）听取代表对常委会、自治区人民政府、自治区监察委员会、自治区高级人民法院和自治区人民检察院工作的意见建议；（四）听取和了解代表对列席常委会会议、代表议案建议办理、参加常委会和自治区人大专门委员会、常委会工作机构活动以及代表专题调研、集中视察、学习培训等有关代表服务保障工作的意见建议；（五）听取和了解代表对人民群众普遍关注的热点、难点问题的意见建议；（六）向代表介绍常委会工作情况，协助代表总结依法履职的做法和经验，帮助解决基层代表履职遇到的困难和问题；（七）办理代表议案、处理代表对各方面工作的建议、批评和意见。
列举事项的分项归属
-/
def check_254c8ffc1a27_4 : Rule :=
  ⟨"常委会联系代表的主要内容：", .candidate, ["听取代表对宪法、法律法规和全国人大及其常委会决议、决定在本行政区域内贯彻执行情况的意见建议", "听取代表对自治区人大及其常委会决议、决定贯彻执行情况的意见建议", "听取代表对常委会、自治区人民政府、自治区监察委员会、自治区高级人民法院和自治区人民检察院工作的意见建议", "听取和了解代表对列席常委会会议、代表议案建议办理、参加常委会和自治区人大专门委员会、常委会工作机构活动以及代表专题调研、集中视察、学习培训等有关代表服务保障工作的意见建议", "听取和了解代表对人民群众普遍关注的热点、难点问题的意见建议", "向代表介绍常委会工作情况，协助代表总结依法履职的做法和经验，帮助解决基层代表履职遇到的困难和问题", "办理代表议案、处理代表对各方面工作的建议、批评和意见"]⟩
theorem rule_254c8ffc1a27_4 (e : Evidence) :
    confirmed check_254c8ffc1a27_4 e = true ↔ e.sameCase = true ∧ e.common check_254c8ffc1a27_4.head = .yes ∧
      (∃ s ∈ check_254c8ffc1a27_4.items, matched check_254c8ffc1a27_4 e s = true) ∧
      (requiresAll check_254c8ffc1a27_4.mode = true → ∀ s ∈ check_254c8ffc1a27_4.items, accounted check_254c8ffc1a27_4 e s = true) :=
  confirmed_iff check_254c8ffc1a27_4 e
set_option maxRecDepth 4096 in
example : tests check_254c8ffc1a27_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十九条（节选）　有下列情形之一的，可以变更、解除或者终止工资集体合同：（一）双方协商一致的；（二）企业因解散、破产等原因，致使工资集体合同无法履行的；（三）因不可抗力致使工资集体合同部分不能履行或者全部不能履行的；（四）工资集体合同约定的变更、解除或者终止条件出现的；（五）法律、法规规定的其他情形。
择一事由的触发
-/
def check_666f3d3ea3ae_39 : Rule :=
  ⟨"有下列情形之一的，可以变更、解除或者终止工资集体合同：", .reason, ["双方协商一致的", "企业因解散、破产等原因，致使工资集体合同无法履行的", "因不可抗力致使工资集体合同部分不能履行或者全部不能履行的", "工资集体合同约定的变更、解除或者终止条件出现的", "法律、法规规定的其他情形"]⟩
theorem rule_666f3d3ea3ae_39 (e : Evidence) :
    confirmed check_666f3d3ea3ae_39 e = true ↔ e.sameCase = true ∧ e.common check_666f3d3ea3ae_39.head = .yes ∧
      (∃ s ∈ check_666f3d3ea3ae_39.items, matched check_666f3d3ea3ae_39 e s = true) ∧
      (requiresAll check_666f3d3ea3ae_39.mode = true → ∀ s ∈ check_666f3d3ea3ae_39.items, accounted check_666f3d3ea3ae_39 e s = true) :=
  confirmed_iff check_666f3d3ea3ae_39 e
set_option maxRecDepth 4096 in
example : tests check_666f3d3ea3ae_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第十条（节选）　投资建设合同应当载明下列内容：（一）固定资产投资强度、单位面积税收指标、能耗控制指标、污染物排放控制指标、投资建设时限以及县级以上人民政府确定的其他指标；（二）指标的复核办法；（三）违约责任；（四）争议的解决方式；（五）其他需要约定的内容。
逐项要求的履行记录
-/
def check_971ee6c30b3c_10 : Rule :=
  ⟨"投资建设合同应当载明下列内容：", .duty, ["固定资产投资强度、单位面积税收指标、能耗控制指标、污染物排放控制指标、投资建设时限以及县级以上人民政府确定的其他指标", "指标的复核办法", "违约责任", "争议的解决方式", "其他需要约定的内容"]⟩
theorem rule_971ee6c30b3c_10 (e : Evidence) :
    confirmed check_971ee6c30b3c_10 e = true ↔ e.sameCase = true ∧ e.common check_971ee6c30b3c_10.head = .yes ∧
      (∃ s ∈ check_971ee6c30b3c_10.items, matched check_971ee6c30b3c_10 e s = true) ∧
      (requiresAll check_971ee6c30b3c_10.mode = true → ∀ s ∈ check_971ee6c30b3c_10.items, accounted check_971ee6c30b3c_10 e s = true) :=
  confirmed_iff check_971ee6c30b3c_10 e
set_option maxRecDepth 4096 in
example : tests check_971ee6c30b3c_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十三条（节选）　企业职工（代表）大会行使下列职权：（一）审议、通过集体合同草案和劳动安全卫生、女职工和未成年工权益保护、工资调整机制等专项集体合同草案；（二）选举和罢免参加平等协商的职工方协商代表和职工董事、职工监事，选举和罢免企业依法进入破产程序的债权人会议、债权人委员会中的职工代表，听取其履行职责情况报告；（三）讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见和建议；（四）对企业经营管理和劳动管理提出意见和建议；（五）围绕企业经营管理和职工生活福利等事项，征集职工代表提案和合理化建议；（六）监督企业执行劳动法律、法规、实行企业事务公开、履行集体合同和劳动合同、缴纳社会保险费、执行职工（代表）大会决议和办理职工（代表）大会提案的情况；（七）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_b25e711425e5_13 : Rule :=
  ⟨"企业职工（代表）大会行使下列职权：", .candidate, ["审议、通过集体合同草案和劳动安全卫生、女职工和未成年工权益保护、工资调整机制等专项集体合同草案", "选举和罢免参加平等协商的职工方协商代表和职工董事、职工监事，选举和罢免企业依法进入破产程序的债权人会议、债权人委员会中的职工代表，听取其履行职责情况报告", "讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见和建议", "对企业经营管理和劳动管理提出意见和建议", "围绕企业经营管理和职工生活福利等事项，征集职工代表提案和合理化建议", "监督企业执行劳动法律、法规、实行企业事务公开、履行集体合同和劳动合同、缴纳社会保险费、执行职工（代表）大会决议和办理职工（代表）大会提案的情况", "法律、法规规定的其他权利"]⟩
theorem rule_b25e711425e5_13 (e : Evidence) :
    confirmed check_b25e711425e5_13 e = true ↔ e.sameCase = true ∧ e.common check_b25e711425e5_13.head = .yes ∧
      (∃ s ∈ check_b25e711425e5_13.items, matched check_b25e711425e5_13 e s = true) ∧
      (requiresAll check_b25e711425e5_13.mode = true → ∀ s ∈ check_b25e711425e5_13.items, accounted check_b25e711425e5_13 e s = true) :=
  confirmed_iff check_b25e711425e5_13 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十条（节选）　职工代表享有下列权利：（一）在职工代表大会上有选举权和被选举权；（二）对本企业涉及职工权益的事项有知情权、建议权和表决权；（三）有权参加职工代表大会及其工作机构对本企业执行职工代表大会决议、决定和落实提案情况的监督检查以及民主管理活动；（四）因参加职工代表大会或者经本企业同意参加行使职工代表职权的其他活动而占用生产或者工作时间的，其工资福利及其他待遇不受影响；（五）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_b25e711425e5_20 : Rule :=
  ⟨"职工代表享有下列权利：", .candidate, ["在职工代表大会上有选举权和被选举权", "对本企业涉及职工权益的事项有知情权、建议权和表决权", "有权参加职工代表大会及其工作机构对本企业执行职工代表大会决议、决定和落实提案情况的监督检查以及民主管理活动", "因参加职工代表大会或者经本企业同意参加行使职工代表职权的其他活动而占用生产或者工作时间的，其工资福利及其他待遇不受影响", "法律、法规规定的其他权利"]⟩
theorem rule_b25e711425e5_20 (e : Evidence) :
    confirmed check_b25e711425e5_20 e = true ↔ e.sameCase = true ∧ e.common check_b25e711425e5_20.head = .yes ∧
      (∃ s ∈ check_b25e711425e5_20.items, matched check_b25e711425e5_20 e s = true) ∧
      (requiresAll check_b25e711425e5_20.mode = true → ∀ s ∈ check_b25e711425e5_20.items, accounted check_b25e711425e5_20 e s = true) :=
  confirmed_iff check_b25e711425e5_20 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十一条（节选）　职工代表应当履行下列义务:（一）代表和维护职工的合法权益，反映职工的意见和要求，执行职工代表大会的决议、决定；（二）遵守国家法律、法规和本企业的规章制度，遵守劳动纪律，完成本职工作；（三）对本选举单位职工负责，定期向职工通报参加职工代表大会活动和履行职责的情况，接受职工的评议和监督；（四）法律、法规规定的其他义务。
逐项要求的履行记录
-/
def check_b25e711425e5_21 : Rule :=
  ⟨"职工代表应当履行下列义务:", .duty, ["代表和维护职工的合法权益，反映职工的意见和要求，执行职工代表大会的决议、决定", "遵守国家法律、法规和本企业的规章制度，遵守劳动纪律，完成本职工作", "对本选举单位职工负责，定期向职工通报参加职工代表大会活动和履行职责的情况，接受职工的评议和监督", "法律、法规规定的其他义务"]⟩
theorem rule_b25e711425e5_21 (e : Evidence) :
    confirmed check_b25e711425e5_21 e = true ↔ e.sameCase = true ∧ e.common check_b25e711425e5_21.head = .yes ∧
      (∃ s ∈ check_b25e711425e5_21.items, matched check_b25e711425e5_21 e s = true) ∧
      (requiresAll check_b25e711425e5_21.mode = true → ∀ s ∈ check_b25e711425e5_21.items, accounted check_b25e711425e5_21 e s = true) :=
  confirmed_iff check_b25e711425e5_21 e
set_option maxRecDepth 4096 in
example : tests check_b25e711425e5_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第三条（节选）　体育经营活动包括:（一）体育健身、体育康复、体育娱乐;（二）体育竞赛、体育表演;（三）体育技术培训;（四）体育信息服务;（五）体育经纪行为。
列举事项的分项归属
-/
def check_97341722720b_3 : Rule :=
  ⟨"体育经营活动包括:", .candidate, ["体育健身、体育康复、体育娱乐", "体育竞赛、体育表演", "体育技术培训", "体育信息服务", "体育经纪行为"]⟩
theorem rule_97341722720b_3 (e : Evidence) :
    confirmed check_97341722720b_3 e = true ↔ e.sameCase = true ∧ e.common check_97341722720b_3.head = .yes ∧
      (∃ s ∈ check_97341722720b_3.items, matched check_97341722720b_3 e s = true) ∧
      (requiresAll check_97341722720b_3.mode = true → ∀ s ∈ check_97341722720b_3.items, accounted check_97341722720b_3 e s = true) :=
  confirmed_iff check_97341722720b_3 e
set_option maxRecDepth 4096 in
example : tests check_97341722720b_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第八条（节选）　办理体育经营活动注册登记，应当向市场监督管理部门提交下列材料:（一）开办申请书;（二）经营场所的使用证明;（三）开展体育经营活动所必备的设施、器材、安全、卫生等条件的说明报告;（四）体育专业人员的资格证明;（五）法律、法规规定的其他材料。
逐项要求的履行记录
-/
def check_97341722720b_8 : Rule :=
  ⟨"办理体育经营活动注册登记，应当向市场监督管理部门提交下列材料:", .duty, ["开办申请书", "经营场所的使用证明", "开展体育经营活动所必备的设施、器材、安全、卫生等条件的说明报告", "体育专业人员的资格证明", "法律、法规规定的其他材料"]⟩
theorem rule_97341722720b_8 (e : Evidence) :
    confirmed check_97341722720b_8 e = true ↔ e.sameCase = true ∧ e.common check_97341722720b_8.head = .yes ∧
      (∃ s ∈ check_97341722720b_8.items, matched check_97341722720b_8 e s = true) ∧
      (requiresAll check_97341722720b_8.mode = true → ∀ s ∈ check_97341722720b_8.items, accounted check_97341722720b_8 e s = true) :=
  confirmed_iff check_97341722720b_8 e
set_option maxRecDepth 4096 in
example : tests check_97341722720b_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十条（节选）　实行登记管理的农业机械有下列情形之一的，应当在30日内到原注册登记的农机监理机构办理相应的转移、变更、抵押、注销等登记：（一）所有权发生转移的；（二）登记内容变更的；（三）用作抵押的；（四）报废的；（五）法律、法规规定的其他情形。
择一事由的触发
-/
def check_db16ac8789e5_20 : Rule :=
  ⟨"实行登记管理的农业机械有下列情形之一的，应当在30日内到原注册登记的农机监理机构办理相应的转移、变更、抵押、注销等登记：", .reason, ["所有权发生转移的", "登记内容变更的", "用作抵押的", "报废的", "法律、法规规定的其他情形"]⟩
theorem rule_db16ac8789e5_20 (e : Evidence) :
    confirmed check_db16ac8789e5_20 e = true ↔ e.sameCase = true ∧ e.common check_db16ac8789e5_20.head = .yes ∧
      (∃ s ∈ check_db16ac8789e5_20.items, matched check_db16ac8789e5_20 e s = true) ∧
      (requiresAll check_db16ac8789e5_20.mode = true → ∀ s ∈ check_db16ac8789e5_20.items, accounted check_db16ac8789e5_20 e s = true) :=
  confirmed_iff check_db16ac8789e5_20 e
set_option maxRecDepth 4096 in
example : tests check_db16ac8789e5_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十三条（节选）　驾驶拖拉机、2.2千瓦以上的耕整机从事货运的，应当遵守下列规定：（一）载物、载人不得超过行驶证上核定的载质量、载人数；（二）挂车、自卸车厢内不得载人；（三）载物尺寸应当符合装载规定，禁止人、货混载。
逐项要求的履行记录
-/
def check_db16ac8789e5_23 : Rule :=
  ⟨"驾驶拖拉机、2.2千瓦以上的耕整机从事货运的，应当遵守下列规定：", .duty, ["载物、载人不得超过行驶证上核定的载质量、载人数", "挂车、自卸车厢内不得载人", "载物尺寸应当符合装载规定，禁止人、货混载"]⟩
theorem rule_db16ac8789e5_23 (e : Evidence) :
    confirmed check_db16ac8789e5_23 e = true ↔ e.sameCase = true ∧ e.common check_db16ac8789e5_23.head = .yes ∧
      (∃ s ∈ check_db16ac8789e5_23.items, matched check_db16ac8789e5_23 e s = true) ∧
      (requiresAll check_db16ac8789e5_23.mode = true → ∀ s ∈ check_db16ac8789e5_23.items, accounted check_db16ac8789e5_23 e s = true) :=
  confirmed_iff check_db16ac8789e5_23 e
set_option maxRecDepth 4096 in
example : tests check_db16ac8789e5_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十四条（节选）　拖拉机、耕整机等自走式农业机械发生故障需要牵引的，应当遵守下列规定：（一）不得载人，不得拖带全挂挂车；（二）宽度不得大于牵引车的宽度；（三）制动器失效的，应当采用硬连接牵引装置。
逐项要求的履行记录
-/
def check_db16ac8789e5_24 : Rule :=
  ⟨"拖拉机、耕整机等自走式农业机械发生故障需要牵引的，应当遵守下列规定：", .duty, ["不得载人，不得拖带全挂挂车", "宽度不得大于牵引车的宽度", "制动器失效的，应当采用硬连接牵引装置"]⟩
theorem rule_db16ac8789e5_24 (e : Evidence) :
    confirmed check_db16ac8789e5_24 e = true ↔ e.sameCase = true ∧ e.common check_db16ac8789e5_24.head = .yes ∧
      (∃ s ∈ check_db16ac8789e5_24.items, matched check_db16ac8789e5_24 e s = true) ∧
      (requiresAll check_db16ac8789e5_24.mode = true → ∀ s ∈ check_db16ac8789e5_24.items, accounted check_db16ac8789e5_24 e s = true) :=
  confirmed_iff check_db16ac8789e5_24 e
set_option maxRecDepth 4096 in
example : tests check_db16ac8789e5_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十二条（节选）　承包方不得有下列行为：（一）不按照承包合同规定的用途使用承包的自然资源、资产；（二）连续二年闲置、荒芜承包的耕地；（三）出卖、非法抵押承包的自然资源、资产；（四）占有耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等破坏种植条件的行为；（五）法律、法规和承包合同禁止的其他行为。
列举禁令的行为命中
-/
def check_3b4bc875ad85_12 : Rule :=
  ⟨"承包方不得有下列行为：", .prohibited, ["不按照承包合同规定的用途使用承包的自然资源、资产", "连续二年闲置、荒芜承包的耕地", "出卖、非法抵押承包的自然资源、资产", "占有耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等破坏种植条件的行为", "法律、法规和承包合同禁止的其他行为"]⟩
theorem rule_3b4bc875ad85_12 (e : Evidence) :
    confirmed check_3b4bc875ad85_12 e = true ↔ e.sameCase = true ∧ e.common check_3b4bc875ad85_12.head = .yes ∧
      (∃ s ∈ check_3b4bc875ad85_12.items, matched check_3b4bc875ad85_12 e s = true) ∧
      (requiresAll check_3b4bc875ad85_12.mode = true → ∀ s ∈ check_3b4bc875ad85_12.items, accounted check_3b4bc875ad85_12 e s = true) :=
  confirmed_iff check_3b4bc875ad85_12 e
set_option maxRecDepth 4096 in
example : tests check_3b4bc875ad85_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十八条（节选）　有下列情形之一的，可以变更或者解除承包合同：（一）当事人双方协商同意并且不损害国家、集体、社会公共利益和他人合法权益的；（二）由于承包的土地等生产资料被国家征用或者收回使用权的；（三）由于不可抗力致使承包合同部分或者全部无法履行的；（四）由于一方违约，导致承包合同无法履行或者没有必要继续履行的；（五）承包方进行破坏性、掠夺性经营，经发包方劝阻无效的；（六）承包方连续二年闲置、荒芜耕地的；（七）承包方出卖、非法抵押承包的自然资源、资产的；（八）法律、法规规定的其他情形。
择一事由的触发
-/
def check_3b4bc875ad85_18 : Rule :=
  ⟨"有下列情形之一的，可以变更或者解除承包合同：", .reason, ["当事人双方协商同意并且不损害国家、集体、社会公共利益和他人合法权益的", "由于承包的土地等生产资料被国家征用或者收回使用权的", "由于不可抗力致使承包合同部分或者全部无法履行的", "由于一方违约，导致承包合同无法履行或者没有必要继续履行的", "承包方进行破坏性、掠夺性经营，经发包方劝阻无效的", "承包方连续二年闲置、荒芜耕地的", "承包方出卖、非法抵押承包的自然资源、资产的", "法律、法规规定的其他情形"]⟩
theorem rule_3b4bc875ad85_18 (e : Evidence) :
    confirmed check_3b4bc875ad85_18 e = true ↔ e.sameCase = true ∧ e.common check_3b4bc875ad85_18.head = .yes ∧
      (∃ s ∈ check_3b4bc875ad85_18.items, matched check_3b4bc875ad85_18 e s = true) ∧
      (requiresAll check_3b4bc875ad85_18.mode = true → ∀ s ∈ check_3b4bc875ad85_18.items, accounted check_3b4bc875ad85_18 e s = true) :=
  confirmed_iff check_3b4bc875ad85_18 e
set_option maxRecDepth 4096 in
example : tests check_3b4bc875ad85_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第六条（节选）　集体资产包括：（一）农村集体经济组织所有的土地、森林、草原、荒地、山岭、水面、滩涂等自然资源；（二）农村集体经济组织投资形成的建筑物、构筑物、机械、设备、交通工具、教育文化卫生体育设施、产畜、役畜、林木和农田水利设施等；（三）农村集体经济组织所有的积累资金和债权；（四）农村集体经济组织投资兴办的企业资产；（五）农村集体经济组织在股份合作企业、联营企业和中外合资、合作企业中按照协议占有的资产份额；（六）农村集体经济组织出资兼并的企业资产；（七）国家及有关单位和个人无偿资助农村集体经济的资产；（八）农村集体经济组织出资购买的股票、债券等有价证券；（九）农村集体经济组织拥有的著作权、专利权、商标权等无形资产；（十）依法属于农村集体经济组织所有的其他资产。
列举事项的分项归属
-/
def check_7fdd8cbc6f7a_6 : Rule :=
  ⟨"集体资产包括：", .candidate, ["农村集体经济组织所有的土地、森林、草原、荒地、山岭、水面、滩涂等自然资源", "农村集体经济组织投资形成的建筑物、构筑物、机械、设备、交通工具、教育文化卫生体育设施、产畜、役畜、林木和农田水利设施等", "农村集体经济组织所有的积累资金和债权", "农村集体经济组织投资兴办的企业资产", "农村集体经济组织在股份合作企业、联营企业和中外合资、合作企业中按照协议占有的资产份额", "农村集体经济组织出资兼并的企业资产", "国家及有关单位和个人无偿资助农村集体经济的资产", "农村集体经济组织出资购买的股票、债券等有价证券", "农村集体经济组织拥有的著作权、专利权、商标权等无形资产", "依法属于农村集体经济组织所有的其他资产"]⟩
theorem rule_7fdd8cbc6f7a_6 (e : Evidence) :
    confirmed check_7fdd8cbc6f7a_6 e = true ↔ e.sameCase = true ∧ e.common check_7fdd8cbc6f7a_6.head = .yes ∧
      (∃ s ∈ check_7fdd8cbc6f7a_6.items, matched check_7fdd8cbc6f7a_6 e s = true) ∧
      (requiresAll check_7fdd8cbc6f7a_6.mode = true → ∀ s ∈ check_7fdd8cbc6f7a_6.items, accounted check_7fdd8cbc6f7a_6 e s = true) :=
  confirmed_iff check_7fdd8cbc6f7a_6 e
set_option maxRecDepth 4096 in
example : tests check_7fdd8cbc6f7a_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十七条（节选）　各级人民政府农村经济经营管理机构负责本行政区域内集体资产管理工作的具体指导和监督，其主要职责是：（一）贯彻执行国家和自治区有关集体资产管理的法律、法规；（二）负责监督、检查、指导集体资产的管理和使用；（三）负责对集体资产的审计；（四）指导、监督集体资产的评估工作；（五）负责对集体资产所有权和使用权的变更进行监督。
职责清单中适用项目的记录
-/
def check_7fdd8cbc6f7a_17 : Rule :=
  ⟨"各级人民政府农村经济经营管理机构负责本行政区域内集体资产管理工作的具体指导和监督，其主要职责是：", .role, ["贯彻执行国家和自治区有关集体资产管理的法律、法规", "负责监督、检查、指导集体资产的管理和使用", "负责对集体资产的审计", "指导、监督集体资产的评估工作", "负责对集体资产所有权和使用权的变更进行监督"]⟩
theorem rule_7fdd8cbc6f7a_17 (e : Evidence) :
    confirmed check_7fdd8cbc6f7a_17 e = true ↔ e.sameCase = true ∧ e.common check_7fdd8cbc6f7a_17.head = .yes ∧
      (∃ s ∈ check_7fdd8cbc6f7a_17.items, matched check_7fdd8cbc6f7a_17 e s = true) ∧
      (requiresAll check_7fdd8cbc6f7a_17.mode = true → ∀ s ∈ check_7fdd8cbc6f7a_17.items, accounted check_7fdd8cbc6f7a_17 e s = true) :=
  confirmed_iff check_7fdd8cbc6f7a_17 e
set_option maxRecDepth 4096 in
example : tests check_7fdd8cbc6f7a_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十八条（节选）　农村集体经济组织负责集体资产管理工作，主要职责是：（一）组织实施成员大会或者成员代表大会关于集体资产管理的决定；（二）依法制定、执行集体资产管理制度，保障集体资产保值增值；（三）检查所属经营单位集体资产的管理和使用；（四）按照联营企业、股份制企业、合资企业、合作企业的章程派员参加管理工作；（五）负责集体资产的日常管理工作。
职责清单中适用项目的记录
-/
def check_7fdd8cbc6f7a_18 : Rule :=
  ⟨"农村集体经济组织负责集体资产管理工作，主要职责是：", .role, ["组织实施成员大会或者成员代表大会关于集体资产管理的决定", "依法制定、执行集体资产管理制度，保障集体资产保值增值", "检查所属经营单位集体资产的管理和使用", "按照联营企业、股份制企业、合资企业、合作企业的章程派员参加管理工作", "负责集体资产的日常管理工作"]⟩
theorem rule_7fdd8cbc6f7a_18 (e : Evidence) :
    confirmed check_7fdd8cbc6f7a_18 e = true ↔ e.sameCase = true ∧ e.common check_7fdd8cbc6f7a_18.head = .yes ∧
      (∃ s ∈ check_7fdd8cbc6f7a_18.items, matched check_7fdd8cbc6f7a_18 e s = true) ∧
      (requiresAll check_7fdd8cbc6f7a_18.mode = true → ∀ s ∈ check_7fdd8cbc6f7a_18.items, accounted check_7fdd8cbc6f7a_18 e s = true) :=
  confirmed_iff check_7fdd8cbc6f7a_18 e
set_option maxRecDepth 4096 in
example : tests check_7fdd8cbc6f7a_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十条（节选）　有下列情形之一的，调解组织应当终止调解：（一）当事人自行和解；（二）一方或者双方当事人拒绝或者退出调解；（三）自调解组织收到调解申请之日起十五日内未达成调解协议，且双方当事人又未同意延期，或者双方当事人同意延期但在期限内仍未达成调解协议；（四）调解期间一方或者双方当事人申请劳动人事争议仲裁；（五）存在无法继续调解的其他情形。
择一事由的触发
-/
def check_ee0877faad2f_30 : Rule :=
  ⟨"有下列情形之一的，调解组织应当终止调解：", .reason, ["当事人自行和解", "一方或者双方当事人拒绝或者退出调解", "自调解组织收到调解申请之日起十五日内未达成调解协议，且双方当事人又未同意延期，或者双方当事人同意延期但在期限内仍未达成调解协议", "调解期间一方或者双方当事人申请劳动人事争议仲裁", "存在无法继续调解的其他情形"]⟩
theorem rule_ee0877faad2f_30 (e : Evidence) :
    confirmed check_ee0877faad2f_30 e = true ↔ e.sameCase = true ∧ e.common check_ee0877faad2f_30.head = .yes ∧
      (∃ s ∈ check_ee0877faad2f_30.items, matched check_ee0877faad2f_30 e s = true) ∧
      (requiresAll check_ee0877faad2f_30.mode = true → ∀ s ∈ check_ee0877faad2f_30.items, accounted check_ee0877faad2f_30 e s = true) :=
  confirmed_iff check_ee0877faad2f_30 e
set_option maxRecDepth 4096 in
example : tests check_ee0877faad2f_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第五十二条（节选）　有下列情形之一的，经仲裁委员会主任或者其委托的劳动人事争议仲裁院负责人批准，可以中止劳动人事争议仲裁案件审理，并书面通知当事人：（一）劳动者一方当事人死亡，需要等待继承人表明是否参加仲裁；（二）劳动者一方当事人丧失民事行为能力，尚未确定法定代理人参加仲裁；（三）用人单位终止，尚未确定权利义务承继者；（四）一方当事人因不可抗拒的事由，不能参加仲裁；（五）案件审理需要以其他案件的审理结果为依据，且其他案件尚未审结；（六）案件处理需要等待工伤认定、伤残等级鉴定以及其他鉴定结论；（七）案件涉及法律适用问题，需要有解释权的机关作出解释或者确认；（八）其他应当中止审理的情形。
择一事由的触发
-/
def check_ee0877faad2f_52 : Rule :=
  ⟨"有下列情形之一的，经仲裁委员会主任或者其委托的劳动人事争议仲裁院负责人批准，可以中止劳动人事争议仲裁案件审理，并书面通知当事人：", .reason, ["劳动者一方当事人死亡，需要等待继承人表明是否参加仲裁", "劳动者一方当事人丧失民事行为能力，尚未确定法定代理人参加仲裁", "用人单位终止，尚未确定权利义务承继者", "一方当事人因不可抗拒的事由，不能参加仲裁", "案件审理需要以其他案件的审理结果为依据，且其他案件尚未审结", "案件处理需要等待工伤认定、伤残等级鉴定以及其他鉴定结论", "案件涉及法律适用问题，需要有解释权的机关作出解释或者确认", "其他应当中止审理的情形"]⟩
theorem rule_ee0877faad2f_52 (e : Evidence) :
    confirmed check_ee0877faad2f_52 e = true ↔ e.sameCase = true ∧ e.common check_ee0877faad2f_52.head = .yes ∧
      (∃ s ∈ check_ee0877faad2f_52.items, matched check_ee0877faad2f_52 e s = true) ∧
      (requiresAll check_ee0877faad2f_52.mode = true → ∀ s ∈ check_ee0877faad2f_52.items, accounted check_ee0877faad2f_52 e s = true) :=
  confirmed_iff check_ee0877faad2f_52 e
set_option maxRecDepth 4096 in
example : tests check_ee0877faad2f_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第七条（节选）　经营者不得从事下列假冒他人注册商标的行为：（一）未经注册商标所有人许可，在同一种商品或者类似商品上使用与其注册商标相同的商标；（二）销售明知或者应知是假冒他人注册商标的商品；（三）伪造、擅自制造他人注册商标标识或者销售伪造、擅自制造的注册商标标识。
列举禁令的行为命中
-/
def check_1249672d3bd7_7 : Rule :=
  ⟨"经营者不得从事下列假冒他人注册商标的行为：", .prohibited, ["未经注册商标所有人许可，在同一种商品或者类似商品上使用与其注册商标相同的商标", "销售明知或者应知是假冒他人注册商标的商品", "伪造、擅自制造他人注册商标标识或者销售伪造、擅自制造的注册商标标识"]⟩
theorem rule_1249672d3bd7_7 (e : Evidence) :
    confirmed check_1249672d3bd7_7 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_7.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_7.items, matched check_1249672d3bd7_7 e s = true) ∧
      (requiresAll check_1249672d3bd7_7.mode = true → ∀ s ∈ check_1249672d3bd7_7.items, accounted check_1249672d3bd7_7 e s = true) :=
  confirmed_iff check_1249672d3bd7_7 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十二条（节选）　公用企业或者其他依法具有独占地位的经营者，不得有下列行为：（一）限定用户、消费者只能购买和使用其附带提供或者其指定的经营者提供的相关商品，而不得购买和使用其他经营者提供的符合国家或者行业技术标准的同类商品；（二）强制用户、消费者购买其提供或者其指定的经营者提供的不必要的商品及配件；（三）对抵制其限制竞争行为的用户、消费者采用拒绝、中断、削减供应相关商品或者加收费用等手段进行刁难；（四）其他限制竞争行为。
列举禁令的行为命中
-/
def check_1249672d3bd7_12 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，不得有下列行为：", .prohibited, ["限定用户、消费者只能购买和使用其附带提供或者其指定的经营者提供的相关商品，而不得购买和使用其他经营者提供的符合国家或者行业技术标准的同类商品", "强制用户、消费者购买其提供或者其指定的经营者提供的不必要的商品及配件", "对抵制其限制竞争行为的用户、消费者采用拒绝、中断、削减供应相关商品或者加收费用等手段进行刁难", "其他限制竞争行为"]⟩
theorem rule_1249672d3bd7_12 (e : Evidence) :
    confirmed check_1249672d3bd7_12 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_12.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_12.items, matched check_1249672d3bd7_12 e s = true) ∧
      (requiresAll check_1249672d3bd7_12.mode = true → ∀ s ∈ check_1249672d3bd7_12.items, accounted check_1249672d3bd7_12 e s = true) :=
  confirmed_iff check_1249672d3bd7_12 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十五条（节选）　经营者不得从事下列欺骗性有奖销售：（一）谎称有奖或者故意让内定人员中奖；（二）对所设奖的种类、中奖概率、最高奖金额、总金额、奖品种类、数量、质量、价值、提供方法等作虚假的表示；（三）故意将设有中奖标志的商品、奖券不投放市场或者不全部投放市场；（四）不按承诺兑现奖金、奖品；（五）利用有奖销售推销质次价高的商品。
列举禁令的行为命中
-/
def check_1249672d3bd7_15 : Rule :=
  ⟨"经营者不得从事下列欺骗性有奖销售：", .prohibited, ["谎称有奖或者故意让内定人员中奖", "对所设奖的种类、中奖概率、最高奖金额、总金额、奖品种类、数量、质量、价值、提供方法等作虚假的表示", "故意将设有中奖标志的商品、奖券不投放市场或者不全部投放市场", "不按承诺兑现奖金、奖品", "利用有奖销售推销质次价高的商品"]⟩
theorem rule_1249672d3bd7_15 (e : Evidence) :
    confirmed check_1249672d3bd7_15 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_15.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_15.items, matched check_1249672d3bd7_15 e s = true) ∧
      (requiresAll check_1249672d3bd7_15.mode = true → ∀ s ∈ check_1249672d3bd7_15.items, accounted check_1249672d3bd7_15 e s = true) :=
  confirmed_iff check_1249672d3bd7_15 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十八条（节选）　投标者不得有下列串通投标的行为：（一）投标者之间相互约定，故意抬高或者压低投标报价；（二）投标者之间相互约定，在类似招标项目中轮流以高价位或者低价位中标；（三）投标者之间就标价之外其他事项进行串通，以排挤其他竞争对手。
列举禁令的行为命中
-/
def check_1249672d3bd7_18 : Rule :=
  ⟨"投标者不得有下列串通投标的行为：", .prohibited, ["投标者之间相互约定，故意抬高或者压低投标报价", "投标者之间相互约定，在类似招标项目中轮流以高价位或者低价位中标", "投标者之间就标价之外其他事项进行串通，以排挤其他竞争对手"]⟩
theorem rule_1249672d3bd7_18 (e : Evidence) :
    confirmed check_1249672d3bd7_18 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_18.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_18.items, matched check_1249672d3bd7_18 e s = true) ∧
      (requiresAll check_1249672d3bd7_18.mode = true → ∀ s ∈ check_1249672d3bd7_18.items, accounted check_1249672d3bd7_18 e s = true) :=
  confirmed_iff check_1249672d3bd7_18 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第十九条（节选）　招标者与投标者不得采用下列手段相互勾结，以排挤其他竞争对手：（一）招标者在公开开标前，私下开启标书，并告知尚未报送标书的其他投标者；（二）招标者与投标者商定，在公开投标时压低标价，中标后再给招标者部分额外补偿；（三）招标者向投标者泄露招标底价；（四）在招标过程中的其他营私舞弊行为。
列举禁令的行为命中
-/
def check_1249672d3bd7_19 : Rule :=
  ⟨"招标者与投标者不得采用下列手段相互勾结，以排挤其他竞争对手：", .prohibited, ["招标者在公开开标前，私下开启标书，并告知尚未报送标书的其他投标者", "招标者与投标者商定，在公开投标时压低标价，中标后再给招标者部分额外补偿", "招标者向投标者泄露招标底价", "在招标过程中的其他营私舞弊行为"]⟩
theorem rule_1249672d3bd7_19 (e : Evidence) :
    confirmed check_1249672d3bd7_19 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_19.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_19.items, matched check_1249672d3bd7_19 e s = true) ∧
      (requiresAll check_1249672d3bd7_19.mode = true → ∀ s ∈ check_1249672d3bd7_19.items, accounted check_1249672d3bd7_19 e s = true) :=
  confirmed_iff check_1249672d3bd7_19 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十条（节选）　经营者不得通过协议、约定、决议、倡议等方式从事下列限制或者妨碍公平竞争的联合行为：（一）联合限定价格或者约定其他不合理的经营条件；（二）划定市场；（三）限定产量或者销售量；（四）联合拒绝购买、销售或者服务。
列举禁令的行为命中
-/
def check_1249672d3bd7_20 : Rule :=
  ⟨"经营者不得通过协议、约定、决议、倡议等方式从事下列限制或者妨碍公平竞争的联合行为：", .prohibited, ["联合限定价格或者约定其他不合理的经营条件", "划定市场", "限定产量或者销售量", "联合拒绝购买、销售或者服务"]⟩
theorem rule_1249672d3bd7_20 (e : Evidence) :
    confirmed check_1249672d3bd7_20 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_20.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_20.items, matched check_1249672d3bd7_20 e s = true) ∧
      (requiresAll check_1249672d3bd7_20.mode = true → ∀ s ∈ check_1249672d3bd7_20.items, accounted check_1249672d3bd7_20 e s = true) :=
  confirmed_iff check_1249672d3bd7_20 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十三条（节选）　监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：（一）按照规定程序询问被检查的经营者、利害关系人、证明人，制作询问笔录，并要求提供证明材料或者与不正当竞争行为有关的其他资料；（二）查询、复制与不正当竞争行为有关的协议、帐册、单据、文件、记录，业务函电和其他资料；（三）检查与本条例第七条、第八条、第九条规定的不正当竞争行为有关的财物、场所，可以责令被检查的经营者说明该商品的来源、数量、价格；（四）可以书面形式责令被检查的经营者暂停销售，听候处理。
列举事项的分项归属
-/
def check_1249672d3bd7_23 : Rule :=
  ⟨"监督检查部门在监督检查不正当竞争行为时，有权行使下列职权：", .candidate, ["按照规定程序询问被检查的经营者、利害关系人、证明人，制作询问笔录，并要求提供证明材料或者与不正当竞争行为有关的其他资料", "查询、复制与不正当竞争行为有关的协议、帐册、单据、文件、记录，业务函电和其他资料", "检查与本条例第七条、第八条、第九条规定的不正当竞争行为有关的财物、场所，可以责令被检查的经营者说明该商品的来源、数量、价格", "可以书面形式责令被检查的经营者暂停销售，听候处理"]⟩
theorem rule_1249672d3bd7_23 (e : Evidence) :
    confirmed check_1249672d3bd7_23 e = true ↔ e.sameCase = true ∧ e.common check_1249672d3bd7_23.head = .yes ∧
      (∃ s ∈ check_1249672d3bd7_23.items, matched check_1249672d3bd7_23 e s = true) ∧
      (requiresAll check_1249672d3bd7_23.mode = true → ∀ s ∈ check_1249672d3bd7_23.items, accounted check_1249672d3bd7_23 e s = true) :=
  confirmed_iff check_1249672d3bd7_23 e
set_option maxRecDepth 4096 in
example : tests check_1249672d3bd7_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十八条（节选）　申请移植古树名木应当提交下列材料：（一）移植申请表，主要包括申请单位、建设项目名称、日常养护责任人、树种、编号、树龄、保护级别、生长地点、拟移植的地点、移植理由等内容；（二）移植和养护方案，主要包括移植的必要性和可行性、古树名木现状、移植时间、移植和养护技术方案、养护人员、养护期间巡护计划等内容；（三）国家规定应当提交的其他材料。
逐项要求的履行记录
-/
def check_84cb87b14cc1_28 : Rule :=
  ⟨"申请移植古树名木应当提交下列材料：", .duty, ["移植申请表，主要包括申请单位、建设项目名称、日常养护责任人、树种、编号、树龄、保护级别、生长地点、拟移植的地点、移植理由等内容", "移植和养护方案，主要包括移植的必要性和可行性、古树名木现状、移植时间、移植和养护技术方案、养护人员、养护期间巡护计划等内容", "国家规定应当提交的其他材料"]⟩
theorem rule_84cb87b14cc1_28 (e : Evidence) :
    confirmed check_84cb87b14cc1_28 e = true ↔ e.sameCase = true ∧ e.common check_84cb87b14cc1_28.head = .yes ∧
      (∃ s ∈ check_84cb87b14cc1_28.items, matched check_84cb87b14cc1_28 e s = true) ∧
      (requiresAll check_84cb87b14cc1_28.mode = true → ∀ s ∈ check_84cb87b14cc1_28.items, accounted check_84cb87b14cc1_28 e s = true) :=
  confirmed_iff check_84cb87b14cc1_28 e
set_option maxRecDepth 4096 in
example : tests check_84cb87b14cc1_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十一条（节选）　司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续或者备案手续，并予以公告：(一)依法申请终止司法鉴定活动的；(二)自愿解散的；(三)登记后未实际开展司法鉴定业务或者无正当理由停止执业一年以上的；(四)登记事项发生变化，不符合登记条件的；(五)《司法鉴定许可证》或者司法鉴定备案有效期限届满未按时申请延续的；(六)设立司法鉴定机构的法人或者其他组织终止的；(七)法律、法规规定的其他情形。
择一事由的触发
-/
def check_31a6894971ec_21 : Rule :=
  ⟨"司法鉴定机构有下列情形之一的，自治区人民政府司法行政部门应当依法办理注销登记手续或者备案手续，并予以公告：", .reason, ["依法申请终止司法鉴定活动的", "自愿解散的", "登记后未实际开展司法鉴定业务或者无正当理由停止执业一年以上的", "登记事项发生变化，不符合登记条件的", "《司法鉴定许可证》或者司法鉴定备案有效期限届满未按时申请延续的", "设立司法鉴定机构的法人或者其他组织终止的", "法律、法规规定的其他情形"]⟩
theorem rule_31a6894971ec_21 (e : Evidence) :
    confirmed check_31a6894971ec_21 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_21.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_21.items, matched check_31a6894971ec_21 e s = true) ∧
      (requiresAll check_31a6894971ec_21.mode = true → ∀ s ∈ check_31a6894971ec_21.items, accounted check_31a6894971ec_21 e s = true) :=
  confirmed_iff check_31a6894971ec_21 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十三条（节选）　有下列情形之一的，由自治区人民政府司法行政部门依法撤销登记并予以公告：（一）提供虚假证明材料或以欺诈、贿赂等不正当手段取得登记的；(二)违反法定程序准予登记的；(三)不符合法定条件准予登记的；(四)法律、法规规定应当撤销登记的其他情形。
择一事由的触发
-/
def check_31a6894971ec_23 : Rule :=
  ⟨"有下列情形之一的，由自治区人民政府司法行政部门依法撤销登记并予以公告：", .reason, ["提供虚假证明材料或以欺诈、贿赂等不正当手段取得登记的", "违反法定程序准予登记的", "不符合法定条件准予登记的", "法律、法规规定应当撤销登记的其他情形"]⟩
theorem rule_31a6894971ec_23 (e : Evidence) :
    confirmed check_31a6894971ec_23 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_23.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_23.items, matched check_31a6894971ec_23 e s = true) ∧
      (requiresAll check_31a6894971ec_23.mode = true → ∀ s ∈ check_31a6894971ec_23.items, accounted check_31a6894971ec_23 e s = true) :=
  confirmed_iff check_31a6894971ec_23 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十六条（节选）　司法鉴定委托书应当载明下列事项：(一)委托人和司法鉴定机构名称等基本情况；(二)委托鉴定的事项、用途和要求；(三)鉴定事项所涉及案件的情况；(四)是否属于重新鉴定；(五)委托人提供的鉴定材料目录和数量以及检材损耗的处理；(六)鉴定的时限；(七)鉴定的费用及其结算方式；(八)双方的权利和义务；(九)司法鉴定风险提示；(十)争议处理；(十一)需要载明的其他事项。
逐项要求的履行记录
-/
def check_31a6894971ec_26 : Rule :=
  ⟨"司法鉴定委托书应当载明下列事项：", .duty, ["委托人和司法鉴定机构名称等基本情况", "委托鉴定的事项、用途和要求", "鉴定事项所涉及案件的情况", "是否属于重新鉴定", "委托人提供的鉴定材料目录和数量以及检材损耗的处理", "鉴定的时限", "鉴定的费用及其结算方式", "双方的权利和义务", "司法鉴定风险提示", "争议处理", "需要载明的其他事项"]⟩
theorem rule_31a6894971ec_26 (e : Evidence) :
    confirmed check_31a6894971ec_26 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_26.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_26.items, matched check_31a6894971ec_26 e s = true) ∧
      (requiresAll check_31a6894971ec_26.mode = true → ∀ s ∈ check_31a6894971ec_26.items, accounted check_31a6894971ec_26 e s = true) :=
  confirmed_iff check_31a6894971ec_26 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十九条（节选）　司法鉴定人有下列情形之一的，应当回避：(一)本人或者其近亲属与委托人、委托鉴定事项或者鉴定事项涉及的案件有利害关系的；(二)曾参加过同一鉴定事项的鉴定或者为其提供过咨询意见的；(三)作为有专门知识的人出庭，就同一鉴定事项的鉴定意见提出意见的；(四)法律、法规规定应当回避的其他情形。
择一事由的触发
-/
def check_31a6894971ec_29 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，应当回避：", .reason, ["本人或者其近亲属与委托人、委托鉴定事项或者鉴定事项涉及的案件有利害关系的", "曾参加过同一鉴定事项的鉴定或者为其提供过咨询意见的", "作为有专门知识的人出庭，就同一鉴定事项的鉴定意见提出意见的", "法律、法规规定应当回避的其他情形"]⟩
theorem rule_31a6894971ec_29 (e : Evidence) :
    confirmed check_31a6894971ec_29 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_29.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_29.items, matched check_31a6894971ec_29 e s = true) ∧
      (requiresAll check_31a6894971ec_29.mode = true → ∀ s ∈ check_31a6894971ec_29.items, accounted check_31a6894971ec_29 e s = true) :=
  confirmed_iff check_31a6894971ec_29 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十二条（节选）　司法鉴定过程中有下列情形之一的，司法鉴定机构应当终止鉴定：(一)委托人撤销鉴定委托或者要求终止鉴定的；(二)发现委托鉴定用途不合法或者违背社会公德的；(三)发现鉴定材料不真实或者取得方式不合法的；(四)发现鉴定材料不完整、不充分或者鉴定材料耗尽、毁损或者自然损坏，委托人不能在约定时限内补充或者拒绝补充符合要求的鉴定材料的；(五)委托人的鉴定要求或者完成司法鉴定所需要的技术超出本机构技术条件和鉴定能力的；(六)委托人不履行司法鉴定委托书约定的义务或者被鉴定人不予配合，致使鉴定无法继续进行的；(七)因不可抗力致使鉴定无法进行的；(八)委托人拒绝支付鉴定费用的；（九）发现委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的；(十)法律、法规规定以及司法鉴定委托书约定应当终止鉴定的其他情形。
择一事由的触发
-/
def check_31a6894971ec_32 : Rule :=
  ⟨"司法鉴定过程中有下列情形之一的，司法鉴定机构应当终止鉴定：", .reason, ["委托人撤销鉴定委托或者要求终止鉴定的", "发现委托鉴定用途不合法或者违背社会公德的", "发现鉴定材料不真实或者取得方式不合法的", "发现鉴定材料不完整、不充分或者鉴定材料耗尽、毁损或者自然损坏，委托人不能在约定时限内补充或者拒绝补充符合要求的鉴定材料的", "委托人的鉴定要求或者完成司法鉴定所需要的技术超出本机构技术条件和鉴定能力的", "委托人不履行司法鉴定委托书约定的义务或者被鉴定人不予配合，致使鉴定无法继续进行的", "因不可抗力致使鉴定无法进行的", "委托人拒绝支付鉴定费用的", "发现委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定的", "法律、法规规定以及司法鉴定委托书约定应当终止鉴定的其他情形"]⟩
theorem rule_31a6894971ec_32 (e : Evidence) :
    confirmed check_31a6894971ec_32 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_32.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_32.items, matched check_31a6894971ec_32 e s = true) ∧
      (requiresAll check_31a6894971ec_32.mode = true → ∀ s ∈ check_31a6894971ec_32.items, accounted check_31a6894971ec_32 e s = true) :=
  confirmed_iff check_31a6894971ec_32 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十四条（节选）　有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：(一)委托人发现委托的鉴定事项有遗漏的；(二)委托人在鉴定过程中就原委托鉴定事项提供或者补充了新的鉴定材料的；(三)其他需要补充鉴定的情形。
择一事由的触发
-/
def check_31a6894971ec_34 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构可以根据委托人的请求进行补充鉴定：", .reason, ["委托人发现委托的鉴定事项有遗漏的", "委托人在鉴定过程中就原委托鉴定事项提供或者补充了新的鉴定材料的", "其他需要补充鉴定的情形"]⟩
theorem rule_31a6894971ec_34 (e : Evidence) :
    confirmed check_31a6894971ec_34 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_34.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_34.items, matched check_31a6894971ec_34 e s = true) ∧
      (requiresAll check_31a6894971ec_34.mode = true → ∀ s ∈ check_31a6894971ec_34.items, accounted check_31a6894971ec_34 e s = true) :=
  confirmed_iff check_31a6894971ec_34 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十八条（节选）　司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人进行监督检查：(一)遵守法律、法规、规章情况；(二)执行司法鉴定程序、技术标准和操作规范情况；(三)业务开展和鉴定质量情况；(四)恪守职业道德和执业纪律情况；(五)制定和执行管理制度情况；(六)法律、法规规定的其他事项。
列举事项的分项归属
-/
def check_31a6894971ec_38 : Rule :=
  ⟨"司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人进行监督检查：", .candidate, ["遵守法律、法规、规章情况", "执行司法鉴定程序、技术标准和操作规范情况", "业务开展和鉴定质量情况", "恪守职业道德和执业纪律情况", "制定和执行管理制度情况", "法律、法规规定的其他事项"]⟩
theorem rule_31a6894971ec_38 (e : Evidence) :
    confirmed check_31a6894971ec_38 e = true ↔ e.sameCase = true ∧ e.common check_31a6894971ec_38.head = .yes ∧
      (∃ s ∈ check_31a6894971ec_38.items, matched check_31a6894971ec_38 e s = true) ∧
      (requiresAll check_31a6894971ec_38.mode = true → ∀ s ∈ check_31a6894971ec_38.items, accounted check_31a6894971ec_38 e s = true) :=
  confirmed_iff check_31a6894971ec_38 e
set_option maxRecDepth 4096 in
example : tests check_31a6894971ec_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第八条（节选）　常委会听取和审议专项工作报告的年度计划草案包括以下主要内容：（一）常委会听取和审议专项工作报告的项目和理由；（二）时间安排；（三）承担具体工作的专门委员会或者有关工作机构。
列举事项的分项归属
-/
def check_4bcaa70420bf_8 : Rule :=
  ⟨"常委会听取和审议专项工作报告的年度计划草案包括以下主要内容：", .candidate, ["常委会听取和审议专项工作报告的项目和理由", "时间安排", "承担具体工作的专门委员会或者有关工作机构"]⟩
theorem rule_4bcaa70420bf_8 (e : Evidence) :
    confirmed check_4bcaa70420bf_8 e = true ↔ e.sameCase = true ∧ e.common check_4bcaa70420bf_8.head = .yes ∧
      (∃ s ∈ check_4bcaa70420bf_8.items, matched check_4bcaa70420bf_8 e s = true) ∧
      (requiresAll check_4bcaa70420bf_8.mode = true → ∀ s ∈ check_4bcaa70420bf_8.items, accounted check_4bcaa70420bf_8 e s = true) :=
  confirmed_iff check_4bcaa70420bf_8 e
set_option maxRecDepth 4096 in
example : tests check_4bcaa70420bf_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第九条（节选）　执法检查工作方案应当包括下列内容：（一）执法检查的目的和要求；（二）执法检查的对象和重点内容；（三）执法检查的时间、方法和步骤；（四）执法检查组组成情况；（五）对法律、行政法规、地方性法规或者相关法律法规制度实施主管机关的自查要求；（六）其他事项。
逐项要求的履行记录
-/
def check_8472b5f24357_9 : Rule :=
  ⟨"执法检查工作方案应当包括下列内容：", .duty, ["执法检查的目的和要求", "执法检查的对象和重点内容", "执法检查的时间、方法和步骤", "执法检查组组成情况", "对法律、行政法规、地方性法规或者相关法律法规制度实施主管机关的自查要求", "其他事项"]⟩
theorem rule_8472b5f24357_9 (e : Evidence) :
    confirmed check_8472b5f24357_9 e = true ↔ e.sameCase = true ∧ e.common check_8472b5f24357_9.head = .yes ∧
      (∃ s ∈ check_8472b5f24357_9.items, matched check_8472b5f24357_9 e s = true) ∧
      (requiresAll check_8472b5f24357_9.mode = true → ∀ s ∈ check_8472b5f24357_9.items, accounted check_8472b5f24357_9 e s = true) :=
  confirmed_iff check_8472b5f24357_9 e
set_option maxRecDepth 4096 in
example : tests check_8472b5f24357_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十三条（节选）　汇报应当包括下列内容：（一）法律、行政法规、地方性法规或者相关法律法规制度的实施情况；（二）法律、行政法规、地方性法规或者相关法律法规制度实施中存在的问题及原因分析；（三）改进执法工作的措施和建议；（四）修改完善法律、行政法规、地方性法规的建议。
逐项要求的履行记录
-/
def check_8472b5f24357_13 : Rule :=
  ⟨"汇报应当包括下列内容：", .duty, ["法律、行政法规、地方性法规或者相关法律法规制度的实施情况", "法律、行政法规、地方性法规或者相关法律法规制度实施中存在的问题及原因分析", "改进执法工作的措施和建议", "修改完善法律、行政法规、地方性法规的建议"]⟩
theorem rule_8472b5f24357_13 (e : Evidence) :
    confirmed check_8472b5f24357_13 e = true ↔ e.sameCase = true ∧ e.common check_8472b5f24357_13.head = .yes ∧
      (∃ s ∈ check_8472b5f24357_13.items, matched check_8472b5f24357_13 e s = true) ∧
      (requiresAll check_8472b5f24357_13.mode = true → ∀ s ∈ check_8472b5f24357_13.items, accounted check_8472b5f24357_13 e s = true) :=
  confirmed_iff check_8472b5f24357_13 e
set_option maxRecDepth 4096 in
example : tests check_8472b5f24357_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第十六条（节选）　执法检查报告包括下列内容：（一）执法检查的基本情况；（二）法律、行政法规、地方性法规或者相关法律法规制度实施情况的基本评价；（三）法律、行政法规、地方性法规或者相关法律法规制度实施中存在的问题及原因分析；（四）改进执法工作的建议；（五）修改完善法律、行政法规、地方性法规的建议；（六）执法检查组认为应当报告的其他事项。
列举事项的分项归属
-/
def check_8472b5f24357_16 : Rule :=
  ⟨"执法检查报告包括下列内容：", .candidate, ["执法检查的基本情况", "法律、行政法规、地方性法规或者相关法律法规制度实施情况的基本评价", "法律、行政法规、地方性法规或者相关法律法规制度实施中存在的问题及原因分析", "改进执法工作的建议", "修改完善法律、行政法规、地方性法规的建议", "执法检查组认为应当报告的其他事项"]⟩
theorem rule_8472b5f24357_16 (e : Evidence) :
    confirmed check_8472b5f24357_16 e = true ↔ e.sameCase = true ∧ e.common check_8472b5f24357_16.head = .yes ∧
      (∃ s ∈ check_8472b5f24357_16.items, matched check_8472b5f24357_16 e s = true) ∧
      (requiresAll check_8472b5f24357_16.mode = true → ∀ s ∈ check_8472b5f24357_16.items, accounted check_8472b5f24357_16 e s = true) :=
  confirmed_iff check_8472b5f24357_16 e
set_option maxRecDepth 4096 in
example : tests check_8472b5f24357_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）自治区、设区的市人民政府制定的规章；（二）自治区、设区的市、县级人民政府及其办公厅（室）制定的行政规范性文件；（三）自治区各级监察委员会制定或者会同有关国家机关制定的监察规范性文件；（四）自治区各级人民法院、人民检察院制定的或者会同有关国家机关制定的司法规范性文件；（五）依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件。
列举事项的分项归属
-/
def check_e2d3e0481cbb_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .candidate, ["自治区、设区的市人民政府制定的规章", "自治区、设区的市、县级人民政府及其办公厅（室）制定的行政规范性文件", "自治区各级监察委员会制定或者会同有关国家机关制定的监察规范性文件", "自治区各级人民法院、人民检察院制定的或者会同有关国家机关制定的司法规范性文件", "依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_e2d3e0481cbb_9 (e : Evidence) :
    confirmed check_e2d3e0481cbb_9 e = true ↔ e.sameCase = true ∧ e.common check_e2d3e0481cbb_9.head = .yes ∧
      (∃ s ∈ check_e2d3e0481cbb_9.items, matched check_e2d3e0481cbb_9 e s = true) ∧
      (requiresAll check_e2d3e0481cbb_9.mode = true → ∀ s ∈ check_e2d3e0481cbb_9.items, accounted check_e2d3e0481cbb_9 e s = true) :=
  confirmed_iff check_e2d3e0481cbb_9 e
set_option maxRecDepth 4096 in
example : tests check_e2d3e0481cbb_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市、县级和乡级人民代表大会，设区的市、县级人民代表大会常务委员会制定的规范性文件；（二）设区的市人民政府制定的规章；（三）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
列举事项的分项归属
-/
def check_e2d3e0481cbb_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .candidate, ["设区的市、县级和乡级人民代表大会，设区的市、县级人民代表大会常务委员会制定的规范性文件", "设区的市人民政府制定的规章", "依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_e2d3e0481cbb_10 (e : Evidence) :
    confirmed check_e2d3e0481cbb_10 e = true ↔ e.sameCase = true ∧ e.common check_e2d3e0481cbb_10.head = .yes ∧
      (∃ s ∈ check_e2d3e0481cbb_10.items, matched check_e2d3e0481cbb_10 e s = true) ∧
      (requiresAll check_e2d3e0481cbb_10.mode = true → ∀ s ∈ check_e2d3e0481cbb_10.items, accounted check_e2d3e0481cbb_10 e s = true) :=
  confirmed_iff check_e2d3e0481cbb_10 e
set_option maxRecDepth 4096 in
example : tests check_e2d3e0481cbb_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十条（节选）　有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：（一）涉及党中央决策部署、国家重大改革和政策调整的；（二）涉及重要法律、法规实施的；（三）涉及人民群众切身利益和社会普遍关注的重大问题的；（四）上级人民代表大会及其常务委员会要求开展专项审查的；（五）发现特定领域或者相关类别的规范性文件存在共性问题的；（六）其他需要进行专项审查的情形。
择一事由的触发
-/
def check_e2d3e0481cbb_20 : Rule :=
  ⟨"有下列情形之一的，县级以上人民代表大会常务委员会可以对相关规范性文件进行专项审查：", .reason, ["涉及党中央决策部署、国家重大改革和政策调整的", "涉及重要法律、法规实施的", "涉及人民群众切身利益和社会普遍关注的重大问题的", "上级人民代表大会及其常务委员会要求开展专项审查的", "发现特定领域或者相关类别的规范性文件存在共性问题的", "其他需要进行专项审查的情形"]⟩
theorem rule_e2d3e0481cbb_20 (e : Evidence) :
    confirmed check_e2d3e0481cbb_20 e = true ↔ e.sameCase = true ∧ e.common check_e2d3e0481cbb_20.head = .yes ∧
      (∃ s ∈ check_e2d3e0481cbb_20.items, matched check_e2d3e0481cbb_20 e s = true) ∧
      (requiresAll check_e2d3e0481cbb_20.mode = true → ∀ s ∈ check_e2d3e0481cbb_20.items, accounted check_e2d3e0481cbb_20 e s = true) :=
  confirmed_iff check_e2d3e0481cbb_20 e
set_option maxRecDepth 4096 in
example : tests check_e2d3e0481cbb_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第七条（节选）　下列国家机关（机构）或者人员，可以向本级人民代表大会常务委员会提出讨论、决定重大事项的议案：（一）县级以上人民代表大会常务委员会主任会议；（二）县级以上人民政府；（三）人民代表大会专门委员会；（四）自治区、设区的市人民代表大会常务委员会组成人员五人以上联名，县、自治县、不设区的市、市辖区人民代表大会常务委员会组成人员三人以上联名。
列举事项的分项归属
-/
def check_d16c39584e59_7 : Rule :=
  ⟨"下列国家机关（机构）或者人员，可以向本级人民代表大会常务委员会提出讨论、决定重大事项的议案：", .candidate, ["县级以上人民代表大会常务委员会主任会议", "县级以上人民政府", "人民代表大会专门委员会", "自治区、设区的市人民代表大会常务委员会组成人员五人以上联名，县、自治县、不设区的市、市辖区人民代表大会常务委员会组成人员三人以上联名"]⟩
theorem rule_d16c39584e59_7 (e : Evidence) :
    confirmed check_d16c39584e59_7 e = true ↔ e.sameCase = true ∧ e.common check_d16c39584e59_7.head = .yes ∧
      (∃ s ∈ check_d16c39584e59_7.items, matched check_d16c39584e59_7 e s = true) ∧
      (requiresAll check_d16c39584e59_7.mode = true → ∀ s ∈ check_d16c39584e59_7.items, accounted check_d16c39584e59_7 e s = true) :=
  confirmed_iff check_d16c39584e59_7 e
set_option maxRecDepth 4096 in
example : tests check_d16c39584e59_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第九条（节选）　选举委员会行使下列职权：（一）主持本级人民代表大会代表的选举；（二）在本辖区内，宣传和贯彻执行有关选举法律、法规，依法解答有关选举的问题；（三）制定本辖区选举工作计划，培训选举工作人员；（四）组织选民登记，审查选民资格，公布选民名单，制发选民证，受理对于选民名单不同意见的申诉，并作出决定；（五）划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额；（六）组织选民推荐和协商代表候选人，公布代表候选人名单，了解核实并组织介绍代表候选人的情况，根据较多数选民的意见，确定和公布正式代表候选人的名单；（七）确定选举日期，规定投票办法，制发选票，主持投票，确定选举结果是否有效，公布当选代表名单，颁发代表当选通知书；（八）管理使用选举经费；（九）向上级报告选举工作情况，总结选举工作经验，做好选举工作文书、资料的整理归档等工作；（十）法律、法规规定的其他职责。
列举事项的分项归属
-/
def check_d618a471594d_9 : Rule :=
  ⟨"选举委员会行使下列职权：", .candidate, ["主持本级人民代表大会代表的选举", "在本辖区内，宣传和贯彻执行有关选举法律、法规，依法解答有关选举的问题", "制定本辖区选举工作计划，培训选举工作人员", "组织选民登记，审查选民资格，公布选民名单，制发选民证，受理对于选民名单不同意见的申诉，并作出决定", "划分选举本级人民代表大会代表的选区，分配各选区应选代表的名额", "组织选民推荐和协商代表候选人，公布代表候选人名单，了解核实并组织介绍代表候选人的情况，根据较多数选民的意见，确定和公布正式代表候选人的名单", "确定选举日期，规定投票办法，制发选票，主持投票，确定选举结果是否有效，公布当选代表名单，颁发代表当选通知书", "管理使用选举经费", "向上级报告选举工作情况，总结选举工作经验，做好选举工作文书、资料的整理归档等工作", "法律、法规规定的其他职责"]⟩
theorem rule_d618a471594d_9 (e : Evidence) :
    confirmed check_d618a471594d_9 e = true ↔ e.sameCase = true ∧ e.common check_d618a471594d_9.head = .yes ∧
      (∃ s ∈ check_d618a471594d_9.items, matched check_d618a471594d_9 e s = true) ∧
      (requiresAll check_d618a471594d_9.mode = true → ∀ s ∈ check_d618a471594d_9.items, accounted check_d618a471594d_9 e s = true) :=
  confirmed_iff check_d618a471594d_9 e
set_option maxRecDepth 4096 in
example : tests check_d618a471594d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十条（节选）　选举工作组的主要任务是：（一）组织选民学习有关选举法律、法规；（二）办理选民登记，协助选举委员会公布选民名单，分发选民证；（三）向选民介绍代表候选人的情况，组织讨论，汇总选民对代表候选人的意见，并向选举委员会汇报；（四）解说选举程序，负责投票选举的具体事务工作；（五）组织统计选票，汇报选举结果；（六）选举委员会交办的其他工作。
职责清单中适用项目的记录
-/
def check_d618a471594d_10 : Rule :=
  ⟨"选举工作组的主要任务是：", .role, ["组织选民学习有关选举法律、法规", "办理选民登记，协助选举委员会公布选民名单，分发选民证", "向选民介绍代表候选人的情况，组织讨论，汇总选民对代表候选人的意见，并向选举委员会汇报", "解说选举程序，负责投票选举的具体事务工作", "组织统计选票，汇报选举结果", "选举委员会交办的其他工作"]⟩
theorem rule_d618a471594d_10 (e : Evidence) :
    confirmed check_d618a471594d_10 e = true ↔ e.sameCase = true ∧ e.common check_d618a471594d_10.head = .yes ∧
      (∃ s ∈ check_d618a471594d_10.items, matched check_d618a471594d_10 e s = true) ∧
      (requiresAll check_d618a471594d_10.mode = true → ∀ s ∈ check_d618a471594d_10.items, accounted check_d618a471594d_10 e s = true) :=
  confirmed_iff check_d618a471594d_10 e
set_option maxRecDepth 4096 in
example : tests check_d618a471594d_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第九条（节选）　合同格式条款不得含有扩大合同提供方下列权利的内容：（一）合同的最终解释权；（二）违法变更、转让、解除或者终止履行合同的权利；（三）合同附终止期限的，擅自延长合同效力期间的权利；（四）违法扩大合同提供方的其他权利。
列举禁令的行为命中
-/
def check_27510068e21b_9 : Rule :=
  ⟨"合同格式条款不得含有扩大合同提供方下列权利的内容：", .prohibited, ["合同的最终解释权", "违法变更、转让、解除或者终止履行合同的权利", "合同附终止期限的，擅自延长合同效力期间的权利", "违法扩大合同提供方的其他权利"]⟩
theorem rule_27510068e21b_9 (e : Evidence) :
    confirmed check_27510068e21b_9 e = true ↔ e.sameCase = true ∧ e.common check_27510068e21b_9.head = .yes ∧
      (∃ s ∈ check_27510068e21b_9.items, matched check_27510068e21b_9 e s = true) ∧
      (requiresAll check_27510068e21b_9.mode = true → ∀ s ∈ check_27510068e21b_9.items, accounted check_27510068e21b_9 e s = true) :=
  confirmed_iff check_27510068e21b_9 e
set_option maxRecDepth 4096 in
example : tests check_27510068e21b_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十二条（节选）　修改意见函应当包括以下内容：（一）合同格式条款违反法律、法规的具体条款及内容；（二）对合同格式条款不予修改的法律后果；（三）合同提供方提出异议和要求听证的权利。
逐项要求的履行记录
-/
def check_27510068e21b_12 : Rule :=
  ⟨"修改意见函应当包括以下内容：", .duty, ["合同格式条款违反法律、法规的具体条款及内容", "对合同格式条款不予修改的法律后果", "合同提供方提出异议和要求听证的权利"]⟩
theorem rule_27510068e21b_12 (e : Evidence) :
    confirmed check_27510068e21b_12 e = true ↔ e.sameCase = true ∧ e.common check_27510068e21b_12.head = .yes ∧
      (∃ s ∈ check_27510068e21b_12.items, matched check_27510068e21b_12 e s = true) ∧
      (requiresAll check_27510068e21b_12.mode = true → ∀ s ∈ check_27510068e21b_12.items, accounted check_27510068e21b_12 e s = true) :=
  confirmed_iff check_27510068e21b_12 e
set_option maxRecDepth 4096 in
example : tests check_27510068e21b_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十九条（节选）　申请书包括下列内容：（一）申请人及对方权属纠纷当事人的姓名、性别、年龄、住所、联系方式，或者单位名称、住所和法定代表人或者主要负责人的姓名、职务、联系方式；（二）土地、山林和水利工程权属争议地点、区域的四至范围、面积；（三）对土地、山林和水利工程权属请求和所根据的事实、证据和理由。
列举事项的分项归属
-/
def check_edea94233596_19 : Rule :=
  ⟨"申请书包括下列内容：", .candidate, ["申请人及对方权属纠纷当事人的姓名、性别、年龄、住所、联系方式，或者单位名称、住所和法定代表人或者主要负责人的姓名、职务、联系方式", "土地、山林和水利工程权属争议地点、区域的四至范围、面积", "对土地、山林和水利工程权属请求和所根据的事实、证据和理由"]⟩
theorem rule_edea94233596_19 (e : Evidence) :
    confirmed check_edea94233596_19 e = true ↔ e.sameCase = true ∧ e.common check_edea94233596_19.head = .yes ∧
      (∃ s ∈ check_edea94233596_19.items, matched check_edea94233596_19 e s = true) ∧
      (requiresAll check_edea94233596_19.mode = true → ∀ s ∈ check_edea94233596_19.items, accounted check_edea94233596_19 e s = true) :=
  confirmed_iff check_edea94233596_19 e
set_option maxRecDepth 4096 in
example : tests check_edea94233596_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十条（节选）　申请确权处理时应当提供下列材料：（一）能够证明权属归属的有关证明材料；（二）权属争议四至范围及利用现状；（三）请求确定权属的界线图。
逐项要求的履行记录
-/
def check_edea94233596_20 : Rule :=
  ⟨"申请确权处理时应当提供下列材料：", .duty, ["能够证明权属归属的有关证明材料", "权属争议四至范围及利用现状", "请求确定权属的界线图"]⟩
theorem rule_edea94233596_20 (e : Evidence) :
    confirmed check_edea94233596_20 e = true ↔ e.sameCase = true ∧ e.common check_edea94233596_20.head = .yes ∧
      (∃ s ∈ check_edea94233596_20.items, matched check_edea94233596_20 e s = true) ∧
      (requiresAll check_edea94233596_20.mode = true → ∀ s ∈ check_edea94233596_20.items, accounted check_edea94233596_20 e s = true) :=
  confirmed_iff check_edea94233596_20 e
set_option maxRecDepth 4096 in
example : tests check_edea94233596_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第二十五条（节选）　土地、山林和水利工程权属纠纷确权处理应当按照下列程序进行：（一）实地调查，核实证据；（二）听取各方当事人意见；（三）组织和解、调解；（四）行政主管部门集体讨论提出确权建议；（五）人民政府集体讨论决定。
分项程序中的适用步骤记录
-/
def check_edea94233596_25 : Rule :=
  ⟨"土地、山林和水利工程权属纠纷确权处理应当按照下列程序进行：", .procedure, ["实地调查，核实证据", "听取各方当事人意见", "组织和解、调解", "行政主管部门集体讨论提出确权建议", "人民政府集体讨论决定"]⟩
theorem rule_edea94233596_25 (e : Evidence) :
    confirmed check_edea94233596_25 e = true ↔ e.sameCase = true ∧ e.common check_edea94233596_25.head = .yes ∧
      (∃ s ∈ check_edea94233596_25.items, matched check_edea94233596_25 e s = true) ∧
      (requiresAll check_edea94233596_25.mode = true → ∀ s ∈ check_edea94233596_25.items, accounted check_edea94233596_25 e s = true) :=
  confirmed_iff check_edea94233596_25 e
set_option maxRecDepth 4096 in
example : tests check_edea94233596_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十二条（节选）　土地山林水利权属纠纷确权处理期间有下列情形之一，确权处理可以中止：（一）权属纠纷当事人发生变化且尚未重新确定的；（二）当事人因不可抗力，暂时不能参加确权处理的；（三）发生群体性事件尚在处理的；（四）确权案件需要以其他案件的处理结果为依据，而其他案件尚未审结的；（五）案件涉及法律适用问题，需要有权机关作出解释或者确认的；（六）其他需要中止的情形。
择一事由的触发
-/
def check_edea94233596_32 : Rule :=
  ⟨"土地山林水利权属纠纷确权处理期间有下列情形之一，确权处理可以中止：", .reason, ["权属纠纷当事人发生变化且尚未重新确定的", "当事人因不可抗力，暂时不能参加确权处理的", "发生群体性事件尚在处理的", "确权案件需要以其他案件的处理结果为依据，而其他案件尚未审结的", "案件涉及法律适用问题，需要有权机关作出解释或者确认的", "其他需要中止的情形"]⟩
theorem rule_edea94233596_32 (e : Evidence) :
    confirmed check_edea94233596_32 e = true ↔ e.sameCase = true ∧ e.common check_edea94233596_32.head = .yes ∧
      (∃ s ∈ check_edea94233596_32.items, matched check_edea94233596_32 e s = true) ∧
      (requiresAll check_edea94233596_32.mode = true → ∀ s ∈ check_edea94233596_32.items, accounted check_edea94233596_32 e s = true) :=
  confirmed_iff check_edea94233596_32 e
set_option maxRecDepth 4096 in
example : tests check_edea94233596_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十三条（节选）　土地山林水利权属纠纷确权处理证据分为：（一）书证；（二）物证；（三）视听资料；（四）证人证言；（五）权属纠纷当事人的陈述；（六）鉴定意见；（七）勘验笔录、现场笔录。
列举事项的分项归属
-/
def check_edea94233596_33 : Rule :=
  ⟨"土地山林水利权属纠纷确权处理证据分为：", .candidate, ["书证", "物证", "视听资料", "证人证言", "权属纠纷当事人的陈述", "鉴定意见", "勘验笔录、现场笔录"]⟩
theorem rule_edea94233596_33 (e : Evidence) :
    confirmed check_edea94233596_33 e = true ↔ e.sameCase = true ∧ e.common check_edea94233596_33.head = .yes ∧
      (∃ s ∈ check_edea94233596_33.items, matched check_edea94233596_33 e s = true) ∧
      (requiresAll check_edea94233596_33.mode = true → ∀ s ∈ check_edea94233596_33.items, accounted check_edea94233596_33 e s = true) :=
  confirmed_iff check_edea94233596_33 e
set_option maxRecDepth 4096 in
example : tests check_edea94233596_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十五条（节选）　下列书证，可以作为土地山林水利权属纠纷处理的参考证据材料：（一）土地利用现状调查、城镇地籍调查、森林资源清查有关成果资料；（二）权属纠纷当事人管理使用（包括投资）争议的土地、山林、水利的事实资料和有关凭证；（三）依法划定的行政区域界线及其边界地图；（四）县级以上人民政府及其主管部门批准征用、使用、划拨、出让土地（含林地）时有关的说明书、补偿协议书、补偿清单和交付有关价款的凭证；（五）其他可以作为参考的证据材料。
列举事项的分项归属
-/
def check_edea94233596_35 : Rule :=
  ⟨"下列书证，可以作为土地山林水利权属纠纷处理的参考证据材料：", .candidate, ["土地利用现状调查、城镇地籍调查、森林资源清查有关成果资料", "权属纠纷当事人管理使用（包括投资）争议的土地、山林、水利的事实资料和有关凭证", "依法划定的行政区域界线及其边界地图", "县级以上人民政府及其主管部门批准征用、使用、划拨、出让土地（含林地）时有关的说明书、补偿协议书、补偿清单和交付有关价款的凭证", "其他可以作为参考的证据材料"]⟩
theorem rule_edea94233596_35 (e : Evidence) :
    confirmed check_edea94233596_35 e = true ↔ e.sameCase = true ∧ e.common check_edea94233596_35.head = .yes ∧
      (∃ s ∈ check_edea94233596_35.items, matched check_edea94233596_35 e s = true) ∧
      (requiresAll check_edea94233596_35.mode = true → ∀ s ∈ check_edea94233596_35.items, accounted check_edea94233596_35 e s = true) :=
  confirmed_iff check_edea94233596_35 e
set_option maxRecDepth 4096 in
example : tests check_edea94233596_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十二条（节选）　自然资源行政主管部门依法对单位和个人下列行为的合法性进行监督检查：（一）建设用地审批；（二）建设用地；（三）土地开发利用；（四）土地权属变更和登记发证；（五）土地复垦；（六）基本农田保护；（七）土地使用权出让、终止；（八）土地使用权转让、出租、抵押；（九）涉及土地的其他行为。
列举事项的分项归属
-/
def check_0955e979829f_12 : Rule :=
  ⟨"自然资源行政主管部门依法对单位和个人下列行为的合法性进行监督检查：", .candidate, ["建设用地审批", "建设用地", "土地开发利用", "土地权属变更和登记发证", "土地复垦", "基本农田保护", "土地使用权出让、终止", "土地使用权转让、出租、抵押", "涉及土地的其他行为"]⟩
theorem rule_0955e979829f_12 (e : Evidence) :
    confirmed check_0955e979829f_12 e = true ↔ e.sameCase = true ∧ e.common check_0955e979829f_12.head = .yes ∧
      (∃ s ∈ check_0955e979829f_12.items, matched check_0955e979829f_12 e s = true) ∧
      (requiresAll check_0955e979829f_12.mode = true → ∀ s ∈ check_0955e979829f_12.items, accounted check_0955e979829f_12 e s = true) :=
  confirmed_iff check_0955e979829f_12 e
set_option maxRecDepth 4096 in
example : tests check_0955e979829f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二十七条（节选）　土地违法案件承办人员和主管领导有下列情形之一的，应当回避：（一）与被查处人有近亲属关系的；（二）本人或者近亲属与本案有利害关系的；（三）与被查处对象有其他关系，可能影响案件公正处理的。
择一事由的触发
-/
def check_0955e979829f_27 : Rule :=
  ⟨"土地违法案件承办人员和主管领导有下列情形之一的，应当回避：", .reason, ["与被查处人有近亲属关系的", "本人或者近亲属与本案有利害关系的", "与被查处对象有其他关系，可能影响案件公正处理的"]⟩
theorem rule_0955e979829f_27 (e : Evidence) :
    confirmed check_0955e979829f_27 e = true ↔ e.sameCase = true ∧ e.common check_0955e979829f_27.head = .yes ∧
      (∃ s ∈ check_0955e979829f_27.items, matched check_0955e979829f_27 e s = true) ∧
      (requiresAll check_0955e979829f_27.mode = true → ∀ s ∈ check_0955e979829f_27.items, accounted check_0955e979829f_27 e s = true) :=
  confirmed_iff check_0955e979829f_27 e
set_option maxRecDepth 4096 in
example : tests check_0955e979829f_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十五条（节选）　设区的市、县（市）人民政府供应土地应当符合下列要求：（一）土地权利清晰；（二）安置补偿落实到位；（三）无法律纠纷；（四）地块位置、使用性质、容积率等规划条件明确；（五）具备动工开发所必需的其他基本条件。
逐项要求的履行记录
-/
def check_0cca74435909_45 : Rule :=
  ⟨"设区的市、县（市）人民政府供应土地应当符合下列要求：", .duty, ["土地权利清晰", "安置补偿落实到位", "无法律纠纷", "地块位置、使用性质、容积率等规划条件明确", "具备动工开发所必需的其他基本条件"]⟩
theorem rule_0cca74435909_45 (e : Evidence) :
    confirmed check_0cca74435909_45 e = true ↔ e.sameCase = true ∧ e.common check_0cca74435909_45.head = .yes ∧
      (∃ s ∈ check_0cca74435909_45.items, matched check_0cca74435909_45 e s = true) ∧
      (requiresAll check_0cca74435909_45.mode = true → ∀ s ∈ check_0cca74435909_45.items, accounted check_0cca74435909_45 e s = true) :=
  confirmed_iff check_0cca74435909_45 e
set_option maxRecDepth 4096 in
example : tests check_0cca74435909_45 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十六条（节选）　有下列情形之一的，自治区人民政府生态环境主管部门应当会同有关部门约谈下级人民政府及其有关部门主要负责人，要求其采取措施及时整改：（一）土壤环境质量恶化；（二）防治工作不力，未完成土壤环境质量改善目标；（三）土壤污染问题突出，群众反映强烈；（四）依法应当约谈的其他情形。
择一事由的触发
-/
def check_47c7ed41ecfb_56 : Rule :=
  ⟨"有下列情形之一的，自治区人民政府生态环境主管部门应当会同有关部门约谈下级人民政府及其有关部门主要负责人，要求其采取措施及时整改：", .reason, ["土壤环境质量恶化", "防治工作不力，未完成土壤环境质量改善目标", "土壤污染问题突出，群众反映强烈", "依法应当约谈的其他情形"]⟩
theorem rule_47c7ed41ecfb_56 (e : Evidence) :
    confirmed check_47c7ed41ecfb_56 e = true ↔ e.sameCase = true ∧ e.common check_47c7ed41ecfb_56.head = .yes ∧
      (∃ s ∈ check_47c7ed41ecfb_56.items, matched check_47c7ed41ecfb_56 e s = true) ∧
      (requiresAll check_47c7ed41ecfb_56.mode = true → ∀ s ∈ check_47c7ed41ecfb_56.items, accounted check_47c7ed41ecfb_56 e s = true) :=
  confirmed_iff check_47c7ed41ecfb_56 e
set_option maxRecDepth 4096 in
example : tests check_47c7ed41ecfb_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十二条（节选）　城市管理综合执法人员调查取证时，应当遵守下列规定：（一）执法人员与案件有直接利害关系或者有其他关系可能影响公正执法的，应当回避；（二）调查询问笔录应当经被调查询问人核对并签名或者盖章；（三）现场勘验应当通知当事人到场，当事人不到场的，可以邀请无利害关系见证人到场；勘验笔录应当经当事人或者无利害关系见证人核对并签名或者盖章，当事人拒绝签名或者盖章的，应当在勘验笔录中注明；（四）法律、法规的其他有关规定。
逐项要求的履行记录
-/
def check_168518b7c9d2_22 : Rule :=
  ⟨"城市管理综合执法人员调查取证时，应当遵守下列规定：", .duty, ["执法人员与案件有直接利害关系或者有其他关系可能影响公正执法的，应当回避", "调查询问笔录应当经被调查询问人核对并签名或者盖章", "现场勘验应当通知当事人到场，当事人不到场的，可以邀请无利害关系见证人到场；勘验笔录应当经当事人或者无利害关系见证人核对并签名或者盖章，当事人拒绝签名或者盖章的，应当在勘验笔录中注明", "法律、法规的其他有关规定"]⟩
theorem rule_168518b7c9d2_22 (e : Evidence) :
    confirmed check_168518b7c9d2_22 e = true ↔ e.sameCase = true ∧ e.common check_168518b7c9d2_22.head = .yes ∧
      (∃ s ∈ check_168518b7c9d2_22.items, matched check_168518b7c9d2_22 e s = true) ∧
      (requiresAll check_168518b7c9d2_22.mode = true → ∀ s ∈ check_168518b7c9d2_22.items, accounted check_168518b7c9d2_22 e s = true) :=
  confirmed_iff check_168518b7c9d2_22 e
set_option maxRecDepth 4096 in
example : tests check_168518b7c9d2_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第三条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）获得依法执行代表职务所需的信息和各项保障；（七）法律规定的其他权利。
列举事项的分项归属
-/
def check_ffa403c61c12_3 : Rule :=
  ⟨"代表享有下列权利：", .candidate, ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "获得依法执行代表职务所需的信息和各项保障", "法律规定的其他权利"]⟩
theorem rule_ffa403c61c12_3 (e : Evidence) :
    confirmed check_ffa403c61c12_3 e = true ↔ e.sameCase = true ∧ e.common check_ffa403c61c12_3.head = .yes ∧
      (∃ s ∈ check_ffa403c61c12_3.items, matched check_ffa403c61c12_3 e s = true) ∧
      (requiresAll check_ffa403c61c12_3.mode = true → ∀ s ∈ check_ffa403c61c12_3.items, accounted check_ffa403c61c12_3 e s = true) :=
  confirmed_iff check_ffa403c61c12_3 e
set_option maxRecDepth 4096 in
example : tests check_ffa403c61c12_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第九条（节选）　鼓励台湾同胞投资者投资下列行业和项目：（一）能源、交通及其他基础设施项目；（二）基础产业及重要原材料工业；（三）种植业、林业、畜牧业、水产养殖业开发及其基础设施建设、产品精深加工等项目；（四）旅游资源开发及其他旅游项目；（五）高新技术和先进技术型项目；（六）国有大中型企业的技术改造项目；（七）出口创汇型项目；（八）资源综合利用和环境保护项目；（九）本自治区鼓励兴建的其他项目。
列举事项的分项归属
-/
def check_60290c8d1d1c_9 : Rule :=
  ⟨"鼓励台湾同胞投资者投资下列行业和项目：", .candidate, ["能源、交通及其他基础设施项目", "基础产业及重要原材料工业", "种植业、林业、畜牧业、水产养殖业开发及其基础设施建设、产品精深加工等项目", "旅游资源开发及其他旅游项目", "高新技术和先进技术型项目", "国有大中型企业的技术改造项目", "出口创汇型项目", "资源综合利用和环境保护项目", "本自治区鼓励兴建的其他项目"]⟩
theorem rule_60290c8d1d1c_9 (e : Evidence) :
    confirmed check_60290c8d1d1c_9 e = true ↔ e.sameCase = true ∧ e.common check_60290c8d1d1c_9.head = .yes ∧
      (∃ s ∈ check_60290c8d1d1c_9.items, matched check_60290c8d1d1c_9 e s = true) ∧
      (requiresAll check_60290c8d1d1c_9.mode = true → ∀ s ∈ check_60290c8d1d1c_9.items, accounted check_60290c8d1d1c_9 e s = true) :=
  confirmed_iff check_60290c8d1d1c_9 e
set_option maxRecDepth 4096 in
example : tests check_60290c8d1d1c_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第十七条（节选）　城乡规划主管部门或者镇、乡人民政府组织编制的修建性详细规划经依法审定后，不得随意修改，确需修改的，依照以下程序进行：（一）城乡规划主管部门或者镇、乡人民政府持修建性详细规划修改的论证报告，向修建性详细规划的原审定机关提出申请。（二）修建性详细规划的审定机关应当采取召开听证会等形式，听取规划地段内利害关系人的意见，经综合有关意见后，作出是否同意修改的决定。
列举禁令的行为命中
-/
def check_eb01f3285929_17 : Rule :=
  ⟨"城乡规划主管部门或者镇、乡人民政府组织编制的修建性详细规划经依法审定后，不得随意修改，确需修改的，依照以下程序进行：", .prohibited, ["城乡规划主管部门或者镇、乡人民政府持修建性详细规划修改的论证报告，向修建性详细规划的原审定机关提出申请", "修建性详细规划的审定机关应当采取召开听证会等形式，听取规划地段内利害关系人的意见，经综合有关意见后，作出是否同意修改的决定"]⟩
theorem rule_eb01f3285929_17 (e : Evidence) :
    confirmed check_eb01f3285929_17 e = true ↔ e.sameCase = true ∧ e.common check_eb01f3285929_17.head = .yes ∧
      (∃ s ∈ check_eb01f3285929_17.items, matched check_eb01f3285929_17 e s = true) ∧
      (requiresAll check_eb01f3285929_17.mode = true → ∀ s ∈ check_eb01f3285929_17.items, accounted check_eb01f3285929_17 e s = true) :=
  confirmed_iff check_eb01f3285929_17 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二十九条（节选）　建设用地规划条件应当明确以下事项：（一）地块的位置、使用性质、用地范围；（二）土地使用强度，主要包括容积率、绿地率、建筑密度和建筑高度等指标；（三）绿地、市政设施与公共服务设施的配置、交通出入口方位、车辆停放车位、车库和物业服务用房等要求；（四）建筑空间环境控制要求；（五）法律、法规、规章规定的其他事项和有关规范标准的强制性内容。
逐项要求的履行记录
-/
def check_eb01f3285929_29 : Rule :=
  ⟨"建设用地规划条件应当明确以下事项：", .duty, ["地块的位置、使用性质、用地范围", "土地使用强度，主要包括容积率、绿地率、建筑密度和建筑高度等指标", "绿地、市政设施与公共服务设施的配置、交通出入口方位、车辆停放车位、车库和物业服务用房等要求", "建筑空间环境控制要求", "法律、法规、规章规定的其他事项和有关规范标准的强制性内容"]⟩
theorem rule_eb01f3285929_29 (e : Evidence) :
    confirmed check_eb01f3285929_29 e = true ↔ e.sameCase = true ∧ e.common check_eb01f3285929_29.head = .yes ∧
      (∃ s ∈ check_eb01f3285929_29.items, matched check_eb01f3285929_29 e s = true) ∧
      (requiresAll check_eb01f3285929_29.mode = true → ∀ s ∈ check_eb01f3285929_29.items, accounted check_eb01f3285929_29 e s = true) :=
  confirmed_iff check_eb01f3285929_29 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_29 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十二条（节选）　建设工程规划许可应当明确以下事项：（一）建设地块的用地范围、建设红线、建设工程性质；（二）建筑间距、退让要求；（三）建设规模、建设层数；（四）建设工程公建设施配建要求；（五）建设工程空间环境控制要求，包括建筑物体量、高度、造型、立面、色彩、正负零标高等要求；（六）市政管线工程的平面布置、竖向布置要求，管线敷设与街道树、绿化、市容景观的关系要求等；（七）市政交通工程包括地面道路（公路）工程、高架市政交通工程、地下轨道交通工程、城镇桥梁、隧道、立交桥等交通工程的规划控制要求等；（八）法律、法规、规章规定的其他要求。
逐项要求的履行记录
-/
def check_eb01f3285929_32 : Rule :=
  ⟨"建设工程规划许可应当明确以下事项：", .duty, ["建设地块的用地范围、建设红线、建设工程性质", "建筑间距、退让要求", "建设规模、建设层数", "建设工程公建设施配建要求", "建设工程空间环境控制要求，包括建筑物体量、高度、造型、立面、色彩、正负零标高等要求", "市政管线工程的平面布置、竖向布置要求，管线敷设与街道树、绿化、市容景观的关系要求等", "市政交通工程包括地面道路（公路）工程、高架市政交通工程、地下轨道交通工程、城镇桥梁、隧道、立交桥等交通工程的规划控制要求等", "法律、法规、规章规定的其他要求"]⟩
theorem rule_eb01f3285929_32 (e : Evidence) :
    confirmed check_eb01f3285929_32 e = true ↔ e.sameCase = true ∧ e.common check_eb01f3285929_32.head = .yes ∧
      (∃ s ∈ check_eb01f3285929_32.items, matched check_eb01f3285929_32 e s = true) ∧
      (requiresAll check_eb01f3285929_32.mode = true → ∀ s ∈ check_eb01f3285929_32.items, accounted check_eb01f3285929_32 e s = true) :=
  confirmed_iff check_eb01f3285929_32 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第三十九条（节选）　申请办理乡村建设规划许可证应当具备下列条件：（一）属于村民自治组织、农村集体经济组织或者村民个人使用集体土地进行乡镇企业、乡村公共设施、公益事业建设和村民住宅建设；（二）在依法批准的乡规划、村庄规划确定的建设用地范围以内，符合乡规划、村庄规划的要求；（三）确需占用农用地的，应当依法取得农用地转用审批手续；（四）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_eb01f3285929_39 : Rule :=
  ⟨"申请办理乡村建设规划许可证应当具备下列条件：", .duty, ["属于村民自治组织、农村集体经济组织或者村民个人使用集体土地进行乡镇企业、乡村公共设施、公益事业建设和村民住宅建设", "在依法批准的乡规划、村庄规划确定的建设用地范围以内，符合乡规划、村庄规划的要求", "确需占用农用地的，应当依法取得农用地转用审批手续", "法律、法规规定的其他条件"]⟩
theorem rule_eb01f3285929_39 (e : Evidence) :
    confirmed check_eb01f3285929_39 e = true ↔ e.sameCase = true ∧ e.common check_eb01f3285929_39.head = .yes ∧
      (∃ s ∈ check_eb01f3285929_39.items, matched check_eb01f3285929_39 e s = true) ∧
      (requiresAll check_eb01f3285929_39.mode = true → ∀ s ∈ check_eb01f3285929_39.items, accounted check_eb01f3285929_39 e s = true) :=
  confirmed_iff check_eb01f3285929_39 e
set_option maxRecDepth 4096 in
example : tests check_eb01f3285929_39 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
原文节选
第十六条（节选）　居民会议的职权：（一）审议居民委员会的年度工作报告，评议居民委员会成员的工作；（二）讨论决定本社区公益事业的发展规划和年度计划；（三）选举、撤换和补选居民委员会成员；（四）制定或者修改居民自治章程、居民公约；（五）讨论决定其他涉及全体居民利益的重要事项。
列举事项的分项归属
-/
def check_f322ead241b9_16 : Rule :=
  ⟨"居民会议的职权：", .candidate, ["审议居民委员会的年度工作报告，评议居民委员会成员的工作", "讨论决定本社区公益事业的发展规划和年度计划", "选举、撤换和补选居民委员会成员", "制定或者修改居民自治章程、居民公约", "讨论决定其他涉及全体居民利益的重要事项"]⟩
theorem rule_f322ead241b9_16 (e : Evidence) :
    confirmed check_f322ead241b9_16 e = true ↔ e.sameCase = true ∧ e.common check_f322ead241b9_16.head = .yes ∧
      (∃ s ∈ check_f322ead241b9_16.items, matched check_f322ead241b9_16 e s = true) ∧
      (requiresAll check_f322ead241b9_16.mode = true → ∀ s ∈ check_f322ead241b9_16.items, accounted check_f322ead241b9_16 e s = true) :=
  confirmed_iff check_f322ead241b9_16 e
set_option maxRecDepth 4096 in
example : tests check_f322ead241b9_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第五条（节选）　主要职责是:（一）组织宣传有关保障妇女权益的法律、法规、政策，监督检查有关法律、法规、政策的贯彻实施；（二）组织实施妇女发展规划以及妇女权益保障工作计划；（三）协调、督促有关部门及时查处侵害妇女权益的重大、典型、疑难案件；（四）研究涉及妇女权益的突出问题，向有关部门提出解决问题的意见和建议；（五）处理与妇女权益保障相关的其他工作。
职责清单中适用项目的记录
-/
def check_33663d30cb0a_5 : Rule :=
  ⟨"主要职责是:", .role, ["组织宣传有关保障妇女权益的法律、法规、政策，监督检查有关法律、法规、政策的贯彻实施", "组织实施妇女发展规划以及妇女权益保障工作计划", "协调、督促有关部门及时查处侵害妇女权益的重大、典型、疑难案件", "研究涉及妇女权益的突出问题，向有关部门提出解决问题的意见和建议", "处理与妇女权益保障相关的其他工作"]⟩
theorem rule_33663d30cb0a_5 (e : Evidence) :
    confirmed check_33663d30cb0a_5 e = true ↔ e.sameCase = true ∧ e.common check_33663d30cb0a_5.head = .yes ∧
      (∃ s ∈ check_33663d30cb0a_5.items, matched check_33663d30cb0a_5 e s = true) ∧
      (requiresAll check_33663d30cb0a_5.mode = true → ∀ s ∈ check_33663d30cb0a_5.items, accounted check_33663d30cb0a_5 e s = true) :=
  confirmed_iff check_33663d30cb0a_5 e
set_option maxRecDepth 4096 in
example : tests check_33663d30cb0a_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十一条（节选）　投标人不得有下列以他人名义投标的行为:(一)挂靠有资质单位并以其名义投标;(二)通过受让或者租借等方式从其他单位获取资格、资质证书投标;(三)由其他单位及其法定代表人在自己编制的投标文件上加盖印章和签字;(四)项目负责人或者主要技术人员不是本单位人员;(五)以现金或者支票形式提交的投标保证金不是从投标人基本账户转出;(六)其他以他人名义投标的行为。
列举禁令的行为命中
-/
def check_a840c81e489b_21 : Rule :=
  ⟨"投标人不得有下列以他人名义投标的行为:", .prohibited, ["挂靠有资质单位并以其名义投标", "通过受让或者租借等方式从其他单位获取资格、资质证书投标", "由其他单位及其法定代表人在自己编制的投标文件上加盖印章和签字", "项目负责人或者主要技术人员不是本单位人员", "以现金或者支票形式提交的投标保证金不是从投标人基本账户转出", "其他以他人名义投标的行为"]⟩
theorem rule_a840c81e489b_21 (e : Evidence) :
    confirmed check_a840c81e489b_21 e = true ↔ e.sameCase = true ∧ e.common check_a840c81e489b_21.head = .yes ∧
      (∃ s ∈ check_a840c81e489b_21.items, matched check_a840c81e489b_21 e s = true) ∧
      (requiresAll check_a840c81e489b_21.mode = true → ∀ s ∈ check_a840c81e489b_21.items, accounted check_a840c81e489b_21 e s = true) :=
  confirmed_iff check_a840c81e489b_21 e
set_option maxRecDepth 4096 in
example : tests check_a840c81e489b_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十二条（节选）　开标应当按照下列程序进行:(一)宣布在提交投标文件截止时间前收到的投标文件数量;(二)宣布开标纪律、开标人员名单;(三)确认投标人或者其委托人是否到场;(四)检查并确认投标文件密封是否完好;(五)开启密封完好且符合招标文件密封要求的投标文件;(六)设有标底或者最高投标限价的,宣读标底或者最高投标限价;(七)宣读投标人名称、投标报价和投标文件的其他内容;(八)制作开标过程记录。
分项程序中的适用步骤记录
-/
def check_a840c81e489b_22 : Rule :=
  ⟨"开标应当按照下列程序进行:", .procedure, ["宣布在提交投标文件截止时间前收到的投标文件数量", "宣布开标纪律、开标人员名单", "确认投标人或者其委托人是否到场", "检查并确认投标文件密封是否完好", "开启密封完好且符合招标文件密封要求的投标文件", "设有标底或者最高投标限价的,宣读标底或者最高投标限价", "宣读投标人名称、投标报价和投标文件的其他内容", "制作开标过程记录"]⟩
theorem rule_a840c81e489b_22 (e : Evidence) :
    confirmed check_a840c81e489b_22 e = true ↔ e.sameCase = true ∧ e.common check_a840c81e489b_22.head = .yes ∧
      (∃ s ∈ check_a840c81e489b_22.items, matched check_a840c81e489b_22 e s = true) ∧
      (requiresAll check_a840c81e489b_22.mode = true → ∀ s ∈ check_a840c81e489b_22.items, accounted check_a840c81e489b_22 e s = true) :=
  confirmed_iff check_a840c81e489b_22 e
set_option maxRecDepth 4096 in
example : tests check_a840c81e489b_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第二十六条（节选）　评标应当按照下列程序进行:(一)宣读评标纪律;(二)确定评标委员会主任委员;(三)依据评标标准和方法进行评审;(四)向招标人提交书面评标报告和中标候选人名单。
分项程序中的适用步骤记录
-/
def check_a840c81e489b_26 : Rule :=
  ⟨"评标应当按照下列程序进行:", .procedure, ["宣读评标纪律", "确定评标委员会主任委员", "依据评标标准和方法进行评审", "向招标人提交书面评标报告和中标候选人名单"]⟩
theorem rule_a840c81e489b_26 (e : Evidence) :
    confirmed check_a840c81e489b_26 e = true ↔ e.sameCase = true ∧ e.common check_a840c81e489b_26.head = .yes ∧
      (∃ s ∈ check_a840c81e489b_26.items, matched check_a840c81e489b_26 e s = true) ∧
      (requiresAll check_a840c81e489b_26.mode = true → ∀ s ∈ check_a840c81e489b_26.items, accounted check_a840c81e489b_26 e s = true) :=
  confirmed_iff check_a840c81e489b_26 e
set_option maxRecDepth 4096 in
example : tests check_a840c81e489b_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十三条（节选）　招标代理机构不得有下列行为:(一)与招标人、投标人串通损害国家利益、社会公共利益或者他人合法权益;(二)接受同一招标代理项目的投标代理或者投标咨询业务;(三)出租、出借资格证书;(四)擅自增加委托代理合同之外的收费项目或者提高收费标准;(五)以明示或者暗示方式授意评标委员会成员选择意向中标人或者为意向中标人加分；(六)违反法律、法规规定的其他行为。
列举禁令的行为命中
-/
def check_a840c81e489b_33 : Rule :=
  ⟨"招标代理机构不得有下列行为:", .prohibited, ["与招标人、投标人串通损害国家利益、社会公共利益或者他人合法权益", "接受同一招标代理项目的投标代理或者投标咨询业务", "出租、出借资格证书", "擅自增加委托代理合同之外的收费项目或者提高收费标准", "以明示或者暗示方式授意评标委员会成员选择意向中标人或者为意向中标人加分", "违反法律、法规规定的其他行为"]⟩
theorem rule_a840c81e489b_33 (e : Evidence) :
    confirmed check_a840c81e489b_33 e = true ↔ e.sameCase = true ∧ e.common check_a840c81e489b_33.head = .yes ∧
      (∃ s ∈ check_a840c81e489b_33.items, matched check_a840c81e489b_33 e s = true) ∧
      (requiresAll check_a840c81e489b_33.mode = true → ∀ s ∈ check_a840c81e489b_33.items, accounted check_a840c81e489b_33 e s = true) :=
  confirmed_iff check_a840c81e489b_33 e
set_option maxRecDepth 4096 in
example : tests check_a840c81e489b_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第十一条（节选）　教师资格的基本条件是：（一）遵守宪法和法律，热爱教育事业，具有良好的思想品德；（二）具备《中华人民共和国教师法》规定的相应学历或者经国家教师资格考试合格；（三）有教育教学能力；（四）能够坚持正常教育教学工作。
列举事项的分项归属
-/
def check_dc5ccb12a94a_11 : Rule :=
  ⟨"教师资格的基本条件是：", .candidate, ["遵守宪法和法律，热爱教育事业，具有良好的思想品德", "具备《中华人民共和国教师法》规定的相应学历或者经国家教师资格考试合格", "有教育教学能力", "能够坚持正常教育教学工作"]⟩
theorem rule_dc5ccb12a94a_11 (e : Evidence) :
    confirmed check_dc5ccb12a94a_11 e = true ↔ e.sameCase = true ∧ e.common check_dc5ccb12a94a_11.head = .yes ∧
      (∃ s ∈ check_dc5ccb12a94a_11.items, matched check_dc5ccb12a94a_11 e s = true) ∧
      (requiresAll check_dc5ccb12a94a_11.mode = true → ∀ s ∈ check_dc5ccb12a94a_11.items, accounted check_dc5ccb12a94a_11 e s = true) :=
  confirmed_iff check_dc5ccb12a94a_11 e
set_option maxRecDepth 4096 in
example : tests check_dc5ccb12a94a_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二十条（节选）　学校、幼儿园、托儿所以及教职员工不得对未成年人实施下列行为：（一）嘲讽、辱骂、恐吓、贬损；（二）非法披露或者使用未成年人隐私和信息；（三）以经济手段惩处违反校规校纪行为；（四）强迫或者变相强迫购买商品、教学辅助材料或者捐款捐物；（五）索要、变相索要或者收受财物；（六）强迫或者变相强迫接受有偿补习或者家教；（七）法律、法规规定的其他行为。
列举禁令的行为命中
-/
def check_8874921c0d76_20 : Rule :=
  ⟨"学校、幼儿园、托儿所以及教职员工不得对未成年人实施下列行为：", .prohibited, ["嘲讽、辱骂、恐吓、贬损", "非法披露或者使用未成年人隐私和信息", "以经济手段惩处违反校规校纪行为", "强迫或者变相强迫购买商品、教学辅助材料或者捐款捐物", "索要、变相索要或者收受财物", "强迫或者变相强迫接受有偿补习或者家教", "法律、法规规定的其他行为"]⟩
theorem rule_8874921c0d76_20 (e : Evidence) :
    confirmed check_8874921c0d76_20 e = true ↔ e.sameCase = true ∧ e.common check_8874921c0d76_20.head = .yes ∧
      (∃ s ∈ check_8874921c0d76_20.items, matched check_8874921c0d76_20 e s = true) ∧
      (requiresAll check_8874921c0d76_20.mode = true → ∀ s ∈ check_8874921c0d76_20.items, accounted check_8874921c0d76_20 e s = true) :=
  confirmed_iff check_8874921c0d76_20 e
set_option maxRecDepth 4096 in
example : tests check_8874921c0d76_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第三十一条（节选）　村务监督委员会履行下列职责：（一）对村民会议和村民代表会议决定事项的执行情况进行监督；（二）对村民委员会成员行使职权进行监督；（三）对村民委员会在村务公开方面的事项、内容、时间、程序、形式进行监督；（四）对村资金管理使用情况以及村务管理执行情况进行监督；（五）审核村财务账目；（六）向村民会议和村民代表会议报告村务公开、民主理财等情况；（七）收集、听取村民对村务公开和民主理财的意见和建议，并及时向村民委员会、村民小组反映；（八）主持开展民主评议工作。
职责清单中适用项目的记录
-/
def check_3eb5c590b56d_31 : Rule :=
  ⟨"村务监督委员会履行下列职责：", .role, ["对村民会议和村民代表会议决定事项的执行情况进行监督", "对村民委员会成员行使职权进行监督", "对村民委员会在村务公开方面的事项、内容、时间、程序、形式进行监督", "对村资金管理使用情况以及村务管理执行情况进行监督", "审核村财务账目", "向村民会议和村民代表会议报告村务公开、民主理财等情况", "收集、听取村民对村务公开和民主理财的意见和建议，并及时向村民委员会、村民小组反映", "主持开展民主评议工作"]⟩
theorem rule_3eb5c590b56d_31 (e : Evidence) :
    confirmed check_3eb5c590b56d_31 e = true ↔ e.sameCase = true ∧ e.common check_3eb5c590b56d_31.head = .yes ∧
      (∃ s ∈ check_3eb5c590b56d_31.items, matched check_3eb5c590b56d_31 e s = true) ∧
      (requiresAll check_3eb5c590b56d_31.mode = true → ∀ s ∈ check_3eb5c590b56d_31.items, accounted check_3eb5c590b56d_31 e s = true) :=
  confirmed_iff check_3eb5c590b56d_31 e
set_option maxRecDepth 4096 in
example : tests check_3eb5c590b56d_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第三条（节选）　县级以上人民政府应当履行下列职责：（一）将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划；（二）将老龄事业经费列入本级预算，并建立与老年人口增长和经济社会发展水平相适应的经费增长机制；（三）将社会福利彩票公益金本级留成的百分之六十以上用于支持发展养老服务业；（四）按照养老服务规范和标准，配置养老服务设施，建设养老服务信息网络；（五）完善社会养老服务体系，培育和发展养老服务产业；（六）支持和鼓励社会力量参与老龄事业发展。
职责清单中适用项目的记录
-/
def check_d3d3cafba063_3 : Rule :=
  ⟨"县级以上人民政府应当履行下列职责：", .role, ["将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划", "将老龄事业经费列入本级预算，并建立与老年人口增长和经济社会发展水平相适应的经费增长机制", "将社会福利彩票公益金本级留成的百分之六十以上用于支持发展养老服务业", "按照养老服务规范和标准，配置养老服务设施，建设养老服务信息网络", "完善社会养老服务体系，培育和发展养老服务产业", "支持和鼓励社会力量参与老龄事业发展"]⟩
theorem rule_d3d3cafba063_3 (e : Evidence) :
    confirmed check_d3d3cafba063_3 e = true ↔ e.sameCase = true ∧ e.common check_d3d3cafba063_3.head = .yes ∧
      (∃ s ∈ check_d3d3cafba063_3.items, matched check_d3d3cafba063_3 e s = true) ∧
      (requiresAll check_d3d3cafba063_3.mode = true → ∀ s ∈ check_d3d3cafba063_3.items, accounted check_d3d3cafba063_3 e s = true) :=
  confirmed_iff check_d3d3cafba063_3 e
set_option maxRecDepth 4096 in
example : tests check_d3d3cafba063_3 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第九条（节选）　建设工程勘察、设计发包，应当具备下列条件：（一）依法办理报建手续；（二）有满足勘察、设计要求的资料和勘察、设计说明书；（三）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_6dcfe50c32d3_9 : Rule :=
  ⟨"建设工程勘察、设计发包，应当具备下列条件：", .duty, ["依法办理报建手续", "有满足勘察、设计要求的资料和勘察、设计说明书", "法律、法规规定的其他条件"]⟩
theorem rule_6dcfe50c32d3_9 (e : Evidence) :
    confirmed check_6dcfe50c32d3_9 e = true ↔ e.sameCase = true ∧ e.common check_6dcfe50c32d3_9.head = .yes ∧
      (∃ s ∈ check_6dcfe50c32d3_9.items, matched check_6dcfe50c32d3_9 e s = true) ∧
      (requiresAll check_6dcfe50c32d3_9.mode = true → ∀ s ∈ check_6dcfe50c32d3_9.items, accounted check_6dcfe50c32d3_9 e s = true) :=
  confirmed_iff check_6dcfe50c32d3_9 e
set_option maxRecDepth 4096 in
example : tests check_6dcfe50c32d3_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第七条（节选）　申请资格证书，应当具备下列条件：（一）有与其等级相适应的注册资本；（二）有与其从事的工程勘察设计活动相适应的、具有法定执业资格的专业技术人员；（三）有从事工程勘察设计活动必需的技术装备；（四）法律、行政法规规定的其他条件。
逐项要求的履行记录
-/
def check_992dd5d68951_7 : Rule :=
  ⟨"申请资格证书，应当具备下列条件：", .duty, ["有与其等级相适应的注册资本", "有与其从事的工程勘察设计活动相适应的、具有法定执业资格的专业技术人员", "有从事工程勘察设计活动必需的技术装备", "法律、行政法规规定的其他条件"]⟩
theorem rule_992dd5d68951_7 (e : Evidence) :
    confirmed check_992dd5d68951_7 e = true ↔ e.sameCase = true ∧ e.common check_992dd5d68951_7.head = .yes ∧
      (∃ s ∈ check_992dd5d68951_7.items, matched check_992dd5d68951_7 e s = true) ∧
      (requiresAll check_992dd5d68951_7.mode = true → ∀ s ∈ check_992dd5d68951_7.items, accounted check_992dd5d68951_7 e s = true) :=
  confirmed_iff check_992dd5d68951_7 e
set_option maxRecDepth 4096 in
example : tests check_992dd5d68951_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十七条（节选）　勘察、设计文件应当符合下列要求：（一）符合有关法律、法规、规章；（二）符合工程勘察、设计技术标准和合同的规定；（三）提供的地质、测量、水文等勘察资料必须真实、准确；（四）设计的深度满足设计阶段的技术要求，施工图配套，细部节点清楚，标注说明清晰完整；（五）注册建筑师、注册结构工程师等注册执业人员应当在设计文件上签字，对设计文件负责。
逐项要求的履行记录
-/
def check_e8d6f1c2289c_17 : Rule :=
  ⟨"勘察、设计文件应当符合下列要求：", .duty, ["符合有关法律、法规、规章", "符合工程勘察、设计技术标准和合同的规定", "提供的地质、测量、水文等勘察资料必须真实、准确", "设计的深度满足设计阶段的技术要求，施工图配套，细部节点清楚，标注说明清晰完整", "注册建筑师、注册结构工程师等注册执业人员应当在设计文件上签字，对设计文件负责"]⟩
theorem rule_e8d6f1c2289c_17 (e : Evidence) :
    confirmed check_e8d6f1c2289c_17 e = true ↔ e.sameCase = true ∧ e.common check_e8d6f1c2289c_17.head = .yes ∧
      (∃ s ∈ check_e8d6f1c2289c_17.items, matched check_e8d6f1c2289c_17 e s = true) ∧
      (requiresAll check_e8d6f1c2289c_17.mode = true → ∀ s ∈ check_e8d6f1c2289c_17.items, accounted check_e8d6f1c2289c_17 e s = true) :=
  confirmed_iff check_e8d6f1c2289c_17 e
set_option maxRecDepth 4096 in
example : tests check_e8d6f1c2289c_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十五条（节选）　县级以上人民政府派出的开发区管理机构依法履行下列主要职责：（一）根据自治区、设区的市开发区总体发展规划和政策措施，编制、修改本开发区总体发展规划等规划；（二）依据国家和自治区产业政策，适应市场需求，组织编制产业发展目录，统筹产业布局，按照规定权限负责开发区内的投资建设项目的审批、审核和申报,并协调推进开发区内重大投资项目建设；（三）制定招商引资政策，健全招商引资机制，整合招商引资资源，搭建招商引资平台；（四）建立健全创新创业制度，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系；（五）受所在地县级以上人民政府委托，依法办理农用地转用和土地征收，土地出让（划拨）、收回、处置事项；（六）组织、协调落实开发区内基础设施和公共服务设施的建设和管理；（七）引导、保障开发区内的企业依法自主经营，协调解决企业发展中存在的难题；（八）发布公共信息，为开发区内企业和相关机构提供指导、咨询和服务；（九）履行所在地县级以上人民政府依法赋予的其他职责。
职责清单中适用项目的记录
-/
def check_be749c895b3d_25 : Rule :=
  ⟨"县级以上人民政府派出的开发区管理机构依法履行下列主要职责：", .role, ["根据自治区、设区的市开发区总体发展规划和政策措施，编制、修改本开发区总体发展规划等规划", "依据国家和自治区产业政策，适应市场需求，组织编制产业发展目录，统筹产业布局，按照规定权限负责开发区内的投资建设项目的审批、审核和申报,并协调推进开发区内重大投资项目建设", "制定招商引资政策，健全招商引资机制，整合招商引资资源，搭建招商引资平台", "建立健全创新创业制度，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系", "受所在地县级以上人民政府委托，依法办理农用地转用和土地征收，土地出让（划拨）、收回、处置事项", "组织、协调落实开发区内基础设施和公共服务设施的建设和管理", "引导、保障开发区内的企业依法自主经营，协调解决企业发展中存在的难题", "发布公共信息，为开发区内企业和相关机构提供指导、咨询和服务", "履行所在地县级以上人民政府依法赋予的其他职责"]⟩
theorem rule_be749c895b3d_25 (e : Evidence) :
    confirmed check_be749c895b3d_25 e = true ↔ e.sameCase = true ∧ e.common check_be749c895b3d_25.head = .yes ∧
      (∃ s ∈ check_be749c895b3d_25.items, matched check_be749c895b3d_25 e s = true) ∧
      (requiresAll check_be749c895b3d_25.mode = true → ∀ s ∈ check_be749c895b3d_25.items, accounted check_be749c895b3d_25 e s = true) :=
  confirmed_iff check_be749c895b3d_25 e
set_option maxRecDepth 4096 in
example : tests check_be749c895b3d_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十三条（节选）　志愿者享有下列权利：（一）自愿选择参加志愿服务活动，拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务；（二）获得所参加志愿服务活动真实、准确、完整的信息；（三）获得所参加志愿服务活动相关的专业知识和技能培训，以及必要的条件和保障；（四）要求志愿服务组织帮助解决在志愿服务中遇到的困难；（五）对志愿服务活动提出意见和建议；（六）无偿获得本人的志愿服务记录证明；（七）在自身有志愿服务需求时，优先获得志愿服务组织和其他志愿者提供的志愿服务；（八）未经志愿者本人同意，其个人信息不得被公开或者泄露；（九）自愿取消注册志愿者身份，自愿退出志愿服务组织；（十）法律、法规以及志愿服务组织章程规定的其他权利。
列举事项的分项归属
-/
def check_36cb7aec25a5_13 : Rule :=
  ⟨"志愿者享有下列权利：", .candidate, ["自愿选择参加志愿服务活动，拒绝提供违背自身意愿、超出自身能力或者约定范围的志愿服务", "获得所参加志愿服务活动真实、准确、完整的信息", "获得所参加志愿服务活动相关的专业知识和技能培训，以及必要的条件和保障", "要求志愿服务组织帮助解决在志愿服务中遇到的困难", "对志愿服务活动提出意见和建议", "无偿获得本人的志愿服务记录证明", "在自身有志愿服务需求时，优先获得志愿服务组织和其他志愿者提供的志愿服务", "未经志愿者本人同意，其个人信息不得被公开或者泄露", "自愿取消注册志愿者身份，自愿退出志愿服务组织", "法律、法规以及志愿服务组织章程规定的其他权利"]⟩
theorem rule_36cb7aec25a5_13 (e : Evidence) :
    confirmed check_36cb7aec25a5_13 e = true ↔ e.sameCase = true ∧ e.common check_36cb7aec25a5_13.head = .yes ∧
      (∃ s ∈ check_36cb7aec25a5_13.items, matched check_36cb7aec25a5_13 e s = true) ∧
      (requiresAll check_36cb7aec25a5_13.mode = true → ∀ s ∈ check_36cb7aec25a5_13.items, accounted check_36cb7aec25a5_13 e s = true) :=
  confirmed_iff check_36cb7aec25a5_13 e
set_option maxRecDepth 4096 in
example : tests check_36cb7aec25a5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十七条（节选）　志愿服务协议应当包括以下内容：（一）志愿服务的内容、方式、时间、地点、工作条件；（二）双方的权利、义务；（三）风险以及安全保障措施；（四）协议的变更和解除；（五）法律责任及争议解决办法；（六）需要明确的其他事项。
逐项要求的履行记录
-/
def check_36cb7aec25a5_27 : Rule :=
  ⟨"志愿服务协议应当包括以下内容：", .duty, ["志愿服务的内容、方式、时间、地点、工作条件", "双方的权利、义务", "风险以及安全保障措施", "协议的变更和解除", "法律责任及争议解决办法", "需要明确的其他事项"]⟩
theorem rule_36cb7aec25a5_27 (e : Evidence) :
    confirmed check_36cb7aec25a5_27 e = true ↔ e.sameCase = true ∧ e.common check_36cb7aec25a5_27.head = .yes ∧
      (∃ s ∈ check_36cb7aec25a5_27.items, matched check_36cb7aec25a5_27 e s = true) ∧
      (requiresAll check_36cb7aec25a5_27.mode = true → ∀ s ∈ check_36cb7aec25a5_27.items, accounted check_36cb7aec25a5_27 e s = true) :=
  confirmed_iff check_36cb7aec25a5_27 e
set_option maxRecDepth 4096 in
example : tests check_36cb7aec25a5_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十二条（节选）　扶贫开发资金包括：（一）财政专项扶贫资金；（二）行业部门用于扶贫的涉农资金；（三）定点扶贫和对口帮扶资金；（四）用于扶贫的专项债券；（五）扶贫信贷资金；（六）社会捐赠扶贫开发资金和物资；（七）其他用于扶贫开发的资金。
列举事项的分项归属
-/
def check_cc06983fe49c_42 : Rule :=
  ⟨"扶贫开发资金包括：", .candidate, ["财政专项扶贫资金", "行业部门用于扶贫的涉农资金", "定点扶贫和对口帮扶资金", "用于扶贫的专项债券", "扶贫信贷资金", "社会捐赠扶贫开发资金和物资", "其他用于扶贫开发的资金"]⟩
theorem rule_cc06983fe49c_42 (e : Evidence) :
    confirmed check_cc06983fe49c_42 e = true ↔ e.sameCase = true ∧ e.common check_cc06983fe49c_42.head = .yes ∧
      (∃ s ∈ check_cc06983fe49c_42.items, matched check_cc06983fe49c_42 e s = true) ∧
      (requiresAll check_cc06983fe49c_42.mode = true → ∀ s ∈ check_cc06983fe49c_42.items, accounted check_cc06983fe49c_42 e s = true) :=
  confirmed_iff check_cc06983fe49c_42 e
set_option maxRecDepth 4096 in
example : tests check_cc06983fe49c_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第五条（节选）　县级以上人民政府科学技术行政主管部门是技术市场管理机关，在同级人民政府的领导下，主管本行政区域的技术市场管理工作，其主要职责是：（一）宣传、贯彻执行有关技术市场的法律、法规和政策；（二）会同有关部门对技术合同进行认定登记和管理；（三）负责技术市场统计工作；（四）组织、协调和管理技术贸易活动；（五）组织、考核技术市场经营、管理人员；（六）对在技术市场工作中作出贡献的单位和个人进行表彰、奖励，单独查处或者会同有关部门查处技术贸易违法行为；（七）协助有关部门对科技无形资产评估工作进行管理和监督；（八）技术市场的其他管理工作。
职责清单中适用项目的记录
-/
def check_c787f8783220_5 : Rule :=
  ⟨"县级以上人民政府科学技术行政主管部门是技术市场管理机关，在同级人民政府的领导下，主管本行政区域的技术市场管理工作，其主要职责是：", .role, ["宣传、贯彻执行有关技术市场的法律、法规和政策", "会同有关部门对技术合同进行认定登记和管理", "负责技术市场统计工作", "组织、协调和管理技术贸易活动", "组织、考核技术市场经营、管理人员", "对在技术市场工作中作出贡献的单位和个人进行表彰、奖励，单独查处或者会同有关部门查处技术贸易违法行为", "协助有关部门对科技无形资产评估工作进行管理和监督", "技术市场的其他管理工作"]⟩
theorem rule_c787f8783220_5 (e : Evidence) :
    confirmed check_c787f8783220_5 e = true ↔ e.sameCase = true ∧ e.common check_c787f8783220_5.head = .yes ∧
      (∃ s ∈ check_c787f8783220_5.items, matched check_c787f8783220_5 e s = true) ∧
      (requiresAll check_c787f8783220_5.mode = true → ∀ s ∈ check_c787f8783220_5.items, accounted check_c787f8783220_5 e s = true) :=
  confirmed_iff check_c787f8783220_5 e
set_option maxRecDepth 4096 in
example : tests check_c787f8783220_5 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十一条（节选）　公民、法人和其他组织在技术贸易活动中不得交易或者实施以下技术：（一）国家明令禁止推广、违反国家产业政策和技术政策的技术；（二）虚假技术和虚假技术信息；（三）职工转让其所在单位的职务技术成果，或者单位转让职工的非职务技术成果；（四）剽窃、篡改、假冒或者以其他方式侵害他人的技术或者技术成果。
列举禁令的行为命中
-/
def check_c787f8783220_11 : Rule :=
  ⟨"公民、法人和其他组织在技术贸易活动中不得交易或者实施以下技术：", .prohibited, ["国家明令禁止推广、违反国家产业政策和技术政策的技术", "虚假技术和虚假技术信息", "职工转让其所在单位的职务技术成果，或者单位转让职工的非职务技术成果", "剽窃、篡改、假冒或者以其他方式侵害他人的技术或者技术成果"]⟩
theorem rule_c787f8783220_11 (e : Evidence) :
    confirmed check_c787f8783220_11 e = true ↔ e.sameCase = true ∧ e.common check_c787f8783220_11.head = .yes ∧
      (∃ s ∈ check_c787f8783220_11.items, matched check_c787f8783220_11 e s = true) ∧
      (requiresAll check_c787f8783220_11.mode = true → ∀ s ∈ check_c787f8783220_11.items, accounted check_c787f8783220_11 e s = true) :=
  confirmed_iff check_c787f8783220_11 e
set_option maxRecDepth 4096 in
example : tests check_c787f8783220_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十六条（节选）　对具备下列条件之一的单位或者个人，各级人民政府或者有关主管部门应当给予表彰和奖励：（一）积极开展技术贸易活动，经济效益或者社会效益显著的；（二）在技术市场管理工作中，成绩显著的；（三）组织协调本地区、本部门的技术人才交流与技术商品流通，取得显著效益的；（四）积极开展技术市场理论研究和有关技术市场协调发展的软科学项目研究，卓有成效的。
择一事由的触发
-/
def check_c787f8783220_36 : Rule :=
  ⟨"对具备下列条件之一的单位或者个人，各级人民政府或者有关主管部门应当给予表彰和奖励：", .reason, ["积极开展技术贸易活动，经济效益或者社会效益显著的", "在技术市场管理工作中，成绩显著的", "组织协调本地区、本部门的技术人才交流与技术商品流通，取得显著效益的", "积极开展技术市场理论研究和有关技术市场协调发展的软科学项目研究，卓有成效的"]⟩
theorem rule_c787f8783220_36 (e : Evidence) :
    confirmed check_c787f8783220_36 e = true ↔ e.sameCase = true ∧ e.common check_c787f8783220_36.head = .yes ∧
      (∃ s ∈ check_c787f8783220_36.items, matched check_c787f8783220_36 e s = true) ∧
      (requiresAll check_c787f8783220_36.mode = true → ∀ s ∈ check_c787f8783220_36.items, accounted check_c787f8783220_36 e s = true) :=
  confirmed_iff check_c787f8783220_36 e
set_option maxRecDepth 4096 in
example : tests check_c787f8783220_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第八条（节选）　政府非税收入执收单位应当履行下列职责：（一）公示政府非税收入项目、范围、标准、对象、期限和依据；（二）依法执收，不得多收、不收或者擅自减收、免收、缓收；（三）开具政府非税收入票据；（四）按规定将所收款项全额缴入国库或者财政部门开设的政府非税收入财政专户；（五）编制政府非税收入年度计划并报送财政部门；（六）按规定向财政部门编报政府非税收入情况；（七）其他职责。
职责清单中适用项目的记录
-/
def check_875437753adb_8 : Rule :=
  ⟨"政府非税收入执收单位应当履行下列职责：", .role, ["公示政府非税收入项目、范围、标准、对象、期限和依据", "依法执收，不得多收、不收或者擅自减收、免收、缓收", "开具政府非税收入票据", "按规定将所收款项全额缴入国库或者财政部门开设的政府非税收入财政专户", "编制政府非税收入年度计划并报送财政部门", "按规定向财政部门编报政府非税收入情况", "其他职责"]⟩
theorem rule_875437753adb_8 (e : Evidence) :
    confirmed check_875437753adb_8 e = true ↔ e.sameCase = true ∧ e.common check_875437753adb_8.head = .yes ∧
      (∃ s ∈ check_875437753adb_8.items, matched check_875437753adb_8 e s = true) ∧
      (requiresAll check_875437753adb_8.mode = true → ∀ s ∈ check_875437753adb_8.items, accounted check_875437753adb_8 e s = true) :=
  confirmed_iff check_875437753adb_8 e
set_option maxRecDepth 4096 in
example : tests check_875437753adb_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十九条（节选）　执收单位不得有下列行为：（一）转借、串用、代开、买卖或者擅自销毁政府非税收入票据；（二）伪造或者使用伪造的政府非税收入票据；（三）伪造或者使用伪造的政府非税收入票据印（监）制章。
列举禁令的行为命中
-/
def check_875437753adb_19 : Rule :=
  ⟨"执收单位不得有下列行为：", .prohibited, ["转借、串用、代开、买卖或者擅自销毁政府非税收入票据", "伪造或者使用伪造的政府非税收入票据", "伪造或者使用伪造的政府非税收入票据印（监）制章"]⟩
theorem rule_875437753adb_19 (e : Evidence) :
    confirmed check_875437753adb_19 e = true ↔ e.sameCase = true ∧ e.common check_875437753adb_19.head = .yes ∧
      (∃ s ∈ check_875437753adb_19.items, matched check_875437753adb_19 e s = true) ∧
      (requiresAll check_875437753adb_19.mode = true → ∀ s ∈ check_875437753adb_19.items, accounted check_875437753adb_19 e s = true) :=
  confirmed_iff check_875437753adb_19 e
set_option maxRecDepth 4096 in
example : tests check_875437753adb_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十八条（节选）　下列不文明行为列入重点治理清单:（一）随地吐痰、便溺，乱扔垃圾；（二）在公共场所争吵谩骂、大声喧哗；（三）在禁止吸烟的场所吸烟；（四）超过噪声标准使用喇叭音响、餐饮场所午间夜间猜码划拳、夜间违法施工造成噪声扰民；（五）随意张贴、喷涂广告；（六）在旅游景区景点乱刻乱画；（七）违法摆摊设点、占道经营；（八）商品销售或者提供服务有以次充好、缺斤少两等欺诈行为；（九）在城市违法携带犬只户外活动；（十）行人、非机动车通过路口或者横过道路不按照规定通行，驾驶机动车、非机动车不按照规定避让行人。
列举事项的分项归属
-/
def check_641e3d33b94c_48 : Rule :=
  ⟨"下列不文明行为列入重点治理清单:", .candidate, ["随地吐痰、便溺，乱扔垃圾", "在公共场所争吵谩骂、大声喧哗", "在禁止吸烟的场所吸烟", "超过噪声标准使用喇叭音响、餐饮场所午间夜间猜码划拳、夜间违法施工造成噪声扰民", "随意张贴、喷涂广告", "在旅游景区景点乱刻乱画", "违法摆摊设点、占道经营", "商品销售或者提供服务有以次充好、缺斤少两等欺诈行为", "在城市违法携带犬只户外活动", "行人、非机动车通过路口或者横过道路不按照规定通行，驾驶机动车、非机动车不按照规定避让行人"]⟩
theorem rule_641e3d33b94c_48 (e : Evidence) :
    confirmed check_641e3d33b94c_48 e = true ↔ e.sameCase = true ∧ e.common check_641e3d33b94c_48.head = .yes ∧
      (∃ s ∈ check_641e3d33b94c_48.items, matched check_641e3d33b94c_48 e s = true) ∧
      (requiresAll check_641e3d33b94c_48.mode = true → ∀ s ∈ check_641e3d33b94c_48.items, accounted check_641e3d33b94c_48 e s = true) :=
  confirmed_iff check_641e3d33b94c_48 e
set_option maxRecDepth 4096 in
example : tests check_641e3d33b94c_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十六条（节选）　申请取得无居民海岛使用权的，应当向无居民海岛所在地设区的市、县级人民政府海洋主管部门提交下列材料：（一）无居民海岛使用申请书；（二）无居民海岛使用位置坐标图；（三）无居民海岛使用具体方案；（四）无居民海岛使用项目论证报告；（五）相关资信证明材料；（六）法律、法规规定的其他材料。
逐项要求的履行记录
-/
def check_33235bf33820_16 : Rule :=
  ⟨"申请取得无居民海岛使用权的，应当向无居民海岛所在地设区的市、县级人民政府海洋主管部门提交下列材料：", .duty, ["无居民海岛使用申请书", "无居民海岛使用位置坐标图", "无居民海岛使用具体方案", "无居民海岛使用项目论证报告", "相关资信证明材料", "法律、法规规定的其他材料"]⟩
theorem rule_33235bf33820_16 (e : Evidence) :
    confirmed check_33235bf33820_16 e = true ↔ e.sameCase = true ∧ e.common check_33235bf33820_16.head = .yes ∧
      (∃ s ∈ check_33235bf33820_16.items, matched check_33235bf33820_16 e s = true) ∧
      (requiresAll check_33235bf33820_16.mode = true → ∀ s ∈ check_33235bf33820_16.items, accounted check_33235bf33820_16 e s = true) :=
  confirmed_iff check_33235bf33820_16 e
set_option maxRecDepth 4096 in
example : tests check_33235bf33820_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十二条（节选）　无居民海岛使用权出让方案应当包括下列内容：（一）无居民海岛的位置、面积、现状、使用年限和用途；（二）建设内容、建设规模、建筑总面积、建筑物高度、容积率、绿地率和使用无居民海岛自然岸线长度等指标要求；（三）基础配套设施情况；（四）环境保护要求和需要采取的保护措施；（五）环境容量要求；（六）使用主体资格要求；（七）具体项目和使用进度要求；（八）自治区人民政府规定的其他要求。
逐项要求的履行记录
-/
def check_33235bf33820_22 : Rule :=
  ⟨"无居民海岛使用权出让方案应当包括下列内容：", .duty, ["无居民海岛的位置、面积、现状、使用年限和用途", "建设内容、建设规模、建筑总面积、建筑物高度、容积率、绿地率和使用无居民海岛自然岸线长度等指标要求", "基础配套设施情况", "环境保护要求和需要采取的保护措施", "环境容量要求", "使用主体资格要求", "具体项目和使用进度要求", "自治区人民政府规定的其他要求"]⟩
theorem rule_33235bf33820_22 (e : Evidence) :
    confirmed check_33235bf33820_22 e = true ↔ e.sameCase = true ∧ e.common check_33235bf33820_22.head = .yes ∧
      (∃ s ∈ check_33235bf33820_22.items, matched check_33235bf33820_22 e s = true) ∧
      (requiresAll check_33235bf33820_22.mode = true → ∀ s ∈ check_33235bf33820_22.items, accounted check_33235bf33820_22 e s = true) :=
  confirmed_iff check_33235bf33820_22 e
set_option maxRecDepth 4096 in
example : tests check_33235bf33820_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第七条（节选）　选举工作指导机构的主要职责是：（一）宣传有关法律、法规；（二）制定选举工作计划和方案；（三）指导和监督选举工作；（四）培训选举工作人员；（五）受理有关村民委员会选举的申诉、检举或者控告；（六）指导、协助村民委员会完成工作移交；（七）建立选举工作档案；（八）总结和组织交流选举工作经验；（九）办理选举工作中的其他事务。
职责清单中适用项目的记录
-/
def check_94fa0fd9c1e6_7 : Rule :=
  ⟨"选举工作指导机构的主要职责是：", .role, ["宣传有关法律、法规", "制定选举工作计划和方案", "指导和监督选举工作", "培训选举工作人员", "受理有关村民委员会选举的申诉、检举或者控告", "指导、协助村民委员会完成工作移交", "建立选举工作档案", "总结和组织交流选举工作经验", "办理选举工作中的其他事务"]⟩
theorem rule_94fa0fd9c1e6_7 (e : Evidence) :
    confirmed check_94fa0fd9c1e6_7 e = true ↔ e.sameCase = true ∧ e.common check_94fa0fd9c1e6_7.head = .yes ∧
      (∃ s ∈ check_94fa0fd9c1e6_7.items, matched check_94fa0fd9c1e6_7 e s = true) ∧
      (requiresAll check_94fa0fd9c1e6_7.mode = true → ∀ s ∈ check_94fa0fd9c1e6_7.items, accounted check_94fa0fd9c1e6_7 e s = true) :=
  confirmed_iff check_94fa0fd9c1e6_7 e
set_option maxRecDepth 4096 in
example : tests check_94fa0fd9c1e6_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
