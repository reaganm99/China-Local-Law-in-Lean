import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十八条（节选）　主席团、市人民代表大会常务委员会、各专门委员会、市人民政府，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_afc2181346ad_28 : Rule := ⟨"主席团、市人民代表大会常务委员会、各专门委员会、市人民政府，", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_afc2181346ad_28 (e : Evidence) (c : Claim) :
    review check_afc2181346ad_28 e c = .matched ↔ matchesRule check_afc2181346ad_28 e c :=
  matches_iff check_afc2181346ad_28 e c
example : tests check_afc2181346ad_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_afc2181346ad_31 : Rule := ⟨"列入市人民代表大会会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_afc2181346ad_31 (e : Evidence) (c : Claim) :
    review check_afc2181346ad_31 e c = .matched ↔ matchesRule check_afc2181346ad_31 e c :=
  matches_iff check_afc2181346ad_31 e c
example : tests check_afc2181346ad_31 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十条（节选）　市人民代表大会每年举行会议时，市人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_afc2181346ad_40 : Rule := ⟨"市人民代表大会每年举行会议时，市人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_afc2181346ad_40 (e : Evidence) (c : Claim) :
    review check_afc2181346ad_40 e c = .matched ↔ matchesRule check_afc2181346ad_40 e c :=
  matches_iff check_afc2181346ad_40 e c
example : tests check_afc2181346ad_40 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十三条（节选）　大会闭会期间，上述人员可以向市人民代表大会常务委员会提出辞职，
可选程序对象核对
-/
def check_afc2181346ad_53 : Rule := ⟨"大会闭会期间，上述人员", .permission, none, "市人民代表大会常务委员会", "提出", "辞职"⟩
theorem rule_afc2181346ad_53 (e : Evidence) (c : Claim) :
    review check_afc2181346ad_53 e c = .matched ↔ matchesRule check_afc2181346ad_53 e c :=
  matches_iff check_afc2181346ad_53 e c
example : tests check_afc2181346ad_53 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十二条（节选）　建设单位在办理建设工程规划许可证前，应当向市供热办公室提出用热申请，
义务接收对象核对
-/
def check_0ce0f903c0b2_12 : Rule := ⟨"建设单位在办理建设工程规划许可证前，", .obligation, none, "市供热办公室", "提出", "用热申请"⟩
theorem rule_0ce0f903c0b2_12 (e : Evidence) (c : Claim) :
    review check_0ce0f903c0b2_12 e c = .matched ↔ matchesRule check_0ce0f903c0b2_12 e c :=
  matches_iff check_0ce0f903c0b2_12 e c
example : tests check_0ce0f903c0b2_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第八条（节选）　当事人也可以直接向人民法院提起诉讼。
可选程序对象核对
-/
def check_3983896a840e_8 : Rule := ⟨"当事人也", .permission, some "直接", "人民法院", "提起", "诉讼"⟩
theorem rule_3983896a840e_8 (e : Evidence) (c : Claim) :
    review check_3983896a840e_8 e c = .matched ↔ matchesRule check_3983896a840e_8 e c :=
  matches_iff check_3983896a840e_8 e c
example : tests check_3983896a840e_8 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十四条（节选）　建筑的所有人、经营管理人和使用人，以及其他单位和个人，可以向市房地产行政管理部门推荐历史风貌建筑。
可选程序对象核对
-/
def check_69180cb24895_14 : Rule := ⟨"建筑的所有人、经营管理人和使用人，以及其他单位和个人，", .permission, none, "市房地产行政管理部门", "推荐", "历史风貌建筑"⟩
theorem rule_69180cb24895_14 (e : Evidence) (c : Claim) :
    review check_69180cb24895_14 e c = .matched ↔ matchesRule check_69180cb24895_14 e c :=
  matches_iff check_69180cb24895_14 e c
example : tests check_69180cb24895_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第二十八条（节选）　按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当向土地所在地的区规划资源部门提出申请，
义务接收对象核对
-/
def check_a4b35057b5bb_28 : Rule := ⟨"按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，", .obligation, none, "土地所在地的区规划资源部门", "提出", "申请"⟩
theorem rule_a4b35057b5bb_28 (e : Evidence) (c : Claim) :
    review check_a4b35057b5bb_28 e c = .matched ↔ matchesRule check_a4b35057b5bb_28 e c :=
  matches_iff check_a4b35057b5bb_28 e c
example : tests check_a4b35057b5bb_28 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_2f5eb3d9452c_10 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_2f5eb3d9452c_10 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_10 e c = .matched ↔ matchesRule check_2f5eb3d9452c_10 e c :=
  matches_iff check_2f5eb3d9452c_10 e c
example : tests check_2f5eb3d9452c_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十二条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_2f5eb3d9452c_22 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_2f5eb3d9452c_22 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_22 e c = .matched ↔ matchesRule check_2f5eb3d9452c_22 e c :=
  matches_iff check_2f5eb3d9452c_22 e c
example : tests check_2f5eb3d9452c_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十四条（节选）　市人民政府、市监察委员会、市高级人民法院、市人民检察院、市人民代表大会专门委员会和区人民代表大会常务委员会，可以向市人民代表大会常务委员会提出解释地方性法规的要求。
可选程序对象核对
-/
def check_2f5eb3d9452c_44 : Rule := ⟨"市人民政府、市监察委员会、市高级人民法院、市人民检察院、市人民代表大会专门委员会和区人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "解释地方性法规的要求"⟩
theorem rule_2f5eb3d9452c_44 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_44 e c = .matched ↔ matchesRule check_2f5eb3d9452c_44 e c :=
  matches_iff check_2f5eb3d9452c_44 e c
example : tests check_2f5eb3d9452c_44 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四十三条（节选）　前两款规定以外的建设项目，应当向城乡规划主管部门申请规划条件。
义务接收对象核对
-/
def check_c2f1437f4504_43 : Rule := ⟨"前两款规定以外的建设项目，", .obligation, none, "城乡规划主管部门", "申请", "规划条件"⟩
theorem rule_c2f1437f4504_43 (e : Evidence) (c : Claim) :
    review check_c2f1437f4504_43 e c = .matched ↔ matchesRule check_c2f1437f4504_43 e c :=
  matches_iff check_c2f1437f4504_43 e c
example : tests check_c2f1437f4504_43 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十五条（节选）　妇女联合会及其团体会员，可以向国家机关、群团组织、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_a245b9d067f2_15 : Rule := ⟨"妇女联合会及其团体会员，", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女干部"⟩
theorem rule_a245b9d067f2_15 (e : Evidence) (c : Claim) :
    review check_a245b9d067f2_15 e c = .matched ↔ matchesRule check_a245b9d067f2_15 e c :=
  matches_iff check_a245b9d067f2_15 e c
example : tests check_a245b9d067f2_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十五条（节选）　对存在地质灾害、洪涝灾害等安全隐患的，应当向学校和有关行政部门提出整改要求，
义务接收对象核对
-/
def check_3812ede41d41_35 : Rule := ⟨"对存在地质灾害、洪涝灾害等安全隐患的，", .obligation, none, "学校和有关行政部门", "提出", "整改要求"⟩
theorem rule_3812ede41d41_35 (e : Evidence) (c : Claim) :
    review check_3812ede41d41_35 e c = .matched ↔ matchesRule check_3812ede41d41_35 e c :=
  matches_iff check_3812ede41d41_35 e c
example : tests check_3812ede41d41_35 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十四条（节选）　代表联名提出人选，应当书面向大会主席团提交提名理由。
义务接收对象核对
-/
def check_05ecc0f8c64e_14 : Rule := ⟨"代表联名提出人选，", .obligation, some "书面", "大会主席团", "提交", "提名理由"⟩
theorem rule_05ecc0f8c64e_14 (e : Evidence) (c : Claim) :
    review check_05ecc0f8c64e_14 e c = .matched ↔ matchesRule check_05ecc0f8c64e_14 e c :=
  matches_iff check_05ecc0f8c64e_14 e c
example : tests check_05ecc0f8c64e_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十七条（节选）　当事人未在合同中订立仲裁条款，事后又未达成书面仲裁协议的，可以向人民法院提起诉讼。
可选程序对象核对
-/
def check_4b8fd15e81d3_17 : Rule := ⟨"当事人未在合同中订立仲裁条款，事后又未达成书面仲裁协议的，", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_4b8fd15e81d3_17 (e : Evidence) (c : Claim) :
    review check_4b8fd15e81d3_17 e c = .matched ↔ matchesRule check_4b8fd15e81d3_17 e c :=
  matches_iff check_4b8fd15e81d3_17 e c
example : tests check_4b8fd15e81d3_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十四条（节选）　种子使用者认为种子存在质量问题的，可以向种子质量检验机构提出质量检验申请，
可选程序对象核对
-/
def check_cde4d7109e23_34 : Rule := ⟨"种子使用者认为种子存在质量问题的，", .permission, none, "种子质量检验机构", "提出", "质量检验申请"⟩
theorem rule_cde4d7109e23_34 (e : Evidence) (c : Claim) :
    review check_cde4d7109e23_34 e c = .matched ↔ matchesRule check_cde4d7109e23_34 e c :=
  matches_iff check_cde4d7109e23_34 e c
example : tests check_cde4d7109e23_34 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第九条（节选）　依照国家规定取得建筑师、建造师、结构工程师、监理工程师、造价工程师等资格的人员，从事执业活动，应当向建设行政主管部门申请执业注册；
义务接收对象核对
-/
def check_11269947277d_9 : Rule := ⟨"依照国家规定取得建筑师、建造师、结构工程师、监理工程师、造价工程师等资格的人员，从事执业活动，", .obligation, none, "建设行政主管部门", "申请", "执业注册"⟩
theorem rule_11269947277d_9 (e : Evidence) (c : Claim) :
    review check_11269947277d_9 e c = .matched ↔ matchesRule check_11269947277d_9 e c :=
  matches_iff check_11269947277d_9 e c
example : tests check_11269947277d_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第十一条（节选）　新增非生活用水户用水，应当向节水主管部门申请用水计划指标。
义务接收对象核对
-/
def check_4d01c3ceb63c_11 : Rule := ⟨"新增非生活用水户用水，", .obligation, none, "节水主管部门", "申请", "用水计划指标"⟩
theorem rule_4d01c3ceb63c_11 (e : Evidence) (c : Claim) :
    review check_4d01c3ceb63c_11 e c = .matched ↔ matchesRule check_4d01c3ceb63c_11 e c :=
  matches_iff check_4d01c3ceb63c_11 e c
example : tests check_4d01c3ceb63c_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
