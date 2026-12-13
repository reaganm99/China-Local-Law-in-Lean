import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第十三条（节选）　企业事业单位和其他社会组织按照本单位继续教育计划，可以通过下列形式安排本单位专业技术人员参加继续教育：（一）参加进修班、培训班或者研修班；（二）到教学、科研、生产单位进修；（三）参加国内外学术会议和学术讲座；（四）出国（出境）进修、考察、培训；（五）单位组织的学习和有考核的自学；（六）接受现代远程教育；（七）其他形式的继续教育。
按项核对可选方式
-/
def check_f57fb986f099_13 : Rule :=
  ⟨"企业事业单位和其他社会组织按照本单位继续教育计划，可以通过下列形式安排本单位专业技术人员参加继续教育：", .option, ["参加进修班、培训班或者研修班", "到教学、科研、生产单位进修", "参加国内外学术会议和学术讲座", "出国（出境）进修、考察、培训", "单位组织的学习和有考核的自学", "接受现代远程教育", "其他形式的继续教育"]⟩
theorem rule_f57fb986f099_13 (i : Nat) (e : Evidence) :
    review check_f57fb986f099_13 i e = positive check_f57fb986f099_13.mode ↔
    e.scope check_f57fb986f099_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f57fb986f099_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f57fb986f099_13 i e
example : tests check_f57fb986f099_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第九条（节选）　为履行职责需要，省产研院享有下列权利：（一）自主确定产业技术研究、科技成果转化方向和项目；（二）按照规定自主决定机构设置、岗位设置、人员聘用；（三）自主实施绩效考核、薪酬分配、收益分配；（四）行使省产研院公司出资人权益；（五）按照规定自主管理和使用省产研院专项经费以及投资收益等财政性资金；（六）按照规定自主决定和使用服务收入等非财政性资金；（七）获得社会捐赠和资助；（八）法律、法规规定和省人民政府赋予的其他权利。
按项核对权利行使
-/
def check_ac22b8742974_9 : Rule :=
  ⟨"为履行职责需要，省产研院享有下列权利：", .right, ["自主确定产业技术研究、科技成果转化方向和项目", "按照规定自主决定机构设置、岗位设置、人员聘用", "自主实施绩效考核、薪酬分配、收益分配", "行使省产研院公司出资人权益", "按照规定自主管理和使用省产研院专项经费以及投资收益等财政性资金", "按照规定自主决定和使用服务收入等非财政性资金", "获得社会捐赠和资助", "法律、法规规定和省人民政府赋予的其他权利"]⟩
theorem rule_ac22b8742974_9 (i : Nat) (e : Evidence) :
    review check_ac22b8742974_9 i e = positive check_ac22b8742974_9.mode ↔
    e.scope check_ac22b8742974_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac22b8742974_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac22b8742974_9 i e
example : tests check_ac22b8742974_9 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第三条（节选）　代表可以就下列事项提出议案：（一）保证宪法、法律、行政法规、省地方性法规和全国人民代表大会及其常务委员会决议、决定在本省范围内遵守和执行的事项；（二）制定、修改、废止省地方性法规，改变、撤销省、设区的市地方性法规的事项；（三）应当由省人民代表大会作出决议、决定的重大事项；（四）省人民代表大会对省人民代表大会常务委员会、省人民政府、省监察委员会、省高级人民法院和省人民检察院工作实施监督的事项；（五）宪法、法律规定的属于省人民代表大会职权范围内的其他事项。
按项核对可选方式
-/
def check_c1245f747905_3 : Rule :=
  ⟨"代表可以就下列事项提出议案：", .option, ["保证宪法、法律、行政法规、省地方性法规和全国人民代表大会及其常务委员会决议、决定在本省范围内遵守和执行的事项", "制定、修改、废止省地方性法规，改变、撤销省、设区的市地方性法规的事项", "应当由省人民代表大会作出决议、决定的重大事项", "省人民代表大会对省人民代表大会常务委员会、省人民政府、省监察委员会、省高级人民法院和省人民检察院工作实施监督的事项", "宪法、法律规定的属于省人民代表大会职权范围内的其他事项"]⟩
theorem rule_c1245f747905_3 (i : Nat) (e : Evidence) :
    review check_c1245f747905_3 i e = positive check_c1245f747905_3.mode ↔
    e.scope check_c1245f747905_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1245f747905_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1245f747905_3 i e
example : tests check_c1245f747905_3 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十七条（节选）　审议或者研究意见可以提出下列处理建议：（一）将代表议案列入下次省人民代表大会会议议程；（二）将代表议案涉及事项列入省人民代表大会常务委员会的会议议程或者相关工作规划、计划，或者作为常务委员会工作参考；（三）将代表议案涉及事项交有关机关、组织办理或者作为工作参考。
按项核对可选方式
-/
def check_c1245f747905_17 : Rule :=
  ⟨"审议或者研究意见可以提出下列处理建议：", .option, ["将代表议案列入下次省人民代表大会会议议程", "将代表议案涉及事项列入省人民代表大会常务委员会的会议议程或者相关工作规划、计划，或者作为常务委员会工作参考", "将代表议案涉及事项交有关机关、组织办理或者作为工作参考"]⟩
theorem rule_c1245f747905_17 (i : Nat) (e : Evidence) :
    review check_c1245f747905_17 i e = positive check_c1245f747905_17.mode ↔
    e.scope check_c1245f747905_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1245f747905_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1245f747905_17 i e
example : tests check_c1245f747905_17 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第八条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员范围；（四）其他准备事项。
按项核对列明工作
-/
def check_294b2a91c307_8 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员范围", "其他准备事项"]⟩
theorem rule_294b2a91c307_8 (i : Nat) (e : Evidence) :
    review check_294b2a91c307_8 i e = positive check_294b2a91c307_8.mode ↔
    e.scope check_294b2a91c307_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_294b2a91c307_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_294b2a91c307_8 i e
example : tests check_294b2a91c307_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十六条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会各次全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_294b2a91c307_16 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会各次全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_294b2a91c307_16 (i : Nat) (e : Evidence) :
    review check_294b2a91c307_16 i e = positive check_294b2a91c307_16.mode ↔
    e.scope check_294b2a91c307_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_294b2a91c307_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_294b2a91c307_16 i e
example : tests check_294b2a91c307_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第二十一条（节选）　企业应当向职工公开下列内容，接受职工民主监督：（一）企业章程和有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度；（二）除商业秘密外的企业发展规划和生产经营情况；（三）平等协商和签订、履行集体合同情况；（四）用工管理和签订、履行劳动合同情况；（五）缴纳职工社会保险、住房公积金、补充保险、企业年金情况；（六）劳动安全卫生以及女职工权益保护情况；（七）职工奖惩情况和裁员方案；（八）法律法规和企业章程规定的其他事项。
按项核对办理要求
-/
def check_ae37a3ab3520_21 : Rule :=
  ⟨"企业应当向职工公开下列内容，接受职工民主监督：", .duty, ["企业章程和有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度", "除商业秘密外的企业发展规划和生产经营情况", "平等协商和签订、履行集体合同情况", "用工管理和签订、履行劳动合同情况", "缴纳职工社会保险、住房公积金、补充保险、企业年金情况", "劳动安全卫生以及女职工权益保护情况", "职工奖惩情况和裁员方案", "法律法规和企业章程规定的其他事项"]⟩
theorem rule_ae37a3ab3520_21 (i : Nat) (e : Evidence) :
    review check_ae37a3ab3520_21 i e = positive check_ae37a3ab3520_21.mode ↔
    e.scope check_ae37a3ab3520_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae37a3ab3520_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae37a3ab3520_21 i e
example : tests check_ae37a3ab3520_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第二十二条（节选）　企业可以通过下列形式公开企业事务：（一）召开职工代表大会；（二）职工董事、职工监事参加董事会、监事会；（三）设立企业事务公开栏和企业网站、企业报刊、板报；（四）召开企业情况发布会；（五）法律法规和企业章程规定的其他形式。
按项核对可选方式
-/
def check_ae37a3ab3520_22 : Rule :=
  ⟨"企业可以通过下列形式公开企业事务：", .option, ["召开职工代表大会", "职工董事、职工监事参加董事会、监事会", "设立企业事务公开栏和企业网站、企业报刊、板报", "召开企业情况发布会", "法律法规和企业章程规定的其他形式"]⟩
theorem rule_ae37a3ab3520_22 (i : Nat) (e : Evidence) :
    review check_ae37a3ab3520_22 i e = positive check_ae37a3ab3520_22.mode ↔
    e.scope check_ae37a3ab3520_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae37a3ab3520_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae37a3ab3520_22 i e
example : tests check_ae37a3ab3520_22 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十五条（节选）　研究开发机构、高等学校等单位将职务科技成果的所有权部分赋予科技成果完成人的，可以采取下列途径进行科技成果转化：（一）单位与成果完成人共同实施转化，按照约定获得转化收益；（二）单位将留存所有权以技术转让等方式让渡给成果完成人，成果完成人自主实施转化，单位与成果完成人按照约定获得转化收益；（三）其他协商确定的方式。
按项核对可选方式
-/
def check_dffa907e08c8_15 : Rule :=
  ⟨"研究开发机构、高等学校等单位将职务科技成果的所有权部分赋予科技成果完成人的，可以采取下列途径进行科技成果转化：", .option, ["单位与成果完成人共同实施转化，按照约定获得转化收益", "单位将留存所有权以技术转让等方式让渡给成果完成人，成果完成人自主实施转化，单位与成果完成人按照约定获得转化收益", "其他协商确定的方式"]⟩
theorem rule_dffa907e08c8_15 (i : Nat) (e : Evidence) :
    review check_dffa907e08c8_15 i e = positive check_dffa907e08c8_15.mode ↔
    e.scope check_dffa907e08c8_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dffa907e08c8_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dffa907e08c8_15 i e
example : tests check_dffa907e08c8_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十三条（节选）　省人民政府设立的省级公共图书馆发挥本省地方文献收藏中心、联合编目中心、古籍保护中心和图书馆协调与协作中心等方面的作用，开展下列工作：（一）协助拟定和推动实施本省公共图书馆业务标准、服务规范，提供业务指导和培训；（二）推动文献信息共建共享；（三）组织公共图书馆文献编目，指导地方文献信息建设；（四）指导公共图书馆总分馆体系建设；（五）统筹古籍、革命文献和其他历史文献保护、开发和利用工作；（六）促进学术研究和国际交流；（七）服务立法和决策。
按项核对列明工作
-/
def check_4e288de2f90d_13 : Rule :=
  ⟨"省人民政府设立的省级公共图书馆发挥本省地方文献收藏中心、联合编目中心、古籍保护中心和图书馆协调与协作中心等方面的作用，开展下列工作：", .task, ["协助拟定和推动实施本省公共图书馆业务标准、服务规范，提供业务指导和培训", "推动文献信息共建共享", "组织公共图书馆文献编目，指导地方文献信息建设", "指导公共图书馆总分馆体系建设", "统筹古籍、革命文献和其他历史文献保护、开发和利用工作", "促进学术研究和国际交流", "服务立法和决策"]⟩
theorem rule_4e288de2f90d_13 (i : Nat) (e : Evidence) :
    review check_4e288de2f90d_13 i e = positive check_4e288de2f90d_13.mode ↔
    e.scope check_4e288de2f90d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4e288de2f90d_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4e288de2f90d_13 i e
example : tests check_4e288de2f90d_13 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第十六条（节选）　由开发县人民政府、乡（镇）人民政府申报的农业综合开发项目竣工验收合格后，应当按照下列规定明确管护主体，及时办理移交手续：（一）村内工程由村民委员会或者村集体经济组织确定管护主体；（二）跨村工程由乡（镇）人民政府确定管护主体；（三）跨乡（镇）工程由开发县人民政府确定管护主体。
按项核对办理要求
-/
def check_10687ce7411d_16 : Rule :=
  ⟨"由开发县人民政府、乡（镇）人民政府申报的农业综合开发项目竣工验收合格后，应当按照下列规定明确管护主体，及时办理移交手续：", .duty, ["村内工程由村民委员会或者村集体经济组织确定管护主体", "跨村工程由乡（镇）人民政府确定管护主体", "跨乡（镇）工程由开发县人民政府确定管护主体"]⟩
theorem rule_10687ce7411d_16 (i : Nat) (e : Evidence) :
    review check_10687ce7411d_16 i e = positive check_10687ce7411d_16.mode ↔
    e.scope check_10687ce7411d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_10687ce7411d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_10687ce7411d_16 i e
example : tests check_10687ce7411d_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十一条（节选）　农村集体经济组织内的下列事项，应当提交成员（代表）大会讨论决定:（一）修改章程；（二）农村集体经济组织的合并、分立、解散；（三）农村集体经济组织股份合作制改革方案、土地承包方案、农村集体经济组织成员确认方案；（四）集体土地征收或者征用补偿费等资金的分配方案、留用地使用方案；（五）经济发展规划、生产经营计划、基本建设投资计划、年度财务预决算、收益分配方案；（六）较大数额的资金使用、出借、举债或者担保；（七）较大数额的债权债务核销；（八）重大的集体资产产权变更；（九）章程规定的其他事项。
按项核对办理要求
-/
def check_59d375b99fa9_11 : Rule :=
  ⟨"农村集体经济组织内的下列事项，应当提交成员（代表）大会讨论决定:", .duty, ["修改章程", "农村集体经济组织的合并、分立、解散", "农村集体经济组织股份合作制改革方案、土地承包方案、农村集体经济组织成员确认方案", "集体土地征收或者征用补偿费等资金的分配方案、留用地使用方案", "经济发展规划、生产经营计划、基本建设投资计划、年度财务预决算、收益分配方案", "较大数额的资金使用、出借、举债或者担保", "较大数额的债权债务核销", "重大的集体资产产权变更", "章程规定的其他事项"]⟩
theorem rule_59d375b99fa9_11 (i : Nat) (e : Evidence) :
    review check_59d375b99fa9_11 i e = positive check_59d375b99fa9_11.mode ↔
    e.scope check_59d375b99fa9_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59d375b99fa9_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_59d375b99fa9_11 i e
example : tests check_59d375b99fa9_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第二十四条（节选）　下列事项应当由省人民代表大会制定地方性法规：（一）本省特别重大事项；（二）省人民代表大会及其常务委员会立法制度；（三）省人民代表大会议事规则；（四）省人民代表大会、常务委员会和专门委员会具体职责；（五）法律规定由省人民代表大会制定地方性法规的；（六）省人民代表大会认为应当由其制定地方性法规的。
按项核对地方立法事项
-/
def check_b6c8d2f959a6_24 : Rule :=
  ⟨"下列事项应当由省人民代表大会制定地方性法规：", .legislation, ["本省特别重大事项", "省人民代表大会及其常务委员会立法制度", "省人民代表大会议事规则", "省人民代表大会、常务委员会和专门委员会具体职责", "法律规定由省人民代表大会制定地方性法规的", "省人民代表大会认为应当由其制定地方性法规的"]⟩
theorem rule_b6c8d2f959a6_24 (i : Nat) (e : Evidence) :
    review check_b6c8d2f959a6_24 i e = positive check_b6c8d2f959a6_24.mode ↔
    e.scope check_b6c8d2f959a6_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6c8d2f959a6_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6c8d2f959a6_24 i e
example : tests check_b6c8d2f959a6_24 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第十条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、设区的市人民政府制定的规章；（二）县级以上地方各级人民政府及其办公厅（室）制定的行政规范性文件；（三）县级以上地方各级监察委员会、人民法院、人民检察院制定的规范性文件；（四）其他依法应当向本级人民代表大会常务委员会备案的规范性文件。
按项核对办理要求
-/
def check_9e5d8d8cfb92_10 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、设区的市人民政府制定的规章", "县级以上地方各级人民政府及其办公厅（室）制定的行政规范性文件", "县级以上地方各级监察委员会、人民法院、人民检察院制定的规范性文件", "其他依法应当向本级人民代表大会常务委员会备案的规范性文件"]⟩
theorem rule_9e5d8d8cfb92_10 (i : Nat) (e : Evidence) :
    review check_9e5d8d8cfb92_10 i e = positive check_9e5d8d8cfb92_10.mode ↔
    e.scope check_9e5d8d8cfb92_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e5d8d8cfb92_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e5d8d8cfb92_10 i e
example : tests check_9e5d8d8cfb92_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第十一条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市人民代表大会及其常务委员会作出的决议、决定，设区的市人民代表大会常务委员会作出的对本市地方性法规的解释以及制定的其他规范性文件；（二）设区的市人民政府制定的规章；（三）县（市、区）人民代表大会及其常务委员会作出的决议、决定，县（市、区）人民代表大会常务委员会制定的其他规范性文件；（四）乡镇人民代表大会作出的决议、决定；（五）其他依法应当向上一级人民代表大会常务委员会备案的规范性文件。
按项核对办理要求
-/
def check_9e5d8d8cfb92_11 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市人民代表大会及其常务委员会作出的决议、决定，设区的市人民代表大会常务委员会作出的对本市地方性法规的解释以及制定的其他规范性文件", "设区的市人民政府制定的规章", "县（市、区）人民代表大会及其常务委员会作出的决议、决定，县（市、区）人民代表大会常务委员会制定的其他规范性文件", "乡镇人民代表大会作出的决议、决定", "其他依法应当向上一级人民代表大会常务委员会备案的规范性文件"]⟩
theorem rule_9e5d8d8cfb92_11 (i : Nat) (e : Evidence) :
    review check_9e5d8d8cfb92_11 i e = positive check_9e5d8d8cfb92_11.mode ↔
    e.scope check_9e5d8d8cfb92_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e5d8d8cfb92_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e5d8d8cfb92_11 i e
example : tests check_9e5d8d8cfb92_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十八条（节选）　对规范性文件进行审查，应当重点审查是否存在下列不合法或者不适当的情形：（一）不属于制定机关的职权范围；（二）不符合党中央的重大决策部署和国家重大改革方向；（三）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务，或者违法设定国家机关的权力与责任；（四）违反法律、法规和规章等规定，违反上级或者本级人民代表大会及其常务委员会的决议、决定；（五）采取的措施与其目的不符合比例原则；（六）明显违背社会主义核心价值观和公序良俗；（七）因现实情况发生重大变化而不宜继续施行；（八）同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件适用；（九）违反法定程序。
按项核对办理要求
-/
def check_9e5d8d8cfb92_28 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查是否存在下列不合法或者不适当的情形：", .duty, ["不属于制定机关的职权范围", "不符合党中央的重大决策部署和国家重大改革方向", "超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务，或者违法设定国家机关的权力与责任", "违反法律、法规和规章等规定，违反上级或者本级人民代表大会及其常务委员会的决议、决定", "采取的措施与其目的不符合比例原则", "明显违背社会主义核心价值观和公序良俗", "因现实情况发生重大变化而不宜继续施行", "同一层级的规范性文件之间对同一事项的规定不一致，严重影响规范性文件适用", "违反法定程序"]⟩
theorem rule_9e5d8d8cfb92_28 (i : Nat) (e : Evidence) :
    review check_9e5d8d8cfb92_28 i e = positive check_9e5d8d8cfb92_28.mode ↔
    e.scope check_9e5d8d8cfb92_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e5d8d8cfb92_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e5d8d8cfb92_28 i e
example : tests check_9e5d8d8cfb92_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十六条（节选）　开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当符合法律、法规的规定，并按照下列权限审批：（一）开发荒山、荒地、荒滩不满三十公顷的，由县（市、区）人民政府批准；（二）开发荒山、荒地、荒滩三十公顷以上、不满一百公顷的，由设区的市人民政府批准；（三）开发荒山、荒地、荒滩一百公顷以上的，由省人民政府批准。
按项核对办理要求
-/
def check_9ab3ca9b6267_26 : Rule :=
  ⟨"开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当符合法律、法规的规定，并按照下列权限审批：", .duty, ["开发荒山、荒地、荒滩不满三十公顷的，由县（市、区）人民政府批准", "开发荒山、荒地、荒滩三十公顷以上、不满一百公顷的，由设区的市人民政府批准", "开发荒山、荒地、荒滩一百公顷以上的，由省人民政府批准"]⟩
theorem rule_9ab3ca9b6267_26 (i : Nat) (e : Evidence) :
    review check_9ab3ca9b6267_26 i e = positive check_9ab3ca9b6267_26.mode ↔
    e.scope check_9ab3ca9b6267_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ab3ca9b6267_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9ab3ca9b6267_26 i e
example : tests check_9ab3ca9b6267_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第十八条（节选）　下列范围内应当使用标准地名：（一）地名标志、交通标志、广告牌匾等标识；（二）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；（三）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；（四）辞书等工具类以及教材教辅等学习类公开出版物；（五）向社会公开的公益性地图、导航电子地图、互联网地图以及其他地图；（六）法律、行政法规规定应当使用标准地名的其他情形。
按项核对办理要求
-/
def check_fb58d434371f_18 : Rule :=
  ⟨"下列范围内应当使用标准地名：", .duty, ["地名标志、交通标志、广告牌匾等标识", "通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息", "法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件", "辞书等工具类以及教材教辅等学习类公开出版物", "向社会公开的公益性地图、导航电子地图、互联网地图以及其他地图", "法律、行政法规规定应当使用标准地名的其他情形"]⟩
theorem rule_fb58d434371f_18 (i : Nat) (e : Evidence) :
    review check_fb58d434371f_18 i e = positive check_fb58d434371f_18.mode ↔
    e.scope check_fb58d434371f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb58d434371f_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fb58d434371f_18 i e
example : tests check_fb58d434371f_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第八条（节选）　市容环卫责任人按照下列规定确定：（一）居住区（含住宅区、集中或者零散居住区等，下同）实行物业管理的由业主委托的物业服务人负责，自行管理的由业主负责，其他由街道办事处或者乡镇人民政府负责；（二）道路、桥梁、隧道、地下通道、公共广场、公共绿地、公共厕所等公共场地，以及开发区（园区）、风景名胜区的公共场地，由管理单位负责；（三）河道、湖泊等水域及其岸线由使用单位、管理单位负责；（四）地铁、轻轨、机场、车站、码头、停车场、公交始末站点，文化、体育、娱乐、游览等公共场所，以及商店、超市、集贸市场、展览展销场馆、金融服务网点、宾馆酒店等经营场所，由经营者、管理者负责；（五）建设项目施工现场由施工单位负责，尚未开工的建设项目用地由建设单位负责；（六）机关、团体、企业事业单位的办公、生产经营场所由本单位负责。
按项核对办理规定
-/
def check_1761c1f1f33c_8 : Rule :=
  ⟨"市容环卫责任人按照下列规定确定：", .standard, ["居住区（含住宅区、集中或者零散居住区等，下同）实行物业管理的由业主委托的物业服务人负责，自行管理的由业主负责，其他由街道办事处或者乡镇人民政府负责", "道路、桥梁、隧道、地下通道、公共广场、公共绿地、公共厕所等公共场地，以及开发区（园区）、风景名胜区的公共场地，由管理单位负责", "河道、湖泊等水域及其岸线由使用单位、管理单位负责", "地铁、轻轨、机场、车站、码头、停车场、公交始末站点，文化、体育、娱乐、游览等公共场所，以及商店、超市、集贸市场、展览展销场馆、金融服务网点、宾馆酒店等经营场所，由经营者、管理者负责", "建设项目施工现场由施工单位负责，尚未开工的建设项目用地由建设单位负责", "机关、团体、企业事业单位的办公、生产经营场所由本单位负责"]⟩
theorem rule_1761c1f1f33c_8 (i : Nat) (e : Evidence) :
    review check_1761c1f1f33c_8 i e = positive check_1761c1f1f33c_8.mode ↔
    e.scope check_1761c1f1f33c_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1761c1f1f33c_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1761c1f1f33c_8 i e
example : tests check_1761c1f1f33c_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第九条（节选）　基本农田保护区主要包括下列耕地：（一）粮、棉、油生产基地；（二）城镇及工矿区所必需的蔬菜生产用地；（三）名、特、优、稀作物的生产用地；（四）农业科研、教学和推广部门所必需的试验田和良种繁育场地；（五）本行政区域内其他需要特殊保护的高产、稳产的连片农田；（六）有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田。
按项核对列明范围
-/
def check_34af40edb745_9 : Rule :=
  ⟨"基本农田保护区主要包括下列耕地：", .includeItem, ["粮、棉、油生产基地", "城镇及工矿区所必需的蔬菜生产用地", "名、特、优、稀作物的生产用地", "农业科研、教学和推广部门所必需的试验田和良种繁育场地", "本行政区域内其他需要特殊保护的高产、稳产的连片农田", "有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田"]⟩
theorem rule_34af40edb745_9 (i : Nat) (e : Evidence) :
    review check_34af40edb745_9 i e = positive check_34af40edb745_9.mode ↔
    e.scope check_34af40edb745_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34af40edb745_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34af40edb745_9 i e
example : tests check_34af40edb745_9 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十六条（节选）　禁止在下列场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目：（一）居民住宅楼等非商用建筑；（二）未设立配套规划专用烟道的商住综合楼；（三）商住综合楼内与居住层相邻的楼层。
按项核对明列禁止
-/
def check_30fd59594ff7_56 : Rule :=
  ⟨"禁止在下列场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目：", .ban, ["居民住宅楼等非商用建筑", "未设立配套规划专用烟道的商住综合楼", "商住综合楼内与居住层相邻的楼层"]⟩
theorem rule_30fd59594ff7_56 (i : Nat) (e : Evidence) :
    review check_30fd59594ff7_56 i e = positive check_30fd59594ff7_56.mode ↔
    e.scope check_30fd59594ff7_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30fd59594ff7_56 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30fd59594ff7_56 i e
example : tests check_30fd59594ff7_56 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十一条（节选）　在太湖风景名胜区内进行下列活动，有关部门在审批前，应当征求市、县管理机构的意见：（一）设置穿越景区的空中、水上游览航线；（二）科学考察、采集标本；（三）拍摄影视片；（四）其他涉及风景名胜资源保护和利用的活动。
按项核对办理要求
-/
def check_7cb34833cf75_21 : Rule :=
  ⟨"在太湖风景名胜区内进行下列活动，有关部门在审批前，应当征求市、县管理机构的意见：", .duty, ["设置穿越景区的空中、水上游览航线", "科学考察、采集标本", "拍摄影视片", "其他涉及风景名胜资源保护和利用的活动"]⟩
theorem rule_7cb34833cf75_21 (i : Nat) (e : Evidence) :
    review check_7cb34833cf75_21 i e = positive check_7cb34833cf75_21.mode ↔
    e.scope check_7cb34833cf75_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cb34833cf75_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7cb34833cf75_21 i e
example : tests check_7cb34833cf75_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十四条（节选）　根据见义勇为人员的事迹和贡献，对见义勇为人员应当给予下列单项或者多项奖励：（一）授予见义勇为称号；（二）嘉奖；（三）记功；（四）颁发奖金；（五）其他奖励。
按项核对办理要求
-/
def check_2e4bcff4c1f2_14 : Rule :=
  ⟨"根据见义勇为人员的事迹和贡献，对见义勇为人员应当给予下列单项或者多项奖励：", .duty, ["授予见义勇为称号", "嘉奖", "记功", "颁发奖金", "其他奖励"]⟩
theorem rule_2e4bcff4c1f2_14 (i : Nat) (e : Evidence) :
    review check_2e4bcff4c1f2_14 i e = positive check_2e4bcff4c1f2_14.mode ↔
    e.scope check_2e4bcff4c1f2_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e4bcff4c1f2_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e4bcff4c1f2_14 i e
example : tests check_2e4bcff4c1f2_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第十三条（节选）　下列情形应当以规范汉字为基本用字：（一）影视屏幕上的用字；（二）面向公众的名称牌、标志牌、指示牌、标语（牌）、招牌、广告、电子屏幕、会标、宣传材料、告示等用字；（三）公共服务行业服务项目清单、服务内容说明等用字；（四）公文、单位印章、执照、票据、标签、表格、证书、奖状、奖牌、门票、病历、处方、体检报告等用字；（五）运动会、博览会、演唱会、庆典活动等场合的用字；（六）在本省行政区域内销售的商品的包装、说明用字；（七）本省行政区域内的山川湖海等地理名称标志，行政区划、居民区、路街巷、企业事业单位、建筑物的名称标志以及车站、机场、码头、港口、名胜古迹、纪念地、游览地等公共场所的设施用字；（八）法律、法规规定的其他情形。
按项核对办理要求
-/
def check_19eec91bc319_13 : Rule :=
  ⟨"下列情形应当以规范汉字为基本用字：", .duty, ["影视屏幕上的用字", "面向公众的名称牌、标志牌、指示牌、标语（牌）、招牌、广告、电子屏幕、会标、宣传材料、告示等用字", "公共服务行业服务项目清单、服务内容说明等用字", "公文、单位印章、执照、票据、标签、表格、证书、奖状、奖牌、门票、病历、处方、体检报告等用字", "运动会、博览会、演唱会、庆典活动等场合的用字", "在本省行政区域内销售的商品的包装、说明用字", "本省行政区域内的山川湖海等地理名称标志，行政区划、居民区、路街巷、企业事业单位、建筑物的名称标志以及车站、机场、码头、港口、名胜古迹、纪念地、游览地等公共场所的设施用字", "法律、法规规定的其他情形"]⟩
theorem rule_19eec91bc319_13 (i : Nat) (e : Evidence) :
    review check_19eec91bc319_13 i e = positive check_19eec91bc319_13.mode ↔
    e.scope check_19eec91bc319_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_19eec91bc319_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_19eec91bc319_13 i e
example : tests check_19eec91bc319_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十条（节选）　广告不得含有下列贬低他人的商品或者服务的内容：（一）虚构、夸大他人的商品或者服务不足的；（二）利用没有法律、法规依据的认定、评比、排序结果，与他人的商品或者服务作对比，借以突出自己的商品或者服务的；（三）其他贬低他人的商品或者服务的内容。
按项核对明列禁止
-/
def check_48cf6f57df5d_10 : Rule :=
  ⟨"广告不得含有下列贬低他人的商品或者服务的内容：", .ban, ["虚构、夸大他人的商品或者服务不足的", "利用没有法律、法规依据的认定、评比、排序结果，与他人的商品或者服务作对比，借以突出自己的商品或者服务的", "其他贬低他人的商品或者服务的内容"]⟩
theorem rule_48cf6f57df5d_10 (i : Nat) (e : Evidence) :
    review check_48cf6f57df5d_10 i e = positive check_48cf6f57df5d_10.mode ↔
    e.scope check_48cf6f57df5d_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48cf6f57df5d_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48cf6f57df5d_10 i e
example : tests check_48cf6f57df5d_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十六条（节选）　招标代理机构应当以招标人的名义，在招标人委托的范围内办理下列全部或者部分业务：（一）拟订招标方案，编制招标文件；（二）组织现场踏勘和答疑；（三）拟订评标办法，组织开标、评标；（四）草拟工程合同；（五）依法可以由招标人委托的其他招标代理业务。
按项核对办理要求
-/
def check_1c8035c2d78a_26 : Rule :=
  ⟨"招标代理机构应当以招标人的名义，在招标人委托的范围内办理下列全部或者部分业务：", .duty, ["拟订招标方案，编制招标文件", "组织现场踏勘和答疑", "拟订评标办法，组织开标、评标", "草拟工程合同", "依法可以由招标人委托的其他招标代理业务"]⟩
theorem rule_1c8035c2d78a_26 (i : Nat) (e : Evidence) :
    review check_1c8035c2d78a_26 i e = positive check_1c8035c2d78a_26.mode ↔
    e.scope check_1c8035c2d78a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c8035c2d78a_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1c8035c2d78a_26 i e
example : tests check_1c8035c2d78a_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十七条（节选）　下列建设工程必须实行监理：（一）国家重点建设工程；（二）大中型公用事业工程；（三）成片开发建设的住宅区工程；（四）利用外国政府或者国际组织贷款、援助资金的工程；（五）国家规定必须实行监理的其他工程。
按项核对办理要求
-/
def check_1c8035c2d78a_27 : Rule :=
  ⟨"下列建设工程必须实行监理：", .duty, ["国家重点建设工程", "大中型公用事业工程", "成片开发建设的住宅区工程", "利用外国政府或者国际组织贷款、援助资金的工程", "国家规定必须实行监理的其他工程"]⟩
theorem rule_1c8035c2d78a_27 (i : Nat) (e : Evidence) :
    review check_1c8035c2d78a_27 i e = positive check_1c8035c2d78a_27.mode ↔
    e.scope check_1c8035c2d78a_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c8035c2d78a_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1c8035c2d78a_27 i e
example : tests check_1c8035c2d78a_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十六条（节选）　招标文件应当完整、清晰、准确地载明以下内容：（一）招标人名称和地址；（二）项目名称、实施地点、资金来源，项目的数量、规模和主要技术、质量要求；（三）项目的完成期限或者交货、提供服务的时间；（四）对投标人的资格和投标文件以及投标有效期限的要求；（五）提交投标文件的方式、地点和截止时间；（六）投标报价的要求；（七）评标依据、标准、方法，定标方法和否决投标的全部因素；（八）拟签订合同的主要条款；（九）图纸、格式附录等招标相关资料和技术文件的要求；（十）其他需要载明的事项。
按项核对办理要求
-/
def check_1f012bf1d8d5_26 : Rule :=
  ⟨"招标文件应当完整、清晰、准确地载明以下内容：", .duty, ["招标人名称和地址", "项目名称、实施地点、资金来源，项目的数量、规模和主要技术、质量要求", "项目的完成期限或者交货、提供服务的时间", "对投标人的资格和投标文件以及投标有效期限的要求", "提交投标文件的方式、地点和截止时间", "投标报价的要求", "评标依据、标准、方法，定标方法和否决投标的全部因素", "拟签订合同的主要条款", "图纸、格式附录等招标相关资料和技术文件的要求", "其他需要载明的事项"]⟩
theorem rule_1f012bf1d8d5_26 (i : Nat) (e : Evidence) :
    review check_1f012bf1d8d5_26 i e = positive check_1f012bf1d8d5_26.mode ↔
    e.scope check_1f012bf1d8d5_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f012bf1d8d5_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f012bf1d8d5_26 i e
example : tests check_1f012bf1d8d5_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五十条（节选）　评标委员会按照下列要求和程序进行评标：（一）熟悉招标文件的各项要求和规定；（二）按照招标文件规定的评标标准和评标方法对投标文件进行系统比较和评审；（三）对投标文件中含义不明确的内容、同类问题表述不一致以及明显文字或者计算错误的，要求投标人作出必要的书面澄清、说明或者补正，但是澄清、说明或者补正超出投标文件的范围或者改变投标文件的实质性内容的，应当不予采纳；（四）对可能影响履约的异常低价要求投标人提供书面说明和相关证明材料，对明显低于其他投标报价或者标底的报价可以要求投标人提供书面说明和相关证明材料；（五）审查投标文件是否对招标文件提出的所有实质性要求和条件作出响应，并逐项列出各投标文件的全部投标偏差；（六）对符合招标文件实质性要求，但在个别内容存在遗漏或者提供的技术信息、数据等方面有细微偏差的投标文件，书面要求投标人提供书面澄清材料；（七）对需要共同认定的事项存在争议的，应当按照多数成员的意见作出结论，同时将所有不同意见详细记录在评标报告中；（八）按照评标情况推荐中标候选人；（九）向招标人提交书面评标报告；（十）法律、法规规定的其他要求和程序。
按项核对办理规定
-/
def check_1f012bf1d8d5_50 : Rule :=
  ⟨"评标委员会按照下列要求和程序进行评标：", .standard, ["熟悉招标文件的各项要求和规定", "按照招标文件规定的评标标准和评标方法对投标文件进行系统比较和评审", "对投标文件中含义不明确的内容、同类问题表述不一致以及明显文字或者计算错误的，要求投标人作出必要的书面澄清、说明或者补正，但是澄清、说明或者补正超出投标文件的范围或者改变投标文件的实质性内容的，应当不予采纳", "对可能影响履约的异常低价要求投标人提供书面说明和相关证明材料，对明显低于其他投标报价或者标底的报价可以要求投标人提供书面说明和相关证明材料", "审查投标文件是否对招标文件提出的所有实质性要求和条件作出响应，并逐项列出各投标文件的全部投标偏差", "对符合招标文件实质性要求，但在个别内容存在遗漏或者提供的技术信息、数据等方面有细微偏差的投标文件，书面要求投标人提供书面澄清材料", "对需要共同认定的事项存在争议的，应当按照多数成员的意见作出结论，同时将所有不同意见详细记录在评标报告中", "按照评标情况推荐中标候选人", "向招标人提交书面评标报告", "法律、法规规定的其他要求和程序"]⟩
theorem rule_1f012bf1d8d5_50 (i : Nat) (e : Evidence) :
    review check_1f012bf1d8d5_50 i e = positive check_1f012bf1d8d5_50.mode ↔
    e.scope check_1f012bf1d8d5_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f012bf1d8d5_50 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f012bf1d8d5_50 i e
example : tests check_1f012bf1d8d5_50 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第六十八条（节选）　招标投标行政监督部门进行监督检查、处理投诉和查处招标投标违法行为时，可以行使下列职权：（一）对招标人、投标人、招标代理机构、公共资源交易平台运行服务机构、电子招标投标交易系统的开发建设或者运营机构进行现场检查；（二）进入涉嫌违法行为发生场所调查取证；（三）调取、查阅、复制与招标项目有关的文件、资料；（四）询问参与招标投标活动的相关单位和人员，核实有关情况；（五）法律、法规规定的其他职权。
按项核对明列职责
-/
def check_1f012bf1d8d5_68 : Rule :=
  ⟨"招标投标行政监督部门进行监督检查、处理投诉和查处招标投标违法行为时，可以行使下列职权：", .role, ["对招标人、投标人、招标代理机构、公共资源交易平台运行服务机构、电子招标投标交易系统的开发建设或者运营机构进行现场检查", "进入涉嫌违法行为发生场所调查取证", "调取、查阅、复制与招标项目有关的文件、资料", "询问参与招标投标活动的相关单位和人员，核实有关情况", "法律、法规规定的其他职权"]⟩
theorem rule_1f012bf1d8d5_68 (i : Nat) (e : Evidence) :
    review check_1f012bf1d8d5_68 i e = positive check_1f012bf1d8d5_68.mode ↔
    e.scope check_1f012bf1d8d5_68.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f012bf1d8d5_68 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f012bf1d8d5_68 i e
example : tests check_1f012bf1d8d5_68 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第十七条（节选）　在港口总体规划区内建设港口设施需要使用港口岸线的，应当在项目立项前按照项目管理权限向有关交通运输主管部门提出书面申请，说明港口岸线的使用期限、范围、功能等事项，并按照下列规定报经批准：（一）申请使用港口深水岸线的，由设区的市交通运输主管部门受理，经省交通运输主管部门审查并征求省发展和改革部门意见后，报国家有关部门审批；（二）申请使用沿江、沿海以及内河四级（航道发展规划技术等级四级，下同）以上航道内港口非深水岸线的，由设区的市交通运输主管部门受理，报省交通运输主管部门审批，省交通运输主管部门在审批前应当征求省发展和改革部门意见；（三）申请使用内河五级航道内港口岸线的，由设区的市交通运输主管部门受理，征求同级发展和改革部门意见后审批；（四）申请使用内河其他航道内港口岸线的，由县（市、区）交通运输主管部门受理，征求同级发展和改革部门意见后审批。
按项核对办理要求
-/
def check_cea0c0e1bcaa_17 : Rule :=
  ⟨"在港口总体规划区内建设港口设施需要使用港口岸线的，应当在项目立项前按照项目管理权限向有关交通运输主管部门提出书面申请，说明港口岸线的使用期限、范围、功能等事项，并按照下列规定报经批准：", .duty, ["申请使用港口深水岸线的，由设区的市交通运输主管部门受理，经省交通运输主管部门审查并征求省发展和改革部门意见后，报国家有关部门审批", "申请使用沿江、沿海以及内河四级（航道发展规划技术等级四级，下同）以上航道内港口非深水岸线的，由设区的市交通运输主管部门受理，报省交通运输主管部门审批，省交通运输主管部门在审批前应当征求省发展和改革部门意见", "申请使用内河五级航道内港口岸线的，由设区的市交通运输主管部门受理，征求同级发展和改革部门意见后审批", "申请使用内河其他航道内港口岸线的，由县（市、区）交通运输主管部门受理，征求同级发展和改革部门意见后审批"]⟩
theorem rule_cea0c0e1bcaa_17 (i : Nat) (e : Evidence) :
    review check_cea0c0e1bcaa_17 i e = positive check_cea0c0e1bcaa_17.mode ↔
    e.scope check_cea0c0e1bcaa_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cea0c0e1bcaa_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cea0c0e1bcaa_17 i e
example : tests check_cea0c0e1bcaa_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第三十九条（节选）　测绘地理信息基础设施包括下列用于测绘地理信息活动的标志、场地和平台：（一）永久性测量标志；（二）卫星导航定位基准站；（三）测绘专用仪器计量检定场；（四）地理空间信息基础框架；（五）地理信息公共服务平台；（六）法律、法规规定的其他测绘地理信息基础设施。
按项核对列明范围
-/
def check_c6c452e0011e_39 : Rule :=
  ⟨"测绘地理信息基础设施包括下列用于测绘地理信息活动的标志、场地和平台：", .includeItem, ["永久性测量标志", "卫星导航定位基准站", "测绘专用仪器计量检定场", "地理空间信息基础框架", "地理信息公共服务平台", "法律、法规规定的其他测绘地理信息基础设施"]⟩
theorem rule_c6c452e0011e_39 (i : Nat) (e : Evidence) :
    review check_c6c452e0011e_39 i e = positive check_c6c452e0011e_39.mode ↔
    e.scope check_c6c452e0011e_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6c452e0011e_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c6c452e0011e_39 i e
example : tests check_c6c452e0011e_39 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第五十条（节选）　大众传播媒介应当在以下方面发挥宣传和舆论监督作用：（一）宣传保护消费者权益的法律、法规，使消费者了解其权利以及权利的行使和维护；（二）宣传有关商品和服务的消费知识，引导消费者理性消费；（三）反映消费者的意见、建议和投诉；（四）曝光经营者损害消费者合法权益行为；（五）监督消费者权益保护的相关工作。
按项核对办理要求
-/
def check_5105daa0642a_50 : Rule :=
  ⟨"大众传播媒介应当在以下方面发挥宣传和舆论监督作用：", .duty, ["宣传保护消费者权益的法律、法规，使消费者了解其权利以及权利的行使和维护", "宣传有关商品和服务的消费知识，引导消费者理性消费", "反映消费者的意见、建议和投诉", "曝光经营者损害消费者合法权益行为", "监督消费者权益保护的相关工作"]⟩
theorem rule_5105daa0642a_50 (i : Nat) (e : Evidence) :
    review check_5105daa0642a_50 i e = positive check_5105daa0642a_50.mode ↔
    e.scope check_5105daa0642a_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5105daa0642a_50 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5105daa0642a_50 i e
example : tests check_5105daa0642a_50 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三十三条（节选）　下列用户应当安装使用燃气泄漏安全保护装置：（一）餐饮用户；（二）在室内公共场所使用燃气的；（三）在符合用气条件的地下或者半地下建筑物内使用管道燃气的。
按项核对办理要求
-/
def check_bd58f25bb91e_33 : Rule :=
  ⟨"下列用户应当安装使用燃气泄漏安全保护装置：", .duty, ["餐饮用户", "在室内公共场所使用燃气的", "在符合用气条件的地下或者半地下建筑物内使用管道燃气的"]⟩
theorem rule_bd58f25bb91e_33 (i : Nat) (e : Evidence) :
    review check_bd58f25bb91e_33 i e = positive check_bd58f25bb91e_33.mode ↔
    e.scope check_bd58f25bb91e_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd58f25bb91e_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd58f25bb91e_33 i e
example : tests check_bd58f25bb91e_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二十一条（节选）　禁止采伐、采挖下列生态公益林：（一）名胜古迹和纪念地的森林和林木；（二）以濒危物种或者生态系统为保护对象的自然保护区的森林和林木；（三）饮用水源地保护区的森林和林木；（四）其他立地条件差、生态环境脆弱地区的森林和林木。
按项核对明列禁止
-/
def check_d0f5e6a79d4f_21 : Rule :=
  ⟨"禁止采伐、采挖下列生态公益林：", .ban, ["名胜古迹和纪念地的森林和林木", "以濒危物种或者生态系统为保护对象的自然保护区的森林和林木", "饮用水源地保护区的森林和林木", "其他立地条件差、生态环境脆弱地区的森林和林木"]⟩
theorem rule_d0f5e6a79d4f_21 (i : Nat) (e : Evidence) :
    review check_d0f5e6a79d4f_21 i e = positive check_d0f5e6a79d4f_21.mode ↔
    e.scope check_d0f5e6a79d4f_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0f5e6a79d4f_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d0f5e6a79d4f_21 i e
example : tests check_d0f5e6a79d4f_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第二十九条（节选）　地方性法规规定的严重失信主体名单制度，应当限定在国家有关文件规定的领域内，并限制在下列范围：（一）严重危害人民群众身体健康和生命安全的；（二）严重破坏市场公平竞争秩序和社会秩序的；（三）有履行能力但是拒不履行、逃避执行法定义务，严重影响行政机关公信力的。
按项核对办理要求
-/
def check_1e7b9c7ee0a1_29 : Rule :=
  ⟨"地方性法规规定的严重失信主体名单制度，应当限定在国家有关文件规定的领域内，并限制在下列范围：", .duty, ["严重危害人民群众身体健康和生命安全的", "严重破坏市场公平竞争秩序和社会秩序的", "有履行能力但是拒不履行、逃避执行法定义务，严重影响行政机关公信力的"]⟩
theorem rule_1e7b9c7ee0a1_29 (i : Nat) (e : Evidence) :
    review check_1e7b9c7ee0a1_29 i e = positive check_1e7b9c7ee0a1_29.mode ↔
    e.scope check_1e7b9c7ee0a1_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e7b9c7ee0a1_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e7b9c7ee0a1_29 i e
example : tests check_1e7b9c7ee0a1_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第四十六条（节选）　地方失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围：（一）在行政管理和公共服务中，限制享受相关便利；（二）在日常监督管理和专项检查中，列为重点监督管理对象，提高抽查比例、增加检查频次，加强现场检查；（三）在财政性资金补助、创业扶持等政府优惠政策实施中，作出相应限制；（四）在公共资源交易中，予以相应减分、降低信用等次；（五）限制参与政府投资或者政府与社会资本合作的建设项目，或者予以提高保证金比例；（六）在评比表彰中，作出相应限制；（七）取消财政性资金补助、项目支持；（八）撤销相关荣誉；（九）本省、本市地方性法规规定的其他失信惩戒措施。
按项核对办理要求
-/
def check_1e7b9c7ee0a1_46 : Rule :=
  ⟨"地方失信惩戒措施补充清单确定的惩戒措施，应当限制在下列范围：", .duty, ["在行政管理和公共服务中，限制享受相关便利", "在日常监督管理和专项检查中，列为重点监督管理对象，提高抽查比例、增加检查频次，加强现场检查", "在财政性资金补助、创业扶持等政府优惠政策实施中，作出相应限制", "在公共资源交易中，予以相应减分、降低信用等次", "限制参与政府投资或者政府与社会资本合作的建设项目，或者予以提高保证金比例", "在评比表彰中，作出相应限制", "取消财政性资金补助、项目支持", "撤销相关荣誉", "本省、本市地方性法规规定的其他失信惩戒措施"]⟩
theorem rule_1e7b9c7ee0a1_46 (i : Nat) (e : Evidence) :
    review check_1e7b9c7ee0a1_46 i e = positive check_1e7b9c7ee0a1_46.mode ↔
    e.scope check_1e7b9c7ee0a1_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e7b9c7ee0a1_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e7b9c7ee0a1_46 i e
example : tests check_1e7b9c7ee0a1_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十条（节选）　县级以上地方人民政府农业、林业主管部门应当对下列种质资源确定保护范围，设立保护标志，进行保护管理：（一）农作物的野生种、野生近缘种、濒危稀有种和种质资源圃、种质资源保护区（地）内的农作物种质资源；（二）列入国家和省重点保护野生植物名录的林木种质资源；（三）优良林分、优良种源等种质资源；（四）珍稀、濒危树种和本省特有的种质资源；（五）其他具有重要保护价值的种质资源。
按项核对办理要求
-/
def check_29db3561825c_10 : Rule :=
  ⟨"县级以上地方人民政府农业、林业主管部门应当对下列种质资源确定保护范围，设立保护标志，进行保护管理：", .duty, ["农作物的野生种、野生近缘种、濒危稀有种和种质资源圃、种质资源保护区（地）内的农作物种质资源", "列入国家和省重点保护野生植物名录的林木种质资源", "优良林分、优良种源等种质资源", "珍稀、濒危树种和本省特有的种质资源", "其他具有重要保护价值的种质资源"]⟩
theorem rule_29db3561825c_10 (i : Nat) (e : Evidence) :
    review check_29db3561825c_10 i e = positive check_29db3561825c_10.mode ↔
    e.scope check_29db3561825c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29db3561825c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29db3561825c_10 i e
example : tests check_29db3561825c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第十二条（节选）　计划用水户超计划取用地下水、地表水等自备水源的，对超计划取水部分，按照下列标准累进征收水资源费，并每年向社会公示收费情况：（一）超计划取水百分之五以上不足百分之十的部分加收一倍水资源费；（二）超计划取水百分之十以上不足百分之二十的部分加收二倍水资源费；（三）超计划取水百分之二十以上不足百分之三十的部分加收三倍水资源费；（四）超计划取水百分之三十以上的部分加收五倍水资源费。
按项核对办理规定
-/
def check_9398348b5efe_12 : Rule :=
  ⟨"计划用水户超计划取用地下水、地表水等自备水源的，对超计划取水部分，按照下列标准累进征收水资源费，并每年向社会公示收费情况：", .standard, ["超计划取水百分之五以上不足百分之十的部分加收一倍水资源费", "超计划取水百分之十以上不足百分之二十的部分加收二倍水资源费", "超计划取水百分之二十以上不足百分之三十的部分加收三倍水资源费", "超计划取水百分之三十以上的部分加收五倍水资源费"]⟩
theorem rule_9398348b5efe_12 (i : Nat) (e : Evidence) :
    review check_9398348b5efe_12 i e = positive check_9398348b5efe_12.mode ↔
    e.scope check_9398348b5efe_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9398348b5efe_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9398348b5efe_12 i e
example : tests check_9398348b5efe_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十三条（节选）　行政争议的调解，按照下列规定确定行政调解机关：（一）涉及地方人民政府的行政争议，由上一级地方人民政府负责调解；（二）涉及地方人民政府工作部门的行政争议，由本级人民政府负责调解；（三）涉及县级以上地方人民政府依法设立的派出机关的行政争议，由设立该派出机关的人民政府负责调解；（四）涉及政府工作部门依法设立的派出机构的行政争议，由设立该派出机构的政府工作部门负责调解；（五）涉及经依法授权的组织的行政争议，由直接管理该组织的人民政府或者工作部门负责调解。
按项核对办理规定
-/
def check_9058c6e11002_133 : Rule :=
  ⟨"行政争议的调解，按照下列规定确定行政调解机关：", .standard, ["涉及地方人民政府的行政争议，由上一级地方人民政府负责调解", "涉及地方人民政府工作部门的行政争议，由本级人民政府负责调解", "涉及县级以上地方人民政府依法设立的派出机关的行政争议，由设立该派出机关的人民政府负责调解", "涉及政府工作部门依法设立的派出机构的行政争议，由设立该派出机构的政府工作部门负责调解", "涉及经依法授权的组织的行政争议，由直接管理该组织的人民政府或者工作部门负责调解"]⟩
theorem rule_9058c6e11002_133 (i : Nat) (e : Evidence) :
    review check_9058c6e11002_133 i e = positive check_9058c6e11002_133.mode ↔
    e.scope check_9058c6e11002_133.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9058c6e11002_133 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9058c6e11002_133 i e
example : tests check_9058c6e11002_133 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第十二条（节选）　用人单位制定、修改或者决定下列直接涉及职工切身利益的规章制度或者重大事项，应当与职工方开展集体协商：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）劳动安全卫生；（五）保险福利；（六）职业技能培训；（七）劳动纪律和职工奖惩、考核制度；（八）劳动定额；（九）女职工和未成年工等的特殊权益保护；（十）劳务派遣人员权益保护；（十一）裁减人员的条件、程序和补偿标准；（十二）法律、法规规定应当协商的其他事项。
按项核对办理要求
-/
def check_7456336c1af2_12 : Rule :=
  ⟨"用人单位制定、修改或者决定下列直接涉及职工切身利益的规章制度或者重大事项，应当与职工方开展集体协商：", .duty, ["劳动报酬", "工作时间", "休息休假", "劳动安全卫生", "保险福利", "职业技能培训", "劳动纪律和职工奖惩、考核制度", "劳动定额", "女职工和未成年工等的特殊权益保护", "劳务派遣人员权益保护", "裁减人员的条件、程序和补偿标准", "法律、法规规定应当协商的其他事项"]⟩
theorem rule_7456336c1af2_12 (i : Nat) (e : Evidence) :
    review check_7456336c1af2_12 i e = positive check_7456336c1af2_12.mode ↔
    e.scope check_7456336c1af2_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7456336c1af2_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7456336c1af2_12 i e
example : tests check_7456336c1af2_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第四十二条（节选）　区域性、行业性集体协商可以就本区域、本行业下列事项进行集体协商：（一）区域、行业最低工资标准；（二）工资调整的最低幅度；（三）同类工种的劳动定额和计件报酬标准；（四）劳动安全卫生标准；（五）女职工特殊权益保护；（六）职业技能培训；（七）需要进行集体协商的其他事项。
按项核对可选方式
-/
def check_7456336c1af2_42 : Rule :=
  ⟨"区域性、行业性集体协商可以就本区域、本行业下列事项进行集体协商：", .option, ["区域、行业最低工资标准", "工资调整的最低幅度", "同类工种的劳动定额和计件报酬标准", "劳动安全卫生标准", "女职工特殊权益保护", "职业技能培训", "需要进行集体协商的其他事项"]⟩
theorem rule_7456336c1af2_42 (i : Nat) (e : Evidence) :
    review check_7456336c1af2_42 i e = positive check_7456336c1af2_42.mode ↔
    e.scope check_7456336c1af2_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7456336c1af2_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7456336c1af2_42 i e
example : tests check_7456336c1af2_42 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
