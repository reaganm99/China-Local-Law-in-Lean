import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十九条（节选）　园区管委会履行以下职责：（一）贯彻实施产业园区的战略目标，组织推进中国—马来西亚钦州产业园区、马来西亚一中国关丹产业园区（以下简称“两国双园”）联合合作理事会提出的目标任务的落实，整合协调各方资源，确保按照目标和进度要求持续健康发展。（二）负责推进落实产业园区各项改革试点任务，研究提出并组织实施产业园区发展规划和政策措施，制定产业园区相关管理制度。
按引导语核对前两项义务
-/
def check_d28d182bb973_19 : Rule :=
  ⟨"园区管委会履行以下职责", .must, "贯彻实施产业园区的战略目标，组织推进中国—马来西亚钦州产业园区、马来西亚一中国关丹产业园区（以下简称“两国双园”）联合合作理事会提出的目标任务的落实，整合协调各方资源，确保按照目标和进度要求持续健康发展", "负责推进落实产业园区各项改革试点任务，研究提出并组织实施产业园区发展规划和政策措施，制定产业园区相关管理制度"⟩
theorem rule_d28d182bb973_19 (e : Evidence) (i : Position) :
    review check_d28d182bb973_19 e i = .fulfilled ↔
    e.applies check_d28d182bb973_19 i (words check_d28d182bb973_19 i) = .yes ∧
    e.fact check_d28d182bb973_19 i (words check_d28d182bb973_19 i) = .yes :=
  positive_iff check_d28d182bb973_19 e i
example : tests check_d28d182bb973_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第七条（节选）　个体工商户在生产经营活动中享有下列权利:（一）对经核准登记的字号名称依法享有名称权;（二）在核准登记的范围内依法自主经营;
按引导语核对前两项的归属
-/
def check_7dfbe8463b86_7 : Rule :=
  ⟨"个体工商户在生产经营活动中享有下列权利", .member, "对经核准登记的字号名称依法享有名称权", "在核准登记的范围内依法自主经营"⟩
theorem rule_7dfbe8463b86_7 (e : Evidence) (i : Position) :
    review check_7dfbe8463b86_7 e i = .listed ↔
    e.applies check_7dfbe8463b86_7 i (words check_7dfbe8463b86_7 i) = .yes ∧
    e.fact check_7dfbe8463b86_7 i (words check_7dfbe8463b86_7 i) = .yes :=
  positive_iff check_7dfbe8463b86_7 e i
example : tests check_7dfbe8463b86_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十九条（节选）　下列与中医药有关的评审、评估和鉴定活动，应当以中医药专家为主开展：（一）纳入基本医疗保险、工伤保险目录的中医医疗服务项目的遴选；（二）中医药科研课题的立项、成果鉴定和评奖；
按引导语核对前两项的归属
-/
def check_3caa8f7fb4e6_49 : Rule :=
  ⟨"下列与中医药有关的评审、评估和鉴定活动，应当以中医药专家为主开展", .member, "纳入基本医疗保险、工伤保险目录的中医医疗服务项目的遴选", "中医药科研课题的立项、成果鉴定和评奖"⟩
theorem rule_3caa8f7fb4e6_49 (e : Evidence) (i : Position) :
    review check_3caa8f7fb4e6_49 e i = .listed ↔
    e.applies check_3caa8f7fb4e6_49 i (words check_3caa8f7fb4e6_49 i) = .yes ∧
    e.fact check_3caa8f7fb4e6_49 i (words check_3caa8f7fb4e6_49 i) = .yes :=
  positive_iff check_3caa8f7fb4e6_49 e i
example : tests check_3caa8f7fb4e6_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第五十二条（节选）　县级以上人民政府中医药主管部门以及其他有关部门的工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质；（二）违反法律规定颁发执业许可证或者执业证书；
按引导语核对前两项的归属
-/
def check_3caa8f7fb4e6_52 : Rule :=
  ⟨"县级以上人民政府中医药主管部门以及其他有关部门的工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质", "违反法律规定颁发执业许可证或者执业证书"⟩
theorem rule_3caa8f7fb4e6_52 (e : Evidence) (i : Position) :
    review check_3caa8f7fb4e6_52 e i = .listed ↔
    e.applies check_3caa8f7fb4e6_52 i (words check_3caa8f7fb4e6_52 i) = .yes ∧
    e.fact check_3caa8f7fb4e6_52 i (words check_3caa8f7fb4e6_52 i) = .yes :=
  positive_iff check_3caa8f7fb4e6_52 e i
example : tests check_3caa8f7fb4e6_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十五条（节选）　市场监督管理部门及其工作人员违反本条例规定有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定发布公告、公告失实或者向新闻媒体提供失实信息的；（二）违反规定采取查封、扣押措施或者不及时解除查封、扣押措施的；
按引导语核对前两项的归属
-/
def check_b689571f0aea_25 : Rule :=
  ⟨"市场监督管理部门及其工作人员违反本条例规定有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "违反规定发布公告、公告失实或者向新闻媒体提供失实信息的", "违反规定采取查封、扣押措施或者不及时解除查封、扣押措施的"⟩
theorem rule_b689571f0aea_25 (e : Evidence) (i : Position) :
    review check_b689571f0aea_25 e i = .listed ↔
    e.applies check_b689571f0aea_25 i (words check_b689571f0aea_25 i) = .yes ∧
    e.fact check_b689571f0aea_25 i (words check_b689571f0aea_25 i) = .yes :=
  positive_iff check_b689571f0aea_25 e i
example : tests check_b689571f0aea_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三十五条（节选）　人力资源服务机构不得有下列行为：（一）发布虚假或者违法的求职、招聘信息；（二）发布包含歧视性内容的求职、招聘信息；
按引导语核对前两项禁止事项
-/
def check_9384ca51bc0b_35 : Rule :=
  ⟨"人力资源服务机构不得有下列行为", .ban, "发布虚假或者违法的求职、招聘信息", "发布包含歧视性内容的求职、招聘信息"⟩
theorem rule_9384ca51bc0b_35 (e : Evidence) (i : Position) :
    review check_9384ca51bc0b_35 e i = .prohibited ↔
    e.applies check_9384ca51bc0b_35 i (words check_9384ca51bc0b_35 i) = .yes ∧
    e.fact check_9384ca51bc0b_35 i (words check_9384ca51bc0b_35 i) = .yes :=
  positive_iff check_9384ca51bc0b_35 e i
example : tests check_9384ca51bc0b_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十条（节选）　企业方或者职工方开展工资集体协商应当采用平和、理性的方式，维护企业正常的生产经营秩序，不得有下列行为：（一）拒绝或者故意拖延工资集体协商；（二）拒绝提供或者不如实提供与工资集体协商有关的情况和资料；
按引导语核对前两项的归属
-/
def check_666f3d3ea3ae_40 : Rule :=
  ⟨"企业方或者职工方开展工资集体协商应当采用平和、理性的方式，维护企业正常的生产经营秩序，不得有下列行为", .member, "拒绝或者故意拖延工资集体协商", "拒绝提供或者不如实提供与工资集体协商有关的情况和资料"⟩
theorem rule_666f3d3ea3ae_40 (e : Evidence) (i : Position) :
    review check_666f3d3ea3ae_40 e i = .listed ↔
    e.applies check_666f3d3ea3ae_40 i (words check_666f3d3ea3ae_40 i) = .yes ∧
    e.fact check_666f3d3ea3ae_40 i (words check_666f3d3ea3ae_40 i) = .yes :=
  positive_iff check_666f3d3ea3ae_40 e i
example : tests check_666f3d3ea3ae_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十九条（节选）　企业违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源和社会保障部门给予警告，并责令限期改正；逾期不改的，将其记入社会诚信档案，通过媒体向社会公布：（一）拒绝或者故意拖延工资集体协商的；（二）拒绝提供或者不如实提供与工资集体协商有关的情况和资料的；
按引导语核对前两项的归属
-/
def check_666f3d3ea3ae_49 : Rule :=
  ⟨"企业违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源和社会保障部门给予警告，并责令限期改正；逾期不改的，将其记入社会诚信档案，通过媒体向社会公布", .member, "拒绝或者故意拖延工资集体协商的", "拒绝提供或者不如实提供与工资集体协商有关的情况和资料的"⟩
theorem rule_666f3d3ea3ae_49 (e : Evidence) (i : Position) :
    review check_666f3d3ea3ae_49 e i = .listed ↔
    e.applies check_666f3d3ea3ae_49 i (words check_666f3d3ea3ae_49 i) = .yes ∧
    e.fact check_666f3d3ea3ae_49 i (words check_666f3d3ea3ae_49 i) = .yes :=
  positive_iff check_666f3d3ea3ae_49 e i
example : tests check_666f3d3ea3ae_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第二十四条（节选）　县级以上人民政府应当采取措施，鼓励、引导社会力量开展下列居家社区养老服务：（一）养老服务机构、社会组织和个人利用居住区附近闲置场所和设施，依法开展嵌入式养老服务；（二）餐饮、家政服务、物业服务等企业发挥自身优势，为老年人提供日常生活照料服务；
按引导语核对前两项的归属
-/
def check_9d2660b36a4d_24 : Rule :=
  ⟨"县级以上人民政府应当采取措施，鼓励、引导社会力量开展下列居家社区养老服务", .member, "养老服务机构、社会组织和个人利用居住区附近闲置场所和设施，依法开展嵌入式养老服务", "餐饮、家政服务、物业服务等企业发挥自身优势，为老年人提供日常生活照料服务"⟩
theorem rule_9d2660b36a4d_24 (e : Evidence) (i : Position) :
    review check_9d2660b36a4d_24 e i = .listed ↔
    e.applies check_9d2660b36a4d_24 i (words check_9d2660b36a4d_24 i) = .yes ∧
    e.fact check_9d2660b36a4d_24 i (words check_9d2660b36a4d_24 i) = .yes :=
  positive_iff check_9d2660b36a4d_24 e i
example : tests check_9d2660b36a4d_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十七条（节选）　本条例下列用语的含义：（一）养老服务机构，包括养老机构以及提供居家和社区养老服务的居家社区养老服务机构。（二）养老机构，是指依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构，包括营利性养老机构和非营利性养老机构。
按引导语核对前两项的归属
-/
def check_9d2660b36a4d_77 : Rule :=
  ⟨"本条例下列用语的含义", .member, "养老服务机构，包括养老机构以及提供居家和社区养老服务的居家社区养老服务机构", "养老机构，是指依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构，包括营利性养老机构和非营利性养老机构"⟩
theorem rule_9d2660b36a4d_77 (e : Evidence) (i : Position) :
    review check_9d2660b36a4d_77 e i = .listed ↔
    e.applies check_9d2660b36a4d_77 i (words check_9d2660b36a4d_77 i) = .yes ∧
    e.fact check_9d2660b36a4d_77 i (words check_9d2660b36a4d_77 i) = .yes :=
  positive_iff check_9d2660b36a4d_77 e i
example : tests check_9d2660b36a4d_77 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第三十二条（节选）　违反本条例规定，有下列行为之一的，对直接负责的主管人员或者其他直接责任人员，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）公益性农业机械化技术推广机构向农民或者其他从事农业生产经营的组织和个人收取或者变相收取农业机械化技术推广、培训服务费用的；（二）农业机械化主管部门在开展质量调查和质量投诉处理中收取或者变相收取费用的；
按引导语核对前两项的归属
-/
def check_b059cde410f3_32 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，对直接负责的主管人员或者其他直接责任人员，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任", .member, "公益性农业机械化技术推广机构向农民或者其他从事农业生产经营的组织和个人收取或者变相收取农业机械化技术推广、培训服务费用的", "农业机械化主管部门在开展质量调查和质量投诉处理中收取或者变相收取费用的"⟩
theorem rule_b059cde410f3_32 (e : Evidence) (i : Position) :
    review check_b059cde410f3_32 e i = .listed ↔
    e.applies check_b059cde410f3_32 i (words check_b059cde410f3_32 i) = .yes ∧
    e.fact check_b059cde410f3_32 i (words check_b059cde410f3_32 i) = .yes :=
  positive_iff check_b059cde410f3_32 e i
example : tests check_b059cde410f3_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第二十八条（节选）　农业机械驾驶人、操作人应当遵守下列规定：（一）驾驶实行登记管理的农业机械时，应当携带行驶证和驾驶操作证件；（二）不得将实行登记管理的农业机械交给未取得或者被依法吊销、暂扣驾驶操作证件的人驾驶；
按引导语核对前两项的归属
-/
def check_db16ac8789e5_28 : Rule :=
  ⟨"农业机械驾驶人、操作人应当遵守下列规定", .member, "驾驶实行登记管理的农业机械时，应当携带行驶证和驾驶操作证件", "不得将实行登记管理的农业机械交给未取得或者被依法吊销、暂扣驾驶操作证件的人驾驶"⟩
theorem rule_db16ac8789e5_28 (e : Evidence) (i : Position) :
    review check_db16ac8789e5_28 e i = .listed ↔
    e.applies check_db16ac8789e5_28 i (words check_db16ac8789e5_28 i) = .yes ∧
    e.fact check_db16ac8789e5_28 i (words check_db16ac8789e5_28 i) = .yes :=
  positive_iff check_db16ac8789e5_28 e i
example : tests check_db16ac8789e5_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十九条（节选）　农机监理机构及其工作人员有下列行为之一的，依法给予处分；给当事人造成损失的，应当依法承担赔偿责任：（一）为不符合法定条件的农业机械发放登记证书、号牌、行驶证、检验合格标志的；（二）不执行处罚决定或者不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的；
按引导语核对前两项的归属
-/
def check_db16ac8789e5_39 : Rule :=
  ⟨"农机监理机构及其工作人员有下列行为之一的，依法给予处分；给当事人造成损失的，应当依法承担赔偿责任", .member, "为不符合法定条件的农业机械发放登记证书、号牌、行驶证、检验合格标志的", "不执行处罚决定或者不按规定将依法收取的费用、收缴的罚款及没收的违法所得全部上缴国库的"⟩
theorem rule_db16ac8789e5_39 (e : Evidence) (i : Position) :
    review check_db16ac8789e5_39 e i = .listed ↔
    e.applies check_db16ac8789e5_39 i (words check_db16ac8789e5_39 i) = .yes ∧
    e.fact check_db16ac8789e5_39 i (words check_db16ac8789e5_39 i) = .yes :=
  positive_iff check_db16ac8789e5_39 e i
example : tests check_db16ac8789e5_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十七条（节选）　通过自治区级审定的主要农作物品种有下列情形之一的，经自治区农作物品种审定委员会审核确认后，撤销审定，并由自治区人民政府农业农村主管部门发布公告：（一）在使用过程中出现不可克服严重缺陷；（二）种性严重退化或者失去生产利用价值；
按引导语核对前两项的归属
-/
def check_d4664004c6ae_17 : Rule :=
  ⟨"通过自治区级审定的主要农作物品种有下列情形之一的，经自治区农作物品种审定委员会审核确认后，撤销审定，并由自治区人民政府农业农村主管部门发布公告", .member, "在使用过程中出现不可克服严重缺陷", "种性严重退化或者失去生产利用价值"⟩
theorem rule_d4664004c6ae_17 (e : Evidence) (i : Position) :
    review check_d4664004c6ae_17 e i = .listed ↔
    e.applies check_d4664004c6ae_17 i (words check_d4664004c6ae_17 i) = .yes ∧
    e.fact check_d4664004c6ae_17 i (words check_d4664004c6ae_17 i) = .yes :=
  positive_iff check_d4664004c6ae_17 e i
example : tests check_d4664004c6ae_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二十一条（节选）　有下列情形之一的，种子生产经营者不需要办理种子生产经营许可证：（一）只从事非主要农作物种子生产；（二）农民个人自繁自用的常规种子有剩余，在当地集贸市场上出售、串换；
按引导语核对前两项的归属
-/
def check_d4664004c6ae_21 : Rule :=
  ⟨"有下列情形之一的，种子生产经营者不需要办理种子生产经营许可证", .member, "只从事非主要农作物种子生产", "农民个人自繁自用的常规种子有剩余，在当地集贸市场上出售、串换"⟩
theorem rule_d4664004c6ae_21 (e : Evidence) (i : Position) :
    review check_d4664004c6ae_21 e i = .listed ↔
    e.applies check_d4664004c6ae_21 i (words check_d4664004c6ae_21 i) = .yes ∧
    e.fact check_d4664004c6ae_21 i (words check_d4664004c6ae_21 i) = .yes :=
  positive_iff check_d4664004c6ae_21 e i
example : tests check_d4664004c6ae_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十七条（节选）　本条例下列用语的含义：（一）县道是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡镇人民政府、街道办事处所在地和主要商品生产、集散地的公路。（二）乡道是指除县道以及县道以上等级公路以外的乡际间公路以及连接乡镇人民政府、街道办事处所在地与建制村的公路。
按引导语核对前两项的归属
-/
def check_b794883fe0ab_57 : Rule :=
  ⟨"本条例下列用语的含义", .member, "县道是指除国道、省道以外的县际间公路以及连接县级人民政府所在地与乡镇人民政府、街道办事处所在地和主要商品生产、集散地的公路", "乡道是指除县道以及县道以上等级公路以外的乡际间公路以及连接乡镇人民政府、街道办事处所在地与建制村的公路"⟩
theorem rule_b794883fe0ab_57 (e : Evidence) (i : Position) :
    review check_b794883fe0ab_57 e i = .listed ↔
    e.applies check_b794883fe0ab_57 i (words check_b794883fe0ab_57 i) = .yes ∧
    e.fact check_b794883fe0ab_57 i (words check_b794883fe0ab_57 i) = .yes :=
  positive_iff check_b794883fe0ab_57 e i
example : tests check_b794883fe0ab_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十五条（节选）　劳动人事争议调解员、仲裁员以及其他工作人员在劳动人事争议调解仲裁活动中，有下列行为之一的，视情节轻重，劳动人事争议调解组织或者仲裁委员会应当予以批评教育、解聘等处理；属于国家工作人员的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）与当事人串通，损害国家、集体或者第三人的合法权益；（二）帮助当事人伪造、毁灭证据；
按引导语核对前两项的归属
-/
def check_ee0877faad2f_65 : Rule :=
  ⟨"劳动人事争议调解员、仲裁员以及其他工作人员在劳动人事争议调解仲裁活动中，有下列行为之一的，视情节轻重，劳动人事争议调解组织或者仲裁委员会应当予以批评教育、解聘等处理；属于国家工作人员的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "与当事人串通，损害国家、集体或者第三人的合法权益", "帮助当事人伪造、毁灭证据"⟩
theorem rule_ee0877faad2f_65 (e : Evidence) (i : Position) :
    review check_ee0877faad2f_65 e i = .listed ↔
    e.applies check_ee0877faad2f_65 i (words check_ee0877faad2f_65 i) = .yes ∧
    e.fact check_ee0877faad2f_65 i (words check_ee0877faad2f_65 i) = .yes :=
  positive_iff check_ee0877faad2f_65 e i
example : tests check_ee0877faad2f_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十七条（节选）　违反本条例第二十六条、第二十七条规定采伐、移植古树名木的，由古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照下列规定处以罚款：（一）涉及实行特级、一级保护的古树和名木的，处每株五十万元以上一百万元以下的罚款；（二）涉及实行二级保护的古树的，处每株二十万元以上五十万元以下的罚款；
按引导语核对前两项的归属
-/
def check_84cb87b14cc1_37 : Rule :=
  ⟨"违反本条例第二十六条、第二十七条规定采伐、移植古树名木的，由古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并依照下列规定处以罚款", .member, "涉及实行特级、一级保护的古树和名木的，处每株五十万元以上一百万元以下的罚款", "涉及实行二级保护的古树的，处每株二十万元以上五十万元以下的罚款"⟩
theorem rule_84cb87b14cc1_37 (e : Evidence) (i : Position) :
    review check_84cb87b14cc1_37 e i = .listed ↔
    e.applies check_84cb87b14cc1_37 i (words check_84cb87b14cc1_37 i) = .yes ∧
    e.fact check_84cb87b14cc1_37 i (words check_84cb87b14cc1_37 i) = .yes :=
  positive_iff check_84cb87b14cc1_37 e i
example : tests check_84cb87b14cc1_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十三条（节选）　公民有下列情形之一的，不得从事司法鉴定业务，不予登记颁发司法鉴定人执业证：(一)因故意犯罪或者职务过失犯罪受过刑事处罚的；(二)受过开除公职处分的；
按引导语核对前两项的归属
-/
def check_31a6894971ec_13 : Rule :=
  ⟨"公民有下列情形之一的，不得从事司法鉴定业务，不予登记颁发司法鉴定人执业证", .member, "因故意犯罪或者职务过失犯罪受过刑事处罚的", "受过开除公职处分的"⟩
theorem rule_31a6894971ec_13 (e : Evidence) (i : Position) :
    review check_31a6894971ec_13 e i = .listed ↔
    e.applies check_31a6894971ec_13 i (words check_31a6894971ec_13 i) = .yes ∧
    e.fact check_31a6894971ec_13 i (words check_31a6894971ec_13 i) = .yes :=
  positive_iff check_31a6894971ec_13 e i
example : tests check_31a6894971ec_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十八条（节选）　司法鉴定机构应当按照登记或者备案的业务范围从事司法鉴定活动并履行下列职责：(一)依法接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定；(二)不得以诋毁其他司法鉴定机构、司法鉴定人或者支付介绍费、进行虚假宣传等不正当手段招揽业务；
按引导语核对前两项的归属
-/
def check_31a6894971ec_18 : Rule :=
  ⟨"司法鉴定机构应当按照登记或者备案的业务范围从事司法鉴定活动并履行下列职责", .member, "依法接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定", "不得以诋毁其他司法鉴定机构、司法鉴定人或者支付介绍费、进行虚假宣传等不正当手段招揽业务"⟩
theorem rule_31a6894971ec_18 (e : Evidence) (i : Position) :
    review check_31a6894971ec_18 e i = .listed ↔
    e.applies check_31a6894971ec_18 i (words check_31a6894971ec_18 i) = .yes ∧
    e.fact check_31a6894971ec_18 i (words check_31a6894971ec_18 i) = .yes :=
  positive_iff check_31a6894971ec_18 e i
example : tests check_31a6894971ec_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二十条（节选）　司法鉴定人执业应当按照登记的业务范围从事司法鉴定活动并履行下列义务：(一)不得同时在两个以上司法鉴定机构从事司法鉴定业务；(二)接受所在司法鉴定机构的指派，按照法定或者约定的时限独立完成司法鉴定工作、出具司法鉴定意见，并对司法鉴定意见负责；
按引导语核对前两项的归属
-/
def check_31a6894971ec_20 : Rule :=
  ⟨"司法鉴定人执业应当按照登记的业务范围从事司法鉴定活动并履行下列义务", .member, "不得同时在两个以上司法鉴定机构从事司法鉴定业务", "接受所在司法鉴定机构的指派，按照法定或者约定的时限独立完成司法鉴定工作、出具司法鉴定意见，并对司法鉴定意见负责"⟩
theorem rule_31a6894971ec_20 (e : Evidence) (i : Position) :
    review check_31a6894971ec_20 e i = .listed ↔
    e.applies check_31a6894971ec_20 i (words check_31a6894971ec_20 i) = .yes ∧
    e.fact check_31a6894971ec_20 i (words check_31a6894971ec_20 i) = .yes :=
  positive_iff check_31a6894971ec_20 e i
example : tests check_31a6894971ec_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十二条（节选）　司法鉴定机构有下列行为之一的，由设区的市以上人民政府司法行政部门根据情节轻重给予警告、停止执业三个月以上一年以下的处罚，可以并处一万元以上二万元以下的罚款；有违法所得的，没收违法所得：(一)超出登记的业务范围从事司法鉴定业务的；(二)登记或者备案事项发生变化，未依法办理变更或者备案登记的；
按引导语核对前两项的归属
-/
def check_31a6894971ec_42 : Rule :=
  ⟨"司法鉴定机构有下列行为之一的，由设区的市以上人民政府司法行政部门根据情节轻重给予警告、停止执业三个月以上一年以下的处罚，可以并处一万元以上二万元以下的罚款；有违法所得的，没收违法所得", .member, "超出登记的业务范围从事司法鉴定业务的", "登记或者备案事项发生变化，未依法办理变更或者备案登记的"⟩
theorem rule_31a6894971ec_42 (e : Evidence) (i : Position) :
    review check_31a6894971ec_42 e i = .listed ↔
    e.applies check_31a6894971ec_42 i (words check_31a6894971ec_42 i) = .yes ∧
    e.fact check_31a6894971ec_42 i (words check_31a6894971ec_42 i) = .yes :=
  positive_iff check_31a6894971ec_42 e i
example : tests check_31a6894971ec_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二十五条（节选）　选民登记按下列办法进行：（一）城镇的居民和农村的村民，在户口所在地的选区登记；（二）机关、团体、学校、企业、事业组织的职工、合同工、临时工和在校学生，在单位所在地的选区登记；
按引导语核对前两项的归属
-/
def check_d618a471594d_25 : Rule :=
  ⟨"选民登记按下列办法进行", .member, "城镇的居民和农村的村民，在户口所在地的选区登记", "机关、团体、学校、企业、事业组织的职工、合同工、临时工和在校学生，在单位所在地的选区登记"⟩
theorem rule_d618a471594d_25 (e : Evidence) (i : Position) :
    review check_d618a471594d_25 e i = .listed ↔
    e.applies check_d618a471594d_25 i (words check_d618a471594d_25 i) = .yes ∧
    e.fact check_d618a471594d_25 i (words check_d618a471594d_25 i) = .yes :=
  positive_iff check_d618a471594d_25 e i
example : tests check_d618a471594d_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十八条（节选）　合同提供方违反本条例第十三条、第十七条规定，拒绝对违反法律、法规规定的合同格式条款进行修改的，市场监督管理部门可以采取下列措施：（一）约谈合同提供方、相关行业组织的法定代表人或者负责人；（二）在市场监督管理部门网站公开合同提供方使用的违反法律、法规规定的格式条款的合同文本和市场监督管理部门的修改意见函，并通过新闻媒体向社会公告，提醒公众注意。
按引导语核对前两项的归属
-/
def check_27510068e21b_18 : Rule :=
  ⟨"合同提供方违反本条例第十三条、第十七条规定，拒绝对违反法律、法规规定的合同格式条款进行修改的，市场监督管理部门可以采取下列措施", .member, "约谈合同提供方、相关行业组织的法定代表人或者负责人", "在市场监督管理部门网站公开合同提供方使用的违反法律、法规规定的格式条款的合同文本和市场监督管理部门的修改意见函，并通过新闻媒体向社会公告，提醒公众注意"⟩
theorem rule_27510068e21b_18 (e : Evidence) (i : Position) :
    review check_27510068e21b_18 e i = .listed ↔
    e.applies check_27510068e21b_18 i (words check_27510068e21b_18 i) = .yes ∧
    e.fact check_27510068e21b_18 i (words check_27510068e21b_18 i) = .yes :=
  positive_iff check_27510068e21b_18 e i
example : tests check_27510068e21b_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十九条（节选）　对严格管控类农用地地块，县级以上人民政府农业农村、林业主管部门应当会同生态环境、自然资源等主管部门采取下列风险管控措施：（一）提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后实施；（二）按照规定开展土壤和农产品协同监测与评价；
按引导语核对前两项的归属
-/
def check_47c7ed41ecfb_39 : Rule :=
  ⟨"对严格管控类农用地地块，县级以上人民政府农业农村、林业主管部门应当会同生态环境、自然资源等主管部门采取下列风险管控措施", .member, "提出划定特定农产品禁止生产区域的建议，报本级人民政府批准后实施", "按照规定开展土壤和农产品协同监测与评价"⟩
theorem rule_47c7ed41ecfb_39 (e : Evidence) (i : Position) :
    review check_47c7ed41ecfb_39 e i = .listed ↔
    e.applies check_47c7ed41ecfb_39 i (words check_47c7ed41ecfb_39 i) = .yes ∧
    e.fact check_47c7ed41ecfb_39 i (words check_47c7ed41ecfb_39 i) = .yes :=
  positive_iff check_47c7ed41ecfb_39 e i
example : tests check_47c7ed41ecfb_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第六十二条（节选）　违反本条例第二十八条规定，有下列行为之一的，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正；拒不改正的，责令停产整治：（一）输油管、储油罐、加油站的设计、建设和使用不符合防腐蚀、防渗漏、防挥发等要求；（二）输油管、储油罐、加油站的所有者和运营者未对设施进行定期维护和检测；
按引导语核对前两项的归属
-/
def check_47c7ed41ecfb_62 : Rule :=
  ⟨"违反本条例第二十八条规定，有下列行为之一的，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正；拒不改正的，责令停产整治", .member, "输油管、储油罐、加油站的设计、建设和使用不符合防腐蚀、防渗漏、防挥发等要求", "输油管、储油罐、加油站的所有者和运营者未对设施进行定期维护和检测"⟩
theorem rule_47c7ed41ecfb_62 (e : Evidence) (i : Position) :
    review check_47c7ed41ecfb_62 e i = .listed ↔
    e.applies check_47c7ed41ecfb_62 i (words check_47c7ed41ecfb_62 i) = .yes ∧
    e.fact check_47c7ed41ecfb_62 i (words check_47c7ed41ecfb_62 i) = .yes :=
  positive_iff check_47c7ed41ecfb_62 e i
example : tests check_47c7ed41ecfb_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第四十二条（节选）　地方金融组织有下列行为之一的，由自治区人民政府地方金融监督管理部门责令限期改正，处五万元以上二十万元以下的罚款；逾期不改正的，责令停业整顿，情节严重的，由自治区人民政府或者自治区人民政府地方金融监督管理部门吊销经营许可证或者取消授权、备案：（一）违反本条例第十一条规定，未按照规定报送相关信息；（二）违反本条例第三十五条第一款规定，未及时报告发生的重大金融风险事件；
按引导语核对前两项的归属
-/
def check_5d3eb1b531dd_42 : Rule :=
  ⟨"地方金融组织有下列行为之一的，由自治区人民政府地方金融监督管理部门责令限期改正，处五万元以上二十万元以下的罚款；逾期不改正的，责令停业整顿，情节严重的，由自治区人民政府或者自治区人民政府地方金融监督管理部门吊销经营许可证或者取消授权、备案", .member, "违反本条例第十一条规定，未按照规定报送相关信息", "违反本条例第三十五条第一款规定，未及时报告发生的重大金融风险事件"⟩
theorem rule_5d3eb1b531dd_42 (e : Evidence) (i : Position) :
    review check_5d3eb1b531dd_42 e i = .listed ↔
    e.applies check_5d3eb1b531dd_42 i (words check_5d3eb1b531dd_42 i) = .yes ∧
    e.fact check_5d3eb1b531dd_42 i (words check_5d3eb1b531dd_42 i) = .yes :=
  positive_iff check_5d3eb1b531dd_42 e i
example : tests check_5d3eb1b531dd_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第四十三条（节选）　地方金融组织有下列行为之一的，由自治区人民政府地方金融监督管理部门责令限期改正，处二十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿，情节严重的，由自治区人民政府或者自治区人民政府地方金融监督管理部门吊销经营许可证或者取消授权、备案；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》予以处罚：（一）拒绝、阻碍地方金融监督管理部门依法实施监督检查；（二）向地方金融监督管理部门提供虚假的经营报告、财务报告、年度审计报告等文件、资料；
按引导语核对前两项的归属
-/
def check_5d3eb1b531dd_43 : Rule :=
  ⟨"地方金融组织有下列行为之一的，由自治区人民政府地方金融监督管理部门责令限期改正，处二十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿，情节严重的，由自治区人民政府或者自治区人民政府地方金融监督管理部门吊销经营许可证或者取消授权、备案；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》予以处罚", .member, "拒绝、阻碍地方金融监督管理部门依法实施监督检查", "向地方金融监督管理部门提供虚假的经营报告、财务报告、年度审计报告等文件、资料"⟩
theorem rule_5d3eb1b531dd_43 (e : Evidence) (i : Position) :
    review check_5d3eb1b531dd_43 e i = .listed ↔
    e.applies check_5d3eb1b531dd_43 i (words check_5d3eb1b531dd_43 i) = .yes ∧
    e.fact check_5d3eb1b531dd_43 i (words check_5d3eb1b531dd_43 i) = .yes :=
  positive_iff check_5d3eb1b531dd_43 e i
example : tests check_5d3eb1b531dd_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第二十四条（节选）　自然资源行政主管部门工作人员和其他有关国家机关工作人员有下列行为之一的，依照有关规定给予处分；构成犯罪的，依法追究刑事责任：（一）对违反本条例规定的行为不依法予以制止、对检举揭发的违法行为应当查处而不查处的；（二）擅自批准或者超越管理权限批准挖掘、采集古生物化石的；
按引导语核对前两项的归属
-/
def check_092116ffa523_24 : Rule :=
  ⟨"自然资源行政主管部门工作人员和其他有关国家机关工作人员有下列行为之一的，依照有关规定给予处分；构成犯罪的，依法追究刑事责任", .member, "对违反本条例规定的行为不依法予以制止、对检举揭发的违法行为应当查处而不查处的", "擅自批准或者超越管理权限批准挖掘、采集古生物化石的"⟩
theorem rule_092116ffa523_24 (e : Evidence) (i : Position) :
    review check_092116ffa523_24 e i = .listed ↔
    e.applies check_092116ffa523_24 i (words check_092116ffa523_24 i) = .yes ∧
    e.fact check_092116ffa523_24 i (words check_092116ffa523_24 i) = .yes :=
  positive_iff check_092116ffa523_24 e i
example : tests check_092116ffa523_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第四十八条（节选）　调解员在调解工作中有下列行为之一的，由其主管部门或者所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘；造成严重后果的，依法追究法律责任：（一）偏袒一方当事人的；（二）侮辱、恐吓当事人的；
按引导语核对前两项的归属
-/
def check_e482dc81a3c5_48 : Rule :=
  ⟨"调解员在调解工作中有下列行为之一的，由其主管部门或者所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘；造成严重后果的，依法追究法律责任", .member, "偏袒一方当事人的", "侮辱、恐吓当事人的"⟩
theorem rule_e482dc81a3c5_48 (e : Evidence) (i : Position) :
    review check_e482dc81a3c5_48 e i = .listed ↔
    e.applies check_e482dc81a3c5_48 i (words check_e482dc81a3c5_48 i) = .yes ∧
    e.fact check_e482dc81a3c5_48 i (words check_e482dc81a3c5_48 i) = .yes :=
  positive_iff check_e482dc81a3c5_48 e i
example : tests check_e482dc81a3c5_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第六十七条（节选）　开展数据处理活动，应当依照法律、法规的规定，履行下列数据安全保护义务：（一）建立健全全流程数据安全管理制度；（二）组织开展数据安全教育培训；
按引导语核对前两项的归属
-/
def check_78b8edc354ce_67 : Rule :=
  ⟨"开展数据处理活动，应当依照法律、法规的规定，履行下列数据安全保护义务", .member, "建立健全全流程数据安全管理制度", "组织开展数据安全教育培训"⟩
theorem rule_78b8edc354ce_67 (e : Evidence) (i : Position) :
    review check_78b8edc354ce_67 e i = .listed ↔
    e.applies check_78b8edc354ce_67 i (words check_78b8edc354ce_67 i) = .yes ∧
    e.fact check_78b8edc354ce_67 i (words check_78b8edc354ce_67 i) = .yes :=
  positive_iff check_78b8edc354ce_67 e i
example : tests check_78b8edc354ce_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十五条（节选）　公众聚集场所、人员密集场所的生产经营单位，应当遵守下列要求：（一）不得违法改变场所建筑的主体和承重结构或者设置影响逃生和救援的障碍物；（二）场所有人数限制的，不得超过限定人数；
按引导语核对前两项的归属
-/
def check_5a84430c13b4_35 : Rule :=
  ⟨"公众聚集场所、人员密集场所的生产经营单位，应当遵守下列要求", .member, "不得违法改变场所建筑的主体和承重结构或者设置影响逃生和救援的障碍物", "场所有人数限制的，不得超过限定人数"⟩
theorem rule_5a84430c13b4_35 (e : Evidence) (i : Position) :
    review check_5a84430c13b4_35 e i = .listed ↔
    e.applies check_5a84430c13b4_35 i (words check_5a84430c13b4_35 i) = .yes ∧
    e.fact check_5a84430c13b4_35 i (words check_5a84430c13b4_35 i) = .yes :=
  positive_iff check_5a84430c13b4_35 e i
example : tests check_5a84430c13b4_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第十八条（节选）　建设单位或者个人进行下列作业，应当事先征得公路管理机构同意；涉及交通安全的，还须征得公安机关同意：（一）在公路、公路用地、公路建筑控制区内设置塔、杆、变压器等设施的；（二）跨越、穿越公路修建桥梁、渡槽、涵洞、隧道或者设置管线、电缆、龙门架等设施的；
按引导语核对前两项的归属
-/
def check_88f858509487_18 : Rule :=
  ⟨"建设单位或者个人进行下列作业，应当事先征得公路管理机构同意；涉及交通安全的，还须征得公安机关同意", .member, "在公路、公路用地、公路建筑控制区内设置塔、杆、变压器等设施的", "跨越、穿越公路修建桥梁、渡槽、涵洞、隧道或者设置管线、电缆、龙门架等设施的"⟩
theorem rule_88f858509487_18 (e : Evidence) (i : Position) :
    review check_88f858509487_18 e i = .listed ↔
    e.applies check_88f858509487_18 i (words check_88f858509487_18 i) = .yes ∧
    e.fact check_88f858509487_18 i (words check_88f858509487_18 i) = .yes :=
  positive_iff check_88f858509487_18 e i
example : tests check_88f858509487_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十三条（节选）　有下列违法行为之一，造成公路污染、损坏或者影响公路畅通的，由交通运输主管部门或者公路管理机构责令停止违法行为，可以处五千元以下的罚款，并依法承担赔偿责任：（一）违反本办法第十五条第一款第一项规定，在公路上及公路用地范围内打场、晒粮、种植作物、放养牲畜、积肥或者焚烧物品的；（二）违反本办法第十五条第一款第二项规定，堵塞、损坏公路排水设施的；
按引导语核对前两项的归属
-/
def check_88f858509487_33 : Rule :=
  ⟨"有下列违法行为之一，造成公路污染、损坏或者影响公路畅通的，由交通运输主管部门或者公路管理机构责令停止违法行为，可以处五千元以下的罚款，并依法承担赔偿责任", .member, "违反本办法第十五条第一款第一项规定，在公路上及公路用地范围内打场、晒粮、种植作物、放养牲畜、积肥或者焚烧物品的", "违反本办法第十五条第一款第二项规定，堵塞、损坏公路排水设施的"⟩
theorem rule_88f858509487_33 (e : Evidence) (i : Position) :
    review check_88f858509487_33 e i = .listed ↔
    e.applies check_88f858509487_33 i (words check_88f858509487_33 i) = .yes ∧
    e.fact check_88f858509487_33 i (words check_88f858509487_33 i) = .yes :=
  positive_iff check_88f858509487_33 e i
example : tests check_88f858509487_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十四条（节选）　有下列违法行为之一的，由交通运输主管部门或者公路管理机构责令停止违法行为，可以处二万元以下的罚款，并依法承担赔偿责任：（一）违反本办法第十五条第一款第三项规定，涂改公路标志、标线的；（二）违反本办法第十六条规定，将公路渡口码头作为横水渡、圩渡或者其他用途码头的。
按引导语核对前两项的归属
-/
def check_88f858509487_34 : Rule :=
  ⟨"有下列违法行为之一的，由交通运输主管部门或者公路管理机构责令停止违法行为，可以处二万元以下的罚款，并依法承担赔偿责任", .member, "违反本办法第十五条第一款第三项规定，涂改公路标志、标线的", "违反本办法第十六条规定，将公路渡口码头作为横水渡、圩渡或者其他用途码头的"⟩
theorem rule_88f858509487_34 (e : Evidence) (i : Position) :
    review check_88f858509487_34 e i = .listed ↔
    e.applies check_88f858509487_34 i (words check_88f858509487_34 i) = .yes ∧
    e.fact check_88f858509487_34 i (words check_88f858509487_34 i) = .yes :=
  positive_iff check_88f858509487_34 e i
example : tests check_88f858509487_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十五条（节选）　有下列违法行为之一的，由交通运输主管部门或者公路管理机构责令停止违法行为，可以处三万元以下的罚款，并依法承担赔偿责任：（一）违反本办法第十八条第一项规定，在公路、公路用地、公路建筑控制区内设置塔、杆、变压器等设施的；（二）违反本办法第十八条第二项规定，跨越、穿越公路修建桥梁、渡槽、涵洞、隧道或者设置管线、电缆、龙门架等设施的；
按引导语核对前两项的归属
-/
def check_88f858509487_35 : Rule :=
  ⟨"有下列违法行为之一的，由交通运输主管部门或者公路管理机构责令停止违法行为，可以处三万元以下的罚款，并依法承担赔偿责任", .member, "违反本办法第十八条第一项规定，在公路、公路用地、公路建筑控制区内设置塔、杆、变压器等设施的", "违反本办法第十八条第二项规定，跨越、穿越公路修建桥梁、渡槽、涵洞、隧道或者设置管线、电缆、龙门架等设施的"⟩
theorem rule_88f858509487_35 (e : Evidence) (i : Position) :
    review check_88f858509487_35 e i = .listed ↔
    e.applies check_88f858509487_35 i (words check_88f858509487_35 i) = .yes ∧
    e.fact check_88f858509487_35 i (words check_88f858509487_35 i) = .yes :=
  positive_iff check_88f858509487_35 e i
example : tests check_88f858509487_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第二十四条（节选）　台湾同胞投资者本人和随行眷属以及受聘于台湾同胞投资企业的台湾同胞，享受下列待遇：（一）可以向公安机关申请办理《台湾居民来往大陆通行证》的延期手续、暂住签注和多次入出境签注；（二）因商务活动需要出境前往其他国家和地区，可以向公安机关申请办理中华人民共和国护照或者证件；
按引导语核对前两项的归属
-/
def check_60290c8d1d1c_24 : Rule :=
  ⟨"台湾同胞投资者本人和随行眷属以及受聘于台湾同胞投资企业的台湾同胞，享受下列待遇", .member, "可以向公安机关申请办理《台湾居民来往大陆通行证》的延期手续、暂住签注和多次入出境签注", "因商务活动需要出境前往其他国家和地区，可以向公安机关申请办理中华人民共和国护照或者证件"⟩
theorem rule_60290c8d1d1c_24 (e : Evidence) (i : Position) :
    review check_60290c8d1d1c_24 e i = .listed ↔
    e.applies check_60290c8d1d1c_24 i (words check_60290c8d1d1c_24 i) = .yes ∧
    e.fact check_60290c8d1d1c_24 i (words check_60290c8d1d1c_24 i) = .yes :=
  positive_iff check_60290c8d1d1c_24 e i
example : tests check_60290c8d1d1c_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第六十二条（节选）　违反本办法第四十五条第二款规定，有下列行为之一的，由城乡规划主管部门会同同级住房和城乡建设行政主管部门给予警告，没收违法所得；情节严重的，可以责令停业整顿、降低资质等级，并处10万元以上30万元以下罚款，对直接责任人员给予警告，并处5000元以上5万元以下罚款，对于注册建筑师、注册建造师和其他专业技术人员可以提请发证部门吊销资格证书：（一）设计单位为没有取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的建设工程提供施工图设计文件的；（二）设计单位不按照建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证提供施工图设计文件的；
按引导语核对前两项的归属
-/
def check_eb01f3285929_62 : Rule :=
  ⟨"违反本办法第四十五条第二款规定，有下列行为之一的，由城乡规划主管部门会同同级住房和城乡建设行政主管部门给予警告，没收违法所得；情节严重的，可以责令停业整顿、降低资质等级，并处10万元以上30万元以下罚款，对直接责任人员给予警告，并处5000元以上5万元以下罚款，对于注册建筑师、注册建造师和其他专业技术人员可以提请发证部门吊销资格证书", .member, "设计单位为没有取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证的建设工程提供施工图设计文件的", "设计单位不按照建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证提供施工图设计文件的"⟩
theorem rule_eb01f3285929_62 (e : Evidence) (i : Position) :
    review check_eb01f3285929_62 e i = .listed ↔
    e.applies check_eb01f3285929_62 i (words check_eb01f3285929_62 i) = .yes ∧
    e.fact check_eb01f3285929_62 i (words check_eb01f3285929_62 i) = .yes :=
  positive_iff check_eb01f3285929_62 e i
example : tests check_eb01f3285929_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十五条（节选）　违反本办法规定，有下列侵犯工会合法权益情形之一的，工会可以提请政府有关行政主管部门依法予以处理：（一）阻挠和限制职工依法参加和组织工会的或者阻挠和限制上级工会帮助和指导职工筹建工会的；（二）不经上级工会批准，擅自建立工会组织的；
按引导语核对前两项的归属
-/
def check_2b85398524fc_35 : Rule :=
  ⟨"违反本办法规定，有下列侵犯工会合法权益情形之一的，工会可以提请政府有关行政主管部门依法予以处理", .member, "阻挠和限制职工依法参加和组织工会的或者阻挠和限制上级工会帮助和指导职工筹建工会的", "不经上级工会批准，擅自建立工会组织的"⟩
theorem rule_2b85398524fc_35 (e : Evidence) (i : Position) :
    review check_2b85398524fc_35 e i = .listed ↔
    e.applies check_2b85398524fc_35 i (words check_2b85398524fc_35 i) = .yes ∧
    e.fact check_2b85398524fc_35 i (words check_2b85398524fc_35 i) = .yes :=
  positive_iff check_2b85398524fc_35 e i
example : tests check_2b85398524fc_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第三十七条（节选）　工会工作人员有下列情形之一的，由同级工会或者上级工会责令改正，并对直接负责的主管人员和其他直接责任人予以处分，情节严重的依照《中国工会章程》予以罢免；构成犯罪的，依法追究刑事责任：（一）对侵犯职工合法权益的行为应当依法监督而不履行监督职责的；（二）发生安全事故或者严重危害职工安全和健康问题，不及时报告或不依法调查的；
按引导语核对前两项的归属
-/
def check_2b85398524fc_37 : Rule :=
  ⟨"工会工作人员有下列情形之一的，由同级工会或者上级工会责令改正，并对直接负责的主管人员和其他直接责任人予以处分，情节严重的依照《中国工会章程》予以罢免；构成犯罪的，依法追究刑事责任", .member, "对侵犯职工合法权益的行为应当依法监督而不履行监督职责的", "发生安全事故或者严重危害职工安全和健康问题，不及时报告或不依法调查的"⟩
theorem rule_2b85398524fc_37 (e : Evidence) (i : Position) :
    review check_2b85398524fc_37 e i = .listed ↔
    e.applies check_2b85398524fc_37 i (words check_2b85398524fc_37 i) = .yes ∧
    e.fact check_2b85398524fc_37 i (words check_2b85398524fc_37 i) = .yes :=
  positive_iff check_2b85398524fc_37 e i
example : tests check_2b85398524fc_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第十条（节选）　国有资金占控股或者主导地位的依法必须进行招标的项目,应当公开招标;但有下列情形之一的,可以邀请招标:(一)技术复杂、有特殊要求或者受自然环境限制,只有少量潜在投标人可供选择;(二)采用公开招标方式的费用占项目合同金额的比例过大。
按引导语核对前两项的归属
-/
def check_a840c81e489b_10 : Rule :=
  ⟨"国有资金占控股或者主导地位的依法必须进行招标的项目,应当公开招标;但有下列情形之一的,可以邀请招标", .member, "技术复杂、有特殊要求或者受自然环境限制,只有少量潜在投标人可供选择", "采用公开招标方式的费用占项目合同金额的比例过大"⟩
theorem rule_a840c81e489b_10 (e : Evidence) (i : Position) :
    review check_a840c81e489b_10 e i = .listed ↔
    e.applies check_a840c81e489b_10 i (words check_a840c81e489b_10 i) = .yes ∧
    e.fact check_a840c81e489b_10 i (words check_a840c81e489b_10 i) = .yes :=
  positive_iff check_a840c81e489b_10 e i
example : tests check_a840c81e489b_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十七条（节选）　项目审批核准部门、有关行政监督部门及其工作人员有下列情形之一的,对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任:(一)不依法审批、核准项目招标范围、招标方式、招标组织形式的;(二)限制、排斥本地区、本系统以外的法人或者其他组织参加投标的;
按引导语核对前两项的归属
-/
def check_a840c81e489b_37 : Rule :=
  ⟨"项目审批核准部门、有关行政监督部门及其工作人员有下列情形之一的,对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不依法审批、核准项目招标范围、招标方式、招标组织形式的", "限制、排斥本地区、本系统以外的法人或者其他组织参加投标的"⟩
theorem rule_a840c81e489b_37 (e : Evidence) (i : Position) :
    review check_a840c81e489b_37 e i = .listed ↔
    e.applies check_a840c81e489b_37 i (words check_a840c81e489b_37 i) = .yes ∧
    e.fact check_a840c81e489b_37 i (words check_a840c81e489b_37 i) = .yes :=
  positive_iff check_a840c81e489b_37 e i
example : tests check_a840c81e489b_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十七条（节选）　违反本办法规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分：（一）超过年森林采伐限额下达木材生产计划的；（二）超过年度木材生产计划发放林木采伐许可证的；
按引导语核对前两项的归属
-/
def check_62b6d113b4d1_37 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分", .member, "超过年森林采伐限额下达木材生产计划的", "超过年度木材生产计划发放林木采伐许可证的"⟩
theorem rule_62b6d113b4d1_37 (e : Evidence) (i : Position) :
    review check_62b6d113b4d1_37 e i = .listed ↔
    e.applies check_62b6d113b4d1_37 i (words check_62b6d113b4d1_37 i) = .yes ∧
    e.fact check_62b6d113b4d1_37 i (words check_62b6d113b4d1_37 i) = .yes :=
  positive_iff check_62b6d113b4d1_37 e i
example : tests check_62b6d113b4d1_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第四十一条（节选）　违反本办法规定经营（加工）木材的，按照下列规定处罚：（一）无木材经营（加工）许可证，经营（加工）木材的，没收其经营（加工）的全部木材和违法所得，并处违法所得二倍以下罚款；（二）超越木材经营（加工）许可证规定的范围，经营（加工）木材的，对超越的部分，按照无木材经营（加工）许可证进行处罚；情节严重的，吊销经营（加工）许可证；
按引导语核对前两项的归属
-/
def check_62b6d113b4d1_41 : Rule :=
  ⟨"违反本办法规定经营（加工）木材的，按照下列规定处罚", .member, "无木材经营（加工）许可证，经营（加工）木材的，没收其经营（加工）的全部木材和违法所得，并处违法所得二倍以下罚款", "超越木材经营（加工）许可证规定的范围，经营（加工）木材的，对超越的部分，按照无木材经营（加工）许可证进行处罚；情节严重的，吊销经营（加工）许可证"⟩
theorem rule_62b6d113b4d1_41 (e : Evidence) (i : Position) :
    review check_62b6d113b4d1_41 e i = .listed ↔
    e.applies check_62b6d113b4d1_41 i (words check_62b6d113b4d1_41 i) = .yes ∧
    e.fact check_62b6d113b4d1_41 i (words check_62b6d113b4d1_41 i) = .yes :=
  positive_iff check_62b6d113b4d1_41 e i
example : tests check_62b6d113b4d1_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十一条（节选）　残疾人凭《中华人民共和国残疾人证》享受下列优待：（一）乘坐长途汽车、火车、轮船、飞机等公共交通工具时优先购票，并免费携带随身必备的辅助器具；（二）就医时优先挂号、就诊、取药；
按引导语核对前两项的归属
-/
def check_aabcd80cb4c1_31 : Rule :=
  ⟨"残疾人凭《中华人民共和国残疾人证》享受下列优待", .member, "乘坐长途汽车、火车、轮船、飞机等公共交通工具时优先购票，并免费携带随身必备的辅助器具", "就医时优先挂号、就诊、取药"⟩
theorem rule_aabcd80cb4c1_31 (e : Evidence) (i : Position) :
    review check_aabcd80cb4c1_31 e i = .listed ↔
    e.applies check_aabcd80cb4c1_31 i (words check_aabcd80cb4c1_31 i) = .yes ∧
    e.fact check_aabcd80cb4c1_31 i (words check_aabcd80cb4c1_31 i) = .yes :=
  positive_iff check_aabcd80cb4c1_31 e i
example : tests check_aabcd80cb4c1_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第十六条（节选）　违反本办法第八条第三款规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，有违法所得的，没收违法所得，并按照下列规定予以处罚：（一）个人取土、挖砂或者采石十立方米以下的处一千元的罚款，十立方米以上五十立方米以下的处一千元以上五千元以下的罚款，五十立方米以上的处五千元以上一万元以下的罚款；（二）单位取土、挖砂或者采石十立方米以下的处二万元的罚款，十立方米以上五十立方米以下的处二万元以上十万元以下的罚款，五十立方米以上的处十万元以上二十万元以下的罚款。
按引导语核对前两项的归属
-/
def check_02fabbaf05f7_16 : Rule :=
  ⟨"违反本办法第八条第三款规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，有违法所得的，没收违法所得，并按照下列规定予以处罚", .member, "个人取土、挖砂或者采石十立方米以下的处一千元的罚款，十立方米以上五十立方米以下的处一千元以上五千元以下的罚款，五十立方米以上的处五千元以上一万元以下的罚款", "单位取土、挖砂或者采石十立方米以下的处二万元的罚款，十立方米以上五十立方米以下的处二万元以上十万元以下的罚款，五十立方米以上的处十万元以上二十万元以下的罚款"⟩
theorem rule_02fabbaf05f7_16 (e : Evidence) (i : Position) :
    review check_02fabbaf05f7_16 e i = .listed ↔
    e.applies check_02fabbaf05f7_16 i (words check_02fabbaf05f7_16 i) = .yes ∧
    e.fact check_02fabbaf05f7_16 i (words check_02fabbaf05f7_16 i) = .yes :=
  positive_iff check_02fabbaf05f7_16 e i
example : tests check_02fabbaf05f7_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第三十三条（节选）　违反本办法规定，有下列行为之一的，依照水法第六十九条规定，由县级以上人民政府水行政主管部门或者流域管理机构依照职权，责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证：（一）在地下水禁止开采区开采地下水的；（二）未经县级以上人民政府水行政主管部门批准，在限制开采区开采地下水或者启用作为应急供水水源的地下水的；
按引导语核对前两项的归属
-/
def check_1082d7ebd9a5_33 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，依照水法第六十九条规定，由县级以上人民政府水行政主管部门或者流域管理机构依照职权，责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证", .member, "在地下水禁止开采区开采地下水的", "未经县级以上人民政府水行政主管部门批准，在限制开采区开采地下水或者启用作为应急供水水源的地下水的"⟩
theorem rule_1082d7ebd9a5_33 (e : Evidence) (i : Position) :
    review check_1082d7ebd9a5_33 e i = .listed ↔
    e.applies check_1082d7ebd9a5_33 i (words check_1082d7ebd9a5_33 i) = .yes ∧
    e.fact check_1082d7ebd9a5_33 i (words check_1082d7ebd9a5_33 i) = .yes :=
  positive_iff check_1082d7ebd9a5_33 e i
example : tests check_1082d7ebd9a5_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第九条（节选）　县级以上人民政府履行下列消防工作职责：（一）组织编制、实施消防规划；（二）定期组织研究解决消防工作的重大问题；
按引导语核对前两项义务
-/
def check_c72ecc48ed37_9 : Rule :=
  ⟨"县级以上人民政府履行下列消防工作职责", .must, "组织编制、实施消防规划", "定期组织研究解决消防工作的重大问题"⟩
theorem rule_c72ecc48ed37_9 (e : Evidence) (i : Position) :
    review check_c72ecc48ed37_9 e i = .fulfilled ↔
    e.applies check_c72ecc48ed37_9 i (words check_c72ecc48ed37_9 i) = .yes ∧
    e.fact check_c72ecc48ed37_9 i (words check_c72ecc48ed37_9 i) = .yes :=
  positive_iff check_c72ecc48ed37_9 e i
example : tests check_c72ecc48ed37_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十条（节选）　乡镇人民政府、街道办事处履行下列消防工作职责：（一）落实消防安全责任制；（二）组织开展经常性的消防宣传教育，提高公民的消防安全意识；
按引导语核对前两项义务
-/
def check_c72ecc48ed37_10 : Rule :=
  ⟨"乡镇人民政府、街道办事处履行下列消防工作职责", .must, "落实消防安全责任制", "组织开展经常性的消防宣传教育，提高公民的消防安全意识"⟩
theorem rule_c72ecc48ed37_10 (e : Evidence) (i : Position) :
    review check_c72ecc48ed37_10 e i = .fulfilled ↔
    e.applies check_c72ecc48ed37_10 i (words check_c72ecc48ed37_10 i) = .yes ∧
    e.fact check_c72ecc48ed37_10 i (words check_c72ecc48ed37_10 i) = .yes :=
  positive_iff check_c72ecc48ed37_10 e i
example : tests check_c72ecc48ed37_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十一条（节选）　消防救援机构应当履行下列消防工作职责：（一）制定和组织实施消防年度工作计划；（二）开展消防宣传教育，督促、指导、协助有关单位做好消防宣传教育工作；
按引导语核对前两项义务
-/
def check_c72ecc48ed37_11 : Rule :=
  ⟨"消防救援机构应当履行下列消防工作职责", .must, "制定和组织实施消防年度工作计划", "开展消防宣传教育，督促、指导、协助有关单位做好消防宣传教育工作"⟩
theorem rule_c72ecc48ed37_11 (e : Evidence) (i : Position) :
    review check_c72ecc48ed37_11 e i = .fulfilled ↔
    e.applies check_c72ecc48ed37_11 i (words check_c72ecc48ed37_11 i) = .yes ∧
    e.fact check_c72ecc48ed37_11 i (words check_c72ecc48ed37_11 i) = .yes :=
  positive_iff check_c72ecc48ed37_11 e i
example : tests check_c72ecc48ed37_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十三条（节选）　村（居）民委员会履行下列消防工作职责：（一）确定消防安全管理责任人、消防安全员，实施消防安全管理；（二）建立健全消防安全制度，制定防火安全公约；
按引导语核对前两项义务
-/
def check_c72ecc48ed37_13 : Rule :=
  ⟨"村（居）民委员会履行下列消防工作职责", .must, "确定消防安全管理责任人、消防安全员，实施消防安全管理", "建立健全消防安全制度，制定防火安全公约"⟩
theorem rule_c72ecc48ed37_13 (e : Evidence) (i : Position) :
    review check_c72ecc48ed37_13 e i = .fulfilled ↔
    e.applies check_c72ecc48ed37_13 i (words check_c72ecc48ed37_13 i) = .yes ∧
    e.fact check_c72ecc48ed37_13 i (words check_c72ecc48ed37_13 i) = .yes :=
  positive_iff check_c72ecc48ed37_13 e i
example : tests check_c72ecc48ed37_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十五条（节选）　申请水产苗种生产许可证，应当具备下列条件:（一）苗种生产用水水质符合国家渔业水质标准；（二）有相应的生产场所和其他必要设施；
按引导语核对前两项义务
-/
def check_c58b2087891c_15 : Rule :=
  ⟨"申请水产苗种生产许可证，应当具备下列条件", .must, "苗种生产用水水质符合国家渔业水质标准", "有相应的生产场所和其他必要设施"⟩
theorem rule_c58b2087891c_15 (e : Evidence) (i : Position) :
    review check_c58b2087891c_15 e i = .fulfilled ↔
    e.applies check_c58b2087891c_15 i (words check_c58b2087891c_15 i) = .yes ∧
    e.fact check_c58b2087891c_15 i (words check_c58b2087891c_15 i) = .yes :=
  positive_iff check_c58b2087891c_15 e i
example : tests check_c58b2087891c_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十七条（节选）　未依法取得养殖证或者超越养殖证许可范围在全民所有的水域、滩涂从事养殖生产，妨碍航运、行洪的，责令限期拆除养殖设施，可以按照下列规定处以罚款:（一）非法使用水域、滩涂五十亩以下的，处五百元以上三千元以下；（二）非法使用水域、滩涂五十亩以上一百亩以下的，处三千元以上五千元以下；
按引导语核对前两项的归属
-/
def check_c58b2087891c_37 : Rule :=
  ⟨"未依法取得养殖证或者超越养殖证许可范围在全民所有的水域、滩涂从事养殖生产，妨碍航运、行洪的，责令限期拆除养殖设施，可以按照下列规定处以罚款", .member, "非法使用水域、滩涂五十亩以下的，处五百元以上三千元以下", "非法使用水域、滩涂五十亩以上一百亩以下的，处三千元以上五千元以下"⟩
theorem rule_c58b2087891c_37 (e : Evidence) (i : Position) :
    review check_c58b2087891c_37 e i = .listed ↔
    e.applies check_c58b2087891c_37 i (words check_c58b2087891c_37 i) = .yes ∧
    e.fact check_c58b2087891c_37 i (words check_c58b2087891c_37 i) = .yes :=
  positive_iff check_c58b2087891c_37 e i
example : tests check_c58b2087891c_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第三十九条（节选）　未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，按照下列规定并处罚款；情节严重的，并可以没收渔具和渔船:（一）主机功率为441千瓦（600马力）以上大型机动渔船，处二万元以上十万元以下；（二）主机功率为294千瓦（400马力）以上440.3千瓦（599马力）以下中型机动渔船，处一万元以上八万元以下；
按引导语核对前两项的归属
-/
def check_c58b2087891c_39 : Rule :=
  ⟨"未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，按照下列规定并处罚款；情节严重的，并可以没收渔具和渔船", .member, "主机功率为441千瓦（600马力）以上大型机动渔船，处二万元以上十万元以下", "主机功率为294千瓦（400马力）以上440.3千瓦（599马力）以下中型机动渔船，处一万元以上八万元以下"⟩
theorem rule_c58b2087891c_39 (e : Evidence) (i : Position) :
    review check_c58b2087891c_39 e i = .listed ↔
    e.applies check_c58b2087891c_39 i (words check_c58b2087891c_39 i) = .yes ∧
    e.fact check_c58b2087891c_39 i (words check_c58b2087891c_39 i) = .yes :=
  positive_iff check_c58b2087891c_39 e i
example : tests check_c58b2087891c_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四十一条（节选）　违反捕捞许可证关于作业类型、场所、时限和渔具数量的规定进行捕捞的，没收渔获物和违法所得，可以按照下列规定并处罚款；情节严重的，并可以没收渔具，吊销捕捞许可证:（一）主机功率为441千瓦（600马力）以上大型机动渔船，处一万元以上五万元以下；（二）主机功率为294千瓦（400马力）以上440.3千瓦（599马力）以下中型机动渔船，处五千元以上三万元以下；
按引导语核对前两项的归属
-/
def check_c58b2087891c_41 : Rule :=
  ⟨"违反捕捞许可证关于作业类型、场所、时限和渔具数量的规定进行捕捞的，没收渔获物和违法所得，可以按照下列规定并处罚款；情节严重的，并可以没收渔具，吊销捕捞许可证", .member, "主机功率为441千瓦（600马力）以上大型机动渔船，处一万元以上五万元以下", "主机功率为294千瓦（400马力）以上440.3千瓦（599马力）以下中型机动渔船，处五千元以上三万元以下"⟩
theorem rule_c58b2087891c_41 (e : Evidence) (i : Position) :
    review check_c58b2087891c_41 e i = .listed ↔
    e.applies check_c58b2087891c_41 i (words check_c58b2087891c_41 i) = .yes ∧
    e.fact check_c58b2087891c_41 i (words check_c58b2087891c_41 i) = .yes :=
  positive_iff check_c58b2087891c_41 e i
example : tests check_c58b2087891c_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第五十七条（节选）　违反本办法第十三条第二款、第十四条第二款、第四款规定，有下列情形之一的，由有关单位给予批评教育；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）子女或者其他亲属借用老年人房屋，不及时归还继续占用的；（二）赡养人或者其他亲属干涉老年人离婚、再婚后的家庭生活的；
按引导语核对前两项的归属
-/
def check_d3d3cafba063_57 : Rule :=
  ⟨"违反本办法第十三条第二款、第十四条第二款、第四款规定，有下列情形之一的，由有关单位给予批评教育；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "子女或者其他亲属借用老年人房屋，不及时归还继续占用的", "赡养人或者其他亲属干涉老年人离婚、再婚后的家庭生活的"⟩
theorem rule_d3d3cafba063_57 (e : Evidence) (i : Position) :
    review check_d3d3cafba063_57 e i = .listed ↔
    e.applies check_d3d3cafba063_57 i (words check_d3d3cafba063_57 i) = .yes ∧
    e.fact check_d3d3cafba063_57 i (words check_d3d3cafba063_57 i) = .yes :=
  positive_iff check_d3d3cafba063_57 e i
example : tests check_d3d3cafba063_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三十六条（节选）　工程勘察设计监督管理部门及其工作人员有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）超越权限或者不按资格条件审批资格证书的；（二）玩忽职守、滥用职权、徇私舞弊或者索贿、受贿的。
按引导语核对前两项的归属
-/
def check_992dd5d68951_36 : Rule :=
  ⟨"工程勘察设计监督管理部门及其工作人员有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "超越权限或者不按资格条件审批资格证书的", "玩忽职守、滥用职权、徇私舞弊或者索贿、受贿的"⟩
theorem rule_992dd5d68951_36 (e : Evidence) (i : Position) :
    review check_992dd5d68951_36 e i = .listed ↔
    e.applies check_992dd5d68951_36 i (words check_992dd5d68951_36 i) = .yes ∧
    e.fact check_992dd5d68951_36 i (words check_992dd5d68951_36 i) = .yes :=
  positive_iff check_992dd5d68951_36 e i
example : tests check_992dd5d68951_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第二十九条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令改正，给予警告；拒不改正的，依法强制执行，处一万元以上五万元以下罚款：（一）水库、水电站、闸坝、湖泊、应急储备水源等水工程的管理单位和建有自备水源的企业、事业单位和个人，拒不服从统一调度和指挥的；（二）流域梯级水电站的管理单位不按照调度指令保证必需的下泄流量的。
按引导语核对前两项的归属
-/
def check_3c0ff846b905_29 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令改正，给予警告；拒不改正的，依法强制执行，处一万元以上五万元以下罚款", .member, "水库、水电站、闸坝、湖泊、应急储备水源等水工程的管理单位和建有自备水源的企业、事业单位和个人，拒不服从统一调度和指挥的", "流域梯级水电站的管理单位不按照调度指令保证必需的下泄流量的"⟩
theorem rule_3c0ff846b905_29 (e : Evidence) (i : Position) :
    review check_3c0ff846b905_29 e i = .listed ↔
    e.applies check_3c0ff846b905_29 i (words check_3c0ff846b905_29 i) = .yes ∧
    e.fact check_3c0ff846b905_29 i (words check_3c0ff846b905_29 i) = .yes :=
  positive_iff check_3c0ff846b905_29 e i
example : tests check_3c0ff846b905_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十五条（节选）　公民应当文明健康生活，自觉遵守下列规定：（一）倡导简约适度、绿色低碳的生活方式，拒绝奢华和浪费，节约粮食、水、电、燃油、天然气等资源，珍惜和合理利用免费提供的公共资源；（二）节俭办理婚丧喜庆事宜；
按引导语核对前两项义务
-/
def check_641e3d33b94c_15 : Rule :=
  ⟨"公民应当文明健康生活，自觉遵守下列规定", .must, "倡导简约适度、绿色低碳的生活方式，拒绝奢华和浪费，节约粮食、水、电、燃油、天然气等资源，珍惜和合理利用免费提供的公共资源", "节俭办理婚丧喜庆事宜"⟩
theorem rule_641e3d33b94c_15 (e : Evidence) (i : Position) :
    review check_641e3d33b94c_15 e i = .fulfilled ↔
    e.applies check_641e3d33b94c_15 i (words check_641e3d33b94c_15 i) = .yes ∧
    e.fact check_641e3d33b94c_15 i (words check_641e3d33b94c_15 i) = .yes :=
  positive_iff check_641e3d33b94c_15 e i
example : tests check_641e3d33b94c_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十六条（节选）　公民应当在家庭生活中，自觉遵守下列规定：（一）家庭成员之间和睦相处，互敬互爱、相互支持、相互照顾；（二）家庭成员之间经常沟通交流；
按引导语核对前两项义务
-/
def check_641e3d33b94c_16 : Rule :=
  ⟨"公民应当在家庭生活中，自觉遵守下列规定", .must, "家庭成员之间和睦相处，互敬互爱、相互支持、相互照顾", "家庭成员之间经常沟通交流"⟩
theorem rule_641e3d33b94c_16 (e : Evidence) (i : Position) :
    review check_641e3d33b94c_16 e i = .fulfilled ↔
    e.applies check_641e3d33b94c_16 i (words check_641e3d33b94c_16 i) = .yes ∧
    e.fact check_641e3d33b94c_16 i (words check_641e3d33b94c_16 i) = .yes :=
  positive_iff check_641e3d33b94c_16 e i
example : tests check_641e3d33b94c_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第四十条（节选）　单位或者个人违反本条例规定，有下列行为之一的，由文物所在地人民政府文物行政部门按照下列规定给予处罚，对文物造成损坏的，责令赔偿损失；构成犯罪的，依法追究刑事责任：（一）违反第十九条第一款规定，建设工程和生产活动中发现文物不停工、不保护现场的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；（二）违反第二十四条第二款规定，买卖、出租、出借、转让、伪造、变造文物销售专用标识的，责令停止违法行为，处一万元以上五万元以下罚款；
按引导语核对前两项的归属
-/
def check_9a7551d8aa07_40 : Rule :=
  ⟨"单位或者个人违反本条例规定，有下列行为之一的，由文物所在地人民政府文物行政部门按照下列规定给予处罚，对文物造成损坏的，责令赔偿损失；构成犯罪的，依法追究刑事责任", .member, "违反第十九条第一款规定，建设工程和生产活动中发现文物不停工、不保护现场的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款", "违反第二十四条第二款规定，买卖、出租、出借、转让、伪造、变造文物销售专用标识的，责令停止违法行为，处一万元以上五万元以下罚款"⟩
theorem rule_9a7551d8aa07_40 (e : Evidence) (i : Position) :
    review check_9a7551d8aa07_40 e i = .listed ↔
    e.applies check_9a7551d8aa07_40 i (words check_9a7551d8aa07_40 i) = .yes ∧
    e.fact check_9a7551d8aa07_40 i (words check_9a7551d8aa07_40 i) = .yes :=
  positive_iff check_9a7551d8aa07_40 e i
example : tests check_9a7551d8aa07_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第九条（节选）　旅游者应当履行下列义务：（一）遵守社会秩序和社会公德，爱护旅游设施，保护旅游资源和生态环境，不得有随地吐痰、随地便溺、喧哗吵闹、乱扔废弃物、乱刻乱划等不文明行为；（二）尊重当地的风俗习惯、文化传统和宗教信仰；
按引导语核对前两项的归属
-/
def check_568236a136d9_9 : Rule :=
  ⟨"旅游者应当履行下列义务", .member, "遵守社会秩序和社会公德，爱护旅游设施，保护旅游资源和生态环境，不得有随地吐痰、随地便溺、喧哗吵闹、乱扔废弃物、乱刻乱划等不文明行为", "尊重当地的风俗习惯、文化传统和宗教信仰"⟩
theorem rule_568236a136d9_9 (e : Evidence) (i : Position) :
    review check_568236a136d9_9 e i = .listed ↔
    e.applies check_568236a136d9_9 i (words check_568236a136d9_9 i) = .yes ∧
    e.fact check_568236a136d9_9 i (words check_568236a136d9_9 i) = .yes :=
  positive_iff check_568236a136d9_9 e i
example : tests check_568236a136d9_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十五条（节选）　景区开放应当具备以下基本条件：（一）有出入景区的道路（航道）、车辆（船舶）停靠场所等必要的交通服务和辅助设施；（二）有游览线路、图文说明、导览标识等必要的游览服务和辅助设施；
按引导语核对前两项义务
-/
def check_568236a136d9_45 : Rule :=
  ⟨"景区开放应当具备以下基本条件", .must, "有出入景区的道路（航道）、车辆（船舶）停靠场所等必要的交通服务和辅助设施", "有游览线路、图文说明、导览标识等必要的游览服务和辅助设施"⟩
theorem rule_568236a136d9_45 (e : Evidence) (i : Position) :
    review check_568236a136d9_45 e i = .fulfilled ↔
    e.applies check_568236a136d9_45 i (words check_568236a136d9_45 i) = .yes ∧
    e.fact check_568236a136d9_45 i (words check_568236a136d9_45 i) = .yes :=
  positive_iff check_568236a136d9_45 e i
example : tests check_568236a136d9_45 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十八条（节选）　旅游经营者违反本条例第三十八条、第三十九条规定，有下列情形之一，由县级以上人民政府旅游主管部门或者其他有关部门在各自职责范围内予以警告，责令限期改正；逾期未改正的，按照下列规定予以处罚：（一）对可能影响旅游者人身、财产安全的场所和旅游项目，未事先向旅游者告知或明确警示的，处一千元以上五千元以下罚款；（二）未取得质量标准等级而擅自使用等级称谓、标识或者虽已取得质量标准等级但使用超出自身质量标准等级称谓、标识从事经营活动的，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处二千元以上二万元以下罚款。
按引导语核对前两项的归属
-/
def check_568236a136d9_58 : Rule :=
  ⟨"旅游经营者违反本条例第三十八条、第三十九条规定，有下列情形之一，由县级以上人民政府旅游主管部门或者其他有关部门在各自职责范围内予以警告，责令限期改正；逾期未改正的，按照下列规定予以处罚", .member, "对可能影响旅游者人身、财产安全的场所和旅游项目，未事先向旅游者告知或明确警示的，处一千元以上五千元以下罚款", "未取得质量标准等级而擅自使用等级称谓、标识或者虽已取得质量标准等级但使用超出自身质量标准等级称谓、标识从事经营活动的，没收违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处二千元以上二万元以下罚款"⟩
theorem rule_568236a136d9_58 (e : Evidence) (i : Position) :
    review check_568236a136d9_58 e i = .listed ↔
    e.applies check_568236a136d9_58 i (words check_568236a136d9_58 i) = .yes ∧
    e.fact check_568236a136d9_58 i (words check_568236a136d9_58 i) = .yes :=
  positive_iff check_568236a136d9_58 e i
example : tests check_568236a136d9_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十条（节选）　无居民海岛具有下列情形之一的，禁止开发:（一）生态系统极端脆弱的；（二）具有独特生态系统的；
按引导语核对前两项的归属
-/
def check_33235bf33820_10 : Rule :=
  ⟨"无居民海岛具有下列情形之一的，禁止开发", .member, "生态系统极端脆弱的", "具有独特生态系统的"⟩
theorem rule_33235bf33820_10 (e : Evidence) (i : Position) :
    review check_33235bf33820_10 e i = .listed ↔
    e.applies check_33235bf33820_10 i (words check_33235bf33820_10 i) = .yes ∧
    e.fact check_33235bf33820_10 i (words check_33235bf33820_10 i) = .yes :=
  positive_iff check_33235bf33820_10 e i
example : tests check_33235bf33820_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十二条（节选）　使用无居民海岛应当采取相应的生态保护措施，并符合下列要求：（一）按照批准文件或者无居民海岛使用权出让合同规定的海岛用途、使用年限、建筑总面积、建筑物高度、容积率、绿地率等指标，以及环境容量、环境保护措施等要求使用；（二）充分利用原有地形、地貌，保护自然景观、自然资源，不得超出批准文件或者无居民海岛使用权出让合同的规定占用自然岸线；
按引导语核对前两项的归属
-/
def check_33235bf33820_12 : Rule :=
  ⟨"使用无居民海岛应当采取相应的生态保护措施，并符合下列要求", .member, "按照批准文件或者无居民海岛使用权出让合同规定的海岛用途、使用年限、建筑总面积、建筑物高度、容积率、绿地率等指标，以及环境容量、环境保护措施等要求使用", "充分利用原有地形、地貌，保护自然景观、自然资源，不得超出批准文件或者无居民海岛使用权出让合同的规定占用自然岸线"⟩
theorem rule_33235bf33820_12 (e : Evidence) (i : Position) :
    review check_33235bf33820_12 e i = .listed ↔
    e.applies check_33235bf33820_12 i (words check_33235bf33820_12 i) = .yes ∧
    e.fact check_33235bf33820_12 i (words check_33235bf33820_12 i) = .yes :=
  positive_iff check_33235bf33820_12 e i
example : tests check_33235bf33820_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第二十九条（节选）　无线电主管部门、无线电监测机构和其他有关主管部门在无线电管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定条件和程序实施无线电频率许可、批准设置和使用无线电台（站）的；（二）未依法实施无线电监测或者检测的；
按引导语核对前两项的归属
-/
def check_1b91ffc9bf2c_29 : Rule :=
  ⟨"无线电主管部门、无线电监测机构和其他有关主管部门在无线电管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违反法定条件和程序实施无线电频率许可、批准设置和使用无线电台（站）的", "未依法实施无线电监测或者检测的"⟩
theorem rule_1b91ffc9bf2c_29 (e : Evidence) (i : Position) :
    review check_1b91ffc9bf2c_29 e i = .listed ↔
    e.applies check_1b91ffc9bf2c_29 i (words check_1b91ffc9bf2c_29 i) = .yes ∧
    e.fact check_1b91ffc9bf2c_29 i (words check_1b91ffc9bf2c_29 i) = .yes :=
  positive_iff check_1b91ffc9bf2c_29 e i
example : tests check_1b91ffc9bf2c_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十九条（节选）　在自然保护区开展旅游活动，必须遵守下列规定：（一）自然保护区管理机构统一管理旅游业务，所得收入用于自然保护区的建设和保护事业；（二）有关部门投资或者与自然保护区联合兴办的旅游建筑和设施，产权归自然保护区，所得收益在一定时期内按比例分成，但不得改变自然保护区隶属关系；
按引导语核对前两项的归属
-/
def check_ad12079c27ff_19 : Rule :=
  ⟨"在自然保护区开展旅游活动，必须遵守下列规定", .member, "自然保护区管理机构统一管理旅游业务，所得收入用于自然保护区的建设和保护事业", "有关部门投资或者与自然保护区联合兴办的旅游建筑和设施，产权归自然保护区，所得收益在一定时期内按比例分成，但不得改变自然保护区隶属关系"⟩
theorem rule_ad12079c27ff_19 (e : Evidence) (i : Position) :
    review check_ad12079c27ff_19 e i = .listed ↔
    e.applies check_ad12079c27ff_19 i (words check_ad12079c27ff_19 i) = .yes ∧
    e.fact check_ad12079c27ff_19 i (words check_ad12079c27ff_19 i) = .yes :=
  positive_iff check_ad12079c27ff_19 e i
example : tests check_ad12079c27ff_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第四十三条（节选）　违反本条例规定，各级人民政府、森林防火指挥机构、林业主管部门或者其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对负有责任的主管人员和其他直接责任人员依法给予处分：（一）未按照有关规定编制森林火灾应急预案；（二）未按照规定对森林防火设施建设进行检查监督；
按引导语核对前两项的归属
-/
def check_5b45c14116b7_43 : Rule :=
  ⟨"违反本条例规定，各级人民政府、森林防火指挥机构、林业主管部门或者其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对负有责任的主管人员和其他直接责任人员依法给予处分", .member, "未按照有关规定编制森林火灾应急预案", "未按照规定对森林防火设施建设进行检查监督"⟩
theorem rule_5b45c14116b7_43 (e : Evidence) (i : Position) :
    review check_5b45c14116b7_43 e i = .listed ↔
    e.applies check_5b45c14116b7_43 i (words check_5b45c14116b7_43 i) = .yes ∧
    e.fact check_5b45c14116b7_43 i (words check_5b45c14116b7_43 i) = .yes :=
  positive_iff check_5b45c14116b7_43 e i
example : tests check_5b45c14116b7_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第三十三条（节选）　水行政主管部门、水利工程管理单位及其工作人员违反本条例规定，有下列情形之一的，由监察机关或者上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未建立管理制度或者未按照管理制度做好水利工程管理和保护工作；（二）发现破坏水利工程的违法行为不及时制止；
按引导语核对前两项的归属
-/
def check_2a70b631d5a6_33 : Rule :=
  ⟨"水行政主管部门、水利工程管理单位及其工作人员违反本条例规定，有下列情形之一的，由监察机关或者上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未建立管理制度或者未按照管理制度做好水利工程管理和保护工作", "发现破坏水利工程的违法行为不及时制止"⟩
theorem rule_2a70b631d5a6_33 (e : Evidence) (i : Position) :
    review check_2a70b631d5a6_33 e i = .listed ↔
    e.applies check_2a70b631d5a6_33 i (words check_2a70b631d5a6_33 i) = .yes ∧
    e.fact check_2a70b631d5a6_33 i (words check_2a70b631d5a6_33 i) = .yes :=
  positive_iff check_2a70b631d5a6_33 e i
example : tests check_2a70b631d5a6_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第十二条（节选）　从事载客十二人以下客运船舶运输活动的，应当符合下列要求：（一）取得企业法人资格；（二）具有自有总运力达到三十客位以上的船舶，并经依法登记、检验合格，且保持安全适航状态；
按引导语核对前两项的归属
-/
def check_df6a4cf76645_12 : Rule :=
  ⟨"从事载客十二人以下客运船舶运输活动的，应当符合下列要求", .member, "取得企业法人资格", "具有自有总运力达到三十客位以上的船舶，并经依法登记、检验合格，且保持安全适航状态"⟩
theorem rule_df6a4cf76645_12 (e : Evidence) (i : Position) :
    review check_df6a4cf76645_12 e i = .listed ↔
    e.applies check_df6a4cf76645_12 i (words check_df6a4cf76645_12 i) = .yes ∧
    e.fact check_df6a4cf76645_12 i (words check_df6a4cf76645_12 i) = .yes :=
  positive_iff check_df6a4cf76645_12 e i
example : tests check_df6a4cf76645_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第三十一条（节选）　交通运输主管部门、负责水路运输管理的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任：（一）参与或者变相参与水路运输经营的；（二）发现违法行为不及时查处或者接到举报后不予调查处理的；
按引导语核对前两项的归属
-/
def check_df6a4cf76645_31 : Rule :=
  ⟨"交通运输主管部门、负责水路运输管理的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任", .member, "参与或者变相参与水路运输经营的", "发现违法行为不及时查处或者接到举报后不予调查处理的"⟩
theorem rule_df6a4cf76645_31 (e : Evidence) (i : Position) :
    review check_df6a4cf76645_31 e i = .listed ↔
    e.applies check_df6a4cf76645_31 i (words check_df6a4cf76645_31 i) = .yes ∧
    e.fact check_df6a4cf76645_31 i (words check_df6a4cf76645_31 i) = .yes :=
  positive_iff check_df6a4cf76645_31 e i
example : tests check_df6a4cf76645_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十七条（节选）　违反本规定第十条、第十一条、第二十五条规定，有下列行为之一的，由河道主管机关责令停止违法行为，可以处警告、一百元以上一千元以下的罚款；情节严重的，可以处一千元以上二万元以下的罚款；有违法所得的，予以没收：（一）未经县级以上人民政府批准，擅自填堵河道的；（二）建设单位未向河道主管机关提出申请并经审核同意，擅自在沿河堤防破堤施工或者开缺、凿洞的；
按引导语核对前两项的归属
-/
def check_43bbf5a33ccd_37 : Rule :=
  ⟨"违反本规定第十条、第十一条、第二十五条规定，有下列行为之一的，由河道主管机关责令停止违法行为，可以处警告、一百元以上一千元以下的罚款；情节严重的，可以处一千元以上二万元以下的罚款；有违法所得的，予以没收", .member, "未经县级以上人民政府批准，擅自填堵河道的", "建设单位未向河道主管机关提出申请并经审核同意，擅自在沿河堤防破堤施工或者开缺、凿洞的"⟩
theorem rule_43bbf5a33ccd_37 (e : Evidence) (i : Position) :
    review check_43bbf5a33ccd_37 e i = .listed ↔
    e.applies check_43bbf5a33ccd_37 i (words check_43bbf5a33ccd_37 i) = .yes ∧
    e.fact check_43bbf5a33ccd_37 i (words check_43bbf5a33ccd_37 i) = .yes :=
  positive_iff check_43bbf5a33ccd_37 e i
example : tests check_43bbf5a33ccd_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十四条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；
按引导语核对前两项的归属
-/
def check_0418f6275e43_14 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助", .member, "依法请求国家赔偿", "请求给予社会保险待遇或者社会救助"⟩
theorem rule_0418f6275e43_14 (e : Evidence) (i : Position) :
    review check_0418f6275e43_14 e i = .listed ↔
    e.applies check_0418f6275e43_14 i (words check_0418f6275e43_14 i) = .yes ∧
    e.fact check_0418f6275e43_14 i (words check_0418f6275e43_14 i) = .yes :=
  positive_iff check_0418f6275e43_14 e i
example : tests check_0418f6275e43_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第十六条（节选）　有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制：（一）英雄烈士近亲属为维护英雄烈士的人格权益；（二）因见义勇为或者其他维护社会公共利益行为主张相关民事权益；
按引导语核对前两项的归属
-/
def check_0418f6275e43_16 : Rule :=
  ⟨"有下列情形之一，当事人申请法律援助的，不受经济困难条件的限制", .member, "英雄烈士近亲属为维护英雄烈士的人格权益", "因见义勇为或者其他维护社会公共利益行为主张相关民事权益"⟩
theorem rule_0418f6275e43_16 (e : Evidence) (i : Position) :
    review check_0418f6275e43_16 e i = .listed ↔
    e.applies check_0418f6275e43_16 i (words check_0418f6275e43_16 i) = .yes ∧
    e.fact check_0418f6275e43_16 i (words check_0418f6275e43_16 i) = .yes :=
  positive_iff check_0418f6275e43_16 e i
example : tests check_0418f6275e43_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十二条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_0418f6275e43_22 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_0418f6275e43_22 (e : Evidence) (i : Position) :
    review check_0418f6275e43_22 e i = .listed ↔
    e.applies check_0418f6275e43_22 i (words check_0418f6275e43_22 i) = .yes ∧
    e.fact check_0418f6275e43_22 i (words check_0418f6275e43_22 i) = .yes :=
  positive_iff check_0418f6275e43_22 e i
example : tests check_0418f6275e43_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第五条（节选）　法治宣传教育的基本任务是：（一）宣传贯彻习近平法治思想，引导全社会坚定不移走中国特色社会主义法治道路；（二）宣传以宪法为核心的中国特色社会主义法律体系基本内容，普及宪法、法律、法规基本知识，提升全体公民法治意识和法治素养，使法治成为社会共识和基本准则；
按引导语核对前两项的归属
-/
def check_577d70d66d58_5 : Rule :=
  ⟨"法治宣传教育的基本任务是", .member, "宣传贯彻习近平法治思想，引导全社会坚定不移走中国特色社会主义法治道路", "宣传以宪法为核心的中国特色社会主义法律体系基本内容，普及宪法、法律、法规基本知识，提升全体公民法治意识和法治素养，使法治成为社会共识和基本准则"⟩
theorem rule_577d70d66d58_5 (e : Evidence) (i : Position) :
    review check_577d70d66d58_5 e i = .listed ↔
    e.applies check_577d70d66d58_5 i (words check_577d70d66d58_5 i) = .yes ∧
    e.fact check_577d70d66d58_5 i (words check_577d70d66d58_5 i) = .yes :=
  positive_iff check_577d70d66d58_5 e i
example : tests check_577d70d66d58_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十九条（节选）　法律另有规定的，依照其规定:（一）销售掺杂、掺假、以假充真、以次充好的商品，或者以不合格商品冒充合格商品的；（二）销售侵犯他人注册商标权的商品的；
按引导语核对前两项的归属
-/
def check_806d2f66e240_59 : Rule :=
  ⟨"法律另有规定的，依照其规定", .member, "销售掺杂、掺假、以假充真、以次充好的商品，或者以不合格商品冒充合格商品的", "销售侵犯他人注册商标权的商品的"⟩
theorem rule_806d2f66e240_59 (e : Evidence) (i : Position) :
    review check_806d2f66e240_59 e i = .listed ↔
    e.applies check_806d2f66e240_59 i (words check_806d2f66e240_59 i) = .yes ∧
    e.fact check_806d2f66e240_59 i (words check_806d2f66e240_59 i) = .yes :=
  positive_iff check_806d2f66e240_59 e i
example : tests check_806d2f66e240_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六十条（节选）　经营者有下列行为之一，法律、法规对处罚机关和处罚方式有规定的，从其规定；法律、法规对处罚机关和处罚方式没有规定的，由市场监督管理部门或者其他有关行政部门责令改正，可以根据情节单处或者并处警告、三万元以下罚款：（一）违反本条例第十条规定，短缺商品数量，将包装物、捆绑物、容器等非商品本身的物品计入商品净含量或者拒绝消费者对商品计量复核要求的；（二）违反本条例第十五条规定，未标明真实名称、标记的；
按引导语核对前两项的归属
-/
def check_806d2f66e240_60 : Rule :=
  ⟨"经营者有下列行为之一，法律、法规对处罚机关和处罚方式有规定的，从其规定；法律、法规对处罚机关和处罚方式没有规定的，由市场监督管理部门或者其他有关行政部门责令改正，可以根据情节单处或者并处警告、三万元以下罚款", .member, "违反本条例第十条规定，短缺商品数量，将包装物、捆绑物、容器等非商品本身的物品计入商品净含量或者拒绝消费者对商品计量复核要求的", "违反本条例第十五条规定，未标明真实名称、标记的"⟩
theorem rule_806d2f66e240_60 (e : Evidence) (i : Position) :
    review check_806d2f66e240_60 e i = .listed ↔
    e.applies check_806d2f66e240_60 i (words check_806d2f66e240_60 i) = .yes ∧
    e.fact check_806d2f66e240_60 i (words check_806d2f66e240_60 i) = .yes :=
  positive_iff check_806d2f66e240_60 e i
example : tests check_806d2f66e240_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二十条（节选）　渔港内的船舶、设施有下列情形之一的，渔政渔港监督管理机构有权禁止其离港或者责令其停航、改航、停止作业：（一）违反中华人民共和国有关法律、法规或者规章的；（二）处于不适航或者不适拖状态的；
按引导语核对前两项的归属
-/
def check_ea0fab5e7bb2_20 : Rule :=
  ⟨"渔港内的船舶、设施有下列情形之一的，渔政渔港监督管理机构有权禁止其离港或者责令其停航、改航、停止作业", .member, "违反中华人民共和国有关法律、法规或者规章的", "处于不适航或者不适拖状态的"⟩
theorem rule_ea0fab5e7bb2_20 (e : Evidence) (i : Position) :
    review check_ea0fab5e7bb2_20 e i = .listed ↔
    e.applies check_ea0fab5e7bb2_20 i (words check_ea0fab5e7bb2_20 i) = .yes ∧
    e.fact check_ea0fab5e7bb2_20 i (words check_ea0fab5e7bb2_20 i) = .yes :=
  positive_iff check_ea0fab5e7bb2_20 e i
example : tests check_ea0fab5e7bb2_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十六条（节选）　在国家和自治区公布的重要湿地和湿地自然保护区、湿地公园等范围内不得从事下列活动：（一）擅自围垦、填埋、占用湿地或者改变湿地用途；（二）擅自挖塘、采砂、采石、取土、烧荒、采集泥炭；
按引导语核对前两项禁止事项
-/
def check_36065208b626_36 : Rule :=
  ⟨"在国家和自治区公布的重要湿地和湿地自然保护区、湿地公园等范围内不得从事下列活动", .ban, "擅自围垦、填埋、占用湿地或者改变湿地用途", "擅自挖塘、采砂、采石、取土、烧荒、采集泥炭"⟩
theorem rule_36065208b626_36 (e : Evidence) (i : Position) :
    review check_36065208b626_36 e i = .prohibited ↔
    e.applies check_36065208b626_36 i (words check_36065208b626_36 i) = .yes ∧
    e.fact check_36065208b626_36 i (words check_36065208b626_36 i) = .yes :=
  positive_iff check_36065208b626_36 e i
example : tests check_36065208b626_36 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十八条（节选）　违反本条例第三十六条规定，有下列行为之一的，由县级以上人民政府湿地主管部门按照管理权限，责令停止违法行为、限期改正、恢复原状或者采取其他补救措施，并按照下列规定处以罚款；造成损失的，依法赔偿损失；有违法所得的，没收违法所得：（一）擅自围垦、填埋、占用湿地或者改变湿地用途的，处每平方米十元以上三十元以下罚款；（二）擅自挖塘、采砂、采石、取土、烧荒、采集泥炭的，处三百元以上五千元以下罚款；造成严重后果的，处五千元以上五万元以下罚款；
按引导语核对前两项的归属
-/
def check_36065208b626_38 : Rule :=
  ⟨"违反本条例第三十六条规定，有下列行为之一的，由县级以上人民政府湿地主管部门按照管理权限，责令停止违法行为、限期改正、恢复原状或者采取其他补救措施，并按照下列规定处以罚款；造成损失的，依法赔偿损失；有违法所得的，没收违法所得", .member, "擅自围垦、填埋、占用湿地或者改变湿地用途的，处每平方米十元以上三十元以下罚款", "擅自挖塘、采砂、采石、取土、烧荒、采集泥炭的，处三百元以上五千元以下罚款；造成严重后果的，处五千元以上五万元以下罚款"⟩
theorem rule_36065208b626_38 (e : Evidence) (i : Position) :
    review check_36065208b626_38 e i = .listed ↔
    e.applies check_36065208b626_38 i (words check_36065208b626_38 i) = .yes ∧
    e.fact check_36065208b626_38 i (words check_36065208b626_38 i) = .yes :=
  positive_iff check_36065208b626_38 e i
example : tests check_36065208b626_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十六条（节选）　为防止漓江流域水土流失，禁止在下列范围开垦种植农作物：（一）山顶或者山脊部位；（二）二十五度以上的坡地；
按引导语核对前两项禁止事项
-/
def check_7f50d9566151_26 : Rule :=
  ⟨"为防止漓江流域水土流失，禁止在下列范围开垦种植农作物", .ban, "山顶或者山脊部位", "二十五度以上的坡地"⟩
theorem rule_7f50d9566151_26 (e : Evidence) (i : Position) :
    review check_7f50d9566151_26 e i = .prohibited ↔
    e.applies check_7f50d9566151_26 i (words check_7f50d9566151_26 i) = .yes ∧
    e.fact check_7f50d9566151_26 i (words check_7f50d9566151_26 i) = .yes :=
  positive_iff check_7f50d9566151_26 e i
example : tests check_7f50d9566151_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十二条（节选）　烟草专卖行政主管部门行使监督检查职权时，可以采取下列措施：（一）询问违法案件的当事人、嫌疑人和证人，调查与违法行为有关的活动；（二）检查烟草专卖品生产、经营场所和存放地；
按引导语核对前两项的归属
-/
def check_4d61dcf6cbba_32 : Rule :=
  ⟨"烟草专卖行政主管部门行使监督检查职权时，可以采取下列措施", .member, "询问违法案件的当事人、嫌疑人和证人，调查与违法行为有关的活动", "检查烟草专卖品生产、经营场所和存放地"⟩
theorem rule_4d61dcf6cbba_32 (e : Evidence) (i : Position) :
    review check_4d61dcf6cbba_32 e i = .listed ↔
    e.applies check_4d61dcf6cbba_32 i (words check_4d61dcf6cbba_32 i) = .yes ∧
    e.fact check_4d61dcf6cbba_32 i (words check_4d61dcf6cbba_32 i) = .yes :=
  positive_iff check_4d61dcf6cbba_32 e i
example : tests check_4d61dcf6cbba_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十六条（节选）　违反本条例规定，有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）加热、摔砸、倒卧、曝晒气瓶，倒灌瓶装燃气和倾倒残液，使用超期未检验、检验不合格或者报废气瓶；（二）在地下或者半地下建筑物内、高层建筑内放置气瓶，使用瓶装燃气；
按引导语核对前两项的归属
-/
def check_b298f7706940_56 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "加热、摔砸、倒卧、曝晒气瓶，倒灌瓶装燃气和倾倒残液，使用超期未检验、检验不合格或者报废气瓶", "在地下或者半地下建筑物内、高层建筑内放置气瓶，使用瓶装燃气"⟩
theorem rule_b298f7706940_56 (e : Evidence) (i : Position) :
    review check_b298f7706940_56 e i = .listed ↔
    e.applies check_b298f7706940_56 i (words check_b298f7706940_56 i) = .yes ∧
    e.fact check_b298f7706940_56 i (words check_b298f7706940_56 i) = .yes :=
  positive_iff check_b298f7706940_56 e i
example : tests check_b298f7706940_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第二十二条（节选）　公共场所应当符合下列要求：（一）有科学合理的卫生管理制度，配备专（兼）职卫生管理人员；（二）空气、通风、采光、照明、噪声、水质、公共用品和卫生设施符合国家有关标准；
按引导语核对前两项义务
-/
def check_ffdad61ffdf1_22 : Rule :=
  ⟨"公共场所应当符合下列要求", .must, "有科学合理的卫生管理制度，配备专（兼）职卫生管理人员", "空气、通风、采光、照明、噪声、水质、公共用品和卫生设施符合国家有关标准"⟩
theorem rule_ffdad61ffdf1_22 (e : Evidence) (i : Position) :
    review check_ffdad61ffdf1_22 e i = .fulfilled ↔
    e.applies check_ffdad61ffdf1_22 i (words check_ffdad61ffdf1_22 i) = .yes ∧
    e.fact check_ffdad61ffdf1_22 i (words check_ffdad61ffdf1_22 i) = .yes :=
  positive_iff check_ffdad61ffdf1_22 e i
example : tests check_ffdad61ffdf1_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十四条（节选）　物业服务人不得有下列行为：（一）将物业管理区域内的全部物业服务委托给第三人或者将全部物业服务支解后分别转委托给第三人；（二）挪用或者擅自使用物业专项维修资金和公共收益；
按引导语核对前两项禁止事项
-/
def check_d2c63f5fc350_64 : Rule :=
  ⟨"物业服务人不得有下列行为", .ban, "将物业管理区域内的全部物业服务委托给第三人或者将全部物业服务支解后分别转委托给第三人", "挪用或者擅自使用物业专项维修资金和公共收益"⟩
theorem rule_d2c63f5fc350_64 (e : Evidence) (i : Position) :
    review check_d2c63f5fc350_64 e i = .prohibited ↔
    e.applies check_d2c63f5fc350_64 i (words check_d2c63f5fc350_64 i) = .yes ∧
    e.fact check_d2c63f5fc350_64 i (words check_d2c63f5fc350_64 i) = .yes :=
  positive_iff check_d2c63f5fc350_64 e i
example : tests check_d2c63f5fc350_64 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第六十八条（节选）　除物业服务合同另有约定期限外，物业服务人应当自物业服务合同终止之日起十日内，对下列事项进行交接并退出物业管理区域：（一）移交本条例第四十七条、第六十二条规定的全部物业档案资料；（二）移交业主共有部分；
按引导语核对前两项的归属
-/
def check_d2c63f5fc350_68 : Rule :=
  ⟨"除物业服务合同另有约定期限外，物业服务人应当自物业服务合同终止之日起十日内，对下列事项进行交接并退出物业管理区域", .member, "移交本条例第四十七条、第六十二条规定的全部物业档案资料", "移交业主共有部分"⟩
theorem rule_d2c63f5fc350_68 (e : Evidence) (i : Position) :
    review check_d2c63f5fc350_68 e i = .listed ↔
    e.applies check_d2c63f5fc350_68 i (words check_d2c63f5fc350_68 i) = .yes ∧
    e.fact check_d2c63f5fc350_68 i (words check_d2c63f5fc350_68 i) = .yes :=
  positive_iff check_d2c63f5fc350_68 e i
example : tests check_d2c63f5fc350_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零一条（节选）　物业服务人有下列情形之一的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款：（一）违反本条例第四十八条规定，未向物业所在地的县级人民政府住房城乡建设主管部门办理物业承接查验备案；（二）违反本条例第四十九条第二款规定，在物业保修期限和保修范围内发生质量问题，未向建设单位发出保修通知；
按引导语核对前两项的归属
-/
def check_d2c63f5fc350_101 : Rule :=
  ⟨"物业服务人有下列情形之一的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处二万元以上五万元以下罚款", .member, "违反本条例第四十八条规定，未向物业所在地的县级人民政府住房城乡建设主管部门办理物业承接查验备案", "违反本条例第四十九条第二款规定，在物业保修期限和保修范围内发生质量问题，未向建设单位发出保修通知"⟩
theorem rule_d2c63f5fc350_101 (e : Evidence) (i : Position) :
    review check_d2c63f5fc350_101 e i = .listed ↔
    e.applies check_d2c63f5fc350_101 i (words check_d2c63f5fc350_101 i) = .yes ∧
    e.fact check_d2c63f5fc350_101 i (words check_d2c63f5fc350_101 i) = .yes :=
  positive_iff check_d2c63f5fc350_101 e i
example : tests check_d2c63f5fc350_101 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零二条（节选）　物业服务人违反本条例第六十三条第一款规定的，按照下列规定予以处罚：（一）违反第一项和第二项规定，不公示其营业执照、信用信息和服务咨询投诉电话，以及项目负责人的基本情况和联系方式的，或者不按照规定公布其物业服务内容、服务质量标准，收费项目、收费标准、收费方式等信息的，由市场监督管理部门按照有关法律、法规处罚；（二）违反第三项规定，不公示物业承接查验情况和物业承接查验协议的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；
按引导语核对前两项的归属
-/
def check_d2c63f5fc350_102 : Rule :=
  ⟨"物业服务人违反本条例第六十三条第一款规定的，按照下列规定予以处罚", .member, "违反第一项和第二项规定，不公示其营业执照、信用信息和服务咨询投诉电话，以及项目负责人的基本情况和联系方式的，或者不按照规定公布其物业服务内容、服务质量标准，收费项目、收费标准、收费方式等信息的，由市场监督管理部门按照有关法律、法规处罚", "违反第三项规定，不公示物业承接查验情况和物业承接查验协议的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款"⟩
theorem rule_d2c63f5fc350_102 (e : Evidence) (i : Position) :
    review check_d2c63f5fc350_102 e i = .listed ↔
    e.applies check_d2c63f5fc350_102 i (words check_d2c63f5fc350_102 i) = .yes ∧
    e.fact check_d2c63f5fc350_102 i (words check_d2c63f5fc350_102 i) = .yes :=
  positive_iff check_d2c63f5fc350_102 e i
example : tests check_d2c63f5fc350_102 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第七条（节选）　申领《特种行业许可证》，应当具备下列条件：（一）有合法、固定的经营场所；（二）场地的布局和设施符合治安安全要求；
按引导语核对前两项义务
-/
def check_a57812cb04a6_7 : Rule :=
  ⟨"申领《特种行业许可证》，应当具备下列条件", .must, "有合法、固定的经营场所", "场地的布局和设施符合治安安全要求"⟩
theorem rule_a57812cb04a6_7 (e : Evidence) (i : Position) :
    review check_a57812cb04a6_7 e i = .fulfilled ↔
    e.applies check_a57812cb04a6_7 i (words check_a57812cb04a6_7 i) = .yes ∧
    e.fact check_a57812cb04a6_7 i (words check_a57812cb04a6_7 i) = .yes :=
  positive_iff check_a57812cb04a6_7 e i
example : tests check_a57812cb04a6_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第十九条（节选）　从事公章刻制业经营活动应当遵守下列规定：（一）按照规定的名称、式样、规格和数量刻制并逐项登记，办理印鉴备案。同时对委托单位名称、地址以及经办人姓名、住址、身份证件种类和号码进行登记。登记材料至少保存三年；（二）指定专人负责承接、保管公章和作废公章的销毁工作。对逾期三个月不领取的公章造册登记，送交所在地县级人民政府公安机关处理；
按引导语核对前两项义务
-/
def check_a57812cb04a6_19 : Rule :=
  ⟨"从事公章刻制业经营活动应当遵守下列规定", .must, "按照规定的名称、式样、规格和数量刻制并逐项登记，办理印鉴备案。同时对委托单位名称、地址以及经办人姓名、住址、身份证件种类和号码进行登记。登记材料至少保存三年", "指定专人负责承接、保管公章和作废公章的销毁工作。对逾期三个月不领取的公章造册登记，送交所在地县级人民政府公安机关处理"⟩
theorem rule_a57812cb04a6_19 (e : Evidence) (i : Position) :
    review check_a57812cb04a6_19 e i = .fulfilled ↔
    e.applies check_a57812cb04a6_19 i (words check_a57812cb04a6_19 i) = .yes ∧
    e.fact check_a57812cb04a6_19 i (words check_a57812cb04a6_19 i) = .yes :=
  positive_iff check_a57812cb04a6_19 e i
example : tests check_a57812cb04a6_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三十五条（节选）　公安机关工作人员有下列情形之一的，由其所在单位或者上级主管部门批评教育或者给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定出示证件进行检查；（二）未经批准跨管辖区域检查；
按引导语核对前两项的归属
-/
def check_a57812cb04a6_35 : Rule :=
  ⟨"公安机关工作人员有下列情形之一的，由其所在单位或者上级主管部门批评教育或者给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定出示证件进行检查", "未经批准跨管辖区域检查"⟩
theorem rule_a57812cb04a6_35 (e : Evidence) (i : Position) :
    review check_a57812cb04a6_35 e i = .listed ↔
    e.applies check_a57812cb04a6_35 i (words check_a57812cb04a6_35 i) = .yes ∧
    e.fact check_a57812cb04a6_35 i (words check_a57812cb04a6_35 i) = .yes :=
  positive_iff check_a57812cb04a6_35 e i
example : tests check_a57812cb04a6_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二十一条（节选）　符合下列条件之一的单位和个人，由各级人民政府和红十字会给予表彰或者奖励：（一）符合国家无偿献血奖励标准的；（二）在无偿献血宣传、教育动员和组织工作中成绩显著的；
按引导语核对前两项的归属
-/
def check_7bc53df7de51_21 : Rule :=
  ⟨"符合下列条件之一的单位和个人，由各级人民政府和红十字会给予表彰或者奖励", .member, "符合国家无偿献血奖励标准的", "在无偿献血宣传、教育动员和组织工作中成绩显著的"⟩
theorem rule_7bc53df7de51_21 (e : Evidence) (i : Position) :
    review check_7bc53df7de51_21 e i = .listed ↔
    e.applies check_7bc53df7de51_21 i (words check_7bc53df7de51_21 i) = .yes ∧
    e.fact check_7bc53df7de51_21 i (words check_7bc53df7de51_21 i) = .yes :=
  positive_iff check_7bc53df7de51_21 e i
example : tests check_7bc53df7de51_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第三十五条（节选）　在城市市区范围内，禁止下列行为：（一）在午间和夜间以及县级以上人民政府规定的其他特殊时段内，进行产生环境噪声污染的施工作业，抢修、抢险作业和因生产工艺要求或者特殊需要必须连续施工作业的除外；（二）高考、中考等特殊期间，在考场周围进行产生环境噪声污染的活动；
按引导语核对前两项禁止事项
-/
def check_bb557d6e4999_35 : Rule :=
  ⟨"在城市市区范围内，禁止下列行为", .ban, "在午间和夜间以及县级以上人民政府规定的其他特殊时段内，进行产生环境噪声污染的施工作业，抢修、抢险作业和因生产工艺要求或者特殊需要必须连续施工作业的除外", "高考、中考等特殊期间，在考场周围进行产生环境噪声污染的活动"⟩
theorem rule_bb557d6e4999_35 (e : Evidence) (i : Position) :
    review check_bb557d6e4999_35 e i = .prohibited ↔
    e.applies check_bb557d6e4999_35 i (words check_bb557d6e4999_35 i) = .yes ∧
    e.fact check_bb557d6e4999_35 i (words check_bb557d6e4999_35 i) = .yes :=
  positive_iff check_bb557d6e4999_35 e i
example : tests check_bb557d6e4999_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十四条（节选）　下列严重失信行为的责任主体应当列入严重失信主体名单：（一）在食品药品、生态环境、工程质量、安全生产、消防安全、强制性产品认证等领域严重危害公民身体健康和生命安全的；（二）贿赂、逃税骗税、恶意逃废债务、恶意拖欠货款或者服务费、恶意欠薪、非法集资、合同欺诈、电信网络诈骗、传销、无证照经营、制售假冒伪劣产品和故意侵犯知识产权、出借和借用资质投标、围标串标、虚假广告、侵害消费者或者证券期货投资者合法权益、严重破坏网络空间传播秩序、聚众扰乱社会秩序等严重破坏市场公平竞争秩序和社会正常秩序的；
按引导语核对前两项的归属
-/
def check_c7b050c547da_44 : Rule :=
  ⟨"下列严重失信行为的责任主体应当列入严重失信主体名单", .member, "在食品药品、生态环境、工程质量、安全生产、消防安全、强制性产品认证等领域严重危害公民身体健康和生命安全的", "贿赂、逃税骗税、恶意逃废债务、恶意拖欠货款或者服务费、恶意欠薪、非法集资、合同欺诈、电信网络诈骗、传销、无证照经营、制售假冒伪劣产品和故意侵犯知识产权、出借和借用资质投标、围标串标、虚假广告、侵害消费者或者证券期货投资者合法权益、严重破坏网络空间传播秩序、聚众扰乱社会秩序等严重破坏市场公平竞争秩序和社会正常秩序的"⟩
theorem rule_c7b050c547da_44 (e : Evidence) (i : Position) :
    review check_c7b050c547da_44 e i = .listed ↔
    e.applies check_c7b050c547da_44 i (words check_c7b050c547da_44 i) = .yes ∧
    e.fact check_c7b050c547da_44 i (words check_c7b050c547da_44 i) = .yes :=
  positive_iff check_c7b050c547da_44 e i
example : tests check_c7b050c547da_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十七条（节选）　科协的经费来源：（一）各级人民政府财政预算安排的行政费、事业费和其他专项经费拨款；（二）国内外法人、个人或其他组织的资助、捐赠；
按引导语核对前两项的归属
-/
def check_bcadcf823a91_17 : Rule :=
  ⟨"科协的经费来源", .member, "各级人民政府财政预算安排的行政费、事业费和其他专项经费拨款", "国内外法人、个人或其他组织的资助、捐赠"⟩
theorem rule_bcadcf823a91_17 (e : Evidence) (i : Position) :
    review check_bcadcf823a91_17 e i = .listed ↔
    e.applies check_bcadcf823a91_17 i (words check_bcadcf823a91_17 i) = .yes ∧
    e.fact check_bcadcf823a91_17 i (words check_bcadcf823a91_17 i) = .yes :=
  positive_iff check_bcadcf823a91_17 e i
example : tests check_bcadcf823a91_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十六条（节选）　违反本条例规定，有下列侵权行为之一的，应当根据侵权行为的情况，承担停止侵害、消除影响、公开赔礼道歉、赔偿损失等民事责任：（一）擅自将他人作品进行对外国或者对台湾、香港、澳门地区的版权贸易的；（二）使用他人作品未按规定支付报酬的；
按引导语核对前两项的归属
-/
def check_efda952372af_26 : Rule :=
  ⟨"违反本条例规定，有下列侵权行为之一的，应当根据侵权行为的情况，承担停止侵害、消除影响、公开赔礼道歉、赔偿损失等民事责任", .member, "擅自将他人作品进行对外国或者对台湾、香港、澳门地区的版权贸易的", "使用他人作品未按规定支付报酬的"⟩
theorem rule_efda952372af_26 (e : Evidence) (i : Position) :
    review check_efda952372af_26 e i = .listed ↔
    e.applies check_efda952372af_26 i (words check_efda952372af_26 i) = .yes ∧
    e.fact check_efda952372af_26 i (words check_efda952372af_26 i) = .yes :=
  positive_iff check_efda952372af_26 e i
example : tests check_efda952372af_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十八条（节选）　商品小蚕生产经营者应当按照国家、行业、自治区小蚕共育技术标准的要求从事生产，不得使用下列蚕种生产商品小蚕：（一）禁止生产、经营和推广的蚕品种的；（二）本条例第十七条禁止销售的；
按引导语核对前两项的归属
-/
def check_8917d8171631_18 : Rule :=
  ⟨"商品小蚕生产经营者应当按照国家、行业、自治区小蚕共育技术标准的要求从事生产，不得使用下列蚕种生产商品小蚕", .member, "禁止生产、经营和推广的蚕品种的", "本条例第十七条禁止销售的"⟩
theorem rule_8917d8171631_18 (e : Evidence) (i : Position) :
    review check_8917d8171631_18 e i = .listed ↔
    e.applies check_8917d8171631_18 i (words check_8917d8171631_18 i) = .yes ∧
    e.fact check_8917d8171631_18 i (words check_8917d8171631_18 i) = .yes :=
  positive_iff check_8917d8171631_18 e i
example : tests check_8917d8171631_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十五条（节选）　有下列情形之一的，由县级以上人民政府农业农村主管部门责令生产经营者限期整改，整改不达标的，撤销蚕种生产、经营许可证：（一）蚕种生产、经营发生严重质量事故的；（二）商品小蚕生产、经营发生严重质量事故的；
按引导语核对前两项的归属
-/
def check_8917d8171631_25 : Rule :=
  ⟨"有下列情形之一的，由县级以上人民政府农业农村主管部门责令生产经营者限期整改，整改不达标的，撤销蚕种生产、经营许可证", .member, "蚕种生产、经营发生严重质量事故的", "商品小蚕生产、经营发生严重质量事故的"⟩
theorem rule_8917d8171631_25 (e : Evidence) (i : Position) :
    review check_8917d8171631_25 e i = .listed ↔
    e.applies check_8917d8171631_25 i (words check_8917d8171631_25 i) = .yes ∧
    e.fact check_8917d8171631_25 i (words check_8917d8171631_25 i) = .yes :=
  positive_iff check_8917d8171631_25 e i
example : tests check_8917d8171631_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
