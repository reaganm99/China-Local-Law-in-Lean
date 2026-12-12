import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第九条（节选）　乡镇人民代表大会举行会议的时候，主席团、乡镇人民政府，可以向乡镇人民代表大会提出属于乡镇人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_7056a9596333_9 : Rule := ⟨"乡镇人民代表大会举行会议的时候，主席团、乡镇人民政府，", .permission, none, "乡镇人民代表大会", "提出", "属于乡镇人民代表大会职权范围内的议案"⟩
theorem rule_7056a9596333_9 (e : Evidence) (c : Claim) :
    review check_7056a9596333_9 e c = .matched ↔ matchesRule check_7056a9596333_9 e c :=
  matches_iff check_7056a9596333_9 e c
example : tests check_7056a9596333_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十条（节选）　乡镇人民代表大会审议议案的时候，代表可以向本级有关国家机关提出询问，
可选程序对象核对
-/
def check_7056a9596333_20 : Rule := ⟨"乡镇人民代表大会审议议案的时候，代表", .permission, none, "本级有关国家机关", "提出", "询问"⟩
theorem rule_7056a9596333_20 (e : Evidence) (c : Claim) :
    review check_7056a9596333_20 e c = .matched ↔ matchesRule check_7056a9596333_20 e c :=
  matches_iff check_7056a9596333_20 e c
example : tests check_7056a9596333_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十五条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院，可以向省人民代表大会常务委员会提出对本办法第十四条所列国家机关工作人员的撤职案。
可选程序对象核对
-/
def check_ee171fc82013_15 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院，", .permission, none, "省人民代表大会常务委员会", "提出", "对本办法第十四条所列国家机关工作人员的撤职案"⟩
theorem rule_ee171fc82013_15 (e : Evidence) (c : Claim) :
    review check_ee171fc82013_15 e c = .matched ↔ matchesRule check_ee171fc82013_15 e c :=
  matches_iff check_ee171fc82013_15 e c
example : tests check_ee171fc82013_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十五条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_c00bf9c04d49_25 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_c00bf9c04d49_25 (e : Evidence) (c : Claim) :
    review check_c00bf9c04d49_25 e c = .matched ↔ matchesRule check_c00bf9c04d49_25 e c :=
  matches_iff check_c00bf9c04d49_25 e c
example : tests check_c00bf9c04d49_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第九条（节选）　人民代表大会会议期间，代表在审议议案和报告时，可以向本级有关国家机关提出询问。
可选程序对象核对
-/
def check_edbfb52739d6_9 : Rule := ⟨"人民代表大会会议期间，代表在审议议案和报告时，", .permission, none, "本级有关国家机关", "提出", "询问"⟩
theorem rule_edbfb52739d6_9 (e : Evidence) (c : Claim) :
    review check_edbfb52739d6_9 e c = .matched ↔ matchesRule check_edbfb52739d6_9 e c :=
  matches_iff check_edbfb52739d6_9 e c
example : tests check_edbfb52739d6_9 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十三条（节选）　各级妇女联合会及其团体会员，可以向国家机关、群团组织和企业事业单位推荐女干部。
可选程序对象核对
-/
def check_59500a935225_13 : Rule := ⟨"各级妇女联合会及其团体会员，", .permission, none, "国家机关、群团组织和企业事业单位", "推荐", "女干部"⟩
theorem rule_59500a935225_13 (e : Evidence) (c : Claim) :
    review check_59500a935225_13 e c = .matched ↔ matchesRule check_59500a935225_13 e c :=
  matches_iff check_59500a935225_13 e c
example : tests check_59500a935225_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第四十三条（节选）　职业介绍、婚姻介绍、房屋租售、出境出国等中介服务机构提供中介服务，应当向消费者提供真实、准确、完整的信息，
义务接收对象核对
-/
def check_35382b1984c0_43 : Rule := ⟨"职业介绍、婚姻介绍、房屋租售、出境出国等中介服务机构提供中介服务，", .obligation, none, "消费者", "提供", "真实、准确、完整的信息"⟩
theorem rule_35382b1984c0_43 (e : Evidence) (c : Claim) :
    review check_35382b1984c0_43 e c = .matched ↔ matchesRule check_35382b1984c0_43 e c :=
  matches_iff check_35382b1984c0_43 e c
example : tests check_35382b1984c0_43 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十四条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_797d3d25c0f4_24 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_797d3d25c0f4_24 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_24 e c = .matched ↔ matchesRule check_797d3d25c0f4_24 e c :=
  matches_iff check_797d3d25c0f4_24 e c
example : tests check_797d3d25c0f4_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十六条（节选）　省人民代表大会常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_797d3d25c0f4_36 : Rule := ⟨"省人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_797d3d25c0f4_36 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_36 e c = .matched ↔ matchesRule check_797d3d25c0f4_36 e c :=
  matches_iff check_797d3d25c0f4_36 e c
example : tests check_797d3d25c0f4_36 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十九条（节选）　设区的市的人民代表大会及其常务委员会制定、修改和废止地方性法规，应当向省人民代表大会常务委员会提出报请批准的报告和法规文本，
义务接收对象核对
-/
def check_797d3d25c0f4_59 : Rule := ⟨"设区的市的人民代表大会及其常务委员会制定、修改和废止地方性法规，", .obligation, none, "省人民代表大会常务委员会", "提出", "报请批准的报告和法规文本"⟩
theorem rule_797d3d25c0f4_59 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_59 e c = .matched ↔ matchesRule check_797d3d25c0f4_59 e c :=
  matches_iff check_797d3d25c0f4_59 e c
example : tests check_797d3d25c0f4_59 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十六条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会，可以向省人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_797d3d25c0f4_66 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会，", .permission, none, "省人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_797d3d25c0f4_66 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_66 e c = .matched ↔ matchesRule check_797d3d25c0f4_66 e c :=
  matches_iff check_797d3d25c0f4_66 e c
example : tests check_797d3d25c0f4_66 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二十四条（节选）　需要享受资源综合利用优惠政策的企业，应当向所在地设区的市资源综合利用主管部门提出认定申请，
义务接收对象核对
-/
def check_2df9c29578e6_24 : Rule := ⟨"需要享受资源综合利用优惠政策的企业，", .obligation, none, "所在地设区的市资源综合利用主管部门", "提出", "认定申请"⟩
theorem rule_2df9c29578e6_24 (e : Evidence) (c : Claim) :
    review check_2df9c29578e6_24 e c = .matched ↔ matchesRule check_2df9c29578e6_24 e c :=
  matches_iff check_2df9c29578e6_24 e c
example : tests check_2df9c29578e6_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第十五条（节选）　公民、法人和其他组织认为某项非物质文化遗产体现中华民族优秀传统文化，具有历史、文学、艺术、科学价值的，可以向县级以上人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的建议。
可选程序对象核对
-/
def check_116bace29055_15 : Rule := ⟨"公民、法人和其他组织认为某项非物质文化遗产体现中华民族优秀传统文化，具有历史、文学、艺术、科学价值的，", .permission, none, "县级以上人民政府文化主管部门", "提出", "列入非物质文化遗产代表性项目名录的建议"⟩
theorem rule_116bace29055_15 (e : Evidence) (c : Claim) :
    review check_116bace29055_15 e c = .matched ↔ matchesRule check_116bace29055_15 e c :=
  matches_iff check_116bace29055_15 e c
example : tests check_116bace29055_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十一条（节选）　县级以上人民代表大会每年举行会议的时候，本级人民政府应当向会议提出关于上一年度本级总预算执行情况与本年度本级总预算草案的报告、本级总预算草案。
义务接收对象核对
-/
def check_3bed69c150c6_21 : Rule := ⟨"县级以上人民代表大会每年举行会议的时候，本级人民政府", .obligation, none, "会议", "提出", "关于上一年度本级总预算执行情况与本年度本级总预算草案的报告、本级总预算草案"⟩
theorem rule_3bed69c150c6_21 (e : Evidence) (c : Claim) :
    review check_3bed69c150c6_21 e c = .matched ↔ matchesRule check_3bed69c150c6_21 e c :=
  matches_iff check_3bed69c150c6_21 e c
example : tests check_3bed69c150c6_21 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
