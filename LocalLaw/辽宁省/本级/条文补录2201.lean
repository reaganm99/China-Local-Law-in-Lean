import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第十七条（节选）　对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人进行义务教育，由执行机关负责实施；
办理管理主体
-/
def check_97cce4475a5f_17 : Rule := ⟨"对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人进行义务教育，", "执行机关", .administer, "负责实施", false, false⟩
theorem rule_97cce4475a5f_17 (e : Evidence) :
    review check_97cce4475a5f_17 e = .missing ↔ gap check_97cce4475a5f_17 e :=
  gap_iff check_97cce4475a5f_17 e
example : tests check_97cce4475a5f_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第三十三条（节选）　学校教师工资经费由县以上同级财政承担，
办理管理主体
-/
def check_97cce4475a5f_33 : Rule := ⟨"学校教师工资经费", "县以上同级财政", .administer, "承担", false, false⟩
theorem rule_97cce4475a5f_33 (e : Evidence) :
    review check_97cce4475a5f_33 e = .missing ↔ gap check_97cce4475a5f_33 e :=
  gap_iff check_97cce4475a5f_33 e
example : tests check_97cce4475a5f_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第九条（节选）　在闭会期间，代表提出的建议、批评和意见，由省人大常委会代表工作机构负责交办。
办理管理主体
-/
def check_e9a340d2d2fb_9 : Rule := ⟨"在闭会期间，代表提出的建议、批评和意见，", "省人大常委会代表工作机构", .administer, "负责交办", false, false⟩
theorem rule_e9a340d2d2fb_9 (e : Evidence) :
    review check_e9a340d2d2fb_9 e = .missing ↔ gap check_e9a340d2d2fb_9 e :=
  gap_iff check_e9a340d2d2fb_9 e
example : tests check_e9a340d2d2fb_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第十条（节选）　属于其他方面的，由省人大常委会代表工作机构负责协调，
办理管理主体
-/
def check_e9a340d2d2fb_10 : Rule := ⟨"属于其他方面的，", "省人大常委会代表工作机构", .administer, "负责协调", false, false⟩
theorem rule_e9a340d2d2fb_10 (e : Evidence) :
    review check_e9a340d2d2fb_10 e = .missing ↔ gap check_e9a340d2d2fb_10 e :=
  gap_iff check_e9a340d2d2fb_10 e
example : tests check_e9a340d2d2fb_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第二十三条（节选）　省人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_98337048664b_23 : Rule := ⟨"省人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_98337048664b_23 (e : Evidence) :
    review check_98337048664b_23 e = .missing ↔ gap check_98337048664b_23 e :=
  gap_iff check_98337048664b_23 e
example : tests check_98337048664b_23 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十二条（节选）　报请批准的地方性法规、自治条例、单行条例，由省人民代表大会常务委员会主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_98337048664b_52 : Rule := ⟨"报请批准的地方性法规、自治条例、单行条例，", "省人民代表大会常务委员会主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_98337048664b_52 (e : Evidence) :
    review check_98337048664b_52 e = .missing ↔ gap check_98337048664b_52 e :=
  gap_iff check_98337048664b_52 e
example : tests check_98337048664b_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十条（节选）　省人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_98337048664b_60 : Rule := ⟨"省人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_98337048664b_60 (e : Evidence) :
    review check_98337048664b_60 e = .missing ↔ gap check_98337048664b_60 e :=
  gap_iff check_98337048664b_60 e
example : tests check_98337048664b_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第六十七条（节选）　省人民代表大会及其常务委员会制定的地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由省人民代表大会常务委员会裁决。
决定审批主体
-/
def check_98337048664b_67 : Rule := ⟨"省人民代表大会及其常务委员会制定的地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "省人民代表大会常务委员会", .decide, "裁决", false, false⟩
theorem rule_98337048664b_67 (e : Evidence) :
    review check_98337048664b_67 e = .missing ↔ gap check_98337048664b_67 e :=
  gap_iff check_98337048664b_67 e
example : tests check_98337048664b_67 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第七条（节选）　常务委员会会议召开的日期由主任会议决定。
决定审批主体
-/
def check_fce6857bffaa_7 : Rule := ⟨"常务委员会会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_fce6857bffaa_7 (e : Evidence) :
    review check_fce6857bffaa_7 e = .missing ↔ gap check_fce6857bffaa_7 e :=
  gap_iff check_fce6857bffaa_7 e
example : tests check_fce6857bffaa_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第九条（节选）　常务委员会会议的议程草案由主任会议拟订，
制定编制主体
-/
def check_fce6857bffaa_9 : Rule := ⟨"常务委员会会议的议程草案", "主任会议", .prepare, "拟订", false, false⟩
theorem rule_fce6857bffaa_9 (e : Evidence) :
    review check_fce6857bffaa_9 e = .missing ↔ gap check_fce6857bffaa_9 e :=
  gap_iff check_fce6857bffaa_9 e
example : tests check_fce6857bffaa_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第五十条（节选）　常务委员会通过的地方性法规、决议、决定、人事任免事项，关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_fce6857bffaa_50 : Rule := ⟨"常务委员会通过的地方性法规、决议、决定、人事任免事项，关于省人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_fce6857bffaa_50 (e : Evidence) :
    review check_fce6857bffaa_50 e = .missing ↔ gap check_fce6857bffaa_50 e :=
  gap_iff check_fce6857bffaa_50 e
example : tests check_fce6857bffaa_50 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六条（节选）　会议召开的日期由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_43e1d2b81e64_6 : Rule := ⟨"会议召开的日期", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_43e1d2b81e64_6 (e : Evidence) :
    review check_43e1d2b81e64_6 e = .missing ↔ gap check_43e1d2b81e64_6 e :=
  gap_iff check_43e1d2b81e64_6 e
example : tests check_43e1d2b81e64_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第二十四条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_43e1d2b81e64_24 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_43e1d2b81e64_24 (e : Evidence) :
    review check_43e1d2b81e64_24 e = .missing ↔ gap check_43e1d2b81e64_24 e :=
  gap_iff check_43e1d2b81e64_24 e
example : tests check_43e1d2b81e64_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六十九条（节选）　本规则在省人民代表大会会议期间，由省人民代表大会主席团负责解释；
办理管理主体
-/
def check_43e1d2b81e64_69 : Rule := ⟨"本规则在省人民代表大会会议期间，", "省人民代表大会主席团", .administer, "负责解释", false, false⟩
theorem rule_43e1d2b81e64_69 (e : Evidence) :
    review check_43e1d2b81e64_69 e = .missing ↔ gap check_43e1d2b81e64_69 e :=
  gap_iff check_43e1d2b81e64_69 e
example : tests check_43e1d2b81e64_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十九条（节选）　阻挠工会指导开展工资集体协商的，由人力资源和社会保障主管部门责令限期改正；
责令改正主体
-/
def check_872e9c994410_49 : Rule := ⟨"阻挠工会指导开展工资集体协商的，", "人力资源和社会保障主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_872e9c994410_49 (e : Evidence) :
    review check_872e9c994410_49 e = .missing ↔ gap check_872e9c994410_49 e :=
  gap_iff check_872e9c994410_49 e
example : tests check_872e9c994410_49 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第九条（节选）　城市商业银行年新增贷款用于中小企业超过规定比例的，由同级财政给予奖励。
办理管理主体
-/
def check_4a38d5e67beb_9 : Rule := ⟨"城市商业银行年新增贷款用于中小企业超过规定比例的，", "同级财政", .administer, "给予奖励", false, false⟩
theorem rule_4a38d5e67beb_9 (e : Evidence) :
    review check_4a38d5e67beb_9 e = .missing ↔ gap check_4a38d5e67beb_9 e :=
  gap_iff check_4a38d5e67beb_9 e
example : tests check_4a38d5e67beb_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二十条（节选）　通过省辖市市区的公路路段，由当地人民政府住房城乡建设部门负责管理养护；
办理管理主体
-/
def check_fd7c93069473_20 : Rule := ⟨"通过省辖市市区的公路路段，", "当地人民政府住房城乡建设部门", .administer, "负责管理养护", false, false⟩
theorem rule_fd7c93069473_20 (e : Evidence) :
    review check_fd7c93069473_20 e = .missing ↔ gap check_fd7c93069473_20 e :=
  gap_iff check_fd7c93069473_20 e
example : tests check_fd7c93069473_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二十七条（节选）　兽医监督员证由省畜牧兽医行政主管部门核发。
办理管理主体
-/
def check_dd716b4fb974_27 : Rule := ⟨"兽医监督员证", "省畜牧兽医行政主管部门", .administer, "核发", false, false⟩
theorem rule_dd716b4fb974_27 (e : Evidence) :
    review check_dd716b4fb974_27 e = .missing ↔ gap check_dd716b4fb974_27 e :=
  gap_iff check_dd716b4fb974_27 e
example : tests check_dd716b4fb974_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十条（节选）　农业资源调查、区划、监测和评价的技术规程，由省农业资源区划行政主管部门负责制定，
办理管理主体
-/
def check_fab2807a45f4_10 : Rule := ⟨"农业资源调查、区划、监测和评价的技术规程，", "省农业资源区划行政主管部门", .administer, "负责制定", false, false⟩
theorem rule_fab2807a45f4_10 (e : Evidence) :
    review check_fab2807a45f4_10 e = .missing ↔ gap check_fab2807a45f4_10 e :=
  gap_iff check_fab2807a45f4_10 e
example : tests check_fab2807a45f4_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十四条（节选）　农业资源综合评价报告由各级农业资源区划行政主管部门组织编写，
组织实施主体
-/
def check_fab2807a45f4_14 : Rule := ⟨"农业资源综合评价报告", "各级农业资源区划行政主管部门", .organize, "组织编写", false, false⟩
theorem rule_fab2807a45f4_14 (e : Evidence) :
    review check_fab2807a45f4_14 e = .missing ↔ gap check_fab2807a45f4_14 e :=
  gap_iff check_fab2807a45f4_14 e
example : tests check_fab2807a45f4_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十五条（节选）　专业农业区划由同级农业资源区划行政主管部门审核，
决定审批主体
-/
def check_fab2807a45f4_15 : Rule := ⟨"专业农业区划", "同级农业资源区划行政主管部门", .decide, "审核", false, false⟩
theorem rule_fab2807a45f4_15 (e : Evidence) :
    review check_fab2807a45f4_15 e = .missing ↔ gap check_fab2807a45f4_15 e :=
  gap_iff check_fab2807a45f4_15 e
example : tests check_fab2807a45f4_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十八条（节选）　可持续发展影响评价的具体工作由农业资源区划行政主管部门组织实施。
组织实施主体
-/
def check_fab2807a45f4_18 : Rule := ⟨"可持续发展影响评价的具体工作", "农业资源区划行政主管部门", .organize, "组织实施", false, false⟩
theorem rule_fab2807a45f4_18 (e : Evidence) :
    review check_fab2807a45f4_18 e = .missing ↔ gap check_fab2807a45f4_18 e :=
  gap_iff check_fab2807a45f4_18 e
example : tests check_fab2807a45f4_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第十九条（节选）　具体实施范围和办法由省人民政府另行规定。
制定编制主体
-/
def check_fab2807a45f4_19 : Rule := ⟨"具体实施范围和办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_fab2807a45f4_19 (e : Evidence) :
    review check_fab2807a45f4_19 e = .missing ↔ gap check_fab2807a45f4_19 e :=
  gap_iff check_fab2807a45f4_19 e
example : tests check_fab2807a45f4_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第十九条（节选）　具体认定办法由省农业农村主管部门制定。
制定编制主体
-/
def check_84f422e01734_19 : Rule := ⟨"具体认定办法", "省农业农村主管部门", .prepare, "制定", false, false⟩
theorem rule_84f422e01734_19 (e : Evidence) :
    review check_84f422e01734_19 e = .missing ↔ gap check_84f422e01734_19 e :=
  gap_iff check_84f422e01734_19 e
example : tests check_84f422e01734_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第八条（节选）　中直、省直用人单位的劳动监察，由省劳动保障行政部门负责管辖。
办理管理主体
-/
def check_507fe8d4dca0_8 : Rule := ⟨"中直、省直用人单位的劳动监察，", "省劳动保障行政部门", .administer, "负责管辖", false, false⟩
theorem rule_507fe8d4dca0_8 (e : Evidence) :
    review check_507fe8d4dca0_8 e = .missing ↔ gap check_507fe8d4dca0_8 e :=
  gap_iff check_507fe8d4dca0_8 e
example : tests check_507fe8d4dca0_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第九条（节选）　选区设立选举工作小组，由选举委员会确定五至七人组成，
决定审批主体
-/
def check_d2e74a1f21c2_9 : Rule := ⟨"选区设立选举工作小组，", "选举委员会", .decide, "确定五至七人组成", false, false⟩
theorem rule_d2e74a1f21c2_9 (e : Evidence) :
    review check_d2e74a1f21c2_9 e = .missing ↔ gap check_d2e74a1f21c2_9 e :=
  gap_iff check_d2e74a1f21c2_9 e
example : tests check_d2e74a1f21c2_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十二条（节选）　从规定的选举日起，可在一至三日选举完毕，具体安排由选举委员会决定。
决定审批主体
-/
def check_d2e74a1f21c2_32 : Rule := ⟨"从规定的选举日起，可在一至三日选举完毕，具体安排", "选举委员会", .decide, "决定", false, false⟩
theorem rule_d2e74a1f21c2_32 (e : Evidence) :
    review check_d2e74a1f21c2_32 e = .missing ↔ gap check_d2e74a1f21c2_32 e :=
  gap_iff check_d2e74a1f21c2_32 e
example : tests check_d2e74a1f21c2_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
原文节选
第八条（节选）　大连海事法院院长在依照法定程序产生后，进行宪法宣誓，宣誓仪式由大连市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_9c526e742e3f_8 : Rule := ⟨"大连海事法院院长在依照法定程序产生后，进行宪法宣誓，宣誓仪式", "大连市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_9c526e742e3f_8 (e : Evidence) :
    review check_9c526e742e3f_8 e = .missing ↔ gap check_9c526e742e3f_8 e :=
  gap_iff check_9c526e742e3f_8 e
example : tests check_9c526e742e3f_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十条（节选）　城市市区内的命名、更名，由区人民政府提出申请，
制定编制主体
-/
def check_30a7c90e68c7_10 : Rule := ⟨"城市市区内的命名、更名，", "区人民政府", .prepare, "提出申请", false, false⟩
theorem rule_30a7c90e68c7_10 (e : Evidence) :
    review check_30a7c90e68c7_10 e = .missing ↔ gap check_30a7c90e68c7_10 e :=
  gap_iff check_30a7c90e68c7_10 e
example : tests check_30a7c90e68c7_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十五条（节选）　地名档案由县以上民政部门统一管理。
办理管理主体
-/
def check_30a7c90e68c7_25 : Rule := ⟨"地名档案", "县以上民政部门", .administer, "统一管理", false, false⟩
theorem rule_30a7c90e68c7_25 (e : Evidence) :
    review check_30a7c90e68c7_25 e = .missing ↔ gap check_30a7c90e68c7_25 e :=
  gap_iff check_30a7c90e68c7_25 e
example : tests check_30a7c90e68c7_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第十三条（节选）　因人为活动引发的地质灾害，由责任单位承担治理责任。
办理管理主体
-/
def check_cf5fb2bd5728_13 : Rule := ⟨"因人为活动引发的地质灾害，", "责任单位", .administer, "承担治理责任", false, false⟩
theorem rule_cf5fb2bd5728_13 (e : Evidence) :
    review check_cf5fb2bd5728_13 e = .missing ↔ gap check_cf5fb2bd5728_13 e :=
  gap_iff check_cf5fb2bd5728_13 e
example : tests check_cf5fb2bd5728_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文节选
第九条（节选）　对列入指导目录的证明事项，由省民政部门组织有关部门制定基层群众性自治组织出具证明的具体式样、办理程序。
组织实施主体
-/
def check_f2ac13c1d25c_9 : Rule := ⟨"对列入指导目录的证明事项，", "省民政部门", .organize, "组织有关部门制定基层群众性自治组织出具证明的具体式样、办理程序", false, false⟩
theorem rule_f2ac13c1d25c_9 (e : Evidence) :
    review check_f2ac13c1d25c_9 e = .missing ↔ gap check_f2ac13c1d25c_9 e :=
  gap_iff check_f2ac13c1d25c_9 e
example : tests check_f2ac13c1d25c_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十条（节选）　封闭受水地区相关取水工程的总体方案由省水行政主管部门拟定，
制定编制主体
-/
def check_f03923fd2e64_10 : Rule := ⟨"封闭受水地区相关取水工程的总体方案", "省水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_f03923fd2e64_10 (e : Evidence) :
    review check_f03923fd2e64_10 e = .missing ↔ gap check_f03923fd2e64_10 e :=
  gap_iff check_f03923fd2e64_10 e
example : tests check_f03923fd2e64_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十一条（节选）　具体办法由省财政部门商省水行政主管部门制定。
制定编制主体
-/
def check_f03923fd2e64_11 : Rule := ⟨"具体办法", "省财政部门商省水行政主管部门", .prepare, "制定", false, false⟩
theorem rule_f03923fd2e64_11 (e : Evidence) :
    review check_f03923fd2e64_11 e = .missing ↔ gap check_f03923fd2e64_11 e :=
  gap_iff check_f03923fd2e64_11 e
example : tests check_f03923fd2e64_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第二十五条（节选）　其他区域的大伙房水库输水工程由产权单位负责维护。
办理管理主体
-/
def check_f03923fd2e64_25 : Rule := ⟨"其他区域的大伙房水库输水工程", "产权单位", .administer, "负责维护", false, false⟩
theorem rule_f03923fd2e64_25 (e : Evidence) :
    review check_f03923fd2e64_25 e = .missing ↔ gap check_f03923fd2e64_25 e :=
  gap_iff check_f03923fd2e64_25 e
example : tests check_f03923fd2e64_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第二十九条（节选）　补偿资金来源和具体补偿标准及办法，由省人民政府另行制定，
制定编制主体
-/
def check_f03923fd2e64_29 : Rule := ⟨"补偿资金来源和具体补偿标准及办法，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_f03923fd2e64_29 (e : Evidence) :
    review check_f03923fd2e64_29 e = .missing ↔ gap check_f03923fd2e64_29 e :=
  gap_iff check_f03923fd2e64_29 e
example : tests check_f03923fd2e64_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第六条（节选）　一级保护区和二级保护区及准保护区的具体范围由省人民政府批准划定并向社会公告。
决定审批主体
-/
def check_0d76753d5ac8_6 : Rule := ⟨"一级保护区和二级保护区及准保护区的具体范围", "省人民政府", .decide, "批准划定并向社会公告", false, false⟩
theorem rule_0d76753d5ac8_6 (e : Evidence) :
    review check_0d76753d5ac8_6 e = .missing ↔ gap check_0d76753d5ac8_6 e :=
  gap_iff check_0d76753d5ac8_6 e
example : tests check_0d76753d5ac8_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第十六条（节选）　水源生态保护补偿的具体办法由省人民政府制定。
制定编制主体
-/
def check_0d76753d5ac8_16 : Rule := ⟨"水源生态保护补偿的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_0d76753d5ac8_16 (e : Evidence) :
    review check_0d76753d5ac8_16 e = .missing ↔ gap check_0d76753d5ac8_16 e :=
  gap_iff check_0d76753d5ac8_16 e
example : tests check_0d76753d5ac8_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第六条（节选）　省人民政府对市、县大气环境质量改善目标、大气污染防治重点任务完成情况实施考核，考核办法由省人民政府制定，
制定编制主体
-/
def check_c35d5f74b45e_6 : Rule := ⟨"省人民政府对市、县大气环境质量改善目标、大气污染防治重点任务完成情况实施考核，考核办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_c35d5f74b45e_6 (e : Evidence) :
    review check_c35d5f74b45e_6 e = .missing ↔ gap check_c35d5f74b45e_6 e :=
  gap_iff check_c35d5f74b45e_6 e
example : tests check_c35d5f74b45e_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第十三条（节选）　失业保险基金收支的预算、决算，由统筹地区失业保险经办机构编制，
制定编制主体
-/
def check_3aadb7c6210c_13 : Rule := ⟨"失业保险基金收支的预算、决算，", "统筹地区失业保险经办机构", .prepare, "编制", false, false⟩
theorem rule_3aadb7c6210c_13 (e : Evidence) :
    review check_3aadb7c6210c_13 e = .missing ↔ gap check_3aadb7c6210c_13 e :=
  gap_iff check_3aadb7c6210c_13 e
example : tests check_3aadb7c6210c_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二十一条（节选）　具体提取比例由省人民政府另行规定。
制定编制主体
-/
def check_3aadb7c6210c_21 : Rule := ⟨"具体提取比例", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_3aadb7c6210c_21 (e : Evidence) :
    review check_3aadb7c6210c_21 e = .missing ↔ gap check_3aadb7c6210c_21 e :=
  gap_iff check_3aadb7c6210c_21 e
example : tests check_3aadb7c6210c_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二十六条（节选）　失业人员领取失业保险金期满仍未就业的，其档案及相关的材料由户口所在地的劳动和社会保障行政部门所属的就业服务机构负责管理。
办理管理主体
-/
def check_3aadb7c6210c_26 : Rule := ⟨"失业人员领取失业保险金期满仍未就业的，其档案及相关的材料", "户口所在地的劳动和社会保障行政部门所属的就业服务机构", .administer, "负责管理", false, false⟩
theorem rule_3aadb7c6210c_26 (e : Evidence) :
    review check_3aadb7c6210c_26 e = .missing ↔ gap check_3aadb7c6210c_26 e :=
  gap_iff check_3aadb7c6210c_26 e
example : tests check_3aadb7c6210c_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十四条（节选）　具体办法由省人民政府规定。
制定编制主体
-/
def check_41c39ffe8a20_14 : Rule := ⟨"具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_41c39ffe8a20_14 (e : Evidence) :
    review check_41c39ffe8a20_14 e = .missing ↔ gap check_41c39ffe8a20_14 e :=
  gap_iff check_41c39ffe8a20_14 e
example : tests check_41c39ffe8a20_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第二十五条（节选）　对转化科技成果有突出贡献的科技工作者的具体奖励办法以及从省外、国外引进科技人才和科技成果的待遇，由省人民政府制定。
制定编制主体
-/
def check_41c39ffe8a20_25 : Rule := ⟨"对转化科技成果有突出贡献的科技工作者的具体奖励办法以及从省外、国外引进科技人才和科技成果的待遇，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_41c39ffe8a20_25 (e : Evidence) :
    review check_41c39ffe8a20_25 e = .missing ↔ gap check_41c39ffe8a20_25 e :=
  gap_iff check_41c39ffe8a20_25 e
example : tests check_41c39ffe8a20_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第三十二条（节选）　本办法应用中的具体问题，由省人民政府负责解释。
办理管理主体
-/
def check_32defba479e6_32 : Rule := ⟨"本办法应用中的具体问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_32defba479e6_32 (e : Evidence) :
    review check_32defba479e6_32 e = .missing ↔ gap check_32defba479e6_32 e :=
  gap_iff check_32defba479e6_32 e
example : tests check_32defba479e6_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十一条（节选）　常务委员会年度监督工作计划，由常务委员会办事机构印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院，
公告发布主体
-/
def check_2f9819b82902_11 : Rule := ⟨"常务委员会年度监督工作计划，", "常务委员会办事机构", .publish, "印发常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院", false, false⟩
theorem rule_2f9819b82902_11 (e : Evidence) :
    review check_2f9819b82902_11 e = .missing ↔ gap check_2f9819b82902_11 e :=
  gap_iff check_2f9819b82902_11 e
example : tests check_2f9819b82902_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六十五条（节选）　人民政府、监察委员会、人民法院和人民检察院依法向本级人民代表大会常务委员会提出的撤职案，由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_2f9819b82902_65 : Rule := ⟨"人民政府、监察委员会、人民法院和人民检察院依法向本级人民代表大会常务委员会提出的撤职案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_2f9819b82902_65 (e : Evidence) :
    review check_2f9819b82902_65 e = .missing ↔ gap check_2f9819b82902_65 e :=
  gap_iff check_2f9819b82902_65 e
example : tests check_2f9819b82902_65 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第十一条（节选）　普通话水平测试等级证书由省人民政府语言文字工作主管部门颁发。
办理管理主体
-/
def check_0473f72108c5_11 : Rule := ⟨"普通话水平测试等级证书", "省人民政府语言文字工作主管部门", .administer, "颁发", false, false⟩
theorem rule_0473f72108c5_11 (e : Evidence) :
    review check_0473f72108c5_11 e = .missing ↔ gap check_0473f72108c5_11 e :=
  gap_iff check_0473f72108c5_11 e
example : tests check_0473f72108c5_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第六条（节选）　省域城镇体系规划，由省人民政府组织编制，
组织实施主体
-/
def check_13dc0411ae5a_6 : Rule := ⟨"省域城镇体系规划，", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_13dc0411ae5a_6 (e : Evidence) :
    review check_13dc0411ae5a_6 e = .missing ↔ gap check_13dc0411ae5a_6 e :=
  gap_iff check_13dc0411ae5a_6 e
example : tests check_13dc0411ae5a_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二十八条（节选）　跨行政区域的建设项目，由共同上一级城乡规划主管部门核发选址意见书。
办理管理主体
-/
def check_13dc0411ae5a_28 : Rule := ⟨"跨行政区域的建设项目，", "共同上一级城乡规划主管部门", .administer, "核发选址意见书", false, false⟩
theorem rule_13dc0411ae5a_28 (e : Evidence) :
    review check_13dc0411ae5a_28 e = .missing ↔ gap check_13dc0411ae5a_28 e :=
  gap_iff check_13dc0411ae5a_28 e
example : tests check_13dc0411ae5a_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十六条（节选）　具体办法由省人民政府另行制定。
制定编制主体
-/
def check_13dc0411ae5a_46 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_13dc0411ae5a_46 (e : Evidence) :
    review check_13dc0411ae5a_46 e = .missing ↔ gap check_13dc0411ae5a_46 e :=
  gap_iff check_13dc0411ae5a_46 e
example : tests check_13dc0411ae5a_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二十条（节选）　居民委员会的办公用房，由当地人民政府统筹解决。
组织实施主体
-/
def check_db8fea1af39f_20 : Rule := ⟨"居民委员会的办公用房，", "当地人民政府", .organize, "统筹解决", false, false⟩
theorem rule_db8fea1af39f_20 (e : Evidence) :
    review check_db8fea1af39f_20 e = .missing ↔ gap check_db8fea1af39f_20 e :=
  gap_iff check_db8fea1af39f_20 e
example : tests check_db8fea1af39f_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二十五条（节选）　归侨、侨眷为国家和本地区的经济建设、社会发展和技术创新引进资金、引进智力做出突出贡献的，由当地人民政府给予奖励。
办理管理主体
-/
def check_81124c499603_25 : Rule := ⟨"归侨、侨眷为国家和本地区的经济建设、社会发展和技术创新引进资金、引进智力做出突出贡献的，", "当地人民政府", .administer, "给予奖励", false, false⟩
theorem rule_81124c499603_25 (e : Evidence) :
    review check_81124c499603_25 e = .missing ↔ gap check_81124c499603_25 e :=
  gap_iff check_81124c499603_25 e
example : tests check_81124c499603_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十五条（节选）　培训的具体要求由省教育行政部门确定。
决定审批主体
-/
def check_1f943f699e04_15 : Rule := ⟨"培训的具体要求", "省教育行政部门", .decide, "确定", false, false⟩
theorem rule_1f943f699e04_15 (e : Evidence) :
    review check_1f943f699e04_15 e = .missing ↔ gap check_1f943f699e04_15 e :=
  gap_iff check_1f943f699e04_15 e
example : tests check_1f943f699e04_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十七条（节选）　具体实施办法由市、县人民政府制定。
制定编制主体
-/
def check_1f943f699e04_27 : Rule := ⟨"具体实施办法", "市、县人民政府", .prepare, "制定", false, false⟩
theorem rule_1f943f699e04_27 (e : Evidence) :
    review check_1f943f699e04_27 e = .missing ↔ gap check_1f943f699e04_27 e :=
  gap_iff check_1f943f699e04_27 e
example : tests check_1f943f699e04_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第二十一条（节选）　本办法由各级人民政府组织实施，
组织实施主体
-/
def check_c28e43681fd5_21 : Rule := ⟨"本办法", "各级人民政府", .organize, "组织实施", false, false⟩
theorem rule_c28e43681fd5_21 (e : Evidence) :
    review check_c28e43681fd5_21 e = .missing ↔ gap check_c28e43681fd5_21 e :=
  gap_iff check_c28e43681fd5_21 e
example : tests check_c28e43681fd5_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第十五条（节选）　重大气象灾害及突发气象灾害，由当地县级以上人民政府组织本级气象主管机构确认，
组织实施主体
-/
def check_65e28550e7d9_15 : Rule := ⟨"重大气象灾害及突发气象灾害，", "当地县级以上人民政府", .organize, "组织本级气象主管机构确认", false, false⟩
theorem rule_65e28550e7d9_15 (e : Evidence) :
    review check_65e28550e7d9_15 e = .missing ↔ gap check_65e28550e7d9_15 e :=
  gap_iff check_65e28550e7d9_15 e
example : tests check_65e28550e7d9_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第十七条（节选）　水工程及设施的管理和保护范围划定后，由工程及设施的权属单位管理，
办理管理主体
-/
def check_4f3523a4c652_17 : Rule := ⟨"水工程及设施的管理和保护范围划定后，", "工程及设施的权属单位", .administer, "管理", false, false⟩
theorem rule_4f3523a4c652_17 (e : Evidence) :
    review check_4f3523a4c652_17 e = .missing ↔ gap check_4f3523a4c652_17 e :=
  gap_iff check_4f3523a4c652_17 e
example : tests check_4f3523a4c652_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十九条（节选）　省管江河防御洪水方案，由省防汛抗旱指挥机构制定，
制定编制主体
-/
def check_4f3523a4c652_29 : Rule := ⟨"省管江河防御洪水方案，", "省防汛抗旱指挥机构", .prepare, "制定", false, false⟩
theorem rule_4f3523a4c652_29 (e : Evidence) :
    review check_4f3523a4c652_29 e = .missing ↔ gap check_4f3523a4c652_29 e :=
  gap_iff check_4f3523a4c652_29 e
example : tests check_4f3523a4c652_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五十八条（节选）　本办法应用中的具体问题由省劳动行政主管部门负责解释。
办理管理主体
-/
def check_8b7aaf407bf8_58 : Rule := ⟨"本办法应用中的具体问题", "省劳动行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_8b7aaf407bf8_58 (e : Evidence) :
    review check_8b7aaf407bf8_58 e = .missing ↔ gap check_8b7aaf407bf8_58 e :=
  gap_iff check_8b7aaf407bf8_58 e
example : tests check_8b7aaf407bf8_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第五十五条（节选）　本办法应用中的具体问题，由省科学技术行政部门负责解释。
办理管理主体
-/
def check_6624395082bc_55 : Rule := ⟨"本办法应用中的具体问题，", "省科学技术行政部门", .administer, "负责解释", false, false⟩
theorem rule_6624395082bc_55 (e : Evidence) :
    review check_6624395082bc_55 e = .missing ↔ gap check_6624395082bc_55 e :=
  gap_iff check_6624395082bc_55 e
example : tests check_6624395082bc_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第六条（节选）　省重点保护的野生动物名录及其调整，由省野生动物主管部门制定，
制定编制主体
-/
def check_031e4642103b_6 : Rule := ⟨"省重点保护的野生动物名录及其调整，", "省野生动物主管部门", .prepare, "制定", false, false⟩
theorem rule_031e4642103b_6 (e : Evidence) :
    review check_031e4642103b_6 e = .missing ↔ gap check_031e4642103b_6 e :=
  gap_iff check_031e4642103b_6 e
example : tests check_031e4642103b_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第十二条（节选）　补偿办法由省人民政府另行制定。
制定编制主体
-/
def check_031e4642103b_12 : Rule := ⟨"补偿办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_031e4642103b_12 (e : Evidence) :
    review check_031e4642103b_12 e = .missing ↔ gap check_031e4642103b_12 e :=
  gap_iff check_031e4642103b_12 e
example : tests check_031e4642103b_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第二十八条（节选）　跨县江河的防御洪水方案，由江河所在地的县防汛指挥机构拟定，
制定编制主体
-/
def check_74cae7631d21_28 : Rule := ⟨"跨县江河的防御洪水方案，", "江河所在地的县防汛指挥机构", .prepare, "拟定", false, false⟩
theorem rule_74cae7631d21_28 (e : Evidence) :
    review check_74cae7631d21_28 e = .missing ↔ gap check_74cae7631d21_28 e :=
  gap_iff check_74cae7631d21_28 e
example : tests check_74cae7631d21_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第三十二条（节选）　逾期不清除的，由防汛指挥机构组织强行清除，
组织实施主体
-/
def check_74cae7631d21_32 : Rule := ⟨"逾期不清除的，", "防汛指挥机构", .organize, "组织强行清除", false, false⟩
theorem rule_74cae7631d21_32 (e : Evidence) :
    review check_74cae7631d21_32 e = .missing ↔ gap check_74cae7631d21_32 e :=
  gap_iff check_74cae7631d21_32 e
example : tests check_74cae7631d21_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第四十三条（节选）　本办法规定的行政处罚和行政措施，由县以上水行政主管部门实施；
组织实施主体
-/
def check_74cae7631d21_43 : Rule := ⟨"本办法规定的行政处罚和行政措施，", "县以上水行政主管部门", .organize, "实施", false, false⟩
theorem rule_74cae7631d21_43 (e : Evidence) :
    review check_74cae7631d21_43 e = .missing ↔ gap check_74cae7631d21_43 e :=
  gap_iff check_74cae7631d21_43 e
example : tests check_74cae7631d21_43 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第九条（节选）　新增巡游车经营权全部实行无偿、有限期使用制度，具体使用期限由市、县人民政府确定。
决定审批主体
-/
def check_88b55be550a7_9 : Rule := ⟨"新增巡游车经营权全部实行无偿、有限期使用制度，具体使用期限", "市、县人民政府", .decide, "确定", false, false⟩
theorem rule_88b55be550a7_9 (e : Evidence) :
    review check_88b55be550a7_9 e = .missing ↔ gap check_88b55be550a7_9 e :=
  gap_iff check_88b55be550a7_9 e
example : tests check_88b55be550a7_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第五条（节选）　有偿使用办法，由省人民政府另行制定。
制定编制主体
-/
def check_af4bfef039e4_5 : Rule := ⟨"有偿使用办法，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_af4bfef039e4_5 (e : Evidence) :
    review check_af4bfef039e4_5 e = .missing ↔ gap check_af4bfef039e4_5 e :=
  gap_iff check_af4bfef039e4_5 e
example : tests check_af4bfef039e4_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十三条（节选）　标签的规格、式样、材质由省林业行政主管部门规定。
制定编制主体
-/
def check_ad0f5e45c51b_23 : Rule := ⟨"标签的规格、式样、材质", "省林业行政主管部门", .prepare, "规定", false, false⟩
theorem rule_ad0f5e45c51b_23 (e : Evidence) :
    review check_ad0f5e45c51b_23 e = .missing ↔ gap check_ad0f5e45c51b_23 e :=
  gap_iff check_ad0f5e45c51b_23 e
example : tests check_ad0f5e45c51b_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第七条（节选）　非学历高等教育民办学校的设置标准由省教育行政部门制定。
制定编制主体
-/
def check_91b213a26f54_7 : Rule := ⟨"非学历高等教育民办学校的设置标准", "省教育行政部门", .prepare, "制定", false, false⟩
theorem rule_91b213a26f54_7 (e : Evidence) :
    review check_91b213a26f54_7 e = .missing ↔ gap check_91b213a26f54_7 e :=
  gap_iff check_91b213a26f54_7 e
example : tests check_91b213a26f54_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二十四条（节选）　建立和健全民办学校的风险防范机制，具体办法由省人民政府制定。
制定编制主体
-/
def check_91b213a26f54_24 : Rule := ⟨"建立和健全民办学校的风险防范机制，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_91b213a26f54_24 (e : Evidence) :
    review check_91b213a26f54_24 e = .missing ↔ gap check_91b213a26f54_24 e :=
  gap_iff check_91b213a26f54_24 e
example : tests check_91b213a26f54_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十条（节选）　不能达成一致的，由有管辖权的人民政府决定。
决定审批主体
-/
def check_9e757a629462_20 : Rule := ⟨"不能达成一致的，", "有管辖权的人民政府", .decide, "决定", false, false⟩
theorem rule_9e757a629462_20 (e : Evidence) :
    review check_9e757a629462_20 e = .missing ↔ gap check_9e757a629462_20 e :=
  gap_iff check_9e757a629462_20 e
example : tests check_9e757a629462_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十一条（节选）　对国家和省投资建设的水土流失重点治理工程，由省财政安排水土保持监测费用。
办理管理主体
-/
def check_f7223c0aa50d_31 : Rule := ⟨"对国家和省投资建设的水土流失重点治理工程，", "省财政", .administer, "安排水土保持监测费用", false, false⟩
theorem rule_f7223c0aa50d_31 (e : Evidence) :
    review check_f7223c0aa50d_31 e = .missing ↔ gap check_f7223c0aa50d_31 e :=
  gap_iff check_f7223c0aa50d_31 e
example : tests check_f7223c0aa50d_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十三条（节选）　生产建设活动造成水土流失危害和水土保持功能恢复状况的鉴定，由有关机构承担。
办理管理主体
-/
def check_f7223c0aa50d_33 : Rule := ⟨"生产建设活动造成水土流失危害和水土保持功能恢复状况的鉴定，", "有关机构", .administer, "承担", false, false⟩
theorem rule_f7223c0aa50d_33 (e : Evidence) :
    review check_f7223c0aa50d_33 e = .missing ↔ gap check_f7223c0aa50d_33 e :=
  gap_iff check_f7223c0aa50d_33 e
example : tests check_f7223c0aa50d_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十九条（节选）　在林区采伐林木不依法采取防止水土流失措施的，由县以上林业草原主管部门、水行政主管部门责令限期改正，
责令改正主体
-/
def check_f7223c0aa50d_39 : Rule := ⟨"在林区采伐林木不依法采取防止水土流失措施的，", "县以上林业草原主管部门、水行政主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_f7223c0aa50d_39 (e : Evidence) :
    review check_f7223c0aa50d_39 e = .missing ↔ gap check_f7223c0aa50d_39 e :=
  gap_iff check_f7223c0aa50d_39 e
example : tests check_f7223c0aa50d_39 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第十三条（节选）　承担水文情报预报的水文测站,由防汛抗旱指挥机构确定。
决定审批主体
-/
def check_5448d1d67fce_13 : Rule := ⟨"承担水文情报预报的水文测站,", "防汛抗旱指挥机构", .decide, "确定", false, false⟩
theorem rule_5448d1d67fce_13 (e : Evidence) :
    review check_5448d1d67fce_13 e = .missing ↔ gap check_5448d1d67fce_13 e :=
  gap_iff check_5448d1d67fce_13 e
example : tests check_5448d1d67fce_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第十七条（节选）　水资源调查评价成果由省水行政主管部门组织有关部门和专家审定。
组织实施主体
-/
def check_5448d1d67fce_17 : Rule := ⟨"水资源调查评价成果", "省水行政主管部门", .organize, "组织有关部门和专家审定", false, false⟩
theorem rule_5448d1d67fce_17 (e : Evidence) :
    review check_5448d1d67fce_17 e = .missing ↔ gap check_5448d1d67fce_17 e :=
  gap_iff check_5448d1d67fce_17 e
example : tests check_5448d1d67fce_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第九条（节选）　河道的具体管理范围，由省、市、县人民政府负责划定，
办理管理主体
-/
def check_5f86fcfe0080_9 : Rule := ⟨"河道的具体管理范围，", "省、市、县人民政府", .administer, "负责划定", false, false⟩
theorem rule_5f86fcfe0080_9 (e : Evidence) :
    review check_5f86fcfe0080_9 e = .missing ↔ gap check_5f86fcfe0080_9 e :=
  gap_iff check_5f86fcfe0080_9 e
example : tests check_5f86fcfe0080_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第八条（节选）　乡、村河长名单由县河长制办公室公布。
公告发布主体
-/
def check_a4039624d036_8 : Rule := ⟨"乡、村河长名单", "县河长制办公室", .publish, "公布", false, false⟩
theorem rule_a4039624d036_8 (e : Evidence) :
    review check_a4039624d036_8 e = .missing ↔ gap check_a4039624d036_8 e :=
  gap_iff check_a4039624d036_8 e
example : tests check_a4039624d036_8 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第二十七条（节选）　法律援助机构规范化服务标准，由省司法行政部门制定。
制定编制主体
-/
def check_0d78b7c20544_27 : Rule := ⟨"法律援助机构规范化服务标准，", "省司法行政部门", .prepare, "制定", false, false⟩
theorem rule_0d78b7c20544_27 (e : Evidence) :
    review check_0d78b7c20544_27 e = .missing ↔ gap check_0d78b7c20544_27 e :=
  gap_iff check_0d78b7c20544_27 e
example : tests check_0d78b7c20544_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十二条（节选）　单位专职消防队所需经费由受益单位承担。
办理管理主体
-/
def check_7de84bb45287_42 : Rule := ⟨"单位专职消防队所需经费", "受益单位", .administer, "承担", false, false⟩
theorem rule_7de84bb45287_42 (e : Evidence) :
    review check_7de84bb45287_42 e = .missing ↔ gap check_7de84bb45287_42 e :=
  gap_iff check_7de84bb45287_42 e
example : tests check_7de84bb45287_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十四条（节选）　单位负责人以及原料采购、制作（烹饪）、保管、销售等主要岗位的人员由市、县民族事务行政主管部门组织培训；
组织实施主体
-/
def check_1fad915e71b0_14 : Rule := ⟨"单位负责人以及原料采购、制作（烹饪）、保管、销售等主要岗位的人员", "市、县民族事务行政主管部门", .organize, "组织培训", false, false⟩
theorem rule_1fad915e71b0_14 (e : Evidence) :
    review check_1fad915e71b0_14 e = .missing ↔ gap check_1fad915e71b0_14 e :=
  gap_iff check_1fad915e71b0_14 e
example : tests check_1fad915e71b0_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十九条（节选）　渔业船舶之间发生的交通事故，渔港水域内发生的交通事故、污染事故，由渔港监督机构负责调解或调查处理。
办理管理主体
-/
def check_6749f98a0a72_19 : Rule := ⟨"渔业船舶之间发生的交通事故，渔港水域内发生的交通事故、污染事故，", "渔港监督机构", .administer, "负责调解或调查处理", false, false⟩
theorem rule_6749f98a0a72_19 (e : Evidence) :
    review check_6749f98a0a72_19 e = .missing ↔ gap check_6749f98a0a72_19 e :=
  gap_iff check_6749f98a0a72_19 e
example : tests check_6749f98a0a72_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第二十条（节选）　首次业主大会会议筹备经费根据物业管理区域规模、业主人数和建筑面积等因素确定，由建设单位承担；
办理管理主体
-/
def check_c717c743a0b1_20 : Rule := ⟨"首次业主大会会议筹备经费根据物业管理区域规模、业主人数和建筑面积等因素确定，", "建设单位", .administer, "承担", false, false⟩
theorem rule_c717c743a0b1_20 (e : Evidence) :
    review check_c717c743a0b1_20 e = .missing ↔ gap check_c717c743a0b1_20 e :=
  gap_iff check_c717c743a0b1_20 e
example : tests check_c717c743a0b1_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第九条（节选）　符合条件的由省自然资源主管部门核发勘查资格证书。
办理管理主体
-/
def check_4d35f96b8c0c_9 : Rule := ⟨"符合条件的", "省自然资源主管部门", .administer, "核发勘查资格证书", false, false⟩
theorem rule_4d35f96b8c0c_9 (e : Evidence) :
    review check_4d35f96b8c0c_9 e = .missing ↔ gap check_4d35f96b8c0c_9 e :=
  gap_iff check_4d35f96b8c0c_9 e
example : tests check_4d35f96b8c0c_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第四十二条（节选）　不按照规定进行地质测量，由县以上自然资源主管部门责令限期改正，
责令改正主体
-/
def check_4d35f96b8c0c_42 : Rule := ⟨"不按照规定进行地质测量，", "县以上自然资源主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_4d35f96b8c0c_42 (e : Evidence) :
    review check_4d35f96b8c0c_42 e = .missing ↔ gap check_4d35f96b8c0c_42 e :=
  gap_iff check_4d35f96b8c0c_42 e
example : tests check_4d35f96b8c0c_42 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第三十一条（节选）　矿山地质环境治理恢复责任人无法确认的，由矿山所在地的市、县自然资源主管部门使用经市、县人民政府批准设立的政府专项资金进行治理恢复。
决定审批主体
-/
def check_df5549b40c7b_31 : Rule := ⟨"矿山地质环境治理恢复责任人无法确认的，", "矿山所在地的市、县自然资源主管部门使用经市、县人民政府", .decide, "批准设立的政府专项资金进行治理恢复", false, false⟩
theorem rule_df5549b40c7b_31 (e : Evidence) :
    review check_df5549b40c7b_31 e = .missing ↔ gap check_df5549b40c7b_31 e :=
  gap_iff check_df5549b40c7b_31 e
example : tests check_df5549b40c7b_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十一条（节选）　具体奖励办法，由省人民政府制定。
制定编制主体
-/
def check_7cb127f765c1_41 : Rule := ⟨"具体奖励办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_7cb127f765c1_41 (e : Evidence) :
    review check_7cb127f765c1_41 e = .missing ↔ gap check_7cb127f765c1_41 e :=
  gap_iff check_7cb127f765c1_41 e
example : tests check_7cb127f765c1_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第二十三条（节选）　对超限额用能（用电）的，征收超标准耗能加价费，具体办法由省人民政府制定。
制定编制主体
-/
def check_bed2fa4b6c06_23 : Rule := ⟨"对超限额用能（用电）的，征收超标准耗能加价费，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_bed2fa4b6c06_23 (e : Evidence) :
    review check_bed2fa4b6c06_23 e = .missing ↔ gap check_bed2fa4b6c06_23 e :=
  gap_iff check_bed2fa4b6c06_23 e
example : tests check_bed2fa4b6c06_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第二十一条（节选）　补选的县级以上的地方各级人民代表大会的代表资格，由各该级人民代表大会常务委员会代表资格审查委员会审查，
决定审批主体
-/
def check_9fd599223f74_21 : Rule := ⟨"补选的县级以上的地方各级人民代表大会的代表资格，", "各该级人民代表大会常务委员会代表资格审查委员会", .decide, "审查", false, false⟩
theorem rule_9fd599223f74_21 (e : Evidence) :
    review check_9fd599223f74_21 e = .missing ↔ gap check_9fd599223f74_21 e :=
  gap_iff check_9fd599223f74_21 e
example : tests check_9fd599223f74_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第三十三条（节选）　实行建筑领域职工工资支付保证金制度，工资保证金管理、使用的具体办法由省人民政府规定。
制定编制主体
-/
def check_8c9a21e0286c_33 : Rule := ⟨"实行建筑领域职工工资支付保证金制度，工资保证金管理、使用的具体办法", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_8c9a21e0286c_33 (e : Evidence) :
    review check_8c9a21e0286c_33 e = .missing ↔ gap check_8c9a21e0286c_33 e :=
  gap_iff check_8c9a21e0286c_33 e
example : tests check_8c9a21e0286c_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第十四条（节选）　具体管理办法由市人民政府制定。
制定编制主体
-/
def check_cb89febb3c18_14 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_cb89febb3c18_14 (e : Evidence) :
    review check_cb89febb3c18_14 e = .missing ↔ gap check_cb89febb3c18_14 e :=
  gap_iff check_cb89febb3c18_14 e
example : tests check_cb89febb3c18_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第九条（节选）　行政执法部门的行政执法主体资格由本级人民政府依法确认，
决定审批主体
-/
def check_3c0159d4cd24_9 : Rule := ⟨"行政执法部门的行政执法主体资格", "本级人民政府", .decide, "确认", true, false⟩
theorem rule_3c0159d4cd24_9 (e : Evidence) :
    review check_3c0159d4cd24_9 e = .missing ↔ gap check_3c0159d4cd24_9 e :=
  gap_iff check_3c0159d4cd24_9 e
example : tests check_3c0159d4cd24_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第十一条（节选）　封禁保护区和综合治理区由沙化土地所在地区的县人民政府公告并设立标志。
公告发布主体
-/
def check_d260a09f575a_11 : Rule := ⟨"封禁保护区和综合治理区", "沙化土地所在地区的县人民政府", .publish, "公告并设立标志", false, false⟩
theorem rule_d260a09f575a_11 (e : Evidence) :
    review check_d260a09f575a_11 e = .missing ↔ gap check_d260a09f575a_11 e :=
  gap_iff check_d260a09f575a_11 e
example : tests check_d260a09f575a_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十四条（节选）　风景名胜区的规划、建设和保护、管理，统由各级城乡建设部门负责。
办理管理主体
-/
def check_0fb4fa168b77_14 : Rule := ⟨"风景名胜区的规划、建设和保护、管理，统", "各级城乡建设部门", .administer, "负责", false, false⟩
theorem rule_0fb4fa168b77_14 (e : Evidence) :
    review check_0fb4fa168b77_14 e = .missing ↔ gap check_0fb4fa168b77_14 e :=
  gap_iff check_0fb4fa168b77_14 e
example : tests check_0fb4fa168b77_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
