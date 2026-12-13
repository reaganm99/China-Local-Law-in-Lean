import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第十三条（节选）　南京历史文化名城保护对象包括下列内容：（一）明孝陵及其附属明代功臣墓等世界遗产；（二）南京城墙、南朝陵墓石刻等不可移动文物；（三）淳溪等历史文化名镇、杨柳等历史文化名村、李巷等传统村落；（四）湖熟、竹镇、龙潭等古镇和窦村等古村；（五）历史城区；（六）夫子庙、颐和路等历史文化街区和内秦淮河两岸、百子亭等历史地段；（七）中国地质学会旧址等历史建筑；（八）惠济寺银杏、龙泉寺腊梅等古树名木；（九）红色文化资源、工业遗产、农业文化遗产、灌溉工程遗产、地名文化遗产等；（十）南京云锦织造技艺、金陵刻经印刷技艺等非物质文化遗产；（十一）国家、省、市确定的其他保护对象。
按项核对列明范围
-/
def check_9c6f3c48c5e0_13 : Rule :=
  ⟨"南京历史文化名城保护对象包括下列内容：", .includeItem, ["明孝陵及其附属明代功臣墓等世界遗产", "南京城墙、南朝陵墓石刻等不可移动文物", "淳溪等历史文化名镇、杨柳等历史文化名村、李巷等传统村落", "湖熟、竹镇、龙潭等古镇和窦村等古村", "历史城区", "夫子庙、颐和路等历史文化街区和内秦淮河两岸、百子亭等历史地段", "中国地质学会旧址等历史建筑", "惠济寺银杏、龙泉寺腊梅等古树名木", "红色文化资源、工业遗产、农业文化遗产、灌溉工程遗产、地名文化遗产等", "南京云锦织造技艺、金陵刻经印刷技艺等非物质文化遗产", "国家、省、市确定的其他保护对象"]⟩
theorem rule_9c6f3c48c5e0_13 (i : Nat) (e : Evidence) :
    review check_9c6f3c48c5e0_13 i e = positive check_9c6f3c48c5e0_13.mode ↔
    e.scope check_9c6f3c48c5e0_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c6f3c48c5e0_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c6f3c48c5e0_13 i e
example : tests check_9c6f3c48c5e0_13 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第三条（节选）　下列重大事项应当经市人大常委会审议或者审查，并作出相应的决议、决定：（一）保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定在本市得到遵守和执行的重大措施；（二）中共南京市委建议讨论、决定的重大事项；（三）推进全市经济社会发展、加强社会主义民主法治建设的重大措施；（四）市人民政府对国民经济和社会发展规划纲要、国民经济和社会发展计划的调整方案；（五）市人民政府预算调整方案、地方政府债务限额及上一年度决算；（六）撤销本级人民政府不适当的决定、命令或者下一级人民代表大会及其常务委员会不适当的决议、决定；（七）市人民代表大会授权市人大常委会讨论、决定的重大事项；（八）法律、法规规定应当由市人大常委会讨论、决定的其他重大事项。
按项核对办理要求
-/
def check_e6828a162da1_3 : Rule :=
  ⟨"下列重大事项应当经市人大常委会审议或者审查，并作出相应的决议、决定：", .duty, ["保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定在本市得到遵守和执行的重大措施", "中共南京市委建议讨论、决定的重大事项", "推进全市经济社会发展、加强社会主义民主法治建设的重大措施", "市人民政府对国民经济和社会发展规划纲要、国民经济和社会发展计划的调整方案", "市人民政府预算调整方案、地方政府债务限额及上一年度决算", "撤销本级人民政府不适当的决定、命令或者下一级人民代表大会及其常务委员会不适当的决议、决定", "市人民代表大会授权市人大常委会讨论、决定的重大事项", "法律、法规规定应当由市人大常委会讨论、决定的其他重大事项"]⟩
theorem rule_e6828a162da1_3 (i : Nat) (e : Evidence) :
    review check_e6828a162da1_3 i e = positive check_e6828a162da1_3.mode ↔
    e.scope check_e6828a162da1_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6828a162da1_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e6828a162da1_3 i e
example : tests check_e6828a162da1_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第八条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）其他准备事项。
按项核对列明工作
-/
def check_7790d977aa8b_8 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "其他准备事项"]⟩
theorem rule_7790d977aa8b_8 (i : Nat) (e : Evidence) :
    review check_7790d977aa8b_8 i e = positive check_7790d977aa8b_8.mode ↔
    e.scope check_7790d977aa8b_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7790d977aa8b_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7790d977aa8b_8 i e
example : tests check_7790d977aa8b_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第十六条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会各次全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_7790d977aa8b_16 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会各次全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_7790d977aa8b_16 (i : Nat) (e : Evidence) :
    review check_7790d977aa8b_16 i e = positive check_7790d977aa8b_16.mode ↔
    e.scope check_7790d977aa8b_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7790d977aa8b_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7790d977aa8b_16 i e
example : tests check_7790d977aa8b_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第十六条（节选）　国有及国有控股企业应当按照法律、法规和公司章程规定的权限和程序决定下列重大事项：（一）制定和修改章程；（二）确定主业和战略规划；（三）企业合并、分立、改制、上市、申请破产、解散；（四）增加或者减少注册资本；（五）投资、捐赠、转让资产，为他人提供担保；（六）发行股票、债券；（七）职工工资总额、企业管理者薪酬；（八）企业全面预算、财务决算和利润分配；（九）法律、法规和企业章程规定的其他重大事项。
按项核对审议与决定事项
-/
def check_7eb19cb50f17_16 : Rule :=
  ⟨"国有及国有控股企业应当按照法律、法规和公司章程规定的权限和程序决定下列重大事项：", .agenda, ["制定和修改章程", "确定主业和战略规划", "企业合并、分立、改制、上市、申请破产、解散", "增加或者减少注册资本", "投资、捐赠、转让资产，为他人提供担保", "发行股票、债券", "职工工资总额、企业管理者薪酬", "企业全面预算、财务决算和利润分配", "法律、法规和企业章程规定的其他重大事项"]⟩
theorem rule_7eb19cb50f17_16 (i : Nat) (e : Evidence) :
    review check_7eb19cb50f17_16 i e = positive check_7eb19cb50f17_16.mode ↔
    e.scope check_7eb19cb50f17_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7eb19cb50f17_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7eb19cb50f17_16 i e
example : tests check_7eb19cb50f17_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十八条（节选）　鼓励建立各类技术转移服务机构，为技术转移提供下列服务：（一）技术信息咨询；（二）技术评估；（三）技术经纪；（四）技术产权交易；（五）技术投资、融资；（六）技术集成和技术经营；（七）中间试验、工业性实验、检测等；（八）技术转移的其他服务。
按项核对政策支持
-/
def check_69fd8b4c0f87_18 : Rule :=
  ⟨"鼓励建立各类技术转移服务机构，为技术转移提供下列服务：", .support, ["技术信息咨询", "技术评估", "技术经纪", "技术产权交易", "技术投资、融资", "技术集成和技术经营", "中间试验、工业性实验、检测等", "技术转移的其他服务"]⟩
theorem rule_69fd8b4c0f87_18 (i : Nat) (e : Evidence) :
    review check_69fd8b4c0f87_18 i e = positive check_69fd8b4c0f87_18.mode ↔
    e.scope check_69fd8b4c0f87_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_69fd8b4c0f87_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_69fd8b4c0f87_18 i e
example : tests check_69fd8b4c0f87_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十二条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会制定地方性法规的事项；（二）市人民代表大会及其常务委员会的立法制度；（三）本市特别重大事项；（四）市人民代表大会认为应当由其制定地方性法规的事项。
按项核对地方立法事项
-/
def check_6e31a4b6b7a9_12 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会制定地方性法规的事项", "市人民代表大会及其常务委员会的立法制度", "本市特别重大事项", "市人民代表大会认为应当由其制定地方性法规的事项"]⟩
theorem rule_6e31a4b6b7a9_12 (i : Nat) (e : Evidence) :
    review check_6e31a4b6b7a9_12 i e = positive check_6e31a4b6b7a9_12.mode ↔
    e.scope check_6e31a4b6b7a9_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6e31a4b6b7a9_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6e31a4b6b7a9_12 i e
example : tests check_6e31a4b6b7a9_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第四条（节选）　实施最低生活保障应当遵循以下原则:（一）保障基本生活；（二）公开、公平、公正；（三）应保尽保，分类施保；（四）属地管理；（五）政府保障、社会帮扶与鼓励劳动自救相结合。
按项核对办理要求
-/
def check_70a9780dd790_4 : Rule :=
  ⟨"实施最低生活保障应当遵循以下原则:", .duty, ["保障基本生活", "公开、公平、公正", "应保尽保，分类施保", "属地管理", "政府保障、社会帮扶与鼓励劳动自救相结合"]⟩
theorem rule_70a9780dd790_4 (i : Nat) (e : Evidence) :
    review check_70a9780dd790_4 i e = positive check_70a9780dd790_4.mode ↔
    e.scope check_70a9780dd790_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70a9780dd790_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_70a9780dd790_4 i e
example : tests check_70a9780dd790_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十条（节选）　教育行政主管部门、院校应当对见义勇为人员或者其子女给予下列优待：（一）优先安排见义勇为死亡或者致残人员子女进入公办幼儿园或者普惠性民办幼儿园；（二）优先安排见义勇为死亡或者致残人员义务教育阶段适龄子女，按照就近入学的原则进入公办学校就读；（三）见义勇为烈士的子女和受到市级以上人民政府或者省级以上部门奖励的见义勇为人员或者其子女，参加江苏省普通高校招生或者本市中考招生录取时，按照省、市相关规定享受优待；（四）见义勇为人员或者其子女进入市、区属普通高中、职业高中、普通中等专业学校和本科、高职高专院校学习，因家庭经济困难无力承担相关费用的，根据有关规定优先给予减免和资助。
按项核对办理要求
-/
def check_7f7dfbdd987e_30 : Rule :=
  ⟨"教育行政主管部门、院校应当对见义勇为人员或者其子女给予下列优待：", .duty, ["优先安排见义勇为死亡或者致残人员子女进入公办幼儿园或者普惠性民办幼儿园", "优先安排见义勇为死亡或者致残人员义务教育阶段适龄子女，按照就近入学的原则进入公办学校就读", "见义勇为烈士的子女和受到市级以上人民政府或者省级以上部门奖励的见义勇为人员或者其子女，参加江苏省普通高校招生或者本市中考招生录取时，按照省、市相关规定享受优待", "见义勇为人员或者其子女进入市、区属普通高中、职业高中、普通中等专业学校和本科、高职高专院校学习，因家庭经济困难无力承担相关费用的，根据有关规定优先给予减免和资助"]⟩
theorem rule_7f7dfbdd987e_30 (i : Nat) (e : Evidence) :
    review check_7f7dfbdd987e_30 i e = positive check_7f7dfbdd987e_30.mode ↔
    e.scope check_7f7dfbdd987e_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7f7dfbdd987e_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7f7dfbdd987e_30 i e
example : tests check_7f7dfbdd987e_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第三十四条（节选）　排水设施维护责任主体按照下列规定确定：（一）公共排水设施的维护，由排水行政主管部门依法确定的维护运营单位负责，公共排水设施未依法办理移交手续的由建设单位负责，建设单位因撤销、注销等原因终止的，由原建设单位的主管部门确定维护单位；（二）单位和个人自建排水设施的维护，由产权单位或者个人负责；（三）产权不明、跨区域或者难以确定责任主体的排水设施的维护，由排水行政主管部门按照属地管理原则确定维护责任主体。
按项核对办理规定
-/
def check_6c0d80ebec7c_34 : Rule :=
  ⟨"排水设施维护责任主体按照下列规定确定：", .standard, ["公共排水设施的维护，由排水行政主管部门依法确定的维护运营单位负责，公共排水设施未依法办理移交手续的由建设单位负责，建设单位因撤销、注销等原因终止的，由原建设单位的主管部门确定维护单位", "单位和个人自建排水设施的维护，由产权单位或者个人负责", "产权不明、跨区域或者难以确定责任主体的排水设施的维护，由排水行政主管部门按照属地管理原则确定维护责任主体"]⟩
theorem rule_6c0d80ebec7c_34 (i : Nat) (e : Evidence) :
    review check_6c0d80ebec7c_34 i e = positive check_6c0d80ebec7c_34.mode ↔
    e.scope check_6c0d80ebec7c_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c0d80ebec7c_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c0d80ebec7c_34 i e
example : tests check_6c0d80ebec7c_34 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第二十条（节选）　在航道上建设、设置下列设施的，建设单位应当向航道管理机构提出申请：（一）桥梁、隧道、渡槽、专用航道交叉口；（二）跨河、过河、临河缆线和管道；（三）码头、水上服务区、驳岸、护坡、取排水口、栈桥、渡口、锚地、趸船以及围堰、护桩、墩台等设施；（四）船坞、滑道、装卸设施；（五）与通航条件有关的标志标牌。
按项核对办理要求
-/
def check_24d951f38b16_20 : Rule :=
  ⟨"在航道上建设、设置下列设施的，建设单位应当向航道管理机构提出申请：", .duty, ["桥梁、隧道、渡槽、专用航道交叉口", "跨河、过河、临河缆线和管道", "码头、水上服务区、驳岸、护坡、取排水口、栈桥、渡口、锚地、趸船以及围堰、护桩、墩台等设施", "船坞、滑道、装卸设施", "与通航条件有关的标志标牌"]⟩
theorem rule_24d951f38b16_20 (i : Nat) (e : Evidence) :
    review check_24d951f38b16_20 i e = positive check_24d951f38b16_20.mode ↔
    e.scope check_24d951f38b16_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24d951f38b16_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24d951f38b16_20 i e
example : tests check_24d951f38b16_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十二条（节选）　沿江各区人民政府、江北新区管理机构和有关部门应当全面排查长江岸线范围内建设项目情况，并按照下列规定处理：（一）对违法利用、占用长江岸线的，依法采取或者报请有管辖权的部门采取责令停止违法行为、限期拆除并恢复原状等措施；（二）对已取得有关行政审批但不符合长江岸线保护相关规划的原有建（构）筑物及其他设施，或者不符合国家、省长江流域生态环境保护有关规定的建设项目，及时报请审批部门依法处理；（三）国家、省规定的其他处理措施。
按项核对办理要求
-/
def check_44474dc3f795_22 : Rule :=
  ⟨"沿江各区人民政府、江北新区管理机构和有关部门应当全面排查长江岸线范围内建设项目情况，并按照下列规定处理：", .duty, ["对违法利用、占用长江岸线的，依法采取或者报请有管辖权的部门采取责令停止违法行为、限期拆除并恢复原状等措施", "对已取得有关行政审批但不符合长江岸线保护相关规划的原有建（构）筑物及其他设施，或者不符合国家、省长江流域生态环境保护有关规定的建设项目，及时报请审批部门依法处理", "国家、省规定的其他处理措施"]⟩
theorem rule_44474dc3f795_22 (i : Nat) (e : Evidence) :
    review check_44474dc3f795_22 i e = positive check_44474dc3f795_22.mode ↔
    e.scope check_44474dc3f795_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44474dc3f795_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_44474dc3f795_22 i e
example : tests check_44474dc3f795_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十条（节选）　市交通运输行政主管部门应当按照下列规定划定长江桥梁隧道安全保护区：（一）公路桥梁主桥和引桥下空间及垂直投影面外侧二百米范围内的水域、一百米范围内的陆域，隧道盾构段上方垂直区域及隧道区间两侧各二百米，隧道明挖暗埋段上方垂直区域及结构边线两侧一百米范围内的区域；（二）城市桥梁主桥和引桥下空间及垂直投影面外侧二百米范围内的水域、八十米范围内的陆域，隧道盾构段上方垂直区域及隧道区间两侧各二百米，隧道明挖暗埋段上方垂直区域及结构边线两侧七十米范围内的区域。
按项核对办理要求
-/
def check_0bd80b8b2bd0_10 : Rule :=
  ⟨"市交通运输行政主管部门应当按照下列规定划定长江桥梁隧道安全保护区：", .duty, ["公路桥梁主桥和引桥下空间及垂直投影面外侧二百米范围内的水域、一百米范围内的陆域，隧道盾构段上方垂直区域及隧道区间两侧各二百米，隧道明挖暗埋段上方垂直区域及结构边线两侧一百米范围内的区域", "城市桥梁主桥和引桥下空间及垂直投影面外侧二百米范围内的水域、八十米范围内的陆域，隧道盾构段上方垂直区域及隧道区间两侧各二百米，隧道明挖暗埋段上方垂直区域及结构边线两侧七十米范围内的区域"]⟩
theorem rule_0bd80b8b2bd0_10 (i : Nat) (e : Evidence) :
    review check_0bd80b8b2bd0_10 i e = positive check_0bd80b8b2bd0_10.mode ↔
    e.scope check_0bd80b8b2bd0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0bd80b8b2bd0_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0bd80b8b2bd0_10 i e
example : tests check_0bd80b8b2bd0_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十八条（节选）　运营管理单位按照下列规定确定：（一）经营性长江桥梁隧道在经营期限内的运营管理单位为依法选择的投资者或者其设立的企业法人；（二）经营期限届满的长江桥梁隧道和其他非经营性长江桥梁隧道的运营管理单位，由市交通运输行政主管部门通过招标等方式依法确定，报市人民政府备案。
按项核对办理规定
-/
def check_0bd80b8b2bd0_18 : Rule :=
  ⟨"运营管理单位按照下列规定确定：", .standard, ["经营性长江桥梁隧道在经营期限内的运营管理单位为依法选择的投资者或者其设立的企业法人", "经营期限届满的长江桥梁隧道和其他非经营性长江桥梁隧道的运营管理单位，由市交通运输行政主管部门通过招标等方式依法确定，报市人民政府备案"]⟩
theorem rule_0bd80b8b2bd0_18 (i : Nat) (e : Evidence) :
    review check_0bd80b8b2bd0_18 i e = positive check_0bd80b8b2bd0_18.mode ↔
    e.scope check_0bd80b8b2bd0_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0bd80b8b2bd0_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0bd80b8b2bd0_18 i e
example : tests check_0bd80b8b2bd0_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十五条（节选）　陵园管理机构应当对雨花台烈士陵园内下列英雄烈士纪念设施、遗物、文献等实施重点保护，根据其不同的特性和保存特点，明确保护要点和保护要素，建立健全相应的保护制度和维护方案：（一）烈士殉难遗址、知名烈士墓和皖南事变三烈士墓、烈士就义群雕、烈士纪念碑、纪念碑廊、烈士纪念馆、国歌碑刻照壁、国际歌碑刻照壁、忠魂颂浮雕、忠魂亭等英雄烈士纪念设施及其名称、碑题、碑文、图形、标志等；（二）雨花英烈的用具、服饰、手稿、照片等遗物；（三）与雨花英烈相关的文稿、书刊、照片、声像资料等档案文献史料。
按项核对办理要求
-/
def check_3cadbf8f573a_15 : Rule :=
  ⟨"陵园管理机构应当对雨花台烈士陵园内下列英雄烈士纪念设施、遗物、文献等实施重点保护，根据其不同的特性和保存特点，明确保护要点和保护要素，建立健全相应的保护制度和维护方案：", .duty, ["烈士殉难遗址、知名烈士墓和皖南事变三烈士墓、烈士就义群雕、烈士纪念碑、纪念碑廊、烈士纪念馆、国歌碑刻照壁、国际歌碑刻照壁、忠魂颂浮雕、忠魂亭等英雄烈士纪念设施及其名称、碑题、碑文、图形、标志等", "雨花英烈的用具、服饰、手稿、照片等遗物", "与雨花英烈相关的文稿、书刊、照片、声像资料等档案文献史料"]⟩
theorem rule_3cadbf8f573a_15 (i : Nat) (e : Evidence) :
    review check_3cadbf8f573a_15 i e = positive check_3cadbf8f573a_15.mode ↔
    e.scope check_3cadbf8f573a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3cadbf8f573a_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3cadbf8f573a_15 i e
example : tests check_3cadbf8f573a_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第九条（节选）　鼓励台湾同胞投资者投资下列项目:（一）能源、交通、城市市政公用等基础设施和基础原材料工业项目；（二）农业、林业、水产养殖业开发和新技术、优良品种引进，以及农业基础设施建设项目；（三）改进产品性能、降低消耗、扩大生产规模、提高经济效益的先进技术项目；（四）适应国际市场需求，增加出口创汇的出口型项目；（五）综合利用资源、提高产品档次、适应市场需求，符合环境保护标准的生产型项目。
按项核对政策支持
-/
def check_d2c817345546_9 : Rule :=
  ⟨"鼓励台湾同胞投资者投资下列项目:", .support, ["能源、交通、城市市政公用等基础设施和基础原材料工业项目", "农业、林业、水产养殖业开发和新技术、优良品种引进，以及农业基础设施建设项目", "改进产品性能、降低消耗、扩大生产规模、提高经济效益的先进技术项目", "适应国际市场需求，增加出口创汇的出口型项目", "综合利用资源、提高产品档次、适应市场需求，符合环境保护标准的生产型项目"]⟩
theorem rule_d2c817345546_9 (i : Nat) (e : Evidence) :
    review check_d2c817345546_9 i e = positive check_d2c817345546_9.mode ↔
    e.scope check_d2c817345546_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2c817345546_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2c817345546_9 i e
example : tests check_d2c817345546_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
