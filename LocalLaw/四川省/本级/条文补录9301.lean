import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十四条（节选）　自贸试验区可以采取下列措施优化创新创业制度环境，激发创新创业活力：（一）建设国际科技合作平台，加强在高端技术、重点技术领域的联合研究和技术引进；（二）建立科技企业信用评价体系和标准，拓宽创新创业项目境外融资渠道，引导境内外资本为创新创业项目提供融资支持；（三）在海关特殊监管区域内创新监管模式，为企业进口研发设备、材料提供便利，降低企业的研发成本；（四）以自贸试验区为平台，鼓励在川高校与境内外高校、科研机构开展交流合作；（五）完善创新创业人才培育扶持机制，鼓励在自贸试验区建立国际化创新创业孵化平台，开展海外人才离岸创新创业试点；（六）在促进科技成果转化、军民融合等方面探索试验。
按项核对可选方式
-/
def check_ad3144615eaa_14 : Rule :=
  ⟨"自贸试验区可以采取下列措施优化创新创业制度环境，激发创新创业活力：", .option, ["建设国际科技合作平台，加强在高端技术、重点技术领域的联合研究和技术引进", "建立科技企业信用评价体系和标准，拓宽创新创业项目境外融资渠道，引导境内外资本为创新创业项目提供融资支持", "在海关特殊监管区域内创新监管模式，为企业进口研发设备、材料提供便利，降低企业的研发成本", "以自贸试验区为平台，鼓励在川高校与境内外高校、科研机构开展交流合作", "完善创新创业人才培育扶持机制，鼓励在自贸试验区建立国际化创新创业孵化平台，开展海外人才离岸创新创业试点", "在促进科技成果转化、军民融合等方面探索试验"]⟩
theorem rule_ad3144615eaa_14 (i : Nat) (e : Evidence) :
    review check_ad3144615eaa_14 i e = positive check_ad3144615eaa_14.mode ↔
    e.scope check_ad3144615eaa_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad3144615eaa_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad3144615eaa_14 i e
example : tests check_ad3144615eaa_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第十一条（节选）　因父母或者其他法定监护人在非户籍所在地工作或者居住的适龄儿童、少年,在其父母或者其他法定监护人工作或者居住地接受义务教育,应当向居住地县级人民政府教育行政部门提出入学申请,并提供以下材料:（一）父母或者其他法定监护人身份证明和就业、居住证明;（二）适龄儿童、少年的身份证明。
按项核对办理要求
-/
def check_605d6b3b40ef_11 : Rule :=
  ⟨"因父母或者其他法定监护人在非户籍所在地工作或者居住的适龄儿童、少年,在其父母或者其他法定监护人工作或者居住地接受义务教育,应当向居住地县级人民政府教育行政部门提出入学申请,并提供以下材料:", .duty, ["父母或者其他法定监护人身份证明和就业、居住证明", "适龄儿童、少年的身份证明"]⟩
theorem rule_605d6b3b40ef_11 (i : Nat) (e : Evidence) :
    review check_605d6b3b40ef_11 i e = positive check_605d6b3b40ef_11.mode ↔
    e.scope check_605d6b3b40ef_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_605d6b3b40ef_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_605d6b3b40ef_11 i e
example : tests check_605d6b3b40ef_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二十四条（节选）　地方各级人民政府应当整合涉农方面的专项资金，统筹用于实施农业技术推广项目，从下列资金中确定适当的比例，建立农业技术推广专项资金：（一）国家和地方的财政拨款；（二）国家和地方农业发展基金；（三）国家扶持的区域性开发和基地建设资金、农业综合开发资金；（四）其他涉农资金。
按项核对办理要求
-/
def check_ad07597c7608_24 : Rule :=
  ⟨"地方各级人民政府应当整合涉农方面的专项资金，统筹用于实施农业技术推广项目，从下列资金中确定适当的比例，建立农业技术推广专项资金：", .duty, ["国家和地方的财政拨款", "国家和地方农业发展基金", "国家扶持的区域性开发和基地建设资金、农业综合开发资金", "其他涉农资金"]⟩
theorem rule_ad07597c7608_24 (i : Nat) (e : Evidence) :
    review check_ad07597c7608_24 i e = positive check_ad07597c7608_24.mode ↔
    e.scope check_ad07597c7608_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad07597c7608_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ad07597c7608_24 i e
example : tests check_ad07597c7608_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第十八条（节选）　下列土地应当用于调整承包地或者承包给新增人口：（一）农村集体经济组织依法预留的机动地；（二）通过依法开垦等方式增加的；（三）发包方依法收回和承包方依法、自愿交回的。
按项核对办理要求
-/
def check_80fe59cdfa5f_18 : Rule :=
  ⟨"下列土地应当用于调整承包地或者承包给新增人口：", .duty, ["农村集体经济组织依法预留的机动地", "通过依法开垦等方式增加的", "发包方依法收回和承包方依法、自愿交回的"]⟩
theorem rule_80fe59cdfa5f_18 (i : Nat) (e : Evidence) :
    review check_80fe59cdfa5f_18 i e = positive check_80fe59cdfa5f_18.mode ↔
    e.scope check_80fe59cdfa5f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_80fe59cdfa5f_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_80fe59cdfa5f_18 i e
example : tests check_80fe59cdfa5f_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十一条（节选）　常务委员会对专项工作报告，重点审议下列内容：（一）报告机关是否依法开展有关专项工作；（二）报告的情况是否客观真实；（三）工作的成效、存在的问题和原因；（四）解决问题和改进工作的措施。
按项核对审议与决定事项
-/
def check_c8f68368cb0a_21 : Rule :=
  ⟨"常务委员会对专项工作报告，重点审议下列内容：", .agenda, ["报告机关是否依法开展有关专项工作", "报告的情况是否客观真实", "工作的成效、存在的问题和原因", "解决问题和改进工作的措施"]⟩
theorem rule_c8f68368cb0a_21 (i : Nat) (e : Evidence) :
    review check_c8f68368cb0a_21 i e = positive check_c8f68368cb0a_21.mode ↔
    e.scope check_c8f68368cb0a_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8f68368cb0a_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8f68368cb0a_21 i e
example : tests check_c8f68368cb0a_21 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十六条（节选）　常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并向社会公布：（一）常务委员会监督工作计划；（二）常务委员会听取和审议的专项工作报告、跟踪监督报告、财政经济工作监督有关报告、执法检查报告；（三）常务委员会的审议意见；（四）对常务委员会审议意见研究处理情况的报告；（五）常务委员会作出的决议、决定；（六）对常务委员会决议、决定执行情况的报告；（七）其他应当通报或者公布的事项。
按项核对办理要求
-/
def check_c8f68368cb0a_96 : Rule :=
  ⟨"常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并向社会公布：", .duty, ["常务委员会监督工作计划", "常务委员会听取和审议的专项工作报告、跟踪监督报告、财政经济工作监督有关报告、执法检查报告", "常务委员会的审议意见", "对常务委员会审议意见研究处理情况的报告", "常务委员会作出的决议、决定", "对常务委员会决议、决定执行情况的报告", "其他应当通报或者公布的事项"]⟩
theorem rule_c8f68368cb0a_96 (i : Nat) (e : Evidence) :
    review check_c8f68368cb0a_96 i e = positive check_c8f68368cb0a_96.mode ↔
    e.scope check_c8f68368cb0a_96.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8f68368cb0a_96 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8f68368cb0a_96 i e
example : tests check_c8f68368cb0a_96 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十三条（节选）　县级以上地方各级人民政府应当定期向本级人民代表大会常务委员会报告本行政区域内下列土地管理情况：（一）国土空间规划和土地利用年度计划执行情况；（二）永久基本农田和其他耕地保护情况；（三）自然资源资产管理情况；（四）法律、法规规定和本级人民代表大会常务委员会要求报告的其他土地管理方面的事项。
按项核对办理要求
-/
def check_151546df6503_63 : Rule :=
  ⟨"县级以上地方各级人民政府应当定期向本级人民代表大会常务委员会报告本行政区域内下列土地管理情况：", .duty, ["国土空间规划和土地利用年度计划执行情况", "永久基本农田和其他耕地保护情况", "自然资源资产管理情况", "法律、法规规定和本级人民代表大会常务委员会要求报告的其他土地管理方面的事项"]⟩
theorem rule_151546df6503_63 (i : Nat) (e : Evidence) :
    review check_151546df6503_63 i e = positive check_151546df6503_63.mode ↔
    e.scope check_151546df6503_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_151546df6503_63 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_151546df6503_63 i e
example : tests check_151546df6503_63 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十六条（节选）　制定村民自治章程、村规民约，依照下列程序进行：（一）村民委员会在调查研究基础上，结合本村实际，针对涉及村民利益的重大事项，拟定草案；（二）广泛征集村民意见并对草案进行修改；（三）将修改后的草案报送乡、民族乡、镇的人民政府或者县级人民政府有关部门征求意见；（四）将征求意见后的修改草案提交村民会议讨论决定；（五）公布经村民会议通过的村民自治章程、村规民约，并报乡、民族乡、镇的人民政府备案。
按项核对办理规定
-/
def check_e485c6895669_26 : Rule :=
  ⟨"制定村民自治章程、村规民约，依照下列程序进行：", .standard, ["村民委员会在调查研究基础上，结合本村实际，针对涉及村民利益的重大事项，拟定草案", "广泛征集村民意见并对草案进行修改", "将修改后的草案报送乡、民族乡、镇的人民政府或者县级人民政府有关部门征求意见", "将征求意见后的修改草案提交村民会议讨论决定", "公布经村民会议通过的村民自治章程、村规民约，并报乡、民族乡、镇的人民政府备案"]⟩
theorem rule_e485c6895669_26 (i : Nat) (e : Evidence) :
    review check_e485c6895669_26 i e = positive check_e485c6895669_26.mode ↔
    e.scope check_e485c6895669_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e485c6895669_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e485c6895669_26 i e
example : tests check_e485c6895669_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二十一条（节选）　前条规定的生产建设项目，应当按照下列规定编报水土保持方案:（一）依法实行审批的生产建设项目，在报送工程可行性研究报告前;（二）依法实行核准的生产建设项目，在报送有关行政主管部门核准前;（三）依法实行备案的生产建设项目及其他生产建设项目，在项目开工前。
按项核对办理要求
-/
def check_6442fbee8fb4_21 : Rule :=
  ⟨"前条规定的生产建设项目，应当按照下列规定编报水土保持方案:", .duty, ["依法实行审批的生产建设项目，在报送工程可行性研究报告前", "依法实行核准的生产建设项目，在报送有关行政主管部门核准前", "依法实行备案的生产建设项目及其他生产建设项目，在项目开工前"]⟩
theorem rule_6442fbee8fb4_21 (i : Nat) (e : Evidence) :
    review check_6442fbee8fb4_21 i e = positive check_6442fbee8fb4_21.mode ↔
    e.scope check_6442fbee8fb4_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6442fbee8fb4_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6442fbee8fb4_21 i e
example : tests check_6442fbee8fb4_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第二十六条（节选）　用能单位应当采取下列措施，控制新增能耗，降低能源消耗，有效、合理地利用能源，防止能源浪费：（一）制定并实施节能计划和节能技术措施；（二）建立节能目标责任制和节能奖惩制度；（三）加强能源消耗定额管理，实行能源成本控制管理；（四）建立健全能源计量、检测管理制度；（五）建立月度能源消费统计台账和能效水平对标、能源利用情况分析制度；（六）定期开展节能教育和岗位节能培训。
按项核对办理要求
-/
def check_085d916a94dc_26 : Rule :=
  ⟨"用能单位应当采取下列措施，控制新增能耗，降低能源消耗，有效、合理地利用能源，防止能源浪费：", .duty, ["制定并实施节能计划和节能技术措施", "建立节能目标责任制和节能奖惩制度", "加强能源消耗定额管理，实行能源成本控制管理", "建立健全能源计量、检测管理制度", "建立月度能源消费统计台账和能效水平对标、能源利用情况分析制度", "定期开展节能教育和岗位节能培训"]⟩
theorem rule_085d916a94dc_26 (i : Nat) (e : Evidence) :
    review check_085d916a94dc_26 i e = positive check_085d916a94dc_26.mode ↔
    e.scope check_085d916a94dc_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_085d916a94dc_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_085d916a94dc_26 i e
example : tests check_085d916a94dc_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第六条（节选）　规划治导线按照以下规定划定：（一）国家确定的重要江河的规划治导线，按国务院水行政主管部门批准的规划治导线划定；（二）省确定的跨市（州）的重要江河、河段以及都江堰灌区内灌排兼用河道的规划治导线，由省水行政主管部门拟定，报省人民政府批准；（三）其他跨市（州）的江河、河段的规划治导线，由有关市（州）水行政主管部门拟定，经省水行政主管部门审查后，报省人民政府批准；（四）跨县（市、区）的江河、河段的规划治导线，由市（州）水行政主管部门拟定，报市（州）人民政府批准；（五）其他江河、河段的规划治导线，由县（市、区）水行政主管部门拟定，报县级人民政府批准。
按项核对办理规定
-/
def check_45377f78dd0a_6 : Rule :=
  ⟨"规划治导线按照以下规定划定：", .standard, ["国家确定的重要江河的规划治导线，按国务院水行政主管部门批准的规划治导线划定", "省确定的跨市（州）的重要江河、河段以及都江堰灌区内灌排兼用河道的规划治导线，由省水行政主管部门拟定，报省人民政府批准", "其他跨市（州）的江河、河段的规划治导线，由有关市（州）水行政主管部门拟定，经省水行政主管部门审查后，报省人民政府批准", "跨县（市、区）的江河、河段的规划治导线，由市（州）水行政主管部门拟定，报市（州）人民政府批准", "其他江河、河段的规划治导线，由县（市、区）水行政主管部门拟定，报县级人民政府批准"]⟩
theorem rule_45377f78dd0a_6 (i : Nat) (e : Evidence) :
    review check_45377f78dd0a_6 i e = positive check_45377f78dd0a_6.mode ↔
    e.scope check_45377f78dd0a_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45377f78dd0a_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_45377f78dd0a_6 i e
example : tests check_45377f78dd0a_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十七条（节选）　在世界遗产地开展下列活动前，应当向所在地世界遗产保护管理机构报告，并接受监督：（一）设置商业广告、举办商业展览等活动；（二）开展科学研究、标本采集、教育实践、商业影视拍摄、演艺演出、节庆赛事等活动；（三）原住居民在遵守世界遗产保护管理有关规定和不破坏世界遗产突出普遍价值的前提下，在不扩大原有生产生活活动范围条件下修筑必要的种植、养殖和生活用房设施；（四）在城镇开发边界和城镇建成区、传统自然村落、居民集中安置点范围内，开展符合国土空间规划且不属于本条例第三十二条规定禁止的活动；（五）已建能源、交通、水利、民生、旅游等设施在不扩大规模、不改变性质、不新增占地前提下的更新、维护和改造活动。
按项核对办理要求
-/
def check_bd567fc22f64_27 : Rule :=
  ⟨"在世界遗产地开展下列活动前，应当向所在地世界遗产保护管理机构报告，并接受监督：", .duty, ["设置商业广告、举办商业展览等活动", "开展科学研究、标本采集、教育实践、商业影视拍摄、演艺演出、节庆赛事等活动", "原住居民在遵守世界遗产保护管理有关规定和不破坏世界遗产突出普遍价值的前提下，在不扩大原有生产生活活动范围条件下修筑必要的种植、养殖和生活用房设施", "在城镇开发边界和城镇建成区、传统自然村落、居民集中安置点范围内，开展符合国土空间规划且不属于本条例第三十二条规定禁止的活动", "已建能源、交通、水利、民生、旅游等设施在不扩大规模、不改变性质、不新增占地前提下的更新、维护和改造活动"]⟩
theorem rule_bd567fc22f64_27 (i : Nat) (e : Evidence) :
    review check_bd567fc22f64_27 i e = positive check_bd567fc22f64_27.mode ↔
    e.scope check_bd567fc22f64_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd567fc22f64_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd567fc22f64_27 i e
example : tests check_bd567fc22f64_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第四条（节选）　全面实施乡村振兴战略，应当坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，走中国特色社会主义乡村振兴道路，促进共同富裕，遵循以下原则：（一）坚持农业农村优先发展，在干部配备上优先考虑，在要素配置上优先满足，在资金投入上优先保障，在公共服务上优先安排；（二）坚持农民主体地位，充分尊重农民意愿，保障农民民主权利和其他合法权益，调动农民的积极性、主动性、创造性，维护农民根本利益；（三）坚持人与自然和谐共生，统筹山水林田湖草沙冰系统治理，推动绿色发展，推进生态文明建设；（四）坚持改革创新，充分发挥市场在资源配置中的决定性作用，更好发挥政府作用，推进农业供给侧结构性改革和高质量发展，不断解放和发展乡村社会生产力，激发农村发展活力；（五）坚持因地制宜、规划先行、循序渐进，顺应乡村发展规律，根据乡村的历史文化、发展现状、区位条件、资源禀赋、产业基础分类推进。
按项核对办理要求
-/
def check_4f55605d201f_4 : Rule :=
  ⟨"全面实施乡村振兴战略，应当坚持中国共产党的领导，贯彻创新、协调、绿色、开放、共享的新发展理念，走中国特色社会主义乡村振兴道路，促进共同富裕，遵循以下原则：", .duty, ["坚持农业农村优先发展，在干部配备上优先考虑，在要素配置上优先满足，在资金投入上优先保障，在公共服务上优先安排", "坚持农民主体地位，充分尊重农民意愿，保障农民民主权利和其他合法权益，调动农民的积极性、主动性、创造性，维护农民根本利益", "坚持人与自然和谐共生，统筹山水林田湖草沙冰系统治理，推动绿色发展，推进生态文明建设", "坚持改革创新，充分发挥市场在资源配置中的决定性作用，更好发挥政府作用，推进农业供给侧结构性改革和高质量发展，不断解放和发展乡村社会生产力，激发农村发展活力", "坚持因地制宜、规划先行、循序渐进，顺应乡村发展规律，根据乡村的历史文化、发展现状、区位条件、资源禀赋、产业基础分类推进"]⟩
theorem rule_4f55605d201f_4 (i : Nat) (e : Evidence) :
    review check_4f55605d201f_4 i e = positive check_4f55605d201f_4.mode ↔
    e.scope check_4f55605d201f_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f55605d201f_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f55605d201f_4 i e
example : tests check_4f55605d201f_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第六条（节选）　具体开展下列工作：（一）宣传贯彻宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定；（二）有计划地安排代表听取和讨论本级人民政府的专项工作报告，将代表提出的意见转交本级人民政府研究处理并向代表反馈；（三）有计划地安排代表对法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定实施情况进行检查，提出检查报告转交本级人民政府和有关机关研究处理并向代表反馈；（四）围绕民生实事办理等人民群众关注的事项，有计划地安排代表开展视察、调研等活动，将视察、调研活动形成的报告转交本级人民政府和有关机关、组织研究处理并向代表反馈；（五）组织代表对本行政区域内的经济、文化事业和公共事业的建设计划和项目，本级预算安排、执行、调整和决算等情况，开展调查研究并进行初步审查；（六）在安排代表视察时，按照代表要求，安排代表约见本级有关国家机关负责人；（七）根据本级或者上级的代表要求，联系安排代表持代表证就地进行视察；（八）将代表提出的议案和对各方面工作的建议、批评和意见交有关机关和组织研究处理，督促有关机关和组织将办理情况答复代表，向本级人民代表大会报告办理情况，并予以公开；（九）定期组织本级人民代表大会代表向原选区选民报告履职情况;（十）听取和反映代表和人民群众对本级人民政府工作的建议、批评和意见；（十一）召集选民依法罢免、补选本级人民代表大会代表、本行政区域内选区的县级人民代表大会代表；（十二）听取代表资格审查委员会的审查报告，根据审查报告确认代表的资格或者确定代表的当选无效，并在每届人民代表大会第一次会议前公布代表名单；（十三）决定召集本级人民代表大会会议；（十四）办理上级人民代表大会常务委员会和本级人民代表大会交办的工作；（十五）其他依法应当由主席团负责的事项。
按项核对列明工作
-/
def check_f551fca05c1d_6 : Rule :=
  ⟨"具体开展下列工作：", .task, ["宣传贯彻宪法、法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定", "有计划地安排代表听取和讨论本级人民政府的专项工作报告，将代表提出的意见转交本级人民政府研究处理并向代表反馈", "有计划地安排代表对法律、法规、上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定实施情况进行检查，提出检查报告转交本级人民政府和有关机关研究处理并向代表反馈", "围绕民生实事办理等人民群众关注的事项，有计划地安排代表开展视察、调研等活动，将视察、调研活动形成的报告转交本级人民政府和有关机关、组织研究处理并向代表反馈", "组织代表对本行政区域内的经济、文化事业和公共事业的建设计划和项目，本级预算安排、执行、调整和决算等情况，开展调查研究并进行初步审查", "在安排代表视察时，按照代表要求，安排代表约见本级有关国家机关负责人", "根据本级或者上级的代表要求，联系安排代表持代表证就地进行视察", "将代表提出的议案和对各方面工作的建议、批评和意见交有关机关和组织研究处理，督促有关机关和组织将办理情况答复代表，向本级人民代表大会报告办理情况，并予以公开", "定期组织本级人民代表大会代表向原选区选民报告履职情况", "听取和反映代表和人民群众对本级人民政府工作的建议、批评和意见", "召集选民依法罢免、补选本级人民代表大会代表、本行政区域内选区的县级人民代表大会代表", "听取代表资格审查委员会的审查报告，根据审查报告确认代表的资格或者确定代表的当选无效，并在每届人民代表大会第一次会议前公布代表名单", "决定召集本级人民代表大会会议", "办理上级人民代表大会常务委员会和本级人民代表大会交办的工作", "其他依法应当由主席团负责的事项"]⟩
theorem rule_f551fca05c1d_6 (i : Nat) (e : Evidence) :
    review check_f551fca05c1d_6 i e = positive check_f551fca05c1d_6.mode ↔
    e.scope check_f551fca05c1d_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f551fca05c1d_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f551fca05c1d_6 i e
example : tests check_f551fca05c1d_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十九条（节选）　用户、消费者就产品质量问题，有下列权利：（一）向产品的生产者、销售者查询，生产者、销售者应当及时答复查询者；（二）向产品质量监督、工商行政等有关部门和组织申诉、举报，有关部门和组织应当依法处理。
按项核对权利行使
-/
def check_cbb4cd943c9c_29 : Rule :=
  ⟨"用户、消费者就产品质量问题，有下列权利：", .right, ["向产品的生产者、销售者查询，生产者、销售者应当及时答复查询者", "向产品质量监督、工商行政等有关部门和组织申诉、举报，有关部门和组织应当依法处理"]⟩
theorem rule_cbb4cd943c9c_29 (i : Nat) (e : Evidence) :
    review check_cbb4cd943c9c_29 i e = positive check_cbb4cd943c9c_29.mode ↔
    e.scope check_cbb4cd943c9c_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbb4cd943c9c_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cbb4cd943c9c_29 i e
example : tests check_cbb4cd943c9c_29 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十四条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于国有资产管理情况的报告；（四）省人民政府关于政府债务情况的报告；（五）省人民政府关于年度环境状况和环境保护目标完成情况的报告等法律、法规规定的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（八）常务委员会人事代表工作委员会和有关机关关于省人民代表大会代表建议、批评和意见办理情况的报告；（九）常务委员会法制工作委员会关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_ccd1be703674_34 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于国有资产管理情况的报告", "省人民政府关于政府债务情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告等法律、法规规定的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会人事代表工作委员会和有关机关关于省人民代表大会代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_ccd1be703674_34 (i : Nat) (e : Evidence) :
    review check_ccd1be703674_34 i e = positive check_ccd1be703674_34.mode ↔
    e.scope check_ccd1be703674_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccd1be703674_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ccd1be703674_34 i e
example : tests check_ccd1be703674_34 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六条（节选）　省人民代表大会常务委员会在省人民代表大会举行会议前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_9e9f764b8b56_6 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会举行会议前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_9e9f764b8b56_6 (i : Nat) (e : Evidence) :
    review check_9e9f764b8b56_6 i e = positive check_9e9f764b8b56_6.mode ↔
    e.scope check_9e9f764b8b56_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e9f764b8b56_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e9f764b8b56_6 i e
example : tests check_9e9f764b8b56_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十条（节选）　人民调解员调解矛盾纠纷按照下列程序进行：（一）听取当事人的陈述、要求及理由；（二）询间当事人，核实证据材料，查明事实，分清责任；（三）规劝疏导当事人，组织商定和解协议。
按项核对办理规定
-/
def check_93e482a949c5_20 : Rule :=
  ⟨"人民调解员调解矛盾纠纷按照下列程序进行：", .standard, ["听取当事人的陈述、要求及理由", "询间当事人，核实证据材料，查明事实，分清责任", "规劝疏导当事人，组织商定和解协议"]⟩
theorem rule_93e482a949c5_20 (i : Nat) (e : Evidence) :
    review check_93e482a949c5_20 i e = positive check_93e482a949c5_20.mode ↔
    e.scope check_93e482a949c5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93e482a949c5_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93e482a949c5_20 i e
example : tests check_93e482a949c5_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十一条（节选）　企业依照产业技术政策确定实施的技术创新项目，且符合下列条件之一的，可以申请列入企业技术创新主管部门的技术创新规划：（一）显著提高行业技术水平的行业共性、关键、系统集成技术；（二）显著提高生产效率、节能降耗的新技术、新工艺；（三）显著节约资源的资源开发、替代、利用技术；（四）显著减轻环境污染的生产、废弃物排放或者污染治理技术；（五）属于高新技术领域或者可望形成新兴产业的新技术；（六）影响国民经济发展的重大技术装备制造技术；（七）能显著提高就业水平或者生活质量的新服务；（八）在以上领域内能形成新的国家或者国际技术标准；（九）其他对社会公共利益等有较大影响的技术。
按项核对择一事由
-/
def check_6672fb9fa0a5_11 : Rule :=
  ⟨"企业依照产业技术政策确定实施的技术创新项目，且符合下列条件之一的，可以申请列入企业技术创新主管部门的技术创新规划：", .trigger, ["显著提高行业技术水平的行业共性、关键、系统集成技术", "显著提高生产效率、节能降耗的新技术、新工艺", "显著节约资源的资源开发、替代、利用技术", "显著减轻环境污染的生产、废弃物排放或者污染治理技术", "属于高新技术领域或者可望形成新兴产业的新技术", "影响国民经济发展的重大技术装备制造技术", "能显著提高就业水平或者生活质量的新服务", "在以上领域内能形成新的国家或者国际技术标准", "其他对社会公共利益等有较大影响的技术"]⟩
theorem rule_6672fb9fa0a5_11 (i : Nat) (e : Evidence) :
    review check_6672fb9fa0a5_11 i e = positive check_6672fb9fa0a5_11.mode ↔
    e.scope check_6672fb9fa0a5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6672fb9fa0a5_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6672fb9fa0a5_11 i e
example : tests check_6672fb9fa0a5_11 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第十三条（节选）　申报四川传统村落应当具备下列条件，并经村民会议或者村民代表会议讨论同意：（一）文物古迹、历史建筑、传统建筑集中连片分布，或者有较为完整的传统院落结构，主体风貌保存完整，体现一定历史时期的传统风貌；（二）村落主体形成年代久远，村落选址、规划和营造具有较高科学、文化、历史、文物价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰反映原有选址理念；（三）历史文化积淀较为深厚，拥有较为丰富的历史遗存和非物质文化遗产资源，有代表性的传统文化、传统生产和生活方式，民族或者地域特色鲜明，至今仍在村民中活态传承。
按项核对办理要求
-/
def check_2faf9ab3acd2_13 : Rule :=
  ⟨"申报四川传统村落应当具备下列条件，并经村民会议或者村民代表会议讨论同意：", .duty, ["文物古迹、历史建筑、传统建筑集中连片分布，或者有较为完整的传统院落结构，主体风貌保存完整，体现一定历史时期的传统风貌", "村落主体形成年代久远，村落选址、规划和营造具有较高科学、文化、历史、文物价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰反映原有选址理念", "历史文化积淀较为深厚，拥有较为丰富的历史遗存和非物质文化遗产资源，有代表性的传统文化、传统生产和生活方式，民族或者地域特色鲜明，至今仍在村民中活态传承"]⟩
theorem rule_2faf9ab3acd2_13 (i : Nat) (e : Evidence) :
    review check_2faf9ab3acd2_13 i e = positive check_2faf9ab3acd2_13.mode ↔
    e.scope check_2faf9ab3acd2_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2faf9ab3acd2_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2faf9ab3acd2_13 i e
example : tests check_2faf9ab3acd2_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十五条（节选）　体育健身设施管理单位应当遵守下列规定:(一)有健全的管理和安全制度;(二)有健全的服务规范;(三)使用的体育设施、设备符合国家和省制定的安全标准;(四)标明体育设施、设备的使用方法、注意事项以及安全提示、公共信息图形符号;(五)符合国家和省的其他相关规定。
按项核对办理要求
-/
def check_b9927828a38e_25 : Rule :=
  ⟨"体育健身设施管理单位应当遵守下列规定:", .duty, ["有健全的管理和安全制度", "有健全的服务规范", "使用的体育设施、设备符合国家和省制定的安全标准", "标明体育设施、设备的使用方法、注意事项以及安全提示、公共信息图形符号", "符合国家和省的其他相关规定"]⟩
theorem rule_b9927828a38e_25 (i : Nat) (e : Evidence) :
    review check_b9927828a38e_25 i e = positive check_b9927828a38e_25.mode ↔
    e.scope check_b9927828a38e_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9927828a38e_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9927828a38e_25 i e
example : tests check_b9927828a38e_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第十八条（节选）　省人民政府设立的省图书馆是全省总书库，发挥全省地方文献收藏中心、联合编目中心、古籍保护中心和图书馆协调与协作中心的作用，履行公共图书馆基本职能，并开展以下工作：（一）推动全省图书馆服务体系建设；（二）推动公共图书馆服务数字化、网络化、智能化建设，建立文献信息资源共建共享平台；（三）制定和推动实施业务标准、服务规范，提供业务指导和培训；（四）促进学术研究和国际交流；（五）为立法和决策服务。
按项核对列明工作
-/
def check_34b61cae5968_18 : Rule :=
  ⟨"省人民政府设立的省图书馆是全省总书库，发挥全省地方文献收藏中心、联合编目中心、古籍保护中心和图书馆协调与协作中心的作用，履行公共图书馆基本职能，并开展以下工作：", .task, ["推动全省图书馆服务体系建设", "推动公共图书馆服务数字化、网络化、智能化建设，建立文献信息资源共建共享平台", "制定和推动实施业务标准、服务规范，提供业务指导和培训", "促进学术研究和国际交流", "为立法和决策服务"]⟩
theorem rule_34b61cae5968_18 (i : Nat) (e : Evidence) :
    review check_34b61cae5968_18 i e = positive check_34b61cae5968_18.mode ↔
    e.scope check_34b61cae5968_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34b61cae5968_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34b61cae5968_18 i e
example : tests check_34b61cae5968_18 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第十九条（节选）　市（州）人民政府设立的公共图书馆为区域内的中心馆，履行公共图书馆基本职能，并开展以下工作：（一）指导县（市、区）公共图书馆业务；（二）组织实施区域内统一的业务标准和服务规范；（三）推进区域内公共图书馆服务网络、信息化管理系统和智慧图书馆建设，建立区域内数字化服务平台；（四）推动区域间图书馆的协调发展和跨系统、跨行业的交流合作。
按项核对列明工作
-/
def check_34b61cae5968_19 : Rule :=
  ⟨"市（州）人民政府设立的公共图书馆为区域内的中心馆，履行公共图书馆基本职能，并开展以下工作：", .task, ["指导县（市、区）公共图书馆业务", "组织实施区域内统一的业务标准和服务规范", "推进区域内公共图书馆服务网络、信息化管理系统和智慧图书馆建设，建立区域内数字化服务平台", "推动区域间图书馆的协调发展和跨系统、跨行业的交流合作"]⟩
theorem rule_34b61cae5968_19 (i : Nat) (e : Evidence) :
    review check_34b61cae5968_19 i e = positive check_34b61cae5968_19.mode ↔
    e.scope check_34b61cae5968_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34b61cae5968_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34b61cae5968_19 i e
example : tests check_34b61cae5968_19 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十三条（节选）　政府设立的公共图书馆除提供基本服务外，还应当根据自身的业务能力提供下列服务：（一）为公众提供专题信息服务；（二）为国家机关决策提供信息服务；（三）为开展地方文献与地方历史文化研究提供服务。
按项核对办理要求
-/
def check_34b61cae5968_43 : Rule :=
  ⟨"政府设立的公共图书馆除提供基本服务外，还应当根据自身的业务能力提供下列服务：", .duty, ["为公众提供专题信息服务", "为国家机关决策提供信息服务", "为开展地方文献与地方历史文化研究提供服务"]⟩
theorem rule_34b61cae5968_43 (i : Nat) (e : Evidence) :
    review check_34b61cae5968_43 i e = positive check_34b61cae5968_43.mode ↔
    e.scope check_34b61cae5968_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34b61cae5968_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34b61cae5968_43 i e
example : tests check_34b61cae5968_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第十五条（节选）　成员大会行使下列职权：（一）制定、修改本集体经济组织章程；（二）制定、修改、废止本集体经济组织各项规章制度;（三）决定本集体经济组织成员身份取得或者丧失事项；（四）选举、罢免理事会成员和监事会成员；（五）批准理事会和监事会工作报告；（六）批准理事会成员和监事会成员的薪酬以及主要经营管理人员的薪酬和奖励；（七）批准本集体经济组织经济发展规划、业务经营计划、年度财务预决算和年度收益分配方案；（八）决定土地发包、宅基地分配、集体出资的企业的所有权变动、集体资产股份（份额）量化等集体资产处置重大事项；（九）决定土地补偿费等费用的使用、分配办法；（十）对本集体经济组织合并、分立和解散等事项作出决议；（十一）法律、法规和组织章程规定应当由成员大会决定的其他事项。
按项核对明列职责
-/
def check_54a20cbc41e7_15 : Rule :=
  ⟨"成员大会行使下列职权：", .role, ["制定、修改本集体经济组织章程", "制定、修改、废止本集体经济组织各项规章制度", "决定本集体经济组织成员身份取得或者丧失事项", "选举、罢免理事会成员和监事会成员", "批准理事会和监事会工作报告", "批准理事会成员和监事会成员的薪酬以及主要经营管理人员的薪酬和奖励", "批准本集体经济组织经济发展规划、业务经营计划、年度财务预决算和年度收益分配方案", "决定土地发包、宅基地分配、集体出资的企业的所有权变动、集体资产股份（份额）量化等集体资产处置重大事项", "决定土地补偿费等费用的使用、分配办法", "对本集体经济组织合并、分立和解散等事项作出决议", "法律、法规和组织章程规定应当由成员大会决定的其他事项"]⟩
theorem rule_54a20cbc41e7_15 (i : Nat) (e : Evidence) :
    review check_54a20cbc41e7_15 i e = positive check_54a20cbc41e7_15.mode ↔
    e.scope check_54a20cbc41e7_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_54a20cbc41e7_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_54a20cbc41e7_15 i e
example : tests check_54a20cbc41e7_15 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第十六条（节选）　劳动和社会保障行政部门实施监察时，应遵守下列规定：（一）应有两名以上劳动保障监察员，并出示行政执法证件；（二）告知检查的目的、内容、要求；（三）现场检查情况应有笔录，笔录应由劳动保障监察员和用人单位或就业中介服务机构法定代表人或有关负责人签名或盖章，法定代表人或有关负责人拒不签名或盖章的，应注明拒签情况。
按项核对办理要求
-/
def check_30f10677ce82_16 : Rule :=
  ⟨"劳动和社会保障行政部门实施监察时，应遵守下列规定：", .duty, ["应有两名以上劳动保障监察员，并出示行政执法证件", "告知检查的目的、内容、要求", "现场检查情况应有笔录，笔录应由劳动保障监察员和用人单位或就业中介服务机构法定代表人或有关负责人签名或盖章，法定代表人或有关负责人拒不签名或盖章的，应注明拒签情况"]⟩
theorem rule_30f10677ce82_16 (i : Nat) (e : Evidence) :
    review check_30f10677ce82_16 i e = positive check_30f10677ce82_16.mode ↔
    e.scope check_30f10677ce82_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30f10677ce82_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_30f10677ce82_16 i e
example : tests check_30f10677ce82_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第十六条（节选）　经营者不得采用财物或者其他手段贿赂下列单位或者个人，以谋取交易机会或者竞争优势：（一）交易相对方的工作人员；（二）受交易相对方委托办理相关事务的单位或者个人；（三）利用职权或者影响力影响交易的单位或者个人。
按项核对明列禁止
-/
def check_4b3d5bda42de_16 : Rule :=
  ⟨"经营者不得采用财物或者其他手段贿赂下列单位或者个人，以谋取交易机会或者竞争优势：", .ban, ["交易相对方的工作人员", "受交易相对方委托办理相关事务的单位或者个人", "利用职权或者影响力影响交易的单位或者个人"]⟩
theorem rule_4b3d5bda42de_16 (i : Nat) (e : Evidence) :
    review check_4b3d5bda42de_16 i e = positive check_4b3d5bda42de_16.mode ↔
    e.scope check_4b3d5bda42de_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b3d5bda42de_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b3d5bda42de_16 i e
example : tests check_4b3d5bda42de_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十三条（节选）　对拟列入保护的古树名木，按照下列规定依法进行认定和公布：（一）一级古树和名木由省人民政府认定和公布；（二）二级古树由市（州）人民政府认定和公布；（三）三级古树由县（市、区）人民政府认定和公布。
按项核对办理规定
-/
def check_b4d576b45b1a_13 : Rule :=
  ⟨"对拟列入保护的古树名木，按照下列规定依法进行认定和公布：", .standard, ["一级古树和名木由省人民政府认定和公布", "二级古树由市（州）人民政府认定和公布", "三级古树由县（市、区）人民政府认定和公布"]⟩
theorem rule_b4d576b45b1a_13 (i : Nat) (e : Evidence) :
    review check_b4d576b45b1a_13 i e = positive check_b4d576b45b1a_13.mode ↔
    e.scope check_b4d576b45b1a_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4d576b45b1a_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4d576b45b1a_13 i e
example : tests check_b4d576b45b1a_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第三十一条（节选）　司法鉴定人进行鉴定，应当依照下列顺序遵守和采用该专业领域的技术标准、技术规范和技术方法：（一）国家标准；（二）行业标准和技术规范；（三）团体标准或者该专业领域多数专家认可的技术方法。
按项核对办理要求
-/
def check_7268988f6dfc_31 : Rule :=
  ⟨"司法鉴定人进行鉴定，应当依照下列顺序遵守和采用该专业领域的技术标准、技术规范和技术方法：", .duty, ["国家标准", "行业标准和技术规范", "团体标准或者该专业领域多数专家认可的技术方法"]⟩
theorem rule_7268988f6dfc_31 (i : Nat) (e : Evidence) :
    review check_7268988f6dfc_31 i e = positive check_7268988f6dfc_31.mode ↔
    e.scope check_7268988f6dfc_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7268988f6dfc_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7268988f6dfc_31 i e
example : tests check_7268988f6dfc_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、设区的市、自治州人民政府制定的规章；（二）县级以上地方各级人民政府及其办公厅（室）制定的行政规范性文件；（三）县级以上地方各级监察委员会制定的监察规范性文件；（四）县级以上地方各级人民法院、人民检察院制定的司法规范性文件；（五）依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_7247cfc6f78e_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、设区的市、自治州人民政府制定的规章", "县级以上地方各级人民政府及其办公厅（室）制定的行政规范性文件", "县级以上地方各级监察委员会制定的监察规范性文件", "县级以上地方各级人民法院、人民检察院制定的司法规范性文件", "依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_7247cfc6f78e_9 (i : Nat) (e : Evidence) :
    review check_7247cfc6f78e_9 i e = positive check_7247cfc6f78e_9.mode ↔
    e.scope check_7247cfc6f78e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7247cfc6f78e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7247cfc6f78e_9 i e
example : tests check_7247cfc6f78e_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）自治州、县、自治县、市、市辖区的人民代表大会及其常务委员会制定的规范性文件；（二）设区的市、自治州人民政府制定的规章；（三）乡、民族乡、镇的人民代表大会制定的规范性文件；（四）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_7247cfc6f78e_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["自治州、县、自治县、市、市辖区的人民代表大会及其常务委员会制定的规范性文件", "设区的市、自治州人民政府制定的规章", "乡、民族乡、镇的人民代表大会制定的规范性文件", "依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_7247cfc6f78e_10 (i : Nat) (e : Evidence) :
    review check_7247cfc6f78e_10 i e = positive check_7247cfc6f78e_10.mode ↔
    e.scope check_7247cfc6f78e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7247cfc6f78e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7247cfc6f78e_10 i e
example : tests check_7247cfc6f78e_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十条（节选）　制定机关未按照书面处理计划或者书面审查意见修改或者废止规范性文件的，备案审查工作机构、相关专工委可以依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人民代表大会及其常务委员会和本级人民政府、监察委员会、人民法院、人民检察院制定的有关规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门制定的有关规范性文件予以撤销。
按项核对可选方式
-/
def check_7247cfc6f78e_40 : Rule :=
  ⟨"制定机关未按照书面处理计划或者书面审查意见修改或者废止规范性文件的，备案审查工作机构、相关专工委可以依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：", .option, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人民代表大会及其常务委员会和本级人民政府、监察委员会、人民法院、人民检察院制定的有关规范性文件依法予以撤销", "要求本级人民政府对其工作部门制定的有关规范性文件予以撤销"]⟩
theorem rule_7247cfc6f78e_40 (i : Nat) (e : Evidence) :
    review check_7247cfc6f78e_40 i e = positive check_7247cfc6f78e_40.mode ↔
    e.scope check_7247cfc6f78e_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7247cfc6f78e_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7247cfc6f78e_40 i e
example : tests check_7247cfc6f78e_40 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第十五条（节选）　国土资源行政主管部门及案件承办人调查处理案件时，可以采取下列方式调查取证：（一）查阅、调取、复制、摘录与案件有关的文件、图件、证照等资料；（二）现场勘测、拍照、摄像等；（三）询问当事人和知情人，制作询问笔录，必要时经当事人同意可采取录音等方式进行调查取证；（四）通知当事人按指定时间到指定地点提供有关资料或者陈述有关情况。
按项核对可选方式
-/
def check_adafe324f6f5_15 : Rule :=
  ⟨"国土资源行政主管部门及案件承办人调查处理案件时，可以采取下列方式调查取证：", .option, ["查阅、调取、复制、摘录与案件有关的文件、图件、证照等资料", "现场勘测、拍照、摄像等", "询问当事人和知情人，制作询问笔录，必要时经当事人同意可采取录音等方式进行调查取证", "通知当事人按指定时间到指定地点提供有关资料或者陈述有关情况"]⟩
theorem rule_adafe324f6f5_15 (i : Nat) (e : Evidence) :
    review check_adafe324f6f5_15 i e = positive check_adafe324f6f5_15.mode ↔
    e.scope check_adafe324f6f5_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_adafe324f6f5_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_adafe324f6f5_15 i e
example : tests check_adafe324f6f5_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第十六条（节选）　居民委员会选举前，应当对下列表示参加选举的人员进行登记，列入参加选举的居民名单：（一）户籍在本社区的居民；（二）户籍不在本社区但在本社区常住的居民；（三）户籍不在本社区，在本社区工作六个月以上的社区工作者，本人申请参加选举，由本人提供户籍所在地村（居）民委员会向拟参选地出具的未参加村（居）民委员会选举的证明，并且经拟参选地居民选举委员会确认的公民。
按项核对办理要求
-/
def check_460ad363fe79_16 : Rule :=
  ⟨"居民委员会选举前，应当对下列表示参加选举的人员进行登记，列入参加选举的居民名单：", .duty, ["户籍在本社区的居民", "户籍不在本社区但在本社区常住的居民", "户籍不在本社区，在本社区工作六个月以上的社区工作者，本人申请参加选举，由本人提供户籍所在地村（居）民委员会向拟参选地出具的未参加村（居）民委员会选举的证明，并且经拟参选地居民选举委员会确认的公民"]⟩
theorem rule_460ad363fe79_16 (i : Nat) (e : Evidence) :
    review check_460ad363fe79_16 i e = positive check_460ad363fe79_16.mode ↔
    e.scope check_460ad363fe79_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_460ad363fe79_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_460ad363fe79_16 i e
example : tests check_460ad363fe79_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十二条（节选）　涉及宗教内容的出版物，不得含有下列内容：（一）破坏信教公民与不信教公民和睦相处的；（二）破坏不同宗教之间和睦以及宗教内部和睦的；（三）歧视、侮辱信教公民或者不信教公民的；（四）宣扬宗教极端主义的；（五）违背宗教独立自主自办原则的；（六）其他依法禁止出版的内容。
按项核对明列禁止
-/
def check_41b71eea06fb_52 : Rule :=
  ⟨"涉及宗教内容的出版物，不得含有下列内容：", .ban, ["破坏信教公民与不信教公民和睦相处的", "破坏不同宗教之间和睦以及宗教内部和睦的", "歧视、侮辱信教公民或者不信教公民的", "宣扬宗教极端主义的", "违背宗教独立自主自办原则的", "其他依法禁止出版的内容"]⟩
theorem rule_41b71eea06fb_52 (i : Nat) (e : Evidence) :
    review check_41b71eea06fb_52 i e = positive check_41b71eea06fb_52.mode ↔
    e.scope check_41b71eea06fb_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41b71eea06fb_52 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_41b71eea06fb_52 i e
example : tests check_41b71eea06fb_52 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第二十二条（节选）　用人单位吸纳劳动者就业，符合规定条件的可以享受以下扶持政策：（一）国家规定的税费优惠；（二）招用就业困难人员的，按照国家和省有关规定享受岗位补贴和社会保险补贴；（三）小微企业可以申请创业担保贷款及财政贴息；（四）招用毕业年度高校毕业生的，按照国家和省有关规定享受社会保险补贴；（五）其他扶持政策。
按项核对可选方式
-/
def check_d6911ad3f3a7_22 : Rule :=
  ⟨"用人单位吸纳劳动者就业，符合规定条件的可以享受以下扶持政策：", .option, ["国家规定的税费优惠", "招用就业困难人员的，按照国家和省有关规定享受岗位补贴和社会保险补贴", "小微企业可以申请创业担保贷款及财政贴息", "招用毕业年度高校毕业生的，按照国家和省有关规定享受社会保险补贴", "其他扶持政策"]⟩
theorem rule_d6911ad3f3a7_22 (i : Nat) (e : Evidence) :
    review check_d6911ad3f3a7_22 i e = positive check_d6911ad3f3a7_22.mode ↔
    e.scope check_d6911ad3f3a7_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d6911ad3f3a7_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d6911ad3f3a7_22 i e
example : tests check_d6911ad3f3a7_22 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十六条（节选）　省和相关市（州）、县（市、区）人民政府文化和旅游主管部门应当通过以下方式推动川剧与旅游深度融合，优化资源配置，发挥社会力量和市场机制作用：（一）鼓励和支持合理利用优秀人文资源和优质自然资源，推出具有川剧艺术特色的旅游演艺项目、沉浸式体验场景和主题旅游线路、研学旅游产品，建设川剧艺术戏窝子、主题街区；（二）鼓励川剧艺术表演团体结合现有剧场、历史建筑、旅游景区、公共文化服务场所，创新演出观念，打造演艺新空间；（三）组织川剧艺术表演团体结合会展、赛事、节庆、民俗等活动，展示展演川剧；（四）鼓励开发具有川剧艺术特色和市场潜力的文化创意产品与服务，支持旅游景区、旅游演艺等与川剧深度融合，开发多类型、高品质、特色化的川剧文创产品；（五）鼓励培育川剧旅游品牌，将川剧纳入旅游资源宣传推广，充分利用川剧的特技绝活等川剧文化，提升川剧的知名度和美誉度；（六）其他推动川剧与旅游融合的产品与服务。
按项核对办理要求
-/
def check_4f733ee067d6_26 : Rule :=
  ⟨"省和相关市（州）、县（市、区）人民政府文化和旅游主管部门应当通过以下方式推动川剧与旅游深度融合，优化资源配置，发挥社会力量和市场机制作用：", .duty, ["鼓励和支持合理利用优秀人文资源和优质自然资源，推出具有川剧艺术特色的旅游演艺项目、沉浸式体验场景和主题旅游线路、研学旅游产品，建设川剧艺术戏窝子、主题街区", "鼓励川剧艺术表演团体结合现有剧场、历史建筑、旅游景区、公共文化服务场所，创新演出观念，打造演艺新空间", "组织川剧艺术表演团体结合会展、赛事、节庆、民俗等活动，展示展演川剧", "鼓励开发具有川剧艺术特色和市场潜力的文化创意产品与服务，支持旅游景区、旅游演艺等与川剧深度融合，开发多类型、高品质、特色化的川剧文创产品", "鼓励培育川剧旅游品牌，将川剧纳入旅游资源宣传推广，充分利用川剧的特技绝活等川剧文化，提升川剧的知名度和美誉度", "其他推动川剧与旅游融合的产品与服务"]⟩
theorem rule_4f733ee067d6_26 (i : Nat) (e : Evidence) :
    review check_4f733ee067d6_26 i e = positive check_4f733ee067d6_26.mode ↔
    e.scope check_4f733ee067d6_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f733ee067d6_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f733ee067d6_26 i e
example : tests check_4f733ee067d6_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十七条（节选）　鼓励公民、法人和其他组织通过下列方式参与川剧保护传承：（一）举办川剧演出、提供设施场地、赞助川剧活动、支持川剧传播推广等；（二）整理、翻译、出版川剧文献、典籍、影像等；（三）捐赠川剧相关文献档案、影音资料、实物等；（四）资助其他川剧保护传承活动。
按项核对政策支持
-/
def check_4f733ee067d6_27 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过下列方式参与川剧保护传承：", .support, ["举办川剧演出、提供设施场地、赞助川剧活动、支持川剧传播推广等", "整理、翻译、出版川剧文献、典籍、影像等", "捐赠川剧相关文献档案、影音资料、实物等", "资助其他川剧保护传承活动"]⟩
theorem rule_4f733ee067d6_27 (i : Nat) (e : Evidence) :
    review check_4f733ee067d6_27 i e = positive check_4f733ee067d6_27.mode ↔
    e.scope check_4f733ee067d6_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f733ee067d6_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f733ee067d6_27 i e
example : tests check_4f733ee067d6_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十条（节选）　下列建设工程应当实行监理：（一）国家和省重点建设工程项目；（二）大中型市政公用事业工程项目；（三）成片开发建设的住宅小区工程项目；（四）利用外资的建设项目；（五）法律、法规规定的其他工程项目。
按项核对办理要求
-/
def check_c7d575a98049_20 : Rule :=
  ⟨"下列建设工程应当实行监理：", .duty, ["国家和省重点建设工程项目", "大中型市政公用事业工程项目", "成片开发建设的住宅小区工程项目", "利用外资的建设项目", "法律、法规规定的其他工程项目"]⟩
theorem rule_c7d575a98049_20 (i : Nat) (e : Evidence) :
    review check_c7d575a98049_20 i e = positive check_c7d575a98049_20.mode ↔
    e.scope check_c7d575a98049_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7d575a98049_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c7d575a98049_20 i e
example : tests check_c7d575a98049_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十条（节选）　渡口应当按照下列规定进行管理和维护：（一）城镇渡口由县级人民政府确定的部门负责管理和维护；（二）乡（镇）、村渡口由渡口所在地的乡（镇）人民政府负责管理和维护；（三）由水库形成的封闭水域的渡口由水库管理机构或者水库的业主负责管理和维护，也可以由其与库区周边乡（镇）人民政府、街道办事处、村民委员会协商确定；（四）其他渡口由设置单位负责管理和维护。
按项核对办理要求
-/
def check_034771c40f9d_30 : Rule :=
  ⟨"渡口应当按照下列规定进行管理和维护：", .duty, ["城镇渡口由县级人民政府确定的部门负责管理和维护", "乡（镇）、村渡口由渡口所在地的乡（镇）人民政府负责管理和维护", "由水库形成的封闭水域的渡口由水库管理机构或者水库的业主负责管理和维护，也可以由其与库区周边乡（镇）人民政府、街道办事处、村民委员会协商确定", "其他渡口由设置单位负责管理和维护"]⟩
theorem rule_034771c40f9d_30 (i : Nat) (e : Evidence) :
    review check_034771c40f9d_30 i e = positive check_034771c40f9d_30.mode ↔
    e.scope check_034771c40f9d_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_034771c40f9d_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_034771c40f9d_30 i e
example : tests check_034771c40f9d_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十五条（节选）　县级以上总河长、河湖长通过督察检查、河湖巡查、群众举报等途径发现河湖管理保护的问题，按照下列规定处理：（一）属于自身职责范围或者应当由本级河湖长制责任单位处理的，应当及时处理或者组织协调和督促相关单位按照职责分工予以处理；（二）依照职责应当由上级河湖长或者属于上级河湖长制责任单位处理的，提请上一级河湖长处理；（三）依照职责应当由下级河湖长或者属于下级河湖长制责任单位处理的，移交下一级河湖长处理。
按项核对办理规定
-/
def check_f73a5d331b4b_25 : Rule :=
  ⟨"县级以上总河长、河湖长通过督察检查、河湖巡查、群众举报等途径发现河湖管理保护的问题，按照下列规定处理：", .standard, ["属于自身职责范围或者应当由本级河湖长制责任单位处理的，应当及时处理或者组织协调和督促相关单位按照职责分工予以处理", "依照职责应当由上级河湖长或者属于上级河湖长制责任单位处理的，提请上一级河湖长处理", "依照职责应当由下级河湖长或者属于下级河湖长制责任单位处理的，移交下一级河湖长处理"]⟩
theorem rule_f73a5d331b4b_25 (i : Nat) (e : Evidence) :
    review check_f73a5d331b4b_25 i e = positive check_f73a5d331b4b_25.mode ↔
    e.scope check_f73a5d331b4b_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f73a5d331b4b_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f73a5d331b4b_25 i e
example : tests check_f73a5d331b4b_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十九条（节选）　烟草专卖行政主管部门在依法查处违法案件时，可以行使以下职权：（一）对违法生产、销售、存储、运输、寄递的烟草专卖品进行检查；（二）对当事人、证人以及有关单位和个人进行调查、询问；（三）查阅、抄录或者复制与违法案件有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料；（四）对涉案烟草专卖品的生产、存储、寄递经营场所和运输工具进行检查，对与违法行为有关的烟草专卖品、工具和其他物品可以先行登记保存；（五）法律、法规规定的其他职权。
按项核对明列职责
-/
def check_faf0861f09f6_19 : Rule :=
  ⟨"烟草专卖行政主管部门在依法查处违法案件时，可以行使以下职权：", .role, ["对违法生产、销售、存储、运输、寄递的烟草专卖品进行检查", "对当事人、证人以及有关单位和个人进行调查、询问", "查阅、抄录或者复制与违法案件有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料", "对涉案烟草专卖品的生产、存储、寄递经营场所和运输工具进行检查，对与违法行为有关的烟草专卖品、工具和其他物品可以先行登记保存", "法律、法规规定的其他职权"]⟩
theorem rule_faf0861f09f6_19 (i : Nat) (e : Evidence) :
    review check_faf0861f09f6_19 i e = positive check_faf0861f09f6_19.mode ↔
    e.scope check_faf0861f09f6_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_faf0861f09f6_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_faf0861f09f6_19 i e
example : tests check_faf0861f09f6_19 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十二条（节选）　已建成物业按照下列规定划分物业服务区域：（一）已分割成二个以上相对封闭区域的，在明确共用设施设备管理、维护责任的情况下，可以划分为不同的物业服务区域；（二）建筑规模较小且地理上自然相连的物业，可以合并为一个物业服务区域。
按项核对办理规定
-/
def check_c3961b007c34_12 : Rule :=
  ⟨"已建成物业按照下列规定划分物业服务区域：", .standard, ["已分割成二个以上相对封闭区域的，在明确共用设施设备管理、维护责任的情况下，可以划分为不同的物业服务区域", "建筑规模较小且地理上自然相连的物业，可以合并为一个物业服务区域"]⟩
theorem rule_c3961b007c34_12 (i : Nat) (e : Evidence) :
    review check_c3961b007c34_12 i e = positive check_c3961b007c34_12.mode ↔
    e.scope check_c3961b007c34_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3961b007c34_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c3961b007c34_12 i e
example : tests check_c3961b007c34_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十七条（节选）　尚未依法办理房屋所有权登记，但符合下列情况之一的，在物业管理活动中享有业主权利、承担业主义务：（一）因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得房屋所有权的；（二）因继承取得房屋所有权的；（三）因合法建造等事实行为取得房屋所有权的；（四）基于与建设单位之间的商品房买卖民事法律行为已经合法占有建筑物专有部分的；（五）法律法规规定的其他情形。
按项核对择一事由
-/
def check_c3961b007c34_17 : Rule :=
  ⟨"尚未依法办理房屋所有权登记，但符合下列情况之一的，在物业管理活动中享有业主权利、承担业主义务：", .trigger, ["因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得房屋所有权的", "因继承取得房屋所有权的", "因合法建造等事实行为取得房屋所有权的", "基于与建设单位之间的商品房买卖民事法律行为已经合法占有建筑物专有部分的", "法律法规规定的其他情形"]⟩
theorem rule_c3961b007c34_17 (i : Nat) (e : Evidence) :
    review check_c3961b007c34_17 i e = positive check_c3961b007c34_17.mode ↔
    e.scope check_c3961b007c34_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3961b007c34_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c3961b007c34_17 i e
example : tests check_c3961b007c34_17 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第三十四条（节选）　业主委员会成员候选人可以通过下列方式产生：（一）十名以上业主联名推荐；（二）社区（村）党组织、居（村）民委员会根据业主自荐和小区党组织的建议等，在奉公守法、公道正派、热心公益的业主中进行推荐。
按项核对可选方式
-/
def check_c3961b007c34_34 : Rule :=
  ⟨"业主委员会成员候选人可以通过下列方式产生：", .option, ["十名以上业主联名推荐", "社区（村）党组织、居（村）民委员会根据业主自荐和小区党组织的建议等，在奉公守法、公道正派、热心公益的业主中进行推荐"]⟩
theorem rule_c3961b007c34_34 (i : Nat) (e : Evidence) :
    review check_c3961b007c34_34 i e = positive check_c3961b007c34_34.mode ↔
    e.scope check_c3961b007c34_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3961b007c34_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c3961b007c34_34 i e
example : tests check_c3961b007c34_34 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第十四条（节选）　省、市（州）人民政府在审核专项规划草案，作出审批决定前，应当由生态环境主管部门召集有关部门的代表和专家组成审查小组，对规划生态环境影响报告书进行审查，并提出有下列内容的书面审查意见：（一）对生态环境影响的分析、预测和评估及准确性；（二）预防或者减轻不良生态环境影响的对策、措施及可行性；（三）对生态环境影响评价结论的意见和改进建议。
按项核对办理要求
-/
def check_138321ee86d2_14 : Rule :=
  ⟨"省、市（州）人民政府在审核专项规划草案，作出审批决定前，应当由生态环境主管部门召集有关部门的代表和专家组成审查小组，对规划生态环境影响报告书进行审查，并提出有下列内容的书面审查意见：", .duty, ["对生态环境影响的分析、预测和评估及准确性", "预防或者减轻不良生态环境影响的对策、措施及可行性", "对生态环境影响评价结论的意见和改进建议"]⟩
theorem rule_138321ee86d2_14 (i : Nat) (e : Evidence) :
    review check_138321ee86d2_14 i e = positive check_138321ee86d2_14.mode ↔
    e.scope check_138321ee86d2_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_138321ee86d2_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_138321ee86d2_14 i e
example : tests check_138321ee86d2_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十条（节选）　地方失信惩戒措施补充清单，应当限制在下列范围：（一）约谈；（二）在实施行政许可等工作中，列为重点审查对象；（三）在财政性资金和项目支持中，根据实际情况给予相应限制；（四）在行政管理中，限制享受行政便利措施；（五）在日常监督检查中，列为重点监督检查对象，加强现场检查；（六）国家规定的其他惩戒措施。
按项核对办理要求
-/
def check_cce8bf4aba01_40 : Rule :=
  ⟨"地方失信惩戒措施补充清单，应当限制在下列范围：", .duty, ["约谈", "在实施行政许可等工作中，列为重点审查对象", "在财政性资金和项目支持中，根据实际情况给予相应限制", "在行政管理中，限制享受行政便利措施", "在日常监督检查中，列为重点监督检查对象，加强现场检查", "国家规定的其他惩戒措施"]⟩
theorem rule_cce8bf4aba01_40 (i : Nat) (e : Evidence) :
    review check_cce8bf4aba01_40 i e = positive check_cce8bf4aba01_40.mode ↔
    e.scope check_cce8bf4aba01_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cce8bf4aba01_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cce8bf4aba01_40 i e
example : tests check_cce8bf4aba01_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十一条（节选）　纠纷化解单位、组织对当事人纠纷化解申请，按照下列情形分别处理：（一）对属于其职责范围的，应当及时受理解决；（二）对不属于其职责范围的，应当做好解释、疏导、移交工作，引导当事人向有权处理的单位、组织提出申请；（三）对涉及多个单位、组织职责范围的，可以共同办理，必要时提请负责纠纷多元化解指导工作的机构协调办理；（四）对跨区域、跨部门、跨行业或者重大疑难复杂纠纷，可以提请负责纠纷多元化解指导工作的机构或者上一级主管机关，协调联动化解。
按项核对办理规定
-/
def check_626c251a338b_31 : Rule :=
  ⟨"纠纷化解单位、组织对当事人纠纷化解申请，按照下列情形分别处理：", .standard, ["对属于其职责范围的，应当及时受理解决", "对不属于其职责范围的，应当做好解释、疏导、移交工作，引导当事人向有权处理的单位、组织提出申请", "对涉及多个单位、组织职责范围的，可以共同办理，必要时提请负责纠纷多元化解指导工作的机构协调办理", "对跨区域、跨部门、跨行业或者重大疑难复杂纠纷，可以提请负责纠纷多元化解指导工作的机构或者上一级主管机关，协调联动化解"]⟩
theorem rule_626c251a338b_31 (i : Nat) (e : Evidence) :
    review check_626c251a338b_31 i e = positive check_626c251a338b_31.mode ↔
    e.scope check_626c251a338b_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_626c251a338b_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_626c251a338b_31 i e
example : tests check_626c251a338b_31 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十三条（节选）　引导当事人选择纠纷化解途径，按照下列次序进行：（一）引导和解；（二）当事人不愿和解或者和解不成的，引导调解；（三）当事人不愿调解或者调解不成，或者纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径。
按项核对政策支持
-/
def check_626c251a338b_33 : Rule :=
  ⟨"引导当事人选择纠纷化解途径，按照下列次序进行：", .support, ["引导和解", "当事人不愿和解或者和解不成的，引导调解", "当事人不愿调解或者调解不成，或者纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径"]⟩
theorem rule_626c251a338b_33 (i : Nat) (e : Evidence) :
    review check_626c251a338b_33 i e = positive check_626c251a338b_33.mode ↔
    e.scope check_626c251a338b_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_626c251a338b_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_626c251a338b_33 i e
example : tests check_626c251a338b_33 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十九条（节选）　红十字会不得接受以下捐赠：（一）来源非法或者捐赠人无权处分的；（二）危害国家利益、社会公共利益或者侵害公民、法人以及其他组织合法权益的；（三）附加不合理条件或者涉及营利性活动的；（四）指定捐赠人的利害关系人作为受益人的；（五）假冒伪劣产品；（六）已过保质期或者有效期的；（七）其他违反法律法规或者违背公序良俗的。
按项核对明列禁止
-/
def check_1228c84fcc44_29 : Rule :=
  ⟨"红十字会不得接受以下捐赠：", .ban, ["来源非法或者捐赠人无权处分的", "危害国家利益、社会公共利益或者侵害公民、法人以及其他组织合法权益的", "附加不合理条件或者涉及营利性活动的", "指定捐赠人的利害关系人作为受益人的", "假冒伪劣产品", "已过保质期或者有效期的", "其他违反法律法规或者违背公序良俗的"]⟩
theorem rule_1228c84fcc44_29 (i : Nat) (e : Evidence) :
    review check_1228c84fcc44_29 i e = positive check_1228c84fcc44_29.mode ↔
    e.scope check_1228c84fcc44_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1228c84fcc44_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1228c84fcc44_29 i e
example : tests check_1228c84fcc44_29 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十七条（节选）　县级以上地方人民政府应当加强对下列红色资源的保护：（一）见证红军长征、川陕苏区、抗日救亡、四川解放、川藏公路建设、三线建设、两弹一星研发、抗震救灾与灾后恢复重建、脱贫攻坚等的遗址、遗迹和代表性实物；（二）与重要机构、重要会议、重要事件、重要人物等有关的遗址、遗迹和代表性实物；（三）烈士陵园、纪念堂馆、纪念碑亭、纪念塔祠、纪念塑像、烈士骨灰堂、烈士墓等纪念设施；（四）重要文件、报刊、档案、手（文）稿、标语等文献、声像资料；（五）其他具有代表性的红色资源。
按项核对办理要求
-/
def check_0896c3aaf8a9_17 : Rule :=
  ⟨"县级以上地方人民政府应当加强对下列红色资源的保护：", .duty, ["见证红军长征、川陕苏区、抗日救亡、四川解放、川藏公路建设、三线建设、两弹一星研发、抗震救灾与灾后恢复重建、脱贫攻坚等的遗址、遗迹和代表性实物", "与重要机构、重要会议、重要事件、重要人物等有关的遗址、遗迹和代表性实物", "烈士陵园、纪念堂馆、纪念碑亭、纪念塔祠、纪念塑像、烈士骨灰堂、烈士墓等纪念设施", "重要文件、报刊、档案、手（文）稿、标语等文献、声像资料", "其他具有代表性的红色资源"]⟩
theorem rule_0896c3aaf8a9_17 (i : Nat) (e : Evidence) :
    review check_0896c3aaf8a9_17 i e = positive check_0896c3aaf8a9_17.mode ↔
    e.scope check_0896c3aaf8a9_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0896c3aaf8a9_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0896c3aaf8a9_17 i e
example : tests check_0896c3aaf8a9_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十四条（节选）　公开发布统计资料应当真实可靠并遵守下列规定：（一）地方各级人民政府统计机构发布统计公报，按照国家有关规定执行；（二）县级以上地方各级人民政府各工作部门和行业主管部门发布统计资料前应当抄送同级人民政府统计机构并与统计机构核准的统计资料一致；（三）有关单位发布的本单位的统计资料，应当与上级主管部门核准的统计资料一致；（四）新闻媒介需要发表尚未公布的国民经济、社会发展基本统计资料，应当经同级人民政府统计机构审核同意，并注明资料来源；（五）统计信息服务机构发布统计资料，按照国家有关规定执行。
按项核对办理要求
-/
def check_931a7814ace7_24 : Rule :=
  ⟨"公开发布统计资料应当真实可靠并遵守下列规定：", .duty, ["地方各级人民政府统计机构发布统计公报，按照国家有关规定执行", "县级以上地方各级人民政府各工作部门和行业主管部门发布统计资料前应当抄送同级人民政府统计机构并与统计机构核准的统计资料一致", "有关单位发布的本单位的统计资料，应当与上级主管部门核准的统计资料一致", "新闻媒介需要发表尚未公布的国民经济、社会发展基本统计资料，应当经同级人民政府统计机构审核同意，并注明资料来源", "统计信息服务机构发布统计资料，按照国家有关规定执行"]⟩
theorem rule_931a7814ace7_24 (i : Nat) (e : Evidence) :
    review check_931a7814ace7_24 i e = positive check_931a7814ace7_24.mode ↔
    e.scope check_931a7814ace7_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_931a7814ace7_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_931a7814ace7_24 i e
example : tests check_931a7814ace7_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十条（节选）　自然保护区的建立，按照下列规定审批：（一）国家级自然保护区的建立，按照《中华人民共和国自然保护区条例》规定办理；（二）省级自然保护区的建立，由自然保护区所在的市（州）人民政府或者省有关自然保护区行政主管部门向省人民政府提出申请，经省级自然保护区评审委员会评审通过后，由省环境保护行政主管部门进行协调并提出审批建议，报省人民政府批准，并报国务院环境保护行政主管部门和国务院有关自然保护区行政主管部门备案；（三）市（州）级和县（市、区）级自然保护区的建立，由自然保护区所在地的县（市、区）人民政府逐级向省人民政府提出申请，按照省级自然保护区建立的有关程序办理；（四）建立跨行政区域的自然保护区，由有关行政区域的人民政府共同提出申请，并按照前两项规定的程序审批。
按项核对办理规定
-/
def check_b90efb018fd0_10 : Rule :=
  ⟨"自然保护区的建立，按照下列规定审批：", .standard, ["国家级自然保护区的建立，按照《中华人民共和国自然保护区条例》规定办理", "省级自然保护区的建立，由自然保护区所在的市（州）人民政府或者省有关自然保护区行政主管部门向省人民政府提出申请，经省级自然保护区评审委员会评审通过后，由省环境保护行政主管部门进行协调并提出审批建议，报省人民政府批准，并报国务院环境保护行政主管部门和国务院有关自然保护区行政主管部门备案", "市（州）级和县（市、区）级自然保护区的建立，由自然保护区所在地的县（市、区）人民政府逐级向省人民政府提出申请，按照省级自然保护区建立的有关程序办理", "建立跨行政区域的自然保护区，由有关行政区域的人民政府共同提出申请，并按照前两项规定的程序审批"]⟩
theorem rule_b90efb018fd0_10 (i : Nat) (e : Evidence) :
    review check_b90efb018fd0_10 i e = positive check_b90efb018fd0_10.mode ↔
    e.scope check_b90efb018fd0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b90efb018fd0_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b90efb018fd0_10 i e
example : tests check_b90efb018fd0_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十六条（节选）　县级以上地方人民政府所属工作部门重点监督下列内容：（一）本系统法律法规的执行情况；（二）本系统严格规范公正文明执法情况；（三）本系统行政执法规范化建设落实情况；（四）本系统开展行政执法培训考试情况；（五）其他应当重点监督的事项。
按项核对审议与决定事项
-/
def check_1f564556526d_16 : Rule :=
  ⟨"县级以上地方人民政府所属工作部门重点监督下列内容：", .agenda, ["本系统法律法规的执行情况", "本系统严格规范公正文明执法情况", "本系统行政执法规范化建设落实情况", "本系统开展行政执法培训考试情况", "其他应当重点监督的事项"]⟩
theorem rule_1f564556526d_16 (i : Nat) (e : Evidence) :
    review check_1f564556526d_16 i e = positive check_1f564556526d_16.mode ↔
    e.scope check_1f564556526d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f564556526d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f564556526d_16 i e
example : tests check_1f564556526d_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第十条（节选）　禁止制造、经营、修理或安装下列计量器具：(一)国家明令禁止生产使用的；(二)无检定校准合格印、证的；(三)用残次零配件组装的。
按项核对明列禁止
-/
def check_1cb93e0d50bb_10 : Rule :=
  ⟨"禁止制造、经营、修理或安装下列计量器具：", .ban, ["国家明令禁止生产使用的", "无检定校准合格印、证的", "用残次零配件组装的"]⟩
theorem rule_1cb93e0d50bb_10 (i : Nat) (e : Evidence) :
    review check_1cb93e0d50bb_10 i e = positive check_1cb93e0d50bb_10.mode ↔
    e.scope check_1cb93e0d50bb_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cb93e0d50bb_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cb93e0d50bb_10 i e
example : tests check_1cb93e0d50bb_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十条（节选）　审计机关应当有计划地对下列涉及财政收支的事项实施跟踪审计：（一）处理突发性公共事件资金的筹集、分配、管理和使用情况；（二）国家重大经济政策的执行情况；（三）政府重大投资项目资金的筹集、分配、管理和使用情况；（四）本级人民政府和上级审计机关要求实行跟踪审计的事项。
按项核对办理要求
-/
def check_1efee7485f97_10 : Rule :=
  ⟨"审计机关应当有计划地对下列涉及财政收支的事项实施跟踪审计：", .duty, ["处理突发性公共事件资金的筹集、分配、管理和使用情况", "国家重大经济政策的执行情况", "政府重大投资项目资金的筹集、分配、管理和使用情况", "本级人民政府和上级审计机关要求实行跟踪审计的事项"]⟩
theorem rule_1efee7485f97_10 (i : Nat) (e : Evidence) :
    review check_1efee7485f97_10 i e = positive check_1efee7485f97_10.mode ↔
    e.scope check_1efee7485f97_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1efee7485f97_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1efee7485f97_10 i e
example : tests check_1efee7485f97_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第五条（节选）　企业应当自觉强化质量主体责任，推动开展以下质量促进活动：（一）推广运用先进技术手段和先进质量管理理念方法，建立健全质量管理体系，提高企业质量管理水平；（二）加强质量技术创新和科技成果转化，加大技术创新投入，为社会提供安全、优质的产品、工程和服务；（三）制定和实施先进标准，实施品牌发展战略；（四）强化诚信自律，践行质量承诺，在经济、环境和社会等方面创造综合价值，树立对社会负责的良好形象；（五）对其生产经营的产品质量、建造的工程质量和提供的服务质量负责，按照有关规定召回存在缺陷的产品，采取有效措施提升产品、工程和服务质量安全水平；（六）依法开展其他质量促进活动。
按项核对办理要求
-/
def check_c52b15759124_5 : Rule :=
  ⟨"企业应当自觉强化质量主体责任，推动开展以下质量促进活动：", .duty, ["推广运用先进技术手段和先进质量管理理念方法，建立健全质量管理体系，提高企业质量管理水平", "加强质量技术创新和科技成果转化，加大技术创新投入，为社会提供安全、优质的产品、工程和服务", "制定和实施先进标准，实施品牌发展战略", "强化诚信自律，践行质量承诺，在经济、环境和社会等方面创造综合价值，树立对社会负责的良好形象", "对其生产经营的产品质量、建造的工程质量和提供的服务质量负责，按照有关规定召回存在缺陷的产品，采取有效措施提升产品、工程和服务质量安全水平", "依法开展其他质量促进活动"]⟩
theorem rule_c52b15759124_5 (i : Nat) (e : Evidence) :
    review check_c52b15759124_5 i e = positive check_c52b15759124_5.mode ↔
    e.scope check_c52b15759124_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c52b15759124_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c52b15759124_5 i e
example : tests check_c52b15759124_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第三十三条（节选）　鼓励企业事业单位、社会组织和个人合理利用古城资源，在古城保护区内依法开展下列有利于古城保护和历史文化传播的项目和活动：（一）传承、弘扬富有阆中地域特色的春节文化等民俗传统文化；（二）开展对阆中皮影、亮花鞋、丝毯织造、巴象鼓舞、灯戏等非物质文化遗产的发掘、整理和研究；（三）设立主题博物馆、展示馆、传习中心和文化研究培训教育基地；（四）发展文化创意产业，开发具有古城特色的艺术品、纪念品和其他产品；（五）利用传统民居院落，发展特色旅游；（六）其他项目和活动。
按项核对政策支持
-/
def check_0ee331bcb530_33 : Rule :=
  ⟨"鼓励企业事业单位、社会组织和个人合理利用古城资源，在古城保护区内依法开展下列有利于古城保护和历史文化传播的项目和活动：", .support, ["传承、弘扬富有阆中地域特色的春节文化等民俗传统文化", "开展对阆中皮影、亮花鞋、丝毯织造、巴象鼓舞、灯戏等非物质文化遗产的发掘、整理和研究", "设立主题博物馆、展示馆、传习中心和文化研究培训教育基地", "发展文化创意产业，开发具有古城特色的艺术品、纪念品和其他产品", "利用传统民居院落，发展特色旅游", "其他项目和活动"]⟩
theorem rule_0ee331bcb530_33 (i : Nat) (e : Evidence) :
    review check_0ee331bcb530_33 i e = positive check_0ee331bcb530_33.mode ↔
    e.scope check_0ee331bcb530_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ee331bcb530_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0ee331bcb530_33 i e
example : tests check_0ee331bcb530_33 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第三十二条（节选）　下列地区的一般建设工程，应当将地震动参数复核结果作为抗震设防要求：（一）位于地震动参数区划分界线两侧各4千米区域的建设工程；（二）地震研究程度及资料详细程度较差的边远地区的建设工程。
按项核对办理要求
-/
def check_e6dde9287e30_32 : Rule :=
  ⟨"下列地区的一般建设工程，应当将地震动参数复核结果作为抗震设防要求：", .duty, ["位于地震动参数区划分界线两侧各4千米区域的建设工程", "地震研究程度及资料详细程度较差的边远地区的建设工程"]⟩
theorem rule_e6dde9287e30_32 (i : Nat) (e : Evidence) :
    review check_e6dde9287e30_32 i e = positive check_e6dde9287e30_32.mode ↔
    e.scope check_e6dde9287e30_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6dde9287e30_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e6dde9287e30_32 i e
example : tests check_e6dde9287e30_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第四十一条（节选）　鼓励和支持公民、法人和其他组织通过下列方式参与非物质文化遗产的传承与传播：（一）成立非物质文化遗产研究机构，设立非物质文化遗产展示和传承场所，举办公益性非物质文化遗产展示活动，研究、收藏和传承代表性项目；（二）整理、翻译、出版非物质文化遗产原始文献、典籍、资料等；（三）将其持有的非物质文化遗产实物和资料捐赠或者委托政府设立的公共文化机构收藏、保管、展出；（四）资助非物质文化遗产的传承与传播。
按项核对政策支持
-/
def check_250e377c926c_41 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织通过下列方式参与非物质文化遗产的传承与传播：", .support, ["成立非物质文化遗产研究机构，设立非物质文化遗产展示和传承场所，举办公益性非物质文化遗产展示活动，研究、收藏和传承代表性项目", "整理、翻译、出版非物质文化遗产原始文献、典籍、资料等", "将其持有的非物质文化遗产实物和资料捐赠或者委托政府设立的公共文化机构收藏、保管、展出", "资助非物质文化遗产的传承与传播"]⟩
theorem rule_250e377c926c_41 (i : Nat) (e : Evidence) :
    review check_250e377c926c_41 i e = positive check_250e377c926c_41.mode ↔
    e.scope check_250e377c926c_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_250e377c926c_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_250e377c926c_41 i e
example : tests check_250e377c926c_41 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第四十八条（节选）　根据需要采取下列措施，支持传承人和传承基地开展传承活动：（一）记录、整理、出版有关技艺资料；（二）提供必要的传承场所；（三）给予必要的经费资助；（四）组织开展研讨、展示、宣传、交流等活动；（五）有利于项目传承的其他措施。
按项核对政策支持
-/
def check_250e377c926c_48 : Rule :=
  ⟨"根据需要采取下列措施，支持传承人和传承基地开展传承活动：", .support, ["记录、整理、出版有关技艺资料", "提供必要的传承场所", "给予必要的经费资助", "组织开展研讨、展示、宣传、交流等活动", "有利于项目传承的其他措施"]⟩
theorem rule_250e377c926c_48 (i : Nat) (e : Evidence) :
    review check_250e377c926c_48 i e = positive check_250e377c926c_48.mode ↔
    e.scope check_250e377c926c_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_250e377c926c_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_250e377c926c_48 i e
example : tests check_250e377c926c_48 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十四条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐以及影视、娱乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_176ca4b79cef_34 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐以及影视、娱乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_176ca4b79cef_34 (i : Nat) (e : Evidence) :
    review check_176ca4b79cef_34 i e = positive check_176ca4b79cef_34.mode ↔
    e.scope check_176ca4b79cef_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_176ca4b79cef_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_176ca4b79cef_34 i e
example : tests check_176ca4b79cef_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
