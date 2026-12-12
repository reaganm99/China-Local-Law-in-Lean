import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第十六条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请市人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_27c17fb32b75_16 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请市人民代表大会常务委员会审议的时间"⟩
theorem rule_27c17fb32b75_16 (e : Evidence) :
    review check_27c17fb32b75_16 e = .met ↔ fulfilled check_27c17fb32b75_16 e :=
  met_iff check_27c17fb32b75_16 e
example : tests check_27c17fb32b75_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第二十九条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供论证情况、听证情况、评估报告、条文依据等必要的参阅资料。
并列行为核对
-/
def check_27c17fb32b75_29 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供论证情况、听证情况、评估报告、条文依据等必要的参阅资料"⟩
theorem rule_27c17fb32b75_29 (e : Evidence) :
    review check_27c17fb32b75_29 e = .met ↔ fulfilled check_27c17fb32b75_29 e :=
  met_iff check_27c17fb32b75_29 e
example : tests check_27c17fb32b75_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第三十七条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_27c17fb32b75_37 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_27c17fb32b75_37 (e : Evidence) :
    review check_27c17fb32b75_37 e = .met ↔ fulfilled check_27c17fb32b75_37 e :=
  met_iff check_27c17fb32b75_37 e
example : tests check_27c17fb32b75_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
原文节选
第十六条（节选）　市场开办者应当在农贸市场适当区域，按照市场经营面积的一定比例设置自产食用农产品销售区，免收摊位租赁费，并加强日常管理，
并列行为核对
-/
def check_1ad7fd2212c1_16 : Rule := ⟨"市场开办者", "在农贸市场适当区域，按照市场经营面积的一定比例设置自产食用农产品销售区，免收摊位租赁费", .none, "加强日常管理"⟩
theorem rule_1ad7fd2212c1_16 (e : Evidence) :
    review check_1ad7fd2212c1_16 e = .met ↔ fulfilled check_1ad7fd2212c1_16 e :=
  met_iff check_1ad7fd2212c1_16 e
example : tests check_1ad7fd2212c1_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第二十四条（节选）　物业服务企业应当根据需要在物业管理区域设置公共信息栏，并负责日常维护管理。
并列行为核对
-/
def check_e4c724de63d9_24 : Rule := ⟨"物业服务企业", "根据需要在物业管理区域设置公共信息栏", .none, "负责日常维护管理"⟩
theorem rule_e4c724de63d9_24 (e : Evidence) :
    review check_e4c724de63d9_24 e = .met ↔ fulfilled check_e4c724de63d9_24 e :=
  met_iff check_e4c724de63d9_24 e
example : tests check_e4c724de63d9_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十条（节选）　市、县（区）人民政府文化主管部门应当对老窖池、老作坊和储酒空间的利用和保护情况进行监督和检查，并建立档案，
并列行为核对
-/
def check_98c468a8704c_20 : Rule := ⟨"市、县（区）人民政府文化主管部门", "对老窖池、老作坊和储酒空间的利用和保护情况进行监督和检查", .none, "建立档案"⟩
theorem rule_98c468a8704c_20 (e : Evidence) :
    review check_98c468a8704c_20 e = .met ↔ fulfilled check_98c468a8704c_20 e :=
  met_iff check_98c468a8704c_20 e
example : tests check_98c468a8704c_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第二十三条（节选）　市、县（区）人民政府文化主管部门应当采用口述史、文字、图像、录音和录像等多种方式对白酒传统酿造技艺进行记录，建立档案和相关数据库，并妥善保存相关资料实物。
并列行为核对
-/
def check_98c468a8704c_23 : Rule := ⟨"市、县（区）人民政府文化主管部门", "采用口述史、文字、图像、录音和录像等多种方式对白酒传统酿造技艺进行记录，建立档案和相关数据库", .none, "妥善保存相关资料实物"⟩
theorem rule_98c468a8704c_23 (e : Evidence) :
    review check_98c468a8704c_23 e = .met ↔ fulfilled check_98c468a8704c_23 e :=
  met_iff check_98c468a8704c_23 e
example : tests check_98c468a8704c_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
