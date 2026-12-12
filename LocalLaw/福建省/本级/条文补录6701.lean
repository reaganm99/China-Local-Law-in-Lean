import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第二十七条（节选）　请求管理专利工作的部门处理专利侵权纠纷的，应当提交专利侵权纠纷处理请求书和有关证据，
同一记录办理事项核对
-/
def check_cb3d125c8f0f_27 : Rule :=
  ⟨"请求管理专利工作的部门处理专利侵权纠纷的，应当", false, .actSubmit, "专利侵权纠纷处理请求书和有关证据"⟩
theorem rule_cb3d125c8f0f_27 (e : Evidence) :
    review check_cb3d125c8f0f_27 e = .matched ↔ backed check_cb3d125c8f0f_27 e :=
  matched_iff check_cb3d125c8f0f_27 e
example : tests check_cb3d125c8f0f_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三十四条（节选）　实施素质教育应当遵循教育规律，
同一记录办理事项核对
-/
def check_6d460a97e7f6_34 : Rule :=
  ⟨"实施素质教育应当", false, .actFollow, "教育规律"⟩
theorem rule_6d460a97e7f6_34 (e : Evidence) :
    review check_6d460a97e7f6_34 e = .matched ↔ backed check_6d460a97e7f6_34 e :=
  matched_iff check_6d460a97e7f6_34 e
example : tests check_6d460a97e7f6_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第二十二条（节选）　办理代表建议、批评和意见应当建立清单管理制度，
同一记录办理事项核对
-/
def check_99fcf72dac5d_22 : Rule :=
  ⟨"办理代表建议、批评和意见应当", false, .actBuild, "清单管理制度"⟩
theorem rule_99fcf72dac5d_22 (e : Evidence) :
    review check_99fcf72dac5d_22 e = .matched ↔ backed check_99fcf72dac5d_22 e :=
  matched_iff check_99fcf72dac5d_22 e
example : tests check_99fcf72dac5d_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十四条（节选）　在常务委员会会议第一次审议法规案前，有关专门委员会、常务委员会有关工作机构应当开展调查研究和论证工作，
同一记录办理事项核对
-/
def check_a8dc95d80edd_24 : Rule :=
  ⟨"在常务委员会会议第一次审议法规案前，有关专门委员会、常务委员会有关工作机构应当", false, .actCarryOut, "调查研究和论证工作"⟩
theorem rule_a8dc95d80edd_24 (e : Evidence) :
    review check_a8dc95d80edd_24 e = .matched ↔ backed check_a8dc95d80edd_24 e :=
  matched_iff check_a8dc95d80edd_24 e
example : tests check_a8dc95d80edd_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第十条（节选）　常委会组成人员应当参加常委会组织的视察、调研和执法检查等活动，
同一记录办理事项核对
-/
def check_fca926bf7974_10 : Rule :=
  ⟨"常委会组成人员应当", false, .actAttend, "常委会组织的视察、调研和执法检查等活动"⟩
theorem rule_fca926bf7974_10 (e : Evidence) :
    review check_fca926bf7974_10 e = .matched ↔ backed check_fca926bf7974_10 e :=
  matched_iff check_fca926bf7974_10 e
example : tests check_fca926bf7974_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十三条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关办事机构、工作机构应当提供有关的资料。
同一记录办理事项核对
-/
def check_4a0f2003a56d_23 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关办事机构、工作机构应当", false, .actSupply, "有关的资料"⟩
theorem rule_4a0f2003a56d_23 (e : Evidence) :
    review check_4a0f2003a56d_23 e = .matched ↔ backed check_4a0f2003a56d_23 e :=
  matched_iff check_4a0f2003a56d_23 e
example : tests check_4a0f2003a56d_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第二十七条（节选）　常务委员会会议审议撤销不适当的决议、决定和命令案，应当通知被提出撤销决议、决定和命令的机关，
同一记录办理事项核对
-/
def check_4a0f2003a56d_27 : Rule :=
  ⟨"常务委员会会议审议撤销不适当的决议、决定和命令案，应当", false, .actNotify, "被提出撤销决议、决定和命令的机关"⟩
theorem rule_4a0f2003a56d_27 (e : Evidence) :
    review check_4a0f2003a56d_27 e = .matched ↔ backed check_4a0f2003a56d_27 e :=
  matched_iff check_4a0f2003a56d_27 e
example : tests check_4a0f2003a56d_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十条（节选）　常务委员会会议对议案或者有关的报告进行审议的时候，应当通知有关负责人到会，
同一记录办理事项核对
-/
def check_4a0f2003a56d_40 : Rule :=
  ⟨"常务委员会会议对议案或者有关的报告进行审议的时候，应当", false, .actNotify, "有关负责人到会"⟩
theorem rule_4a0f2003a56d_40 (e : Evidence) :
    review check_4a0f2003a56d_40 e = .matched ↔ backed check_4a0f2003a56d_40 e :=
  matched_iff check_4a0f2003a56d_40 e
example : tests check_4a0f2003a56d_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第五条（节选）　经营者应当执行依法制定的政府指导价、政府定价和法定的各种价格调控措施；
同一记录办理事项核对
-/
def check_888be99381b8_5 : Rule :=
  ⟨"经营者应当", false, .actExecute, "依法制定的政府指导价、政府定价和法定的各种价格调控措施"⟩
theorem rule_888be99381b8_5 (e : Evidence) :
    review check_888be99381b8_5 e = .matched ↔ backed check_888be99381b8_5 e :=
  matched_iff check_888be99381b8_5 e
example : tests check_888be99381b8_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第十一条（节选）　设区的市、县（市、区）人民政府传统风貌建筑主管部门应当制定传统风貌建筑认定和管控导则，
同一记录办理事项核对
-/
def check_541ff0189d65_11 : Rule :=
  ⟨"设区的市、县（市、区）人民政府传统风貌建筑主管部门应当", false, .actMake, "传统风貌建筑认定和管控导则"⟩
theorem rule_541ff0189d65_11 (e : Evidence) :
    review check_541ff0189d65_11 e = .matched ↔ backed check_541ff0189d65_11 e :=
  matched_iff check_541ff0189d65_11 e
example : tests check_541ff0189d65_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十四条（节选）　承接传统风貌建筑修缮工程的单位应当配备具有修缮技艺的技术工人。
同一记录办理事项核对
-/
def check_541ff0189d65_24 : Rule :=
  ⟨"承接传统风貌建筑修缮工程的单位应当", false, .actEquip, "具有修缮技艺的技术工人"⟩
theorem rule_541ff0189d65_24 (e : Evidence) :
    review check_541ff0189d65_24 e = .matched ↔ backed check_541ff0189d65_24 e :=
  matched_iff check_541ff0189d65_24 e
example : tests check_541ff0189d65_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十四条（节选）　经营者利用网络从事生产经营活动，应当遵守本条例的各项规定。
同一记录办理事项核对
-/
def check_189e56389d61_24 : Rule :=
  ⟨"经营者利用网络从事生产经营活动，应当", false, .actObserve, "本条例的各项规定"⟩
theorem rule_189e56389d61_24 (e : Evidence) :
    review check_189e56389d61_24 e = .matched ↔ backed check_189e56389d61_24 e :=
  matched_iff check_189e56389d61_24 e
example : tests check_189e56389d61_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十四条（节选）　鼓励开展闽台农业劳务合作与交流，有关部门应当提供相应的劳务培训服务和经费支持。
同一记录办理事项核对
-/
def check_ef0f175013c2_14 : Rule :=
  ⟨"鼓励开展闽台农业劳务合作与交流，有关部门应当", false, .actSupply, "相应的劳务培训服务和经费支持"⟩
theorem rule_ef0f175013c2_14 (e : Evidence) :
    review check_ef0f175013c2_14 e = .matched ↔ backed check_ef0f175013c2_14 e :=
  matched_iff check_ef0f175013c2_14 e
example : tests check_ef0f175013c2_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十四条（节选）　从事闽台职业教育合作相关专业技术工作且符合相关规定的台湾同胞可以申报评聘相关专业技术职务(职称)、申请参加职业技能等级鉴定。
同一记录可选事项核对
-/
def check_52a10519b3e4_14 : Rule :=
  ⟨"从事闽台职业教育合作相关专业技术工作且符合相关规定的台湾同胞可以", true, .actDeclare, "评聘相关专业技术职务(职称)、申请参加职业技能等级鉴定"⟩
theorem rule_52a10519b3e4_14 (e : Evidence) :
    review check_52a10519b3e4_14 e = .matched ↔ backed check_52a10519b3e4_14 e :=
  matched_iff check_52a10519b3e4_14 e
example : tests check_52a10519b3e4_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第六条（节选）　职工对本企业裁减人员、解除劳动合同、延长劳动时间、支付工资等事项有法定知情权，企业对上述事项应当作出说明。
同一记录办理事项核对
-/
def check_2adbb8a66a25_6 : Rule :=
  ⟨"职工对本企业裁减人员、解除劳动合同、延长劳动时间、支付工资等事项有法定知情权，企业对上述事项应当", false, .actRender, "说明"⟩
theorem rule_2adbb8a66a25_6 (e : Evidence) :
    review check_2adbb8a66a25_6 e = .matched ↔ backed check_2adbb8a66a25_6 e :=
  matched_iff check_2adbb8a66a25_6 e
example : tests check_2adbb8a66a25_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十一条（节选）　报刊、广播、电视、互联网等应当开展优秀公共文化产品、公共文化活动、文化人才等宣传报道，
同一记录办理事项核对
-/
def check_21e41f5ac9d3_11 : Rule :=
  ⟨"报刊、广播、电视、互联网等应当", false, .actCarryOut, "优秀公共文化产品、公共文化活动、文化人才等宣传报道"⟩
theorem rule_21e41f5ac9d3_11 (e : Evidence) :
    review check_21e41f5ac9d3_11 e = .matched ↔ backed check_21e41f5ac9d3_11 e :=
  matched_iff check_21e41f5ac9d3_11 e
example : tests check_21e41f5ac9d3_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十九条（节选）　县级以上地方人民政府财政部门应当安排扶持农民专业合作社发展专项资金，
同一记录办理事项核对
-/
def check_a8884e08eb54_19 : Rule :=
  ⟨"县级以上地方人民政府财政部门应当", false, .actArrange, "扶持农民专业合作社发展专项资金"⟩
theorem rule_a8884e08eb54_19 (e : Evidence) :
    review check_a8884e08eb54_19 e = .matched ↔ backed check_a8884e08eb54_19 e :=
  matched_iff check_a8884e08eb54_19 e
example : tests check_a8884e08eb54_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十三条（节选）　县（市、区）人民政府申请华侨历史文化遗存认定，应当提交申请报告、所有权人同意申报的证明材料和其他需要提交的材料。
同一记录办理事项核对
-/
def check_b7c73e090ffa_13 : Rule :=
  ⟨"县（市、区）人民政府申请华侨历史文化遗存认定，应当", false, .actSubmit, "申请报告、所有权人同意申报的证明材料和其他需要提交的材料"⟩
theorem rule_b7c73e090ffa_13 (e : Evidence) :
    review check_b7c73e090ffa_13 e = .matched ↔ backed check_b7c73e090ffa_13 e :=
  matched_iff check_b7c73e090ffa_13 e
example : tests check_b7c73e090ffa_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第四条（节选）　土地管理部门及其监察人员的行政执法活动受法律保护，任何用地单位和个人必须遵守土地法律、法规，
同一记录办理事项核对
-/
def check_358088361cfc_4 : Rule :=
  ⟨"土地管理部门及其监察人员的行政执法活动受法律保护，任何用地单位和个人必须", false, .actObserve, "土地法律、法规"⟩
theorem rule_358088361cfc_4 (e : Evidence) :
    review check_358088361cfc_4 e = .matched ↔ backed check_358088361cfc_4 e :=
  matched_iff check_358088361cfc_4 e
example : tests check_358088361cfc_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十四条（节选）　有害垃圾应当建立收集点，
同一记录办理事项核对
-/
def check_d29a035b8004_44 : Rule :=
  ⟨"有害垃圾应当", false, .actBuild, "收集点"⟩
theorem rule_d29a035b8004_44 (e : Evidence) :
    review check_d29a035b8004_44 e = .matched ↔ backed check_d29a035b8004_44 e :=
  matched_iff check_d29a035b8004_44 e
example : tests check_d29a035b8004_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十七条（节选）　城市街道两侧、居民区或者人流密集地区，环境卫生责任单位应当设置密封垃圾容器、果皮箱等设施。
同一记录办理事项核对
-/
def check_a67a2579b4a4_27 : Rule :=
  ⟨"城市街道两侧、居民区或者人流密集地区，环境卫生责任单位应当", false, .actSetUp, "密封垃圾容器、果皮箱等设施"⟩
theorem rule_a67a2579b4a4_27 (e : Evidence) :
    review check_a67a2579b4a4_27 e = .matched ↔ backed check_a67a2579b4a4_27 e :=
  matched_iff check_a67a2579b4a4_27 e
example : tests check_a67a2579b4a4_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第十一条（节选）　城建监察人员对事实清楚、证据确凿、情节轻微的违法行为，可以实施现场处罚。
同一记录可选事项核对
-/
def check_f3cf5c86687a_11 : Rule :=
  ⟨"城建监察人员对事实清楚、证据确凿、情节轻微的违法行为，可以", true, .actApply, "现场处罚"⟩
theorem rule_f3cf5c86687a_11 (e : Evidence) :
    review check_f3cf5c86687a_11 e = .matched ↔ backed check_f3cf5c86687a_11 e :=
  matched_iff check_f3cf5c86687a_11 e
example : tests check_f3cf5c86687a_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第五条（节选）　房屋产权登记应当遵循房屋所有权和该房屋占用范围内的土地使用权主体一致的原则。
同一记录办理事项核对
-/
def check_ce545c71258e_5 : Rule :=
  ⟨"房屋产权登记应当", false, .actFollow, "房屋所有权和该房屋占用范围内的土地使用权主体一致的原则"⟩
theorem rule_ce545c71258e_5 (e : Evidence) :
    review check_ce545c71258e_5 e = .matched ↔ backed check_ce545c71258e_5 e :=
  matched_iff check_ce545c71258e_5 e
example : tests check_ce545c71258e_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十二条（节选）　鼓励和引导纠纷当事人优先通过协商、谈判等方式自行达成和解，也可以邀请人大代表、政协委员，
同一记录可选事项核对
-/
def check_9f21feb486e4_22 : Rule :=
  ⟨"鼓励和引导纠纷当事人优先通过协商、谈判等方式自行达成和解，也可以", true, .actInvite, "人大代表、政协委员"⟩
theorem rule_9f21feb486e4_22 (e : Evidence) :
    review check_9f21feb486e4_22 e = .matched ↔ backed check_9f21feb486e4_22 e :=
  matched_iff check_9f21feb486e4_22 e
example : tests check_9f21feb486e4_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十八条（节选）　全省新建钢铁、火电、水泥、有色项目应当执行大气污染物特别排放限值。
同一记录办理事项核对
-/
def check_451fcd34a361_38 : Rule :=
  ⟨"全省新建钢铁、火电、水泥、有色项目应当", false, .actExecute, "大气污染物特别排放限值"⟩
theorem rule_451fcd34a361_38 (e : Evidence) :
    review check_451fcd34a361_38 e = .matched ↔ backed check_451fcd34a361_38 e :=
  matched_iff check_451fcd34a361_38 e
example : tests check_451fcd34a361_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十六条（节选）　设区的市人民政府根据本行政区域大气环境质量状况，可以划定限制、禁止高排放机动车通行的区域和时间，
同一记录可选事项核对
-/
def check_451fcd34a361_56 : Rule :=
  ⟨"设区的市人民政府根据本行政区域大气环境质量状况，可以", true, .actDemarcate, "限制、禁止高排放机动车通行的区域和时间"⟩
theorem rule_451fcd34a361_56 (e : Evidence) :
    review check_451fcd34a361_56 e = .matched ↔ backed check_451fcd34a361_56 e :=
  matched_iff check_451fcd34a361_56 e
example : tests check_451fcd34a361_56 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十六条（节选）　向大气排放二噁英等持久性有机污染物和汞、铅、铬、镉、类金属砷等污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施的运营单位，应当采取减少大气污染物排放的技术和工艺，
同一记录办理事项核对
-/
def check_451fcd34a361_66 : Rule :=
  ⟨"向大气排放二噁英等持久性有机污染物和汞、铅、铬、镉、类金属砷等污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施的运营单位，应当", false, .actTake, "减少大气污染物排放的技术和工艺"⟩
theorem rule_451fcd34a361_66 (e : Evidence) :
    review check_451fcd34a361_66 e = .matched ↔ backed check_451fcd34a361_66 e :=
  matched_iff check_451fcd34a361_66 e
example : tests check_451fcd34a361_66 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第九条（节选）　有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当听取妇女联合会的意见，
同一记录办理事项核对
-/
def check_6b6067f62677_9 : Rule :=
  ⟨"有关机关制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件，应当", false, .actHear, "妇女联合会的意见"⟩
theorem rule_6b6067f62677_9 (e : Evidence) :
    review check_6b6067f62677_9 e = .matched ↔ backed check_6b6067f62677_9 e :=
  matched_iff check_6b6067f62677_9 e
example : tests check_6b6067f62677_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第七条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_79188b42c64e_7 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_79188b42c64e_7 (e : Evidence) :
    review check_79188b42c64e_7 e = .matched ↔ backed check_79188b42c64e_7 e :=
  matched_iff check_79188b42c64e_7 e
example : tests check_79188b42c64e_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第八条（节选）　县级以上地方人民政府主管农业的部门和乡（镇）人民政府可以建立农村土地承包经营权流转信息库，
同一记录可选事项核对
-/
def check_7391ba17d580_8 : Rule :=
  ⟨"县级以上地方人民政府主管农业的部门和乡（镇）人民政府可以", true, .actBuild, "农村土地承包经营权流转信息库"⟩
theorem rule_7391ba17d580_8 (e : Evidence) :
    review check_7391ba17d580_8 e = .matched ↔ backed check_7391ba17d580_8 e :=
  matched_iff check_7391ba17d580_8 e
example : tests check_7391ba17d580_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二十三条（节选）　常务委员会举行会议听取和审议国民经济和社会发展计划、预算的执行情况报告前，财经委员会或者常务委员会有关工作机构应当听取有关部门和机构的专题汇报，
同一记录办理事项核对
-/
def check_0b08bedcdc43_23 : Rule :=
  ⟨"常务委员会举行会议听取和审议国民经济和社会发展计划、预算的执行情况报告前，财经委员会或者常务委员会有关工作机构应当", false, .actHear, "有关部门和机构的专题汇报"⟩
theorem rule_0b08bedcdc43_23 (e : Evidence) :
    review check_0b08bedcdc43_23 e = .matched ↔ backed check_0b08bedcdc43_23 e :=
  matched_iff check_0b08bedcdc43_23 e
example : tests check_0b08bedcdc43_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十八条（节选）　常务委员会会议审议议案和有关报告时，常务委员会组成人员可以提出询问，
同一记录可选事项核对
-/
def check_0b08bedcdc43_38 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告时，常务委员会组成人员可以", true, .actPropose, "询问"⟩
theorem rule_0b08bedcdc43_38 (e : Evidence) :
    review check_0b08bedcdc43_38 e = .matched ↔ backed check_0b08bedcdc43_38 e :=
  matched_iff check_0b08bedcdc43_38 e
example : tests check_0b08bedcdc43_38 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第三十八条（节选）　(二)农村村民进行住宅建设的，应当提交乡村建设规划许可证申请表、村民委员会同意意见等相关材料。
同一记录办理事项核对
-/
def check_8bb9819fece5_38 : Rule :=
  ⟨"(二)农村村民进行住宅建设的，应当", false, .actSubmit, "乡村建设规划许可证申请表、村民委员会同意意见等相关材料"⟩
theorem rule_8bb9819fece5_38 (e : Evidence) :
    review check_8bb9819fece5_38 e = .matched ↔ backed check_8bb9819fece5_38 e :=
  matched_iff check_8bb9819fece5_38 e
example : tests check_8bb9819fece5_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第二十四条（节选）　对议定的事项应当作出纪要，
同一记录办理事项核对
-/
def check_e6a3cf3b0c02_24 : Rule :=
  ⟨"对议定的事项应当", false, .actRender, "纪要"⟩
theorem rule_e6a3cf3b0c02_24 (e : Evidence) :
    review check_e6a3cf3b0c02_24 e = .matched ↔ backed check_e6a3cf3b0c02_24 e :=
  matched_iff check_e6a3cf3b0c02_24 e
example : tests check_e6a3cf3b0c02_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_daa5c4dc28a9_4 : Rule :=
  ⟨"经营者与消费者进行交易，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_daa5c4dc28a9_4 (e : Evidence) :
    review check_daa5c4dc28a9_4 e = .matched ↔ backed check_daa5c4dc28a9_4 e :=
  matched_iff check_daa5c4dc28a9_4 e
example : tests check_daa5c4dc28a9_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第六条（节选）　从事渔业生产活动的单位和个人应当遵守水上交通安全法规，
同一记录办理事项核对
-/
def check_8324ad2d5752_6 : Rule :=
  ⟨"从事渔业生产活动的单位和个人应当", false, .actObserve, "水上交通安全法规"⟩
theorem rule_8324ad2d5752_6 (e : Evidence) :
    review check_8324ad2d5752_6 e = .matched ↔ backed check_8324ad2d5752_6 e :=
  matched_iff check_8324ad2d5752_6 e
example : tests check_8324ad2d5752_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十四条（节选）　县级以上地方人民政府应当组织有关部门对大型城市建设项目进行交通影响评价，
同一记录办理事项核对
-/
def check_cfc84faa2a5f_24 : Rule :=
  ⟨"县级以上地方人民政府应当", false, .actOrganize, "有关部门对大型城市建设项目进行交通影响评价"⟩
theorem rule_cfc84faa2a5f_24 (e : Evidence) :
    review check_cfc84faa2a5f_24 e = .matched ↔ backed check_cfc84faa2a5f_24 e :=
  matched_iff check_cfc84faa2a5f_24 e
example : tests check_cfc84faa2a5f_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第四条（节选）　公民在行使集会、游行、示威的权利的时候，必须遵守宪法和法律，
同一记录办理事项核对
-/
def check_1f0192212018_4 : Rule :=
  ⟨"公民在行使集会、游行、示威的权利的时候，必须", false, .actObserve, "宪法和法律"⟩
theorem rule_1f0192212018_4 (e : Evidence) :
    review check_1f0192212018_4 e = .matched ↔ backed check_1f0192212018_4 e :=
  matched_iff check_1f0192212018_4 e
example : tests check_1f0192212018_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第七条（节选）　父母或者其他监护人是实施家庭教育的主体，应当履行家庭教育义务，
同一记录办理事项核对
-/
def check_a6192947366f_7 : Rule :=
  ⟨"父母或者其他监护人是实施家庭教育的主体，应当", false, .actFulfill, "家庭教育义务"⟩
theorem rule_a6192947366f_7 (e : Evidence) :
    review check_a6192947366f_7 e = .matched ↔ backed check_a6192947366f_7 e :=
  matched_iff check_a6192947366f_7 e
example : tests check_a6192947366f_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十五条（节选）　广播、电视、报刊、网络等媒体应当开展经常性的家庭教育公益性宣传，
同一记录办理事项核对
-/
def check_a6192947366f_35 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "经常性的家庭教育公益性宣传"⟩
theorem rule_a6192947366f_35 (e : Evidence) :
    review check_a6192947366f_35 e = .matched ↔ backed check_a6192947366f_35 e :=
  matched_iff check_a6192947366f_35 e
example : tests check_a6192947366f_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第二十二条（节选）　地方各级人民政府及有关部门应当落实社会风险防控责任制，
同一记录办理事项核对
-/
def check_55dd285e32aa_22 : Rule :=
  ⟨"地方各级人民政府及有关部门应当", false, .actImplement, "社会风险防控责任制"⟩
theorem rule_55dd285e32aa_22 (e : Evidence) :
    review check_55dd285e32aa_22 e = .matched ↔ backed check_55dd285e32aa_22 e :=
  matched_iff check_55dd285e32aa_22 e
example : tests check_55dd285e32aa_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第三条（节选）　经营者与消费者之间买卖房屋、调换房屋产权，应当遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_63ac0f9702a5_3 : Rule :=
  ⟨"经营者与消费者之间买卖房屋、调换房屋产权，应当", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_63ac0f9702a5_3 (e : Evidence) :
    review check_63ac0f9702a5_3 e = .matched ↔ backed check_63ac0f9702a5_3 e :=
  matched_iff check_63ac0f9702a5_3 e
example : tests check_63ac0f9702a5_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第三条（节选）　实施教育督导应当遵守教育法律、法规和国家教育方针、政策，
同一记录办理事项核对
-/
def check_96bc2f7f8a28_3 : Rule :=
  ⟨"实施教育督导应当", false, .actObserve, "教育法律、法规和国家教育方针、政策"⟩
theorem rule_96bc2f7f8a28_3 (e : Evidence) :
    review check_96bc2f7f8a28_3 e = .matched ↔ backed check_96bc2f7f8a28_3 e :=
  matched_iff check_96bc2f7f8a28_3 e
example : tests check_96bc2f7f8a28_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十一条（节选）　督学实施教育督导，应当遵守教育督导的有关规定，
同一记录办理事项核对
-/
def check_96bc2f7f8a28_11 : Rule :=
  ⟨"督学实施教育督导，应当", false, .actObserve, "教育督导的有关规定"⟩
theorem rule_96bc2f7f8a28_11 (e : Evidence) :
    review check_96bc2f7f8a28_11 e = .matched ↔ backed check_96bc2f7f8a28_11 e :=
  matched_iff check_96bc2f7f8a28_11 e
example : tests check_96bc2f7f8a28_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第十条（节选）　旅游资源保护利用应当遵循可持续发展原则，
同一记录办理事项核对
-/
def check_50df47bf24e8_10 : Rule :=
  ⟨"旅游资源保护利用应当", false, .actFollow, "可持续发展原则"⟩
theorem rule_50df47bf24e8_10 (e : Evidence) :
    review check_50df47bf24e8_10 e = .matched ↔ backed check_50df47bf24e8_10 e :=
  matched_iff check_50df47bf24e8_10 e
example : tests check_50df47bf24e8_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六条（节选）　未成年人应当遵守法律、法规和社会公德，
同一记录办理事项核对
-/
def check_db4030f7699c_6 : Rule :=
  ⟨"未成年人应当", false, .actObserve, "法律、法规和社会公德"⟩
theorem rule_db4030f7699c_6 (e : Evidence) :
    review check_db4030f7699c_6 e = .matched ↔ backed check_db4030f7699c_6 e :=
  matched_iff check_db4030f7699c_6 e
example : tests check_db4030f7699c_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二十七条（节选）　学校、幼儿园应当建立健全家庭教育指导工作制度，
同一记录办理事项核对
-/
def check_db4030f7699c_27 : Rule :=
  ⟨"学校、幼儿园应当", false, .actBuildAndImprove, "家庭教育指导工作制度"⟩
theorem rule_db4030f7699c_27 (e : Evidence) :
    review check_db4030f7699c_27 e = .matched ↔ backed check_db4030f7699c_27 e :=
  matched_iff check_db4030f7699c_27 e
example : tests check_db4030f7699c_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第七条（节选）　县级以上地方人民政府各部门及乡（镇）人民政府、街道办事处，应当健全机关内部效能建设工作机制，
同一记录办理事项核对
-/
def check_711703063382_7 : Rule :=
  ⟨"县级以上地方人民政府各部门及乡（镇）人民政府、街道办事处，应当", false, .actStrengthen, "机关内部效能建设工作机制"⟩
theorem rule_711703063382_7 (e : Evidence) :
    review check_711703063382_7 e = .matched ↔ backed check_711703063382_7 e :=
  matched_iff check_711703063382_7 e
example : tests check_711703063382_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第八条（节选）　村庄和集镇必须编制规划（以下简称村镇规划），
同一记录办理事项核对
-/
def check_75a7ddc08d4e_8 : Rule :=
  ⟨"村庄和集镇必须", false, .actPrepare, "规划（以下简称村镇规划）"⟩
theorem rule_75a7ddc08d4e_8 (e : Evidence) :
    review check_75a7ddc08d4e_8 e = .matched ↔ backed check_75a7ddc08d4e_8 e :=
  matched_iff check_75a7ddc08d4e_8 e
example : tests check_75a7ddc08d4e_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十六条（节选）　在村镇进行建设的单位和个人应当缴纳村镇基础设施配套费。
同一记录办理事项核对
-/
def check_75a7ddc08d4e_26 : Rule :=
  ⟨"在村镇进行建设的单位和个人应当", false, .actPay, "村镇基础设施配套费"⟩
theorem rule_75a7ddc08d4e_26 (e : Evidence) :
    review check_75a7ddc08d4e_26 e = .matched ↔ backed check_75a7ddc08d4e_26 e :=
  matched_iff check_75a7ddc08d4e_26 e
example : tests check_75a7ddc08d4e_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二十七条（节选）　村集体财务活动应当接受村务监督小组监督。
同一记录办理事项核对
-/
def check_a4e5b9f52cc8_27 : Rule :=
  ⟨"村集体财务活动应当", false, .actUndergo, "村务监督小组监督"⟩
theorem rule_a4e5b9f52cc8_27 (e : Evidence) :
    review check_a4e5b9f52cc8_27 e = .matched ↔ backed check_a4e5b9f52cc8_27 e :=
  matched_iff check_a4e5b9f52cc8_27 e
example : tests check_a4e5b9f52cc8_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第十七条（节选）　依法取得的森林、林木、林地所有权或者使用权，未取得《中华人民共和国林权证》的，应当申请林权初始登记。
同一记录办理事项核对
-/
def check_b1c0ba6a5e92_17 : Rule :=
  ⟨"依法取得的森林、林木、林地所有权或者使用权，未取得《中华人民共和国林权证》的，应当", false, .actApplyFor, "林权初始登记"⟩
theorem rule_b1c0ba6a5e92_17 (e : Evidence) :
    review check_b1c0ba6a5e92_17 e = .matched ↔ backed check_b1c0ba6a5e92_17 e :=
  matched_iff check_b1c0ba6a5e92_17 e
example : tests check_b1c0ba6a5e92_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第十五条（节选）　管理属于国家所有的档案的工作人员应当接受岗位培训，
同一记录办理事项核对
-/
def check_e1e500a7f7be_15 : Rule :=
  ⟨"管理属于国家所有的档案的工作人员应当", false, .actUndergo, "岗位培训"⟩
theorem rule_e1e500a7f7be_15 (e : Evidence) :
    review check_e1e500a7f7be_15 e = .matched ↔ backed check_e1e500a7f7be_15 e :=
  matched_iff check_e1e500a7f7be_15 e
example : tests check_e1e500a7f7be_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第二十八条（节选）　森林火灾扑灭后，当地人民政府森林防火指挥机构应当组织火灾扑救队伍对火灾现场进行全面检查、清理余火，
同一记录办理事项核对
-/
def check_7241dc953955_28 : Rule :=
  ⟨"森林火灾扑灭后，当地人民政府森林防火指挥机构应当", false, .actOrganize, "火灾扑救队伍对火灾现场进行全面检查、清理余火"⟩
theorem rule_7241dc953955_28 (e : Evidence) :
    review check_7241dc953955_28 e = .matched ↔ backed check_7241dc953955_28 e :=
  matched_iff check_7241dc953955_28 e
example : tests check_7241dc953955_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第三条（节选）　县级以上地方人民政府有关部门所属的气象台站，应当接受同级气象主管机构对其气象工作的指导、监督和行业管理。
同一记录办理事项核对
-/
def check_3ff2f7382de5_3 : Rule :=
  ⟨"县级以上地方人民政府有关部门所属的气象台站，应当", false, .actUndergo, "同级气象主管机构对其气象工作的指导、监督和行业管理"⟩
theorem rule_3ff2f7382de5_3 (e : Evidence) :
    review check_3ff2f7382de5_3 e = .matched ↔ backed check_3ff2f7382de5_3 e :=
  matched_iff check_3ff2f7382de5_3 e
example : tests check_3ff2f7382de5_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第二十一条（节选）　依法应当编制水土保持方案报告书、报告表的生产建设项目，
同一记录办理事项核对
-/
def check_2b2492101078_21 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案报告书、报告表的生产建设项目"⟩
theorem rule_2b2492101078_21 (e : Evidence) :
    review check_2b2492101078_21 e = .matched ↔ backed check_2b2492101078_21 e :=
  matched_iff check_2b2492101078_21 e
example : tests check_2b2492101078_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第二十二条（节选）　依法应当编制水土保持方案的生产建设项目，
同一记录办理事项核对
-/
def check_2b2492101078_22 : Rule :=
  ⟨"依法应当", false, .actPrepare, "水土保持方案的生产建设项目"⟩
theorem rule_2b2492101078_22 (e : Evidence) :
    review check_2b2492101078_22 e = .matched ↔ backed check_2b2492101078_22 e :=
  matched_iff check_2b2492101078_22 e
example : tests check_2b2492101078_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第二条（节选）　法治宣传教育应当健全完善政府实施、部门负责、全社会共同参与的法治宣传教育工作体制。
同一记录办理事项核对
-/
def check_a256317e1ab8_2 : Rule :=
  ⟨"法治宣传教育应当", false, .actStrengthen, "完善政府实施、部门负责、全社会共同参与的法治宣传教育工作体制"⟩
theorem rule_a256317e1ab8_2 (e : Evidence) :
    review check_a256317e1ab8_2 e = .matched ↔ backed check_a256317e1ab8_2 e :=
  matched_iff check_a256317e1ab8_2 e
example : tests check_a256317e1ab8_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第十四条（节选）　但海洋功能区划确定用于非渔业养殖的海域，在尚未开发利用期间，且不影响海洋功能区划实施的，可以批准用于一年以内的短期渔业养殖生产。
同一记录可选事项核对
-/
def check_5d90097a694d_14 : Rule :=
  ⟨"但海洋功能区划确定用于非渔业养殖的海域，在尚未开发利用期间，且不影响海洋功能区划实施的，可以", true, .actApprove, "用于一年以内的短期渔业养殖生产"⟩
theorem rule_5d90097a694d_14 (e : Evidence) :
    review check_5d90097a694d_14 e = .matched ↔ backed check_5d90097a694d_14 e :=
  matched_iff check_5d90097a694d_14 e
example : tests check_5d90097a694d_14 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .matched, .unused, .unused] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第四十二条（节选）　水上消防任务较重的地区应当建立水上国家综合性消防救援队，
同一记录办理事项核对
-/
def check_ef8e53219b83_42 : Rule :=
  ⟨"水上消防任务较重的地区应当", false, .actBuild, "水上国家综合性消防救援队"⟩
theorem rule_ef8e53219b83_42 (e : Evidence) :
    review check_ef8e53219b83_42 e = .matched ↔ backed check_ef8e53219b83_42 e :=
  matched_iff check_ef8e53219b83_42 e
example : tests check_ef8e53219b83_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第三十四条（节选）　燃气用户应当遵守安全用气规则，
同一记录办理事项核对
-/
def check_1289ae3a3fe4_34 : Rule :=
  ⟨"燃气用户应当", false, .actObserve, "安全用气规则"⟩
theorem rule_1289ae3a3fe4_34 (e : Evidence) :
    review check_1289ae3a3fe4_34 e = .matched ↔ backed check_1289ae3a3fe4_34 e :=
  matched_iff check_1289ae3a3fe4_34 e
example : tests check_1289ae3a3fe4_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第十七条（节选）　同一个物业服务区域内分期开发的物业在分期开发期间成立业主委员会的，业主大会议事规则应当明确本物业服务区域的业主委员会委员总数，
同一记录办理事项核对
-/
def check_52156570acf2_17 : Rule :=
  ⟨"同一个物业服务区域内分期开发的物业在分期开发期间成立业主委员会的，业主大会议事规则应当", false, .actSpecify, "本物业服务区域的业主委员会委员总数"⟩
theorem rule_52156570acf2_17 (e : Evidence) :
    review check_52156570acf2_17 e = .matched ↔ backed check_52156570acf2_17 e :=
  matched_iff check_52156570acf2_17 e
example : tests check_52156570acf2_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第三条（节选）　生态公益林的保护和管理应当遵循生态优先、严格保护、责权统一、适当利用、合理补偿的原则,以提高森林质量和生态服务功能为目标，
同一记录办理事项核对
-/
def check_f4396bc09c9d_3 : Rule :=
  ⟨"生态公益林的保护和管理应当", false, .actFollow, "生态优先、严格保护、责权统一、适当利用、合理补偿的原则,以提高森林质量和生态服务功能为目标"⟩
theorem rule_f4396bc09c9d_3 (e : Evidence) :
    review check_f4396bc09c9d_3 e = .matched ↔ backed check_f4396bc09c9d_3 e :=
  matched_iff check_f4396bc09c9d_3 e
example : tests check_f4396bc09c9d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十三条（节选）　建设变配电站房、备用发电机用房应当设置防水排涝设施，
同一记录办理事项核对
-/
def check_e3195043a382_13 : Rule :=
  ⟨"建设变配电站房、备用发电机用房应当", false, .actSetUp, "防水排涝设施"⟩
theorem rule_e3195043a382_13 (e : Evidence) :
    review check_e3195043a382_13 e = .matched ↔ backed check_e3195043a382_13 e :=
  matched_iff check_e3195043a382_13 e
example : tests check_e3195043a382_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十七条（节选）　在本省销售进口电梯，制造单位未在境内设立直销机构的，应当明确在境内注册的代理商，
同一记录办理事项核对
-/
def check_28cf3d04b0e9_17 : Rule :=
  ⟨"在本省销售进口电梯，制造单位未在境内设立直销机构的，应当", false, .actSpecify, "在境内注册的代理商"⟩
theorem rule_28cf3d04b0e9_17 (e : Evidence) :
    review check_28cf3d04b0e9_17 e = .matched ↔ backed check_28cf3d04b0e9_17 e :=
  matched_iff check_28cf3d04b0e9_17 e
example : tests check_28cf3d04b0e9_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十八条（节选）　县级以上地方人民政府农业农村、林业主管部门应当建立健全监督管理制度，
同一记录办理事项核对
-/
def check_8bdf4ba8a836_28 : Rule :=
  ⟨"县级以上地方人民政府农业农村、林业主管部门应当", false, .actBuildAndImprove, "监督管理制度"⟩
theorem rule_8bdf4ba8a836_28 (e : Evidence) :
    review check_8bdf4ba8a836_28 e = .matched ↔ backed check_8bdf4ba8a836_28 e :=
  matched_iff check_8bdf4ba8a836_28 e
example : tests check_8bdf4ba8a836_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第三十五条（节选）　县级以上地方人民政府农业农村、林业主管部门所属种子管理机构，应当开展新品种试验、示范、推广等工作，
同一记录办理事项核对
-/
def check_8bdf4ba8a836_35 : Rule :=
  ⟨"县级以上地方人民政府农业农村、林业主管部门所属种子管理机构，应当", false, .actCarryOut, "新品种试验、示范、推广等工作"⟩
theorem rule_8bdf4ba8a836_35 (e : Evidence) :
    review check_8bdf4ba8a836_35 e = .matched ↔ backed check_8bdf4ba8a836_35 e :=
  matched_iff check_8bdf4ba8a836_35 e
example : tests check_8bdf4ba8a836_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十四条（节选）　省级科学技术经费中应当安排专项资金用于支持闽台科学技术交流与合作，
同一记录办理事项核对
-/
def check_4463078aba46_44 : Rule :=
  ⟨"省级科学技术经费中应当", false, .actArrange, "专项资金用于支持闽台科学技术交流与合作"⟩
theorem rule_4463078aba46_44 (e : Evidence) :
    review check_4463078aba46_44 e = .matched ↔ backed check_4463078aba46_44 e :=
  matched_iff check_4463078aba46_44 e
example : tests check_4463078aba46_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第三十四条（节选）　国家统计局派出的调查机构在本省依法开展统计活动，地方各级人民政府应当提供必要保障，
同一记录办理事项核对
-/
def check_94ec5413429e_34 : Rule :=
  ⟨"国家统计局派出的调查机构在本省依法开展统计活动，地方各级人民政府应当", false, .actSupply, "必要保障"⟩
theorem rule_94ec5413429e_34 (e : Evidence) :
    review check_94ec5413429e_34 e = .matched ↔ backed check_94ec5413429e_34 e :=
  matched_iff check_94ec5413429e_34 e
example : tests check_94ec5413429e_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十一条（节选）　老年人的子女以及其他负有赡养义务的人，应当履行赡养义务，
同一记录办理事项核对
-/
def check_852b3b54a213_11 : Rule :=
  ⟨"老年人的子女以及其他负有赡养义务的人，应当", false, .actFulfill, "赡养义务"⟩
theorem rule_852b3b54a213_11 (e : Evidence) :
    review check_852b3b54a213_11 e = .matched ↔ backed check_852b3b54a213_11 e :=
  matched_iff check_852b3b54a213_11 e
example : tests check_852b3b54a213_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十九条（节选）　公园、城区主要街道两侧、居民小区等公共场所,应当设置老年人休息座椅。
同一记录办理事项核对
-/
def check_852b3b54a213_59 : Rule :=
  ⟨"公园、城区主要街道两侧、居民小区等公共场所,应当", false, .actSetUp, "老年人休息座椅"⟩
theorem rule_852b3b54a213_59 (e : Evidence) :
    review check_852b3b54a213_59 e = .matched ↔ backed check_852b3b54a213_59 e :=
  matched_iff check_852b3b54a213_59 e
example : tests check_852b3b54a213_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省职务科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43be0afc6c64
原文节选
第一条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校等事业单位（以下简称事业单位）应当建立职务科技成果赋权管理制度，
同一记录办理事项核对
-/
def check_0b7806a00ffb_1 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校等事业单位（以下简称事业单位）应当", false, .actBuild, "职务科技成果赋权管理制度"⟩
theorem rule_0b7806a00ffb_1 (e : Evidence) :
    review check_0b7806a00ffb_1 e = .matched ↔ backed check_0b7806a00ffb_1 e :=
  matched_iff check_0b7806a00ffb_1 e
example : tests check_0b7806a00ffb_1 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第三十六条（节选）　用于航道行政执法专用船舶、车辆，应当设置统一标志和示警灯。
同一记录办理事项核对
-/
def check_8279be21f511_36 : Rule :=
  ⟨"用于航道行政执法专用船舶、车辆，应当", false, .actSetUp, "统一标志和示警灯"⟩
theorem rule_8279be21f511_36 (e : Evidence) :
    review check_8279be21f511_36 e = .matched ↔ backed check_8279be21f511_36 e :=
  matched_iff check_8279be21f511_36 e
example : tests check_8279be21f511_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二十四条（节选）　省人民政府财政、价格主管部门应当建立收费评估制度，
同一记录办理事项核对
-/
def check_f3d71c1a3787_24 : Rule :=
  ⟨"省人民政府财政、价格主管部门应当", false, .actBuild, "收费评估制度"⟩
theorem rule_f3d71c1a3787_24 (e : Evidence) :
    review check_f3d71c1a3787_24 e = .matched ↔ backed check_f3d71c1a3787_24 e :=
  matched_iff check_f3d71c1a3787_24 e
example : tests check_f3d71c1a3787_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二十六条（节选）　财政、价格主管部门应当设立举报投诉电话，
同一记录办理事项核对
-/
def check_f3d71c1a3787_26 : Rule :=
  ⟨"财政、价格主管部门应当", false, .actCreate, "举报投诉电话"⟩
theorem rule_f3d71c1a3787_26 (e : Evidence) :
    review check_f3d71c1a3787_26 e = .matched ↔ backed check_f3d71c1a3787_26 e :=
  matched_iff check_f3d71c1a3787_26 e
example : tests check_f3d71c1a3787_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第七条（节选）　地方各级人民政府及有关部门、新闻媒体应当开展城乡规划及有关法律法规的宣传、教育工作，
同一记录办理事项核对
-/
def check_bb9214469b24_7 : Rule :=
  ⟨"地方各级人民政府及有关部门、新闻媒体应当", false, .actCarryOut, "城乡规划及有关法律法规的宣传、教育工作"⟩
theorem rule_bb9214469b24_7 (e : Evidence) :
    review check_bb9214469b24_7 e = .matched ↔ backed check_bb9214469b24_7 e :=
  matched_iff check_bb9214469b24_7 e
example : tests check_bb9214469b24_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第五十一条（节选）　道路运输以及道路运输相关业务经营者是道路运输安全的责任主体，其主要负责人是本企业道路运输安全的第一责任人，应当履行法律法规规定的职责。
同一记录办理事项核对
-/
def check_5a4237eca946_51 : Rule :=
  ⟨"道路运输以及道路运输相关业务经营者是道路运输安全的责任主体，其主要负责人是本企业道路运输安全的第一责任人，应当", false, .actFulfill, "法律法规规定的职责"⟩
theorem rule_5a4237eca946_51 (e : Evidence) :
    review check_5a4237eca946_51 e = .matched ↔ backed check_5a4237eca946_51 e :=
  matched_iff check_5a4237eca946_51 e
example : tests check_5a4237eca946_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五十一条（节选）　闽江、九龙江流域县级以上地方人民政府应当开展对所属部门和下级人民政府贯彻实施本条例情况的监督检查，
同一记录办理事项核对
-/
def check_c69bb6a47609_51 : Rule :=
  ⟨"闽江、九龙江流域县级以上地方人民政府应当", false, .actCarryOut, "对所属部门和下级人民政府贯彻实施本条例情况的监督检查"⟩
theorem rule_c69bb6a47609_51 (e : Evidence) :
    review check_c69bb6a47609_51 e = .matched ↔ backed check_c69bb6a47609_51 e :=
  matched_iff check_c69bb6a47609_51 e
example : tests check_c69bb6a47609_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十五条（节选）　位于地震重点监视防御区的城市以及位于复杂工程地质条件区域内的新建开发区，应当开展地震小区划工作。
同一记录办理事项核对
-/
def check_184ed64d7549_25 : Rule :=
  ⟨"位于地震重点监视防御区的城市以及位于复杂工程地质条件区域内的新建开发区，应当", false, .actCarryOut, "地震小区划工作"⟩
theorem rule_184ed64d7549_25 (e : Evidence) :
    review check_184ed64d7549_25 e = .matched ↔ backed check_184ed64d7549_25 e :=
  matched_iff check_184ed64d7549_25 e
example : tests check_184ed64d7549_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第十三条（节选）　省、设区的市人民政府文化主管部门应当建立非物质文化遗产专家库，
同一记录办理事项核对
-/
def check_a7b32e078eb1_13 : Rule :=
  ⟨"省、设区的市人民政府文化主管部门应当", false, .actBuild, "非物质文化遗产专家库"⟩
theorem rule_a7b32e078eb1_13 (e : Evidence) :
    review check_a7b32e078eb1_13 e = .matched ↔ backed check_a7b32e078eb1_13 e :=
  matched_iff check_a7b32e078eb1_13 e
example : tests check_a7b32e078eb1_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
