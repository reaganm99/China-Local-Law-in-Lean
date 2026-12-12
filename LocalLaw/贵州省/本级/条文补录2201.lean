import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十七条（节选）　专利侵权纠纷由市、州以上人民政府专利管理部门处理；
办理管理主体
-/
def check_51601a62dbff_17 : Rule := ⟨"专利侵权纠纷", "市、州以上人民政府专利管理部门", .administer, "处理", false, false⟩
theorem rule_51601a62dbff_17 (e : Evidence) :
    review check_51601a62dbff_17 e = .missing ↔ gap check_51601a62dbff_17 e :=
  gap_iff check_51601a62dbff_17 e
example : tests check_51601a62dbff_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第三十三条（节选）　义务教育的教学工作由教育行政部门负责组织实施，
办理管理主体
-/
def check_a3325c4dc336_33 : Rule := ⟨"义务教育的教学工作", "教育行政部门", .administer, "负责组织实施", false, false⟩
theorem rule_a3325c4dc336_33 (e : Evidence) :
    review check_a3325c4dc336_33 e = .missing ↔ gap check_a3325c4dc336_33 e :=
  gap_iff check_a3325c4dc336_33 e
example : tests check_a3325c4dc336_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第三十条（节选）　乡、民族乡、镇人民代表大会代表因故出缺的，由乡、民族乡、镇人民代表大会主席团依法组织选民进行补选。
组织实施主体
-/
def check_4e7888ee4e7a_30 : Rule := ⟨"乡、民族乡、镇人民代表大会代表因故出缺的，", "乡、民族乡、镇人民代表大会主席团", .organize, "组织选民进行补选", true, false⟩
theorem rule_4e7888ee4e7a_30 (e : Evidence) :
    review check_4e7888ee4e7a_30 e = .missing ↔ gap check_4e7888ee4e7a_30 e :=
  gap_iff check_4e7888ee4e7a_30 e
example : tests check_4e7888ee4e7a_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十条（节选）　积极推行企业质量体系认证和产品质量认证制度，由省人民政府市场监督管理部门组织协调。
组织实施主体
-/
def check_aa7ebbb6ff91_10 : Rule := ⟨"积极推行企业质量体系认证和产品质量认证制度，", "省人民政府市场监督管理部门", .organize, "组织协调", false, false⟩
theorem rule_aa7ebbb6ff91_10 (e : Evidence) :
    review check_aa7ebbb6ff91_10 e = .missing ↔ gap check_aa7ebbb6ff91_10 e :=
  gap_iff check_aa7ebbb6ff91_10 e
example : tests check_aa7ebbb6ff91_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十七条（节选）　代表在闭会期间提出的建议由省人大选举任免联络委员会受理。
办理管理主体
-/
def check_50fde4d989b9_17 : Rule := ⟨"代表在闭会期间提出的建议", "省人大选举任免联络委员会", .administer, "受理", false, false⟩
theorem rule_50fde4d989b9_17 (e : Evidence) :
    review check_50fde4d989b9_17 e = .missing ↔ gap check_50fde4d989b9_17 e :=
  gap_iff check_50fde4d989b9_17 e
example : tests check_50fde4d989b9_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十二条（节选）　代表在闭会期间提出的建议,由省人大选举任免联络委员会负责交有关机关、组织研究办理。
办理管理主体
-/
def check_50fde4d989b9_22 : Rule := ⟨"代表在闭会期间提出的建议,", "省人大选举任免联络委员会", .administer, "负责交有关机关、组织研究办理", false, false⟩
theorem rule_50fde4d989b9_22 (e : Evidence) :
    review check_50fde4d989b9_22 e = .missing ↔ gap check_50fde4d989b9_22 e :=
  gap_iff check_50fde4d989b9_22 e
example : tests check_50fde4d989b9_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十一条（节选）　省人民政府、省人民代表大会各专门委员会提出的有关重大事项的议案，由主任会议决定提请省人大常委会会议审议；
决定审批主体
-/
def check_a4ac14d3c07d_11 : Rule := ⟨"省人民政府、省人民代表大会各专门委员会提出的有关重大事项的议案，", "主任会议", .decide, "决定提请省人大常委会会议审议", false, false⟩
theorem rule_a4ac14d3c07d_11 (e : Evidence) :
    review check_a4ac14d3c07d_11 e = .missing ↔ gap check_a4ac14d3c07d_11 e :=
  gap_iff check_a4ac14d3c07d_11 e
example : tests check_a4ac14d3c07d_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第八条（节选）　常务委员会会议议程草案由主任会议拟订，
制定编制主体
-/
def check_8e9648ee3ad4_8 : Rule := ⟨"常务委员会会议议程草案", "主任会议", .prepare, "拟订", false, false⟩
theorem rule_8e9648ee3ad4_8 (e : Evidence) :
    review check_8e9648ee3ad4_8 e = .missing ↔ gap check_8e9648ee3ad4_8 e :=
  gap_iff check_8e9648ee3ad4_8 e
example : tests check_8e9648ee3ad4_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十八条（节选）　省人民代表大会会议主席团交付有关专门委员会办理的议案，由有关专门委员会提出审议结果报告，
制定编制主体
-/
def check_8e9648ee3ad4_18 : Rule := ⟨"省人民代表大会会议主席团交付有关专门委员会办理的议案，", "有关专门委员会", .prepare, "提出审议结果报告", false, false⟩
theorem rule_8e9648ee3ad4_18 (e : Evidence) :
    review check_8e9648ee3ad4_18 e = .missing ↔ gap check_8e9648ee3ad4_18 e :=
  gap_iff check_8e9648ee3ad4_18 e
example : tests check_8e9648ee3ad4_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十九条（节选）　执行中的具体问题，由主任会议决定。
决定审批主体
-/
def check_8e9648ee3ad4_49 : Rule := ⟨"执行中的具体问题，", "主任会议", .decide, "决定", false, false⟩
theorem rule_8e9648ee3ad4_49 (e : Evidence) :
    review check_8e9648ee3ad4_49 e = .missing ↔ gap check_8e9648ee3ad4_49 e :=
  gap_iff check_8e9648ee3ad4_49 e
example : tests check_8e9648ee3ad4_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四条（节选）　会议召开的日期由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_98c09cfc92aa_4 : Rule := ⟨"会议召开的日期", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_98c09cfc92aa_4 (e : Evidence) :
    review check_98c09cfc92aa_4 e = .missing ↔ gap check_98c09cfc92aa_4 e :=
  gap_iff check_98c09cfc92aa_4 e
example : tests check_98c09cfc92aa_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第十条（节选）　每届省人民代表大会第一次会议举行前，由上届省人民代表大会常务委员会代表资格审查委员会审查本届省人民代表大会代表的选举是否符合法律规定，
决定审批主体
-/
def check_98c09cfc92aa_10 : Rule := ⟨"每届省人民代表大会第一次会议举行前，", "上届省人民代表大会常务委员会代表资格审查委员会", .decide, "审查本届省人民代表大会代表的选举是否符合法律规定", false, false⟩
theorem rule_98c09cfc92aa_10 (e : Evidence) :
    review check_98c09cfc92aa_10 e = .missing ↔ gap check_98c09cfc92aa_10 e :=
  gap_iff check_98c09cfc92aa_10 e
example : tests check_98c09cfc92aa_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十条（节选）　代表团审议列入会议议程的各项议案和报告，由代表团全体会议、代表小组会议审议；
决定审批主体
-/
def check_98c09cfc92aa_20 : Rule := ⟨"代表团审议列入会议议程的各项议案和报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_98c09cfc92aa_20 (e : Evidence) :
    review check_98c09cfc92aa_20 e = .missing ↔ gap check_98c09cfc92aa_20 e :=
  gap_iff check_98c09cfc92aa_20 e
example : tests check_98c09cfc92aa_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第二十五条（节选）　举行秘密会议，经征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_98c09cfc92aa_25 : Rule := ⟨"举行秘密会议，经征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_98c09cfc92aa_25 (e : Evidence) :
    review check_98c09cfc92aa_25 e = .missing ↔ gap check_98c09cfc92aa_25 e :=
  gap_iff check_98c09cfc92aa_25 e
example : tests check_98c09cfc92aa_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十一条（节选）　省人民代表大会常务委员会决定接受辞职的，由省人民代表大会常务委员会报下次省人民代表大会会议备案。
办理管理主体
-/
def check_98c09cfc92aa_51 : Rule := ⟨"省人民代表大会常务委员会决定接受辞职的，", "省人民代表大会常务委员会报下次省人民代表大会会议", .administer, "备案", false, false⟩
theorem rule_98c09cfc92aa_51 (e : Evidence) :
    review check_98c09cfc92aa_51 e = .missing ↔ gap check_98c09cfc92aa_51 e :=
  gap_iff check_98c09cfc92aa_51 e
example : tests check_98c09cfc92aa_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十五条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_98c09cfc92aa_75 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_98c09cfc92aa_75 (e : Evidence) :
    review check_98c09cfc92aa_75 e = .missing ↔ gap check_98c09cfc92aa_75 e :=
  gap_iff check_98c09cfc92aa_75 e
example : tests check_98c09cfc92aa_75 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第四条（节选）　省人民政府价格主管部门按照中央定价目录规定的定价权限和具体适用范围制定、修订本省定价目录，经省人民政府审核同意，报国务院价格主管部门审定后由省人民政府公布执行。
公告发布主体
-/
def check_8eee5ecba6a4_4 : Rule := ⟨"省人民政府价格主管部门按照中央定价目录规定的定价权限和具体适用范围制定、修订本省定价目录，经省人民政府审核同意，报国务院价格主管部门审定后", "省人民政府", .publish, "公布执行", false, false⟩
theorem rule_8eee5ecba6a4_4 (e : Evidence) :
    review check_8eee5ecba6a4_4 e = .missing ↔ gap check_8eee5ecba6a4_4 e :=
  gap_iff check_8eee5ecba6a4_4 e
example : tests check_8eee5ecba6a4_4 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第九条（节选）　贵州传统村落由省人民政府批准公布。
决定审批主体
-/
def check_bc7c48a1e45f_9 : Rule := ⟨"贵州传统村落", "省人民政府", .decide, "批准公布", false, false⟩
theorem rule_bc7c48a1e45f_9 (e : Evidence) :
    review check_bc7c48a1e45f_9 e = .missing ↔ gap check_bc7c48a1e45f_9 e :=
  gap_iff check_bc7c48a1e45f_9 e
example : tests check_bc7c48a1e45f_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五条（节选）　乡、镇人民政府对乡道和村道的建设、养护具体职责，由县级人民政府确定。
决定审批主体
-/
def check_fe13ece2359a_5 : Rule := ⟨"乡、镇人民政府对乡道和村道的建设、养护具体职责，", "县级人民政府", .decide, "确定", false, false⟩
theorem rule_fe13ece2359a_5 (e : Evidence) :
    review check_fe13ece2359a_5 e = .missing ↔ gap check_fe13ece2359a_5 e :=
  gap_iff check_fe13ece2359a_5 e
example : tests check_fe13ece2359a_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第三十条（节选）　女性农业技术人员累计20年以上者，由省人民政府颁发荣誉证书和证章，
办理管理主体
-/
def check_84fb2e1917f4_30 : Rule := ⟨"女性农业技术人员累计20年以上者，", "省人民政府", .administer, "颁发荣誉证书和证章", false, false⟩
theorem rule_84fb2e1917f4_30 (e : Evidence) :
    review check_84fb2e1917f4_30 e = .missing ↔ gap check_84fb2e1917f4_30 e :=
  gap_iff check_84fb2e1917f4_30 e
example : tests check_84fb2e1917f4_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第九条（节选）　协商不成的，由当地人民政府处理。
办理管理主体
-/
def check_32375b969118_9 : Rule := ⟨"协商不成的，", "当地人民政府", .administer, "处理", false, false⟩
theorem rule_32375b969118_9 (e : Evidence) :
    review check_32375b969118_9 e = .missing ↔ gap check_32375b969118_9 e :=
  gap_iff check_32375b969118_9 e
example : tests check_32375b969118_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第七条（节选）　华侨回国在本省申请定居的，由拟定居地县级以上侨务主管部门受理，
办理管理主体
-/
def check_4e438a91b81e_7 : Rule := ⟨"华侨回国在本省申请定居的，", "拟定居地县级以上侨务主管部门", .administer, "受理", false, false⟩
theorem rule_4e438a91b81e_7 (e : Evidence) :
    review check_4e438a91b81e_7 e = .missing ↔ gap check_4e438a91b81e_7 e :=
  gap_iff check_4e438a91b81e_7 e
example : tests check_4e438a91b81e_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十二条（节选）　提请省人大常委会任免的省高级人民法院、贵阳铁路运输法院庭长、副庭长、审判员和省人民检察院、省第一地区人民检察院检察员，授权省人民代表大会选举任免联络委员会进行审议并提出任免意见，由省人大常委会决定。
决定审批主体
-/
def check_9cd7689d1c35_12 : Rule := ⟨"提请省人大常委会任免的省高级人民法院、贵阳铁路运输法院庭长、副庭长、审判员和省人民检察院、省第一地区人民检察院检察员，授权省人民代表大会选举任免联络委员会进行审议并提出任免意见，", "省人大常委会", .decide, "决定", false, false⟩
theorem rule_9cd7689d1c35_12 (e : Evidence) :
    review check_9cd7689d1c35_12 e = .missing ↔ gap check_9cd7689d1c35_12 e :=
  gap_iff check_9cd7689d1c35_12 e
example : tests check_9cd7689d1c35_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十四条（节选）　在人民代表大会闭会期间，根据省长、市长、州长、县长、区长提请，由本级人大常委会决定撤销个别副省长、副市长、副州长、副县长、副区长和本级人大常委会任命的本级人民政府其他组成人员的职务。
决定审批主体
-/
def check_9cd7689d1c35_14 : Rule := ⟨"在人民代表大会闭会期间，根据省长、市长、州长、县长、区长提请，", "本级人大常委会", .decide, "决定撤销个别副省长、副市长、副州长、副县长、副区长和本级人大常委会任命的本级人民政府其他组成人员的职务", false, false⟩
theorem rule_9cd7689d1c35_14 (e : Evidence) :
    review check_9cd7689d1c35_14 e = .missing ↔ gap check_9cd7689d1c35_14 e :=
  gap_iff check_9cd7689d1c35_14 e
example : tests check_9cd7689d1c35_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十条（节选）　耕地开垦费由建设项目占用耕地所在地的县级以上人民政府国土资源行政主管部门负责征收。
办理管理主体
-/
def check_02ae5f3ccc9d_20 : Rule := ⟨"耕地开垦费", "建设项目占用耕地所在地的县级以上人民政府国土资源行政主管部门", .administer, "负责征收", false, false⟩
theorem rule_02ae5f3ccc9d_20 (e : Evidence) :
    review check_02ae5f3ccc9d_20 e = .missing ↔ gap check_02ae5f3ccc9d_20 e :=
  gap_iff check_02ae5f3ccc9d_20 e
example : tests check_02ae5f3ccc9d_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十六条（节选）　项目验收确认的新增耕地指标，由组织验收的国土资源行政主管部门核发新增耕地合格证。
办理管理主体
-/
def check_02ae5f3ccc9d_26 : Rule := ⟨"项目验收确认的新增耕地指标，", "组织验收的国土资源行政主管部门", .administer, "核发新增耕地合格证", false, false⟩
theorem rule_02ae5f3ccc9d_26 (e : Evidence) :
    review check_02ae5f3ccc9d_26 e = .missing ↔ gap check_02ae5f3ccc9d_26 e :=
  gap_iff check_02ae5f3ccc9d_26 e
example : tests check_02ae5f3ccc9d_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第九条（节选）　城镇开发边界内的详细规划，由市、县人民政府自然资源主管部门组织编制，
组织实施主体
-/
def check_8fb18be3bb51_9 : Rule := ⟨"城镇开发边界内的详细规划，", "市、县人民政府自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_8fb18be3bb51_9 (e : Evidence) :
    review check_8fb18be3bb51_9 e = .missing ↔ gap check_8fb18be3bb51_9 e :=
  gap_iff check_8fb18be3bb51_9 e
example : tests check_8fb18be3bb51_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十条（节选）　城市综合交通、地下空间等专项规划由市、县人民政府自然资源主管部门牵头组织编制，
组织实施主体
-/
def check_8fb18be3bb51_10 : Rule := ⟨"城市综合交通、地下空间等专项规划", "市、县人民政府自然资源主管部门", .organize, "牵头组织编制", false, false⟩
theorem rule_8fb18be3bb51_10 (e : Evidence) :
    review check_8fb18be3bb51_10 e = .missing ↔ gap check_8fb18be3bb51_10 e :=
  gap_iff check_8fb18be3bb51_10 e
example : tests check_8fb18be3bb51_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十九条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_8fb18be3bb51_19 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_8fb18be3bb51_19 (e : Evidence) :
    review check_8fb18be3bb51_19 e = .missing ↔ gap check_8fb18be3bb51_19 e :=
  gap_iff check_8fb18be3bb51_19 e
example : tests check_8fb18be3bb51_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十九条（节选）　宅基地涉及占用耕地的，由县级人民政府统筹落实占补平衡。
组织实施主体
-/
def check_8fb18be3bb51_49 : Rule := ⟨"宅基地涉及占用耕地的，", "县级人民政府", .organize, "统筹落实占补平衡", false, false⟩
theorem rule_8fb18be3bb51_49 (e : Evidence) :
    review check_8fb18be3bb51_49 e = .missing ↔ gap check_8fb18be3bb51_49 e :=
  gap_iff check_8fb18be3bb51_49 e
example : tests check_8fb18be3bb51_49 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十一条（节选）　列入省人民代表大会会议议程的法规案，大会全体会议听取关于该法规案的说明后，由各代表团审议。
决定审批主体
-/
def check_3f94a88eb82f_11 : Rule := ⟨"列入省人民代表大会会议议程的法规案，大会全体会议听取关于该法规案的说明后，", "各代表团", .decide, "审议", false, false⟩
theorem rule_3f94a88eb82f_11 (e : Evidence) :
    review check_3f94a88eb82f_11 e = .missing ↔ gap check_3f94a88eb82f_11 e :=
  gap_iff check_3f94a88eb82f_11 e
example : tests check_3f94a88eb82f_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十七条（节选）　法制委员会会同有关专门委员会根据具体情况，研究拟定法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_3f94a88eb82f_47 : Rule := ⟨"法制委员会会同有关专门委员会根据具体情况，研究拟定法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_3f94a88eb82f_47 (e : Evidence) :
    review check_3f94a88eb82f_47 e = .missing ↔ gap check_3f94a88eb82f_47 e :=
  gap_iff check_3f94a88eb82f_47 e
example : tests check_3f94a88eb82f_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十条（节选）　市、州地方性法规由市、州人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_3f94a88eb82f_50 : Rule := ⟨"市、州地方性法规", "市、州人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_3f94a88eb82f_50 (e : Evidence) :
    review check_3f94a88eb82f_50 e = .missing ↔ gap check_3f94a88eb82f_50 e :=
  gap_iff check_3f94a88eb82f_50 e
example : tests check_3f94a88eb82f_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十九条（节选）　法制委员会、有关专门委员会、法制工作机构对市、州人民政府制定的规章提出的审查意见，由主任会议决定交市、州人民代表大会常务委员会处理。
决定审批主体
-/
def check_3f94a88eb82f_69 : Rule := ⟨"法制委员会、有关专门委员会、法制工作机构对市、州人民政府制定的规章提出的审查意见，", "主任会议", .decide, "决定交市、州人民代表大会常务委员会处理", false, false⟩
theorem rule_3f94a88eb82f_69 (e : Evidence) :
    review check_3f94a88eb82f_69 e = .missing ↔ gap check_3f94a88eb82f_69 e :=
  gap_iff check_3f94a88eb82f_69 e
example : tests check_3f94a88eb82f_69 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第十五条（节选）　州、市人民政府所辖的县人民政府所在地镇的总体规划，由州、市人民政府审批，
决定审批主体
-/
def check_92bb440979f4_15 : Rule := ⟨"州、市人民政府所辖的县人民政府所在地镇的总体规划，", "州、市人民政府", .decide, "审批", false, false⟩
theorem rule_92bb440979f4_15 (e : Evidence) :
    review check_92bb440979f4_15 e = .missing ↔ gap check_92bb440979f4_15 e :=
  gap_iff check_92bb440979f4_15 e
example : tests check_92bb440979f4_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第三十七条（节选）　建设工程验线由城乡规划主管部门实施。
组织实施主体
-/
def check_92bb440979f4_37 : Rule := ⟨"建设工程验线", "城乡规划主管部门", .organize, "实施", false, false⟩
theorem rule_92bb440979f4_37 (e : Evidence) :
    review check_92bb440979f4_37 e = .missing ↔ gap check_92bb440979f4_37 e :=
  gap_iff check_92bb440979f4_37 e
example : tests check_92bb440979f4_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十二条（节选）　划定基本农田保护区工作所需的经费，由国土资源行政部门提出计划，
制定编制主体
-/
def check_a5f4787c5811_12 : Rule := ⟨"划定基本农田保护区工作所需的经费，", "国土资源行政部门", .prepare, "提出计划", false, false⟩
theorem rule_a5f4787c5811_12 (e : Evidence) :
    review check_a5f4787c5811_12 e = .missing ↔ gap check_a5f4787c5811_12 e :=
  gap_iff check_a5f4787c5811_12 e
example : tests check_a5f4787c5811_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十八条（节选）　耕地开垦费、闲置费、复垦费，由县级以上人民政府国土资源行政部门收取，
办理管理主体
-/
def check_a5f4787c5811_18 : Rule := ⟨"耕地开垦费、闲置费、复垦费，", "县级以上人民政府国土资源行政部门", .administer, "收取", false, false⟩
theorem rule_a5f4787c5811_18 (e : Evidence) :
    review check_a5f4787c5811_18 e = .missing ↔ gap check_a5f4787c5811_18 e :=
  gap_iff check_a5f4787c5811_18 e
example : tests check_a5f4787c5811_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第七条（节选）　饮用水源保护区分为一级保护区和二级保护区，具体范围由安顺市人民政府提出划定方案，
制定编制主体
-/
def check_af61c35e1ea6_7 : Rule := ⟨"饮用水源保护区分为一级保护区和二级保护区，具体范围", "安顺市人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_af61c35e1ea6_7 (e : Evidence) :
    review check_af61c35e1ea6_7 e = .missing ↔ gap check_af61c35e1ea6_7 e :=
  gap_iff check_af61c35e1ea6_7 e
example : tests check_af61c35e1ea6_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第四十八条（节选）　财政专项扶贫发展资金按照目标、任务、资金和权责到县的原则，项目由县级人民政府负责审批。
办理管理主体
-/
def check_fbfe4831ebdb_48 : Rule := ⟨"财政专项扶贫发展资金按照目标、任务、资金和权责到县的原则，项目", "县级人民政府", .administer, "负责审批", false, false⟩
theorem rule_fbfe4831ebdb_48 (e : Evidence) :
    review check_fbfe4831ebdb_48 e = .missing ↔ gap check_fbfe4831ebdb_48 e :=
  gap_iff check_fbfe4831ebdb_48 e
example : tests check_fbfe4831ebdb_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第十七条（节选）　寺观教堂和其他固定处所的区分标准，由省人民政府宗教事务部门制定并按规定报国家宗教事务部门备案后施行。
制定编制主体
-/
def check_5ca8e990f689_17 : Rule := ⟨"寺观教堂和其他固定处所的区分标准，", "省人民政府宗教事务部门", .prepare, "制定并按规定报国家宗教事务部门备案后施行", false, false⟩
theorem rule_5ca8e990f689_17 (e : Evidence) :
    review check_5ca8e990f689_17 e = .missing ↔ gap check_5ca8e990f689_17 e :=
  gap_iff check_5ca8e990f689_17 e
example : tests check_5ca8e990f689_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_a0ab15c35129_24 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_a0ab15c35129_24 (e : Evidence) :
    review check_a0ab15c35129_24 e = .missing ↔ gap check_a0ab15c35129_24 e :=
  gap_iff check_a0ab15c35129_24 e
example : tests check_a0ab15c35129_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第三十五条（节选）　民族自治地方录用、聘用国家工作人员时，对实行区域自治的民族和其他少数民族予以照顾，具体办法由录用、聘用主管部门规定。
制定编制主体
-/
def check_3c5c2a096c79_35 : Rule := ⟨"民族自治地方录用、聘用国家工作人员时，对实行区域自治的民族和其他少数民族予以照顾，具体办法", "录用、聘用主管部门", .prepare, "规定", false, false⟩
theorem rule_3c5c2a096c79_35 (e : Evidence) :
    review check_3c5c2a096c79_35 e = .missing ↔ gap check_3c5c2a096c79_35 e :=
  gap_iff check_3c5c2a096c79_35 e
example : tests check_3c5c2a096c79_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第九条（节选）　治涝、山洪灾害防治、灌溉、航运、供水、水力发电、竹木流放、渔业、水资源保护、节约用水等专业规划，由县级以上人民政府有关部门编制，
制定编制主体
-/
def check_76fa98a93921_9 : Rule := ⟨"治涝、山洪灾害防治、灌溉、航运、供水、水力发电、竹木流放、渔业、水资源保护、节约用水等专业规划，", "县级以上人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_76fa98a93921_9 (e : Evidence) :
    review check_76fa98a93921_9 e = .missing ↔ gap check_76fa98a93921_9 e :=
  gap_iff check_76fa98a93921_9 e
example : tests check_76fa98a93921_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第九条（节选）　烟草制品零售点合理布局规划、经营资金要求和经营场所条件，由县级以上烟草专卖行政主管部门制定，
制定编制主体
-/
def check_ed63417f03ac_9 : Rule := ⟨"烟草制品零售点合理布局规划、经营资金要求和经营场所条件，", "县级以上烟草专卖行政主管部门", .prepare, "制定", false, false⟩
theorem rule_ed63417f03ac_9 (e : Evidence) :
    review check_ed63417f03ac_9 e = .missing ↔ gap check_ed63417f03ac_9 e :=
  gap_iff check_ed63417f03ac_9 e
example : tests check_ed63417f03ac_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第二十三条（节选）　就业困难人员具体范围由省人民政府规定。
制定编制主体
-/
def check_4517c8e3a9c4_23 : Rule := ⟨"就业困难人员具体范围", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_4517c8e3a9c4_23 (e : Evidence) :
    review check_4517c8e3a9c4_23 e = .missing ↔ gap check_4517c8e3a9c4_23 e :=
  gap_iff check_4517c8e3a9c4_23 e
example : tests check_4517c8e3a9c4_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第六条（节选）　储备金占基金总额的具体比例和储备金的使用办法，由省人民政府规定。
制定编制主体
-/
def check_7494040a8b7c_6 : Rule := ⟨"储备金占基金总额的具体比例和储备金的使用办法，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_7494040a8b7c_6 (e : Evidence) :
    review check_7494040a8b7c_6 e = .missing ↔ gap check_7494040a8b7c_6 e :=
  gap_iff check_7494040a8b7c_6 e
example : tests check_7494040a8b7c_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第九条（节选）　工伤认定根据属地原则，由用人单位所在地的市、州人民政府社会保险行政部门办理。
办理管理主体
-/
def check_7494040a8b7c_9 : Rule := ⟨"工伤认定根据属地原则，", "用人单位所在地的市、州人民政府社会保险行政部门", .administer, "办理", false, false⟩
theorem rule_7494040a8b7c_9 (e : Evidence) :
    review check_7494040a8b7c_9 e = .missing ↔ gap check_7494040a8b7c_9 e :=
  gap_iff check_7494040a8b7c_9 e
example : tests check_7494040a8b7c_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第十四条（节选）　劳动能力复查鉴定由市、州人民政府劳动能力鉴定委员会负责受理，
办理管理主体
-/
def check_7494040a8b7c_14 : Rule := ⟨"劳动能力复查鉴定", "市、州人民政府劳动能力鉴定委员会", .administer, "负责受理", false, false⟩
theorem rule_7494040a8b7c_14 (e : Evidence) :
    review check_7494040a8b7c_14 e = .missing ↔ gap check_7494040a8b7c_14 e :=
  gap_iff check_7494040a8b7c_14 e
example : tests check_7494040a8b7c_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第九条（节选）　设立省级开发区由市、州人民政府审核,报省人民政府审批。
决定审批主体
-/
def check_0a3fa4418af9_9 : Rule := ⟨"设立省级开发区", "市、州人民政府", .decide, "审核,报省人民政府审批", false, false⟩
theorem rule_0a3fa4418af9_9 (e : Evidence) :
    review check_0a3fa4418af9_9 e = .missing ↔ gap check_0a3fa4418af9_9 e :=
  gap_iff check_0a3fa4418af9_9 e
example : tests check_0a3fa4418af9_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第十三条（节选）　开发区规划范围内的乡、镇，由开发区管理委员会统一管理。
办理管理主体
-/
def check_0a3fa4418af9_13 : Rule := ⟨"开发区规划范围内的乡、镇，", "开发区管理委员会", .administer, "统一管理", false, false⟩
theorem rule_0a3fa4418af9_13 (e : Evidence) :
    review check_0a3fa4418af9_13 e = .missing ↔ gap check_0a3fa4418af9_13 e :=
  gap_iff check_0a3fa4418af9_13 e
example : tests check_0a3fa4418af9_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第九条（节选）　具体工作由政务服务管理机构负责。
办理管理主体
-/
def check_8c04426c8c57_9 : Rule := ⟨"具体工作", "政务服务管理机构", .administer, "负责", false, false⟩
theorem rule_8c04426c8c57_9 (e : Evidence) :
    review check_8c04426c8c57_9 e = .missing ↔ gap check_8c04426c8c57_9 e :=
  gap_iff check_8c04426c8c57_9 e
example : tests check_8c04426c8c57_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第十八条（节选）　不能达成一致意见的，由同级人民政府大数据主管部门协调解决。
组织实施主体
-/
def check_edf5d9e01731_18 : Rule := ⟨"不能达成一致意见的，", "同级人民政府大数据主管部门", .organize, "协调解决", false, false⟩
theorem rule_edf5d9e01731_18 (e : Evidence) :
    review check_edf5d9e01731_18 e = .missing ↔ gap check_edf5d9e01731_18 e :=
  gap_iff check_edf5d9e01731_18 e
example : tests check_edf5d9e01731_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二十九条（节选）　具体办法由县级人民政府制定。
制定编制主体
-/
def check_94309a0da2f0_29 : Rule := ⟨"具体办法", "县级人民政府", .prepare, "制定", false, false⟩
theorem rule_94309a0da2f0_29 (e : Evidence) :
    review check_94309a0da2f0_29 e = .missing ↔ gap check_94309a0da2f0_29 e :=
  gap_iff check_94309a0da2f0_29 e
example : tests check_94309a0da2f0_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第七条（节选）　本省行政区域内数据交易场所的设立由省人民政府批准。
决定审批主体
-/
def check_10153274ecca_7 : Rule := ⟨"本省行政区域内数据交易场所的设立", "省人民政府", .decide, "批准", false, false⟩
theorem rule_10153274ecca_7 (e : Evidence) :
    review check_10153274ecca_7 e = .missing ↔ gap check_10153274ecca_7 e :=
  gap_iff check_10153274ecca_7 e
example : tests check_10153274ecca_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十九条（节选）　数据要素型企业认定管理制度由省人民政府制定。
制定编制主体
-/
def check_10153274ecca_29 : Rule := ⟨"数据要素型企业认定管理制度", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_10153274ecca_29 (e : Evidence) :
    review check_10153274ecca_29 e = .missing ↔ gap check_10153274ecca_29 e :=
  gap_iff check_10153274ecca_29 e
example : tests check_10153274ecca_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第九条（节选）　全国重点文物保护单位的保护范围划定后，由省人民政府文物行政主管部门报国务院文物行政主管部门备案。
办理管理主体
-/
def check_75e862d2e613_9 : Rule := ⟨"全国重点文物保护单位的保护范围划定后，", "省人民政府文物行政主管部门报国务院文物行政主管部门", .administer, "备案", false, false⟩
theorem rule_75e862d2e613_9 (e : Evidence) :
    review check_75e862d2e613_9 e = .missing ↔ gap check_75e862d2e613_9 e :=
  gap_iff check_75e862d2e613_9 e
example : tests check_75e862d2e613_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十条（节选）　在市州设置、使用有固定台址的无线电台（站），由无线电台（站）所在地派出机构实施许可。
组织实施主体
-/
def check_930d5c4b7697_10 : Rule := ⟨"在市州设置、使用有固定台址的无线电台（站），", "无线电台（站）所在地派出机构", .organize, "实施许可", false, false⟩
theorem rule_930d5c4b7697_10 (e : Evidence) :
    review check_930d5c4b7697_10 e = .missing ↔ gap check_930d5c4b7697_10 e :=
  gap_iff check_930d5c4b7697_10 e
example : tests check_930d5c4b7697_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十三条（节选）　乡村卫生公厕、垃圾和污水处理等乡村清洁设施无产权人、管理人的，由村（居）民委员会负责日常管理和维护。
办理管理主体
-/
def check_11dd5901e280_23 : Rule := ⟨"乡村卫生公厕、垃圾和污水处理等乡村清洁设施无产权人、管理人的，", "村（居）民委员会", .administer, "负责日常管理和维护", false, false⟩
theorem rule_11dd5901e280_23 (e : Evidence) :
    review check_11dd5901e280_23 e = .missing ↔ gap check_11dd5901e280_23 e :=
  gap_iff check_11dd5901e280_23 e
example : tests check_11dd5901e280_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第二十二条（节选）　临时使用林地的，由县级人民政府林业主管部门审批。
决定审批主体
-/
def check_8c6fef6b2cdb_22 : Rule := ⟨"临时使用林地的，", "县级人民政府林业主管部门", .decide, "审批", false, false⟩
theorem rule_8c6fef6b2cdb_22 (e : Evidence) :
    review check_8c6fef6b2cdb_22 e = .missing ↔ gap check_8c6fef6b2cdb_22 e :=
  gap_iff check_8c6fef6b2cdb_22 e
example : tests check_8c6fef6b2cdb_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第九条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_b2061f3dfb25_9 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b2061f3dfb25_9 (e : Evidence) :
    review check_b2061f3dfb25_9 e = .missing ↔ gap check_b2061f3dfb25_9 e :=
  gap_iff check_b2061f3dfb25_9 e
example : tests check_b2061f3dfb25_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第十条（节选）　护林员由县级以上人民政府发放证书，
办理管理主体
-/
def check_b2061f3dfb25_10 : Rule := ⟨"护林员", "县级以上人民政府", .administer, "发放证书", false, false⟩
theorem rule_b2061f3dfb25_10 (e : Evidence) :
    review check_b2061f3dfb25_10 e = .missing ↔ gap check_b2061f3dfb25_10 e :=
  gap_iff check_b2061f3dfb25_10 e
example : tests check_b2061f3dfb25_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十一条（节选）　婚前医学检查收费标准由省财政、价格部门制定。
制定编制主体
-/
def check_2cdefc8ea881_11 : Rule := ⟨"婚前医学检查收费标准", "省财政、价格部门", .prepare, "制定", false, false⟩
theorem rule_2cdefc8ea881_11 (e : Evidence) :
    review check_2cdefc8ea881_11 e = .missing ↔ gap check_2cdefc8ea881_11 e :=
  gap_iff check_2cdefc8ea881_11 e
example : tests check_2cdefc8ea881_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十五条（节选）　交通不便的农村，孕妇没有条件住院分娩的，由取得卫生健康主管部门颁发《家庭接生员技术合格证书》的家庭接生员为其接生。
办理管理主体
-/
def check_2cdefc8ea881_15 : Rule := ⟨"交通不便的农村，孕妇没有条件住院分娩的，", "取得卫生健康主管部门", .administer, "颁发《家庭接生员技术合格证书》的家庭接生员为其接生", false, false⟩
theorem rule_2cdefc8ea881_15 (e : Evidence) :
    review check_2cdefc8ea881_15 e = .missing ↔ gap check_2cdefc8ea881_15 e :=
  gap_iff check_2cdefc8ea881_15 e
example : tests check_2cdefc8ea881_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二十一条（节选）　非营利性民办学校收费的具体办法，由省人民政府制定；
制定编制主体
-/
def check_eaf112ff735c_21 : Rule := ⟨"非营利性民办学校收费的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_eaf112ff735c_21 (e : Evidence) :
    review check_eaf112ff735c_21 e = .missing ↔ gap check_eaf112ff735c_21 e :=
  gap_iff check_eaf112ff735c_21 e
example : tests check_eaf112ff735c_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第二十二条（节选）　发生重、特大气象灾害，由省人民政府组织调查评估。
组织实施主体
-/
def check_4b4f544c5e69_22 : Rule := ⟨"发生重、特大气象灾害，", "省人民政府", .organize, "组织调查评估", false, false⟩
theorem rule_4b4f544c5e69_22 (e : Evidence) :
    review check_4b4f544c5e69_22 e = .missing ↔ gap check_4b4f544c5e69_22 e :=
  gap_iff check_4b4f544c5e69_22 e
example : tests check_4b4f544c5e69_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第四十一条（节选）　协商不成的，由共同的上一级人民政府裁决。
决定审批主体
-/
def check_3fbbf88a4ed3_41 : Rule := ⟨"协商不成的，", "共同的上一级人民政府", .decide, "裁决", false, false⟩
theorem rule_3fbbf88a4ed3_41 (e : Evidence) :
    review check_3fbbf88a4ed3_41 e = .missing ↔ gap check_3fbbf88a4ed3_41 e :=
  gap_iff check_3fbbf88a4ed3_41 e
example : tests check_3fbbf88a4ed3_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十三条（节选）　具体考核办法由省人民政府制定。
制定编制主体
-/
def check_065fd24002b8_63 : Rule := ⟨"具体考核办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_065fd24002b8_63 (e : Evidence) :
    review check_065fd24002b8_63 e = .missing ↔ gap check_065fd24002b8_63 e :=
  gap_iff check_065fd24002b8_63 e
example : tests check_065fd24002b8_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十三条（节选）　逾期不清除的，由县级以上人民政府组织强行清除，
组织实施主体
-/
def check_e26f067e61cc_33 : Rule := ⟨"逾期不清除的，", "县级以上人民政府", .organize, "组织强行清除", false, false⟩
theorem rule_e26f067e61cc_33 (e : Evidence) :
    review check_e26f067e61cc_33 e = .missing ↔ gap check_e26f067e61cc_33 e :=
  gap_iff check_e26f067e61cc_33 e
example : tests check_e26f067e61cc_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第七条（节选）　具体办法由省人民政府另行制定。
制定编制主体
-/
def check_be512f61fbd4_7 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_be512f61fbd4_7 (e : Evidence) :
    review check_be512f61fbd4_7 e = .missing ↔ gap check_be512f61fbd4_7 e :=
  gap_iff check_be512f61fbd4_7 e
example : tests check_be512f61fbd4_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第五十五条（节选）　单位专职消防队、志愿消防队参加扑救外单位火灾所损耗的油料、灭火剂和器材、装备等，由火灾发生地的县级以上人民政府给予补偿。
办理管理主体
-/
def check_662daf1c56b6_55 : Rule := ⟨"单位专职消防队、志愿消防队参加扑救外单位火灾所损耗的油料、灭火剂和器材、装备等，", "火灾发生地的县级以上人民政府", .administer, "给予补偿", false, false⟩
theorem rule_662daf1c56b6_55 (e : Evidence) :
    review check_662daf1c56b6_55 e = .missing ↔ gap check_662daf1c56b6_55 e :=
  gap_iff check_662daf1c56b6_55 e
example : tests check_662daf1c56b6_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第九条（节选）　物业管理区域划分的具体办法由省人民政府制定。
制定编制主体
-/
def check_6294190bf7d2_9 : Rule := ⟨"物业管理区域划分的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_6294190bf7d2_9 (e : Evidence) :
    review check_6294190bf7d2_9 e = .missing ↔ gap check_6294190bf7d2_9 e :=
  gap_iff check_6294190bf7d2_9 e
example : tests check_6294190bf7d2_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十四条（节选）　生态文明建设目标责任及考核的具体办法，由省人民政府另行规定。
制定编制主体
-/
def check_7dcdcdea39ef_44 : Rule := ⟨"生态文明建设目标责任及考核的具体办法，", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_7dcdcdea39ef_44 (e : Evidence) :
    review check_7dcdcdea39ef_44 e = .missing ↔ gap check_7dcdcdea39ef_44 e :=
  gap_iff check_7dcdcdea39ef_44 e
example : tests check_7dcdcdea39ef_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第六十三条（节选）　老旧住宅电梯更新改造和既有住宅加装电梯的具体办法由省人民政府制定。
制定编制主体
-/
def check_66b9ba44518c_63 : Rule := ⟨"老旧住宅电梯更新改造和既有住宅加装电梯的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_66b9ba44518c_63 (e : Evidence) :
    review check_66b9ba44518c_63 e = .missing ↔ gap check_66b9ba44518c_63 e :=
  gap_iff check_66b9ba44518c_63 e
example : tests check_66b9ba44518c_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第六条（节选）　两湖流域内的环境保护工作由当地县级以上人民政府生态环境主管部门实施统一监督管理。
组织实施主体
-/
def check_cc8208665eda_6 : Rule := ⟨"两湖流域内的环境保护工作", "当地县级以上人民政府生态环境主管部门", .organize, "实施统一监督管理", false, false⟩
theorem rule_cc8208665eda_6 (e : Evidence) :
    review check_cc8208665eda_6 e = .missing ↔ gap check_cc8208665eda_6 e :=
  gap_iff check_cc8208665eda_6 e
example : tests check_cc8208665eda_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第十七条（节选）　两湖水资源环境保护范围内原经依法批准开办的矿山所排放的废水、堆弃的煤矸石等固体废物由矿山所在地县级人民政府依法组织治理，
组织实施主体
-/
def check_cc8208665eda_17 : Rule := ⟨"两湖水资源环境保护范围内原经依法批准开办的矿山所排放的废水、堆弃的煤矸石等固体废物", "矿山所在地县级人民政府", .organize, "组织治理", true, false⟩
theorem rule_cc8208665eda_17 (e : Evidence) :
    review check_cc8208665eda_17 e = .missing ↔ gap check_cc8208665eda_17 e :=
  gap_iff check_cc8208665eda_17 e
example : tests check_cc8208665eda_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十八条（节选）　在两湖管理机构管理范围内有关两湖水资源环境保护的环保、规划、水利、林业、绿化、建设、农业、卫生方面的行政处罚，由两湖管理机构实施。
组织实施主体
-/
def check_cc8208665eda_28 : Rule := ⟨"在两湖管理机构管理范围内有关两湖水资源环境保护的环保、规划、水利、林业、绿化、建设、农业、卫生方面的行政处罚，", "两湖管理机构", .organize, "实施", false, false⟩
theorem rule_cc8208665eda_28 (e : Evidence) :
    review check_cc8208665eda_28 e = .missing ↔ gap check_cc8208665eda_28 e :=
  gap_iff check_cc8208665eda_28 e
example : tests check_cc8208665eda_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
原文节选
第四条（节选）　宣誓仪式由乡（镇）人民代表大会会议主席团组织。
组织实施主体
-/
def check_35c3f41f8056_4 : Rule := ⟨"宣誓仪式", "乡（镇）人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_35c3f41f8056_4 (e : Evidence) :
    review check_35c3f41f8056_4 e = .missing ↔ gap check_35c3f41f8056_4 e :=
  gap_iff check_35c3f41f8056_4 e
example : tests check_35c3f41f8056_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
原文节选
第六条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_35c3f41f8056_6 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_35c3f41f8056_6 (e : Evidence) :
    review check_35c3f41f8056_6 e = .missing ↔ gap check_35c3f41f8056_6 e :=
  gap_iff check_35c3f41f8056_6 e
example : tests check_35c3f41f8056_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省组织实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a53a2ec840502
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_35c3f41f8056_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_35c3f41f8056_8 (e : Evidence) :
    review check_35c3f41f8056_8 e = .missing ↔ gap check_35c3f41f8056_8 e :=
  gap_iff check_35c3f41f8056_8 e
example : tests check_35c3f41f8056_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十五条（节选）　城市绿化规划和城市绿地总面积的控制，由省人民政府负责。
办理管理主体
-/
def check_e9f8a6ff89a5_15 : Rule := ⟨"城市绿化规划和城市绿地总面积的控制，", "省人民政府", .administer, "负责", false, false⟩
theorem rule_e9f8a6ff89a5_15 (e : Evidence) :
    review check_e9f8a6ff89a5_15 e = .missing ↔ gap check_e9f8a6ff89a5_15 e :=
  gap_iff check_e9f8a6ff89a5_15 e
example : tests check_e9f8a6ff89a5_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十七条（节选）　国有、集体所有绿化用地的绿化，由县级人民政府确定绿化期限。
决定审批主体
-/
def check_e9f8a6ff89a5_17 : Rule := ⟨"国有、集体所有绿化用地的绿化，", "县级人民政府", .decide, "确定绿化期限", false, false⟩
theorem rule_e9f8a6ff89a5_17 (e : Evidence) :
    review check_e9f8a6ff89a5_17 e = .missing ↔ gap check_e9f8a6ff89a5_17 e :=
  gap_iff check_e9f8a6ff89a5_17 e
example : tests check_e9f8a6ff89a5_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二十四条（节选）　新建、改建、扩建工程及住宅小区的绿化建设费用，从该项目总投资中列支，由责任单位负责绿化。
办理管理主体
-/
def check_e9f8a6ff89a5_24 : Rule := ⟨"新建、改建、扩建工程及住宅小区的绿化建设费用，从该项目总投资中列支，", "责任单位", .administer, "负责绿化", false, false⟩
theorem rule_e9f8a6ff89a5_24 (e : Evidence) :
    review check_e9f8a6ff89a5_24 e = .missing ↔ gap check_e9f8a6ff89a5_24 e :=
  gap_iff check_e9f8a6ff89a5_24 e
example : tests check_e9f8a6ff89a5_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第十一条（节选）　高等职业学校教育由专科、本科及以上教育层次的高等职业学校和普通高等学校实施。
组织实施主体
-/
def check_9955a6bf07c3_11 : Rule := ⟨"高等职业学校教育", "专科、本科及以上教育层次的高等职业学校和普通高等学校", .organize, "实施", false, false⟩
theorem rule_9955a6bf07c3_11 (e : Evidence) :
    review check_9955a6bf07c3_11 e = .missing ↔ gap check_9955a6bf07c3_11 e :=
  gap_iff check_9955a6bf07c3_11 e
example : tests check_9955a6bf07c3_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十二条（节选）　见义勇为专项基金由县级以上人民政府财政部门安排。
办理管理主体
-/
def check_fd11b7e61055_22 : Rule := ⟨"见义勇为专项基金", "县级以上人民政府财政部门", .administer, "安排", false, false⟩
theorem rule_fd11b7e61055_22 (e : Evidence) :
    review check_fd11b7e61055_22 e = .missing ↔ gap check_fd11b7e61055_22 e :=
  gap_iff check_fd11b7e61055_22 e
example : tests check_fd11b7e61055_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第六条（节选）　乡镇人民政府、街道办事处及其主要负责人流域保护目标，由县级人民政府确定。
决定审批主体
-/
def check_346715be7abf_6 : Rule := ⟨"乡镇人民政府、街道办事处及其主要负责人流域保护目标，", "县级人民政府", .decide, "确定", false, false⟩
theorem rule_346715be7abf_6 (e : Evidence) :
    review check_346715be7abf_6 e = .missing ↔ gap check_346715be7abf_6 e :=
  gap_iff check_346715be7abf_6 e
example : tests check_346715be7abf_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十一条（节选）　道路停车泊位施划、管理办法由省人民政府制定。
制定编制主体
-/
def check_38af5d638033_21 : Rule := ⟨"道路停车泊位施划、管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_38af5d638033_21 (e : Evidence) :
    review check_38af5d638033_21 e = .missing ↔ gap check_38af5d638033_21 e :=
  gap_iff check_38af5d638033_21 e
example : tests check_38af5d638033_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第七条（节选）　珠江流域的黄泥河、北盘江、濛江、都柳江、南盘江、红水河，由省人民政府水行政部门组织编制；
组织实施主体
-/
def check_a817a50ad380_7 : Rule := ⟨"珠江流域的黄泥河、北盘江、濛江、都柳江、南盘江、红水河，", "省人民政府水行政部门", .organize, "组织编制", false, false⟩
theorem rule_a817a50ad380_7 (e : Evidence) :
    review check_a817a50ad380_7 e = .missing ↔ gap check_a817a50ad380_7 e :=
  gap_iff check_a817a50ad380_7 e
example : tests check_a817a50ad380_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第三十一条（节选）　城市防洪工程设施的建设和维护所需资金，由城市人民政府承担。
办理管理主体
-/
def check_a817a50ad380_31 : Rule := ⟨"城市防洪工程设施的建设和维护所需资金，", "城市人民政府", .administer, "承担", false, false⟩
theorem rule_a817a50ad380_31 (e : Evidence) :
    review check_a817a50ad380_31 e = .missing ↔ gap check_a817a50ad380_31 e :=
  gap_iff check_a817a50ad380_31 e
example : tests check_a817a50ad380_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二十六条（节选）　对做出重要贡献的非物质文化遗产代表性项目的代表性传承人和保护责任单位，由省人民政府文化主管部门报省人民政府核准，
决定审批主体
-/
def check_7fb59c48724e_26 : Rule := ⟨"对做出重要贡献的非物质文化遗产代表性项目的代表性传承人和保护责任单位，", "省人民政府文化主管部门报省人民政府", .decide, "核准", false, false⟩
theorem rule_7fb59c48724e_26 (e : Evidence) :
    review check_7fb59c48724e_26 e = .missing ↔ gap check_7fb59c48724e_26 e :=
  gap_iff check_7fb59c48724e_26 e
example : tests check_7fb59c48724e_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第四条（节选）　设立国家级风景名胜区，由省人民政府提出申请，
制定编制主体
-/
def check_5398ec2875e1_4 : Rule := ⟨"设立国家级风景名胜区，", "省人民政府", .prepare, "提出申请", false, false⟩
theorem rule_5398ec2875e1_4 (e : Evidence) :
    review check_5398ec2875e1_4 e = .missing ↔ gap check_5398ec2875e1_4 e :=
  gap_iff check_5398ec2875e1_4 e
example : tests check_5398ec2875e1_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第五条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_5398ec2875e1_5 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_5398ec2875e1_5 (e : Evidence) :
    review check_5398ec2875e1_5 e = .missing ↔ gap check_5398ec2875e1_5 e :=
  gap_iff check_5398ec2875e1_5 e
example : tests check_5398ec2875e1_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第十三条（节选）　省级风景名胜区详细规划由省人民政府林业主管部门审批。
决定审批主体
-/
def check_5398ec2875e1_13 : Rule := ⟨"省级风景名胜区详细规划", "省人民政府林业主管部门", .decide, "审批", false, false⟩
theorem rule_5398ec2875e1_13 (e : Evidence) :
    review check_5398ec2875e1_13 e = .missing ↔ gap check_5398ec2875e1_13 e :=
  gap_iff check_5398ec2875e1_13 e
example : tests check_5398ec2875e1_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第三十二条（节选）　进入风景名胜区的门票由风景名胜区管理机构负责出售。
办理管理主体
-/
def check_5398ec2875e1_32 : Rule := ⟨"进入风景名胜区的门票", "风景名胜区管理机构", .administer, "负责出售", false, false⟩
theorem rule_5398ec2875e1_32 (e : Evidence) :
    review check_5398ec2875e1_32 e = .missing ↔ gap check_5398ec2875e1_32 e :=
  gap_iff check_5398ec2875e1_32 e
example : tests check_5398ec2875e1_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十三条（节选）　高新技术产业发展项目的认定、复审由省人民政府发展改革行政主管部门负责，
办理管理主体
-/
def check_bb0aaecca007_13 : Rule := ⟨"高新技术产业发展项目的认定、复审", "省人民政府发展改革行政主管部门", .administer, "负责", false, false⟩
theorem rule_bb0aaecca007_13 (e : Evidence) :
    review check_bb0aaecca007_13 e = .missing ↔ gap check_bb0aaecca007_13 e :=
  gap_iff check_bb0aaecca007_13 e
example : tests check_bb0aaecca007_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十三条（节选）　收费高速公路联网方案、收费流程、车辆通行费统一结算和管理等规范，由省高速公路管理机构组织制定并监督实施。
组织实施主体
-/
def check_286b61528f3a_13 : Rule := ⟨"收费高速公路联网方案、收费流程、车辆通行费统一结算和管理等规范，", "省高速公路管理机构", .organize, "组织制定并监督实施", false, false⟩
theorem rule_286b61528f3a_13 (e : Evidence) :
    review check_286b61528f3a_13 e = .missing ↔ gap check_286b61528f3a_13 e :=
  gap_iff check_286b61528f3a_13 e
example : tests check_286b61528f3a_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第六条（节选）　建立以财政转移支付、项目倾斜、水资源费补偿等为主要方式的黔中水利枢纽工程生态补偿机制，具体办法由省人民政府制定。
制定编制主体
-/
def check_707974229dac_6 : Rule := ⟨"建立以财政转移支付、项目倾斜、水资源费补偿等为主要方式的黔中水利枢纽工程生态补偿机制，具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_707974229dac_6 (e : Evidence) :
    review check_707974229dac_6 e = .missing ↔ gap check_707974229dac_6 e :=
  gap_iff check_707974229dac_6 e
example : tests check_707974229dac_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第十九条（节选）　黔中水利枢纽工程饮用水水源保护区划分方案由省人民政府批准。
决定审批主体
-/
def check_707974229dac_19 : Rule := ⟨"黔中水利枢纽工程饮用水水源保护区划分方案", "省人民政府", .decide, "批准", false, false⟩
theorem rule_707974229dac_19 (e : Evidence) :
    review check_707974229dac_19 e = .missing ↔ gap check_707974229dac_19 e :=
  gap_iff check_707974229dac_19 e
example : tests check_707974229dac_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
