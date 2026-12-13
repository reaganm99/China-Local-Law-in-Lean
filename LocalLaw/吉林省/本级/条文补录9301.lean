import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第二十三条（节选）　经营性人力资源服务机构从事下列职业中介活动的，应当依法向其所在地的县级以上人民政府人力资源社会保障部门申请行政许可，取得人力资源服务许可证：（一）为劳动者介绍用人单位；（二）为用人单位和居民家庭推荐劳动者；（三）组织职业招聘洽谈会；（四）根据国家有关规定从事互联网职业信息服务；（五）开展人才寻访服务；（六）法律、法规规定的其他业务。
按项核对办理要求
-/
def check_e3d8dc5376ba_23 : Rule :=
  ⟨"经营性人力资源服务机构从事下列职业中介活动的，应当依法向其所在地的县级以上人民政府人力资源社会保障部门申请行政许可，取得人力资源服务许可证：", .duty, ["为劳动者介绍用人单位", "为用人单位和居民家庭推荐劳动者", "组织职业招聘洽谈会", "根据国家有关规定从事互联网职业信息服务", "开展人才寻访服务", "法律、法规规定的其他业务"]⟩
theorem rule_e3d8dc5376ba_23 (i : Nat) (e : Evidence) :
    review check_e3d8dc5376ba_23 i e = positive check_e3d8dc5376ba_23.mode ↔
    e.scope check_e3d8dc5376ba_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e3d8dc5376ba_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e3d8dc5376ba_23 i e
example : tests check_e3d8dc5376ba_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二十七条（节选）　产品标签应当标注下列内容：（一）产品名称、规格、净含量、食用方法、生产日期、保质期；（二）加工者和经营者的名称、地址、联系方式；（三）产品标准代号；（四）贮存条件；（五）使用的添加剂在国家标准中的通用名称；（六）法律法规或者产品标准中规定应当注明的其他事项。
按项核对办理要求
-/
def check_2e4d9cf7473b_27 : Rule :=
  ⟨"产品标签应当标注下列内容：", .duty, ["产品名称、规格、净含量、食用方法、生产日期、保质期", "加工者和经营者的名称、地址、联系方式", "产品标准代号", "贮存条件", "使用的添加剂在国家标准中的通用名称", "法律法规或者产品标准中规定应当注明的其他事项"]⟩
theorem rule_2e4d9cf7473b_27 (i : Nat) (e : Evidence) :
    review check_2e4d9cf7473b_27 i e = positive check_2e4d9cf7473b_27.mode ↔
    e.scope check_2e4d9cf7473b_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e4d9cf7473b_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e4d9cf7473b_27 i e
example : tests check_2e4d9cf7473b_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十八条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于国有资产管理情况的报告；（五）省人民政府关于金融工作有关情况的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案办理和审议结果的报告；（八）关于省人民代表大会会议代表建议、批评和意见办理情况的报告；（九）常务委员会法制工作委员会关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_f38deb8c9401_28 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "省人民政府关于金融工作有关情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案办理和审议结果的报告", "关于省人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_f38deb8c9401_28 (i : Nat) (e : Evidence) :
    review check_f38deb8c9401_28 i e = positive check_f38deb8c9401_28.mode ↔
    e.scope check_f38deb8c9401_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f38deb8c9401_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f38deb8c9401_28 i e
example : tests check_f38deb8c9401_28 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_d63fdf5fb53d_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_d63fdf5fb53d_13 (i : Nat) (e : Evidence) :
    review check_d63fdf5fb53d_13 i e = positive check_d63fdf5fb53d_13.mode ↔
    e.scope check_d63fdf5fb53d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d63fdf5fb53d_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d63fdf5fb53d_13 i e
example : tests check_d63fdf5fb53d_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第十九条（节选）　工资集体协商应当综合参考下列因素：（一）当地县级以上人民政府人力资源和社会保障行政部门发布的企业工资指导线、人力资源市场工资指导价位；（二）地区、行业、企业的人工成本水平；（三）地区、行业的职工平均工资水平；（四）本地区城镇居民消费价格指数；（五）企业劳动生产率和经济效益；（六）上年度企业职工工资总额和职工平均工资水平；（七）其他有关情况。
按项核对办理要求
-/
def check_044effc70ce4_19 : Rule :=
  ⟨"工资集体协商应当综合参考下列因素：", .duty, ["当地县级以上人民政府人力资源和社会保障行政部门发布的企业工资指导线、人力资源市场工资指导价位", "地区、行业、企业的人工成本水平", "地区、行业的职工平均工资水平", "本地区城镇居民消费价格指数", "企业劳动生产率和经济效益", "上年度企业职工工资总额和职工平均工资水平", "其他有关情况"]⟩
theorem rule_044effc70ce4_19 (i : Nat) (e : Evidence) :
    review check_044effc70ce4_19 i e = positive check_044effc70ce4_19.mode ↔
    e.scope check_044effc70ce4_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_044effc70ce4_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_044effc70ce4_19 i e
example : tests check_044effc70ce4_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第九十条（节选）　县级以上人民政府营商环境建设主管部门可以依法采取下列方式，开展营商环境监督工作：（一）组织重点督查、专项检查、个别抽查、明察暗访；（二）向有关单位和个人了解情况，收集、调取证据；（三）约谈有关单位负责人；（四）向有权机关提出处理建议；（五）法律、法规规定的其他监督方式。
按项核对可选方式
-/
def check_f3f86511181f_90 : Rule :=
  ⟨"县级以上人民政府营商环境建设主管部门可以依法采取下列方式，开展营商环境监督工作：", .option, ["组织重点督查、专项检查、个别抽查、明察暗访", "向有关单位和个人了解情况，收集、调取证据", "约谈有关单位负责人", "向有权机关提出处理建议", "法律、法规规定的其他监督方式"]⟩
theorem rule_f3f86511181f_90 (i : Nat) (e : Evidence) :
    review check_f3f86511181f_90 i e = positive check_f3f86511181f_90.mode ↔
    e.scope check_f3f86511181f_90.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3f86511181f_90 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3f86511181f_90 i e
example : tests check_f3f86511181f_90 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十八条（节选）　鼓励科技成果转化服务机构提供下列服务：（一）科技成果信息的搜集、筛选、分析、加工；（二）科技成果的交易代理；（三）科技成果的价值评估；（四）科技成果转化人才培训；（五）科技创业孵化服务；（六）科技成果转化的其他服务。
按项核对政策支持
-/
def check_4624ad00a18e_28 : Rule :=
  ⟨"鼓励科技成果转化服务机构提供下列服务：", .support, ["科技成果信息的搜集、筛选、分析、加工", "科技成果的交易代理", "科技成果的价值评估", "科技成果转化人才培训", "科技创业孵化服务", "科技成果转化的其他服务"]⟩
theorem rule_4624ad00a18e_28 (i : Nat) (e : Evidence) :
    review check_4624ad00a18e_28 i e = positive check_4624ad00a18e_28.mode ↔
    e.scope check_4624ad00a18e_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4624ad00a18e_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4624ad00a18e_28 i e
example : tests check_4624ad00a18e_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第八条（节选）　各级人民政府应当按照国家和省有关标准、规定，建设下列公共文化设施：（一）设区的市、自治州应当建设公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆、体育场馆、工人文化宫、青少年宫、老年活动中心、妇女儿童活动中心、广播电视播出传输覆盖设施等公共文化设施，具备相应条件和资源的，应当建设非物质文化遗产展示场所；（二）县（市、区）应当建设公共图书馆、文化馆、体育场馆、青少年宫、公共阅报栏（屏）、科普画廊、广播电视播出传输覆盖设施等公共文化设施，具备相应条件和资源的，应当建设博物馆、美术馆等公共文化设施；（三）乡镇（街道）应当依托综合服务中心建设综合性文化服务中心，其设施建设、设备配置和人员配备不低于国家颁布的乡镇（街道）综合文化站建设标准；（四）村（社区）应当依托村（居）民委员会公共设施建设村（社区）综合性文化服务中心。
按项核对办理要求
-/
def check_46c110c3a547_8 : Rule :=
  ⟨"各级人民政府应当按照国家和省有关标准、规定，建设下列公共文化设施：", .duty, ["设区的市、自治州应当建设公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆、体育场馆、工人文化宫、青少年宫、老年活动中心、妇女儿童活动中心、广播电视播出传输覆盖设施等公共文化设施，具备相应条件和资源的，应当建设非物质文化遗产展示场所", "县（市、区）应当建设公共图书馆、文化馆、体育场馆、青少年宫、公共阅报栏（屏）、科普画廊、广播电视播出传输覆盖设施等公共文化设施，具备相应条件和资源的，应当建设博物馆、美术馆等公共文化设施", "乡镇（街道）应当依托综合服务中心建设综合性文化服务中心，其设施建设、设备配置和人员配备不低于国家颁布的乡镇（街道）综合文化站建设标准", "村（社区）应当依托村（居）民委员会公共设施建设村（社区）综合性文化服务中心"]⟩
theorem rule_46c110c3a547_8 (i : Nat) (e : Evidence) :
    review check_46c110c3a547_8 i e = positive check_46c110c3a547_8.mode ↔
    e.scope check_46c110c3a547_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46c110c3a547_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_46c110c3a547_8 i e
example : tests check_46c110c3a547_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十八条（节选）　符合下列条件的公证申请，公证机构应当予以受理：（一）当事人与该公证有利害关系；（二）当事人之间对该公证无争议；（三）该公证属于本条例第十四条规定的公证业务范围；（四）该公证符合本条例第二十二条的规定和属于该公证机构执业区域。
按项核对办理要求
-/
def check_250f28f7f8c9_28 : Rule :=
  ⟨"符合下列条件的公证申请，公证机构应当予以受理：", .duty, ["当事人与该公证有利害关系", "当事人之间对该公证无争议", "该公证属于本条例第十四条规定的公证业务范围", "该公证符合本条例第二十二条的规定和属于该公证机构执业区域"]⟩
theorem rule_250f28f7f8c9_28 (i : Nat) (e : Evidence) :
    review check_250f28f7f8c9_28 i e = positive check_250f28f7f8c9_28.mode ↔
    e.scope check_250f28f7f8c9_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_250f28f7f8c9_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_250f28f7f8c9_28 i e
example : tests check_250f28f7f8c9_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第三十八条（节选）　公证协会应当根据不同情况，按照以下规定处理投诉事项：（一）认为公证机构撤销或者不予撤销公证书的复查决定正确的，对投诉人请求不予支持；（二）认为公证机构撤销或者不予撤销复查决定错误的，对投诉人的请求予以支持，书面建议被投诉人撤销原复查决定，重新作出复查决定；（三）认为公证机构撤销或者不予撤销公证书的复查决定不适当或者有疑义的，书面建议被投诉人就原公证争议重新进行复查。
按项核对办理要求
-/
def check_250f28f7f8c9_38 : Rule :=
  ⟨"公证协会应当根据不同情况，按照以下规定处理投诉事项：", .duty, ["认为公证机构撤销或者不予撤销公证书的复查决定正确的，对投诉人请求不予支持", "认为公证机构撤销或者不予撤销复查决定错误的，对投诉人的请求予以支持，书面建议被投诉人撤销原复查决定，重新作出复查决定", "认为公证机构撤销或者不予撤销公证书的复查决定不适当或者有疑义的，书面建议被投诉人就原公证争议重新进行复查"]⟩
theorem rule_250f28f7f8c9_38 (i : Nat) (e : Evidence) :
    review check_250f28f7f8c9_38 i e = positive check_250f28f7f8c9_38.mode ↔
    e.scope check_250f28f7f8c9_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_250f28f7f8c9_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_250f28f7f8c9_38 i e
example : tests check_250f28f7f8c9_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第四十二条（节选）　各级人民政府鼓励、扶持下列为农业机械化服务的活动：（一）开办农业机械化信息网络、农业机械化示范区；（二）建立基层农业机械技术推广组织、农业机械生产合作社、农业机械作业公司、农业机械租赁公司、农业机械作业服务协会；（三）组织使用农业机械的单位和个人实行联合经营或者合作经营。
按项核对政策支持
-/
def check_5659c0141131_42 : Rule :=
  ⟨"各级人民政府鼓励、扶持下列为农业机械化服务的活动：", .support, ["开办农业机械化信息网络、农业机械化示范区", "建立基层农业机械技术推广组织、农业机械生产合作社、农业机械作业公司、农业机械租赁公司、农业机械作业服务协会", "组织使用农业机械的单位和个人实行联合经营或者合作经营"]⟩
theorem rule_5659c0141131_42 (i : Nat) (e : Evidence) :
    review check_5659c0141131_42 i e = positive check_5659c0141131_42.mode ↔
    e.scope check_5659c0141131_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5659c0141131_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5659c0141131_42 i e
example : tests check_5659c0141131_42 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第五条（节选）　农村土地承包经营管理遵循下列原则：（一）坚持民主协商、公开、公平、公正；（二）兼顾国家、集体、个人三者利益；（三）合理开发、保护和可持续利用土地资源；（四）有利于土地承包经营权依法流转；（五）承包程序合法；（六）遵守有关法律、法规。
按项核对办理规定
-/
def check_a225ee1f527c_5 : Rule :=
  ⟨"农村土地承包经营管理遵循下列原则：", .standard, ["坚持民主协商、公开、公平、公正", "兼顾国家、集体、个人三者利益", "合理开发、保护和可持续利用土地资源", "有利于土地承包经营权依法流转", "承包程序合法", "遵守有关法律、法规"]⟩
theorem rule_a225ee1f527c_5 (i : Nat) (e : Evidence) :
    review check_a225ee1f527c_5 i e = positive check_a225ee1f527c_5.mode ↔
    e.scope check_a225ee1f527c_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a225ee1f527c_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a225ee1f527c_5 i e
example : tests check_a225ee1f527c_5 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第九条（节选）　承包不同的生产资料，按照下列规定确定承包者：（一）集体经济组织决定平均承包的耕地以及其他生产资料，由该组织成员平均承包；（二）非平均承包的生产资料，通过招标的方式在该组织成员中，择优确定承包者；（三）集体经济组织成员均不承包的生产资料，通过招标的方式在该组织以外，择优确定承包者。
按项核对办理规定
-/
def check_4d9ebb1a4ac5_9 : Rule :=
  ⟨"承包不同的生产资料，按照下列规定确定承包者：", .standard, ["集体经济组织决定平均承包的耕地以及其他生产资料，由该组织成员平均承包", "非平均承包的生产资料，通过招标的方式在该组织成员中，择优确定承包者", "集体经济组织成员均不承包的生产资料，通过招标的方式在该组织以外，择优确定承包者"]⟩
theorem rule_4d9ebb1a4ac5_9 (i : Nat) (e : Evidence) :
    review check_4d9ebb1a4ac5_9 i e = positive check_4d9ebb1a4ac5_9.mode ↔
    e.scope check_4d9ebb1a4ac5_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d9ebb1a4ac5_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d9ebb1a4ac5_9 i e
example : tests check_4d9ebb1a4ac5_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十四条（节选）　在承包合同中，关于承包非平均承包的生产资料的规定，除应当符合本条例其他有关规定之外，还要符合下列规定：（一）发包方要求担保的以及集体经济组织以外的单位和个人承包的，承包方应当提供财产担保或者由具有承保能力的保证人提供保证；（二）使用集体经济组织的生产和服务设施的，要向集体经济组织交纳使用费；（三）承包机械设备和其他固定资产的，要向集体经济组织交纳折旧费。
按项核对办理要求
-/
def check_4d9ebb1a4ac5_14 : Rule :=
  ⟨"在承包合同中，关于承包非平均承包的生产资料的规定，除应当符合本条例其他有关规定之外，还要符合下列规定：", .duty, ["发包方要求担保的以及集体经济组织以外的单位和个人承包的，承包方应当提供财产担保或者由具有承保能力的保证人提供保证", "使用集体经济组织的生产和服务设施的，要向集体经济组织交纳使用费", "承包机械设备和其他固定资产的，要向集体经济组织交纳折旧费"]⟩
theorem rule_4d9ebb1a4ac5_14 (i : Nat) (e : Evidence) :
    review check_4d9ebb1a4ac5_14 i e = positive check_4d9ebb1a4ac5_14.mode ↔
    e.scope check_4d9ebb1a4ac5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d9ebb1a4ac5_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d9ebb1a4ac5_14 i e
example : tests check_4d9ebb1a4ac5_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十九条（节选）　承包合同签订之后，发包方应当进行下列几项工作，接受集体经济组织成员对承包合同签订和履行情况的监督：（一）向集体经济组织成员公布承包合同的主要内容；（二）将承包合同中规定收取的产品、款项和使用的劳动用工统一记入会计帐内；（三）收取承包合同中规定的产品、款项和使用劳动用工时出具标准凭证；（四）承包合同期满，向集体经济组织成员公布各承包者履行承包合同的情况。
按项核对办理要求
-/
def check_4d9ebb1a4ac5_19 : Rule :=
  ⟨"承包合同签订之后，发包方应当进行下列几项工作，接受集体经济组织成员对承包合同签订和履行情况的监督：", .duty, ["向集体经济组织成员公布承包合同的主要内容", "将承包合同中规定收取的产品、款项和使用的劳动用工统一记入会计帐内", "收取承包合同中规定的产品、款项和使用劳动用工时出具标准凭证", "承包合同期满，向集体经济组织成员公布各承包者履行承包合同的情况"]⟩
theorem rule_4d9ebb1a4ac5_19 (i : Nat) (e : Evidence) :
    review check_4d9ebb1a4ac5_19 i e = positive check_4d9ebb1a4ac5_19.mode ↔
    e.scope check_4d9ebb1a4ac5_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d9ebb1a4ac5_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d9ebb1a4ac5_19 i e
example : tests check_4d9ebb1a4ac5_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十四条（节选）　下列事项必须经集体经济组织成员大会或者成员代表大会讨论通过：（一）集体经济组织年度财务预、决算；（二）集体资产经营方式、经营目标的确定和重大变更；（三）重大投资项目；（四）年度收益分配方案；（五）主要资产处置和其他重大事项。
按项核对办理要求
-/
def check_4837add5bd72_24 : Rule :=
  ⟨"下列事项必须经集体经济组织成员大会或者成员代表大会讨论通过：", .duty, ["集体经济组织年度财务预、决算", "集体资产经营方式、经营目标的确定和重大变更", "重大投资项目", "年度收益分配方案", "主要资产处置和其他重大事项"]⟩
theorem rule_4837add5bd72_24 (i : Nat) (e : Evidence) :
    review check_4837add5bd72_24 i e = positive check_4837add5bd72_24.mode ↔
    e.scope check_4837add5bd72_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4837add5bd72_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4837add5bd72_24 i e
example : tests check_4837add5bd72_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十九条（节选）　劳动者在试用期的工资按下列规定执行：（一）不得低于本单位相同岗位最低档次的工资或者本人劳动合同约定工资的百分之八十；（二）不得低于用人单位所在地的最低工资标准。
按项核对办理规定
-/
def check_3d8c3a79e706_19 : Rule :=
  ⟨"劳动者在试用期的工资按下列规定执行：", .standard, ["不得低于本单位相同岗位最低档次的工资或者本人劳动合同约定工资的百分之八十", "不得低于用人单位所在地的最低工资标准"]⟩
theorem rule_3d8c3a79e706_19 (i : Nat) (e : Evidence) :
    review check_3d8c3a79e706_19 i e = positive check_3d8c3a79e706_19.mode ↔
    e.scope check_3d8c3a79e706_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d8c3a79e706_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d8c3a79e706_19 i e
example : tests check_3d8c3a79e706_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第三十三条（节选）　用人单位与职工一方可以就下列事项订立集体合同或者专项集体合同：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）劳动安全卫生；（五）保险福利；（六）女职工权益保护；（七）工资调整机制；（八）其他事项。
按项核对可选方式
-/
def check_3d8c3a79e706_33 : Rule :=
  ⟨"用人单位与职工一方可以就下列事项订立集体合同或者专项集体合同：", .option, ["劳动报酬", "工作时间", "休息休假", "劳动安全卫生", "保险福利", "女职工权益保护", "工资调整机制", "其他事项"]⟩
theorem rule_3d8c3a79e706_33 (i : Nat) (e : Evidence) :
    review check_3d8c3a79e706_33 i e = positive check_3d8c3a79e706_33.mode ↔
    e.scope check_3d8c3a79e706_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d8c3a79e706_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3d8c3a79e706_33 i e
example : tests check_3d8c3a79e706_33 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十八条（节选）　保护规划组织编制机关按照下列规定确定：（一）历史文化名城保护规划由所在地城市、县人民政府组织编制；（二）历史文化名镇、名村保护规划由所在地县（市、区）人民政府组织编制；（三）历史文化街区保护规划由所在地城市、县人民政府组织编制；（四）历史地段保护规划由所在地县（市、区）人民政府组织编制。
按项核对办理规定
-/
def check_cb72b751a051_18 : Rule :=
  ⟨"保护规划组织编制机关按照下列规定确定：", .standard, ["历史文化名城保护规划由所在地城市、县人民政府组织编制", "历史文化名镇、名村保护规划由所在地县（市、区）人民政府组织编制", "历史文化街区保护规划由所在地城市、县人民政府组织编制", "历史地段保护规划由所在地县（市、区）人民政府组织编制"]⟩
theorem rule_cb72b751a051_18 (i : Nat) (e : Evidence) :
    review check_cb72b751a051_18 i e = positive check_cb72b751a051_18.mode ↔
    e.scope check_cb72b751a051_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cb72b751a051_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cb72b751a051_18 i e
example : tests check_cb72b751a051_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第七条（节选）　经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：（一）擅自使用与他人有一定影响的商品名称、包装、装潢等相同或者近似的标识；（二）擅自使用他人有一定影响的名称（包括简称、字号或者代表名称的标识、图形、代号等）、姓名（包括笔名、艺名、译名、网名等）；（三）擅自使用他人有一定影响的域名主体部分、网站名称、网店名称、新媒体账号名称、应用程序名称或者图标、应用软件交互界面、网页等；（四）其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为。
按项核对明列禁止
-/
def check_308f8be9c30e_7 : Rule :=
  ⟨"经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：", .ban, ["擅自使用与他人有一定影响的商品名称、包装、装潢等相同或者近似的标识", "擅自使用他人有一定影响的名称（包括简称、字号或者代表名称的标识、图形、代号等）、姓名（包括笔名、艺名、译名、网名等）", "擅自使用他人有一定影响的域名主体部分、网站名称、网店名称、新媒体账号名称、应用程序名称或者图标、应用软件交互界面、网页等", "其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为"]⟩
theorem rule_308f8be9c30e_7 (i : Nat) (e : Evidence) :
    review check_308f8be9c30e_7 i e = positive check_308f8be9c30e_7.mode ↔
    e.scope check_308f8be9c30e_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_308f8be9c30e_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_308f8be9c30e_7 i e
example : tests check_308f8be9c30e_7 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第十一条（节选）　对古树按照下列标准实行分级保护：（一）树龄五百年以上的，实行一级保护；（二）树龄三百年以上不满五百年的，实行二级保护；（三）树龄一百年以上不满三百年的，实行三级保护。
按项核对办理规定
-/
def check_0a1b5ce57a17_11 : Rule :=
  ⟨"对古树按照下列标准实行分级保护：", .standard, ["树龄五百年以上的，实行一级保护", "树龄三百年以上不满五百年的，实行二级保护", "树龄一百年以上不满三百年的，实行三级保护"]⟩
theorem rule_0a1b5ce57a17_11 (i : Nat) (e : Evidence) :
    review check_0a1b5ce57a17_11 i e = positive check_0a1b5ce57a17_11.mode ↔
    e.scope check_0a1b5ce57a17_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a1b5ce57a17_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0a1b5ce57a17_11 i e
example : tests check_0a1b5ce57a17_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第三条（节选）　根据有关法律、法规规定，人大常委会讨论、决定下列重大事项：（一）保证宪法、法律、法规以及上级人民代表大会及其常委会和本级人民代表大会的决议、决定在本行政区域内遵守和执行的重大事项；（二）本级人民代表大会授权人大常委会讨论、决定的重大事项；（三）撤销下一级人民代表大会及其常委会的不适当的决议、决定；（四）撤销本级人民政府不适当的决定和命令；（五）上一年度的本级决算；（六）本年度上一阶段国民经济和社会发展计划、预算的执行情况；（七）国民经济和社会发展计划、本级预算的调整方案；（八）上一年度预算执行和其他财政收支的审计工作报告以及审计工作报告指出的问题的整改情况；（九）国民经济和社会发展五年规划纲要实施情况的中期评估报告；（十）国民经济和社会发展五年规划纲要的调整方案；（十一）环境状况和环境保护目标完成情况以及发生的重大环境事件；（十二）国土空间规划的编制和修改；（十三）代表建议、批评和意见的办理情况；（十四）宪法、法律、法规规定由人大常委会讨论、决定的其他重大事项。
按项核对审议与决定事项
-/
def check_f34db8474072_3 : Rule :=
  ⟨"根据有关法律、法规规定，人大常委会讨论、决定下列重大事项：", .agenda, ["保证宪法、法律、法规以及上级人民代表大会及其常委会和本级人民代表大会的决议、决定在本行政区域内遵守和执行的重大事项", "本级人民代表大会授权人大常委会讨论、决定的重大事项", "撤销下一级人民代表大会及其常委会的不适当的决议、决定", "撤销本级人民政府不适当的决定和命令", "上一年度的本级决算", "本年度上一阶段国民经济和社会发展计划、预算的执行情况", "国民经济和社会发展计划、本级预算的调整方案", "上一年度预算执行和其他财政收支的审计工作报告以及审计工作报告指出的问题的整改情况", "国民经济和社会发展五年规划纲要实施情况的中期评估报告", "国民经济和社会发展五年规划纲要的调整方案", "环境状况和环境保护目标完成情况以及发生的重大环境事件", "国土空间规划的编制和修改", "代表建议、批评和意见的办理情况", "宪法、法律、法规规定由人大常委会讨论、决定的其他重大事项"]⟩
theorem rule_f34db8474072_3 (i : Nat) (e : Evidence) :
    review check_f34db8474072_3 i e = positive check_f34db8474072_3.mode ↔
    e.scope check_f34db8474072_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f34db8474072_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f34db8474072_3 i e
example : tests check_f34db8474072_3 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十三条（节选）　下列情形应当使用规范汉字：（一）影视屏幕及舞台字幕用字；（二）公共场所的设施用字；（三）名称牌、指示牌、标志牌、电子屏幕、标语（牌）、会标、告示、公文、公章、公务用名片用字；（四）招牌、广告用字；（五）企业事业组织、个体工商户名称用字；（六）在国内销售的商品的包装和说明书用字；（七）证书、奖状、奖杯、奖牌、执照、报表、标签、票据、门票用字；（八）病历、处方、体检报告用字；（九）运动会、博览会、演唱会、庆典活动等场合的用字；（十）信息处理和信息技术产品用字。
按项核对办理要求
-/
def check_df63dd0f45c9_13 : Rule :=
  ⟨"下列情形应当使用规范汉字：", .duty, ["影视屏幕及舞台字幕用字", "公共场所的设施用字", "名称牌、指示牌、标志牌、电子屏幕、标语（牌）、会标、告示、公文、公章、公务用名片用字", "招牌、广告用字", "企业事业组织、个体工商户名称用字", "在国内销售的商品的包装和说明书用字", "证书、奖状、奖杯、奖牌、执照、报表、标签、票据、门票用字", "病历、处方、体检报告用字", "运动会、博览会、演唱会、庆典活动等场合的用字", "信息处理和信息技术产品用字"]⟩
theorem rule_df63dd0f45c9_13 (i : Nat) (e : Evidence) :
    review check_df63dd0f45c9_13 i e = positive check_df63dd0f45c9_13.mode ↔
    e.scope check_df63dd0f45c9_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df63dd0f45c9_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_df63dd0f45c9_13 i e
example : tests check_df63dd0f45c9_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十二条（节选）　开发未确定使用权的国有荒山、荒地、荒滩，从事种植业、林业、畜牧业、渔业生产的，由开发单位和个人向所在地县级以上人民政府自然资源主管部门提出申请，并按照下列规定批准：(一)一次性开发土地三十五公顷以下的，由县（市）人民政府批准;(二)一次性开发土地超过三十五公顷不满七十公顷的，由市（州）人民政府批准;(三)一次性开发土地七十公顷以上的，由省人民政府批准。
按项核对办理规定
-/
def check_818527fe48c0_22 : Rule :=
  ⟨"开发未确定使用权的国有荒山、荒地、荒滩，从事种植业、林业、畜牧业、渔业生产的，由开发单位和个人向所在地县级以上人民政府自然资源主管部门提出申请，并按照下列规定批准：", .standard, ["一次性开发土地三十五公顷以下的，由县（市）人民政府批准", "一次性开发土地超过三十五公顷不满七十公顷的，由市（州）人民政府批准", "一次性开发土地七十公顷以上的，由省人民政府批准"]⟩
theorem rule_818527fe48c0_22 (i : Nat) (e : Evidence) :
    review check_818527fe48c0_22 i e = positive check_818527fe48c0_22.mode ↔
    e.scope check_818527fe48c0_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_818527fe48c0_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_818527fe48c0_22 i e
example : tests check_818527fe48c0_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十二条（节选）　下列事项，应当由省人民代表大会制定地方性法规：（一）省人民代表大会及其常务委员会议事规则；（二）省人民代表大会及其常务委员会立法程序；（三）本省特别重大事项；（四）其他应当由省人民代表大会规定的事项。
按项核对地方立法事项
-/
def check_cd18224d19e5_12 : Rule :=
  ⟨"下列事项，应当由省人民代表大会制定地方性法规：", .legislation, ["省人民代表大会及其常务委员会议事规则", "省人民代表大会及其常务委员会立法程序", "本省特别重大事项", "其他应当由省人民代表大会规定的事项"]⟩
theorem rule_cd18224d19e5_12 (i : Nat) (e : Evidence) :
    review check_cd18224d19e5_12 i e = positive check_cd18224d19e5_12.mode ↔
    e.scope check_cd18224d19e5_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cd18224d19e5_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cd18224d19e5_12 i e
example : tests check_cd18224d19e5_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第二十条（节选）　地方金融组织应当按照国家和省有关规定，向地方金融监督管理部门报送下列材料，报送材料的内容应当真实、准确、完整：（一）业务经营情况报告以及统计报表；（二）经会计师事务所审计的财务会计报告；（三）国家和省规定应当报送的其他材料。
按项核对办理要求
-/
def check_3654ed5b08b4_20 : Rule :=
  ⟨"地方金融组织应当按照国家和省有关规定，向地方金融监督管理部门报送下列材料，报送材料的内容应当真实、准确、完整：", .duty, ["业务经营情况报告以及统计报表", "经会计师事务所审计的财务会计报告", "国家和省规定应当报送的其他材料"]⟩
theorem rule_3654ed5b08b4_20 (i : Nat) (e : Evidence) :
    review check_3654ed5b08b4_20 i e = positive check_3654ed5b08b4_20.mode ↔
    e.scope check_3654ed5b08b4_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3654ed5b08b4_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3654ed5b08b4_20 i e
example : tests check_3654ed5b08b4_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十二条（节选）　地方铁路建设资金可以采取以下渠道筹集:（一）地方财政投入；（二）争取国家投入；（三）吸引国内外组织、企业和个人投资；（四）通过资源置换筹集资金；（五）地方铁路项目与大中型开发经营项目联合招商；（六）利用国债或者银行贷款；（七）其他合法渠道。
按项核对可选方式
-/
def check_3e23d8a78fae_12 : Rule :=
  ⟨"地方铁路建设资金可以采取以下渠道筹集:", .option, ["地方财政投入", "争取国家投入", "吸引国内外组织、企业和个人投资", "通过资源置换筹集资金", "地方铁路项目与大中型开发经营项目联合招商", "利用国债或者银行贷款", "其他合法渠道"]⟩
theorem rule_3e23d8a78fae_12 (i : Nat) (e : Evidence) :
    review check_3e23d8a78fae_12 i e = positive check_3e23d8a78fae_12.mode ↔
    e.scope check_3e23d8a78fae_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e23d8a78fae_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3e23d8a78fae_12 i e
example : tests check_3e23d8a78fae_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十三条（节选）　常务委员会会议对国民经济和社会发展计划执行情况报告，重点审议下列内容：（一）国民经济和社会发展计划主要指标的完成情况；（二）国民经济和社会发展计划主要措施的落实情况；（三）重大建设项目的进展情况；（四）生态建设和环境保护主要指标的完成情况。
按项核对审议与决定事项
-/
def check_8c311be551e7_23 : Rule :=
  ⟨"常务委员会会议对国民经济和社会发展计划执行情况报告，重点审议下列内容：", .agenda, ["国民经济和社会发展计划主要指标的完成情况", "国民经济和社会发展计划主要措施的落实情况", "重大建设项目的进展情况", "生态建设和环境保护主要指标的完成情况"]⟩
theorem rule_8c311be551e7_23 (i : Nat) (e : Evidence) :
    review check_8c311be551e7_23 i e = positive check_8c311be551e7_23.mode ↔
    e.scope check_8c311be551e7_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c311be551e7_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8c311be551e7_23 i e
example : tests check_8c311be551e7_23 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十七条（节选）　常务委员会对决算草案和预算执行情况报告，重点审查下列内容：（一）预算收支平衡情况；（二）重点支出的安排和资金到位情况；（三）预算超收入的安排和使用情况；（四）部门预算制度建立和执行情况；（五）向下级财政转移支付情况；（六）上级财政补助资金的安排和使用情况；（七）本级人民代表大会关于批准预算的决议的执行情况。
按项核对审议与决定事项
-/
def check_8c311be551e7_27 : Rule :=
  ⟨"常务委员会对决算草案和预算执行情况报告，重点审查下列内容：", .agenda, ["预算收支平衡情况", "重点支出的安排和资金到位情况", "预算超收入的安排和使用情况", "部门预算制度建立和执行情况", "向下级财政转移支付情况", "上级财政补助资金的安排和使用情况", "本级人民代表大会关于批准预算的决议的执行情况"]⟩
theorem rule_8c311be551e7_27 (i : Nat) (e : Evidence) :
    review check_8c311be551e7_27 i e = positive check_8c311be551e7_27.mode ↔
    e.scope check_8c311be551e7_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c311be551e7_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8c311be551e7_27 i e
example : tests check_8c311be551e7_27 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十五条（节选）　常务委员会组成人员可以就下列事项提出质询案：（一）有关执行法律、行政法规、地方性法规方面的问题；（二）有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题；（三）有关经济建设、社会发展方面的重大问题；（四）人民群众反映强烈的问题；（五）需要质询的其他事项。
按项核对可选方式
-/
def check_8c311be551e7_55 : Rule :=
  ⟨"常务委员会组成人员可以就下列事项提出质询案：", .option, ["有关执行法律、行政法规、地方性法规方面的问题", "有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题", "有关经济建设、社会发展方面的重大问题", "人民群众反映强烈的问题", "需要质询的其他事项"]⟩
theorem rule_8c311be551e7_55 (i : Nat) (e : Evidence) :
    review check_8c311be551e7_55 i e = positive check_8c311be551e7_55.mode ↔
    e.scope check_8c311be551e7_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c311be551e7_55 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8c311be551e7_55 i e
example : tests check_8c311be551e7_55 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第二十九条（节选）　村民委员会成员实行任期和离任经济责任审计，审计包括下列事项:（一）本村财务收支情况；（二）本村债权债务情况；（三）政府拨付和接受社会捐赠的资金、物资管理使用情况；（四）本村生产经营和建设项目的发包管理以及公益事业建设项目招标投标情况；（五）本村资金管理使用以及本村集体资产、资源的承包、租赁、担保、出让情况，征地补偿费的使用、分配情况；（六）本村五分之一以上的村民要求审计的其他事项。
按项核对列明范围
-/
def check_0b03233960e6_29 : Rule :=
  ⟨"村民委员会成员实行任期和离任经济责任审计，审计包括下列事项:", .includeItem, ["本村财务收支情况", "本村债权债务情况", "政府拨付和接受社会捐赠的资金、物资管理使用情况", "本村生产经营和建设项目的发包管理以及公益事业建设项目招标投标情况", "本村资金管理使用以及本村集体资产、资源的承包、租赁、担保、出让情况，征地补偿费的使用、分配情况", "本村五分之一以上的村民要求审计的其他事项"]⟩
theorem rule_0b03233960e6_29 (i : Nat) (e : Evidence) :
    review check_0b03233960e6_29 i e = positive check_0b03233960e6_29.mode ↔
    e.scope check_0b03233960e6_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b03233960e6_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b03233960e6_29 i e
example : tests check_0b03233960e6_29 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第四十八条（节选）　同方向只有1条机动车道的道路，没有限速标志、标线的，应当遵守下列规定:（一）铰接式客车、电车、附载作业人员的货运汽车、汽车列车、低速载货汽车、普通三轮摩托车在城市道路上最高行驶速度不得超过每小时40公里，在公路上最高行驶速度不得超过每小时50公里；（二）三轮汽车、拖拉机、轻便摩托车最高行驶速度不得超过每小时30公里。
按项核对办理要求
-/
def check_cf489207f45e_48 : Rule :=
  ⟨"同方向只有1条机动车道的道路，没有限速标志、标线的，应当遵守下列规定:", .duty, ["铰接式客车、电车、附载作业人员的货运汽车、汽车列车、低速载货汽车、普通三轮摩托车在城市道路上最高行驶速度不得超过每小时40公里，在公路上最高行驶速度不得超过每小时50公里", "三轮汽车、拖拉机、轻便摩托车最高行驶速度不得超过每小时30公里"]⟩
theorem rule_cf489207f45e_48 (i : Nat) (e : Evidence) :
    review check_cf489207f45e_48 i e = positive check_cf489207f45e_48.mode ↔
    e.scope check_cf489207f45e_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf489207f45e_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf489207f45e_48 i e
example : tests check_cf489207f45e_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第二十四条（节选）　农业富余劳动力进入城镇就业，享有下列与城镇劳动者平等的权利：（一）就业和选择职业；（二）依法签订和要求履行劳动合同；（三）获取劳动报酬和实现同工同酬；（四）参加社会保险；（五）免费获得公共就业服务；（六）获得职业教育和培训，并按规定享受政府培训补贴；（七）自主创业、自谋职业人员依法享有税费优惠和减免以及小额担保贷款等政策扶持。
按项核对权利行使
-/
def check_e90f7417c287_24 : Rule :=
  ⟨"农业富余劳动力进入城镇就业，享有下列与城镇劳动者平等的权利：", .right, ["就业和选择职业", "依法签订和要求履行劳动合同", "获取劳动报酬和实现同工同酬", "参加社会保险", "免费获得公共就业服务", "获得职业教育和培训，并按规定享受政府培训补贴", "自主创业、自谋职业人员依法享有税费优惠和减免以及小额担保贷款等政策扶持"]⟩
theorem rule_e90f7417c287_24 (i : Nat) (e : Evidence) :
    review check_e90f7417c287_24 i e = positive check_e90f7417c287_24.mode ↔
    e.scope check_e90f7417c287_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e90f7417c287_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e90f7417c287_24 i e
example : tests check_e90f7417c287_24 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第三十六条（节选）　在机场内从事下列活动，应当征得机场管理机构的同意:（一）从事经营活动；（二）散发广告、宣传品；（三）开展募捐活动；（四）拍摄影视片；（五）举办展销会、促销会、文娱、体育等活动。
按项核对办理要求
-/
def check_91b31d7a41ce_36 : Rule :=
  ⟨"在机场内从事下列活动，应当征得机场管理机构的同意:", .duty, ["从事经营活动", "散发广告、宣传品", "开展募捐活动", "拍摄影视片", "举办展销会、促销会、文娱、体育等活动"]⟩
theorem rule_91b31d7a41ce_36 (i : Nat) (e : Evidence) :
    review check_91b31d7a41ce_36 i e = positive check_91b31d7a41ce_36.mode ↔
    e.scope check_91b31d7a41ce_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91b31d7a41ce_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91b31d7a41ce_36 i e
example : tests check_91b31d7a41ce_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十二条（节选）　各级人民政府及其有关部门在履行以下职责时，应当平等对待各类经济组织，保障民营经济组织依法平等使用各类生产要素和公共服务资源：（一）制定与实施各类规划、产业政策；（二）管理土地、矿产等自然资源开发利用；（三）安排政府资金；（四）办理资质许可、项目申报；（五）开展人力资源服务、职称评定、评优评先工作；（六）制定地方标准、技术规范；（七）分配主要污染物排污权指标、能耗指标，管理碳排放配额；（八）实施公共数据开放；（九）其他配置要素资源和提供公共服务资源的职责。
按项核对明列职责
-/
def check_18a634f3a76b_12 : Rule :=
  ⟨"各级人民政府及其有关部门在履行以下职责时，应当平等对待各类经济组织，保障民营经济组织依法平等使用各类生产要素和公共服务资源：", .role, ["制定与实施各类规划、产业政策", "管理土地、矿产等自然资源开发利用", "安排政府资金", "办理资质许可、项目申报", "开展人力资源服务、职称评定、评优评先工作", "制定地方标准、技术规范", "分配主要污染物排污权指标、能耗指标，管理碳排放配额", "实施公共数据开放", "其他配置要素资源和提供公共服务资源的职责"]⟩
theorem rule_18a634f3a76b_12 (i : Nat) (e : Evidence) :
    review check_18a634f3a76b_12 i e = positive check_18a634f3a76b_12.mode ↔
    e.scope check_18a634f3a76b_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_18a634f3a76b_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_18a634f3a76b_12 i e
example : tests check_18a634f3a76b_12 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第三十一条（节选）　在地下输水线路两侧各五米地域范围内从事下列行为，应当避免危害线路安全：（一）采矿、堆放重物；（二）种植根系深达输水管道埋设部位的深根植物；（三）超荷载行驶车辆；（四）修建水产养殖场、畜禽养殖场等；（五）其他影响地下输水线路安全运行的行为。
按项核对办理要求
-/
def check_c24229e3dc52_31 : Rule :=
  ⟨"在地下输水线路两侧各五米地域范围内从事下列行为，应当避免危害线路安全：", .duty, ["采矿、堆放重物", "种植根系深达输水管道埋设部位的深根植物", "超荷载行驶车辆", "修建水产养殖场、畜禽养殖场等", "其他影响地下输水线路安全运行的行为"]⟩
theorem rule_c24229e3dc52_31 (i : Nat) (e : Evidence) :
    review check_c24229e3dc52_31 i e = positive check_c24229e3dc52_31.mode ↔
    e.scope check_c24229e3dc52_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c24229e3dc52_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c24229e3dc52_31 i e
example : tests check_c24229e3dc52_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第三十九条（节选）　下列测绘地理信息项目应当实行监理制度:（一）国有资金投资占50%以上且单项合同估算价超过50万元人民币，或者国有资金投资占50%以上且测绘面积超过10平方公里的测绘地理信息项目；（二）关系社会公共利益、公众安全且单项合同估算价超过20万元人民币的测绘地理信息项目；（三）使用国际组织或者外国政府贷款、援助资金的测绘地理信息项目；（四）其他依法应当实施监理的测绘地理信息项目。
按项核对办理要求
-/
def check_6d08c8f9923f_39 : Rule :=
  ⟨"下列测绘地理信息项目应当实行监理制度:", .duty, ["国有资金投资占50%以上且单项合同估算价超过50万元人民币，或者国有资金投资占50%以上且测绘面积超过10平方公里的测绘地理信息项目", "关系社会公共利益、公众安全且单项合同估算价超过20万元人民币的测绘地理信息项目", "使用国际组织或者外国政府贷款、援助资金的测绘地理信息项目", "其他依法应当实施监理的测绘地理信息项目"]⟩
theorem rule_6d08c8f9923f_39 (i : Nat) (e : Evidence) :
    review check_6d08c8f9923f_39 i e = positive check_6d08c8f9923f_39.mode ↔
    e.scope check_6d08c8f9923f_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6d08c8f9923f_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6d08c8f9923f_39 i e
example : tests check_6d08c8f9923f_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第三十条（节选）　业主大会决定下列事项：（一）制定和修改业主大会议事规则；（二）制定和修改管理规约；（三）选举业主委员会或者更换业主委员会成员；（四）选聘和解聘物业服务企业或者其他管理人；（五）使用专项维修资金；（六）筹集专项维修资金；（七）改建、重建建筑物及其附属设施；（八）改变共有部分用途或者利用共有部分从事经营活动；（九）制定和修改业主委员会工作规则；（十）听取和审查业主委员会工作报告；（十一）决定业主大会和业主委员会工作经费、业主委员会成员工作津贴及标准；（十二）有关共有和共同管理权利的其他重大事项。
按项核对审议与决定事项
-/
def check_98bb4f2a7df6_30 : Rule :=
  ⟨"业主大会决定下列事项：", .agenda, ["制定和修改业主大会议事规则", "制定和修改管理规约", "选举业主委员会或者更换业主委员会成员", "选聘和解聘物业服务企业或者其他管理人", "使用专项维修资金", "筹集专项维修资金", "改建、重建建筑物及其附属设施", "改变共有部分用途或者利用共有部分从事经营活动", "制定和修改业主委员会工作规则", "听取和审查业主委员会工作报告", "决定业主大会和业主委员会工作经费、业主委员会成员工作津贴及标准", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_98bb4f2a7df6_30 (i : Nat) (e : Evidence) :
    review check_98bb4f2a7df6_30 i e = positive check_98bb4f2a7df6_30.mode ↔
    e.scope check_98bb4f2a7df6_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98bb4f2a7df6_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98bb4f2a7df6_30 i e
example : tests check_98bb4f2a7df6_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第六十八条（节选）　现场查验二十日前，建设单位应当向物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）共用设施设备清单及其安装、使用和维护、保养等技术资料；（三）供电、供水、供热、供燃气、通信、有线电视等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）承接查验所必需的其他资料。
按项核对办理要求
-/
def check_98bb4f2a7df6_68 : Rule :=
  ⟨"现场查验二十日前，建设单位应当向物业服务人移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "共用设施设备清单及其安装、使用和维护、保养等技术资料", "供电、供水、供热、供燃气、通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "承接查验所必需的其他资料"]⟩
theorem rule_98bb4f2a7df6_68 (i : Nat) (e : Evidence) :
    review check_98bb4f2a7df6_68 i e = positive check_98bb4f2a7df6_68.mode ↔
    e.scope check_98bb4f2a7df6_68.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98bb4f2a7df6_68 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98bb4f2a7df6_68 i e
example : tests check_98bb4f2a7df6_68 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第二十八条（节选）　县级以上人民政府鼓励企业依法开展下列活动：（一）设立内部科学技术研究开发机构；（二）同其他企业或者科学技术研究开发机构、高等学校开展合作研究，联合建立科学技术研究开发机构和平台，设立科技企业孵化机构和创新创业平台，或者以委托等方式开展科学技术研究开发；（三）培养、吸引和使用科学技术人员；（四）同科学技术研究开发机构、高等学校、职业学校或者培训机构联合培养专业技术人才和高技能人才，吸引高等学校毕业生到企业工作；（五）设立院士工作站、科学家工作室、博士后工作站；（六）结合技术创新和职工技能培训，开展科学技术普及活动，设立向公众开放的普及科学技术的场馆或者设施。
按项核对政策支持
-/
def check_513a1b55672b_28 : Rule :=
  ⟨"县级以上人民政府鼓励企业依法开展下列活动：", .support, ["设立内部科学技术研究开发机构", "同其他企业或者科学技术研究开发机构、高等学校开展合作研究，联合建立科学技术研究开发机构和平台，设立科技企业孵化机构和创新创业平台，或者以委托等方式开展科学技术研究开发", "培养、吸引和使用科学技术人员", "同科学技术研究开发机构、高等学校、职业学校或者培训机构联合培养专业技术人才和高技能人才，吸引高等学校毕业生到企业工作", "设立院士工作站、科学家工作室、博士后工作站", "结合技术创新和职工技能培训，开展科学技术普及活动，设立向公众开放的普及科学技术的场馆或者设施"]⟩
theorem rule_513a1b55672b_28 (i : Nat) (e : Evidence) :
    review check_513a1b55672b_28 i e = positive check_513a1b55672b_28.mode ↔
    e.scope check_513a1b55672b_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_513a1b55672b_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_513a1b55672b_28 i e
example : tests check_513a1b55672b_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第十七条（节选）　下列草原应当划为基本草原，实施严格管理：（一）对调节气候、涵养水源、保持水土、防风固沙具有特殊作用的草原，作为国家重点保护野生动植物生存环境的草原；（二）重要放牧场、割草地，用于畜牧业生产的人工草地、退耕还草地以及改良草地、草种基地；（三）草原科研、教学试验基地；（四）中央财政资金、中央预算内投资支持的种草改良地块；（五）国务院规定应当划为基本草原的其他草原。
按项核对办理要求
-/
def check_85509be71e2d_17 : Rule :=
  ⟨"下列草原应当划为基本草原，实施严格管理：", .duty, ["对调节气候、涵养水源、保持水土、防风固沙具有特殊作用的草原，作为国家重点保护野生动植物生存环境的草原", "重要放牧场、割草地，用于畜牧业生产的人工草地、退耕还草地以及改良草地、草种基地", "草原科研、教学试验基地", "中央财政资金、中央预算内投资支持的种草改良地块", "国务院规定应当划为基本草原的其他草原"]⟩
theorem rule_85509be71e2d_17 (i : Nat) (e : Evidence) :
    review check_85509be71e2d_17 i e = positive check_85509be71e2d_17.mode ↔
    e.scope check_85509be71e2d_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85509be71e2d_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85509be71e2d_17 i e
example : tests check_85509be71e2d_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第十三条（节选）　行政复议机关收到行政复议申请后，应当对下列情况进行审查:（一）是否符合行政复议的受案范围；（二）申请人是否具备主体资格；（三）是否属于本机关管辖；（四）是否超过行政复议申请期限；（五）是否已经向人民法院提起行政诉讼或者向其他行政机关申请行政复议。
按项核对办理要求
-/
def check_f7e7571aa064_13 : Rule :=
  ⟨"行政复议机关收到行政复议申请后，应当对下列情况进行审查:", .duty, ["是否符合行政复议的受案范围", "申请人是否具备主体资格", "是否属于本机关管辖", "是否超过行政复议申请期限", "是否已经向人民法院提起行政诉讼或者向其他行政机关申请行政复议"]⟩
theorem rule_f7e7571aa064_13 (i : Nat) (e : Evidence) :
    review check_f7e7571aa064_13 i e = positive check_f7e7571aa064_13.mode ↔
    e.scope check_f7e7571aa064_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7e7571aa064_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7e7571aa064_13 i e
example : tests check_f7e7571aa064_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十条（节选）　对见义勇为人员应当给予下列奖励：（一）授予荣誉称号；（二）颁发奖金；（三）其他奖励。
按项核对办理要求
-/
def check_3fee857051a3_10 : Rule :=
  ⟨"对见义勇为人员应当给予下列奖励：", .duty, ["授予荣誉称号", "颁发奖金", "其他奖励"]⟩
theorem rule_3fee857051a3_10 (i : Nat) (e : Evidence) :
    review check_3fee857051a3_10 i e = positive check_3fee857051a3_10.mode ↔
    e.scope check_3fee857051a3_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3fee857051a3_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3fee857051a3_10 i e
example : tests check_3fee857051a3_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十一条（节选）　财政部门、有关部门实施财会监督应当强化财经纪律的刚性约束，重点监督下列行为：（一）隐瞒、滞留、截留、挪用、坐支应当上缴的财政收入，违反预算收入管理规定减免或者返还税收、非税收入以及社会保险费；（二）未落实基层保基本民生、保工资、保运转优先足额保障要求；（三）违反规定列支“三公”经费等一般性支出、兴建楼堂馆所，以及其他违反厉行节约反对浪费规定的行为；（四）违反规定新增财政供养人员、提高标准发放各类津补贴；（五）以虚报、冒领等手段骗取财政资金，挪用、截留财政资金；（六）违反国家有关账户管理规定，在金融机构开立、使用账户；（七）无预算、超预算安排支出；（八）新增政府隐性债务；（九）超出财政承受能力出台增加财政支出政策或者实施政府投资项目；（十）违反国有资产管理规定配置、使用、处置国有资产；（十一）国有企业重大决策违规、内控失效、预算绩效管理不规范、薪酬与关联交易不合规、资产负债风险防控不到位以及投融资失当；（十二）财政资金使用低效、无效。
按项核对办理要求
-/
def check_1dc403572e10_11 : Rule :=
  ⟨"财政部门、有关部门实施财会监督应当强化财经纪律的刚性约束，重点监督下列行为：", .duty, ["隐瞒、滞留、截留、挪用、坐支应当上缴的财政收入，违反预算收入管理规定减免或者返还税收、非税收入以及社会保险费", "未落实基层保基本民生、保工资、保运转优先足额保障要求", "违反规定列支“三公”经费等一般性支出、兴建楼堂馆所，以及其他违反厉行节约反对浪费规定的行为", "违反规定新增财政供养人员、提高标准发放各类津补贴", "以虚报、冒领等手段骗取财政资金，挪用、截留财政资金", "违反国家有关账户管理规定，在金融机构开立、使用账户", "无预算、超预算安排支出", "新增政府隐性债务", "超出财政承受能力出台增加财政支出政策或者实施政府投资项目", "违反国有资产管理规定配置、使用、处置国有资产", "国有企业重大决策违规、内控失效、预算绩效管理不规范、薪酬与关联交易不合规、资产负债风险防控不到位以及投融资失当", "财政资金使用低效、无效"]⟩
theorem rule_1dc403572e10_11 (i : Nat) (e : Evidence) :
    review check_1dc403572e10_11 i e = positive check_1dc403572e10_11.mode ↔
    e.scope check_1dc403572e10_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1dc403572e10_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1dc403572e10_11 i e
example : tests check_1dc403572e10_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十五条（节选）　开发区鼓励兴办符合下列条件的生产性项目：（一）生产工艺和制造技术属国际先进或国内急需的；（二）产品属国际市场需要的；（三）产品能够替代进口的。
按项核对政策支持
-/
def check_5cb5a7048bcc_15 : Rule :=
  ⟨"开发区鼓励兴办符合下列条件的生产性项目：", .support, ["生产工艺和制造技术属国际先进或国内急需的", "产品属国际市场需要的", "产品能够替代进口的"]⟩
theorem rule_5cb5a7048bcc_15 (i : Nat) (e : Evidence) :
    review check_5cb5a7048bcc_15 i e = positive check_5cb5a7048bcc_15.mode ↔
    e.scope check_5cb5a7048bcc_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5cb5a7048bcc_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5cb5a7048bcc_15 i e
example : tests check_5cb5a7048bcc_15 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
