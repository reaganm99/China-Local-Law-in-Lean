import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第二十三条（节选）　行政执法证件和价格监督检查文书以及价格行政执法人员佩戴的标志样式，按照国家有关规定执行。
单类引用要求核对
-/
def check_74eb9f6ab263_23 : Rule :=
  ⟨"行政执法证件和价格监督检查文书以及价格行政执法人员佩戴的标志样式，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_74eb9f6ab263_23 (e : Evidence) :
    review check_74eb9f6ab263_23 e = .conforms ↔ aligned check_74eb9f6ab263_23 e :=
  aligned_iff check_74eb9f6ab263_23 e
example : tests check_74eb9f6ab263_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十八条（节选）　对辅警因工作需要延长工作时间的，按照国家和本省有关规定，给予相应报酬或者安排补休。
两类引用要求核对
-/
def check_5a79a9060513_28 : Rule :=
  ⟨"对辅警因工作需要延长工作时间的，", "按照国家和本省有关规定", .national, (some .provincial), "给予相应报酬或者安排补休"⟩
theorem rule_5a79a9060513_28 (e : Evidence) :
    review check_5a79a9060513_28 e = .conforms ↔ aligned check_5a79a9060513_28 e :=
  aligned_iff check_5a79a9060513_28 e
example : tests check_5a79a9060513_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三十条（节选）　在公路上增设平面交叉道口，应当事先向县以上公路管理机构提交申请书和设计图纸或者平面布置图，经批准，按照国家有关规定办理相应手续后方可建设。
单类引用要求核对
-/
def check_fd7c93069473_30 : Rule :=
  ⟨"在公路上增设平面交叉道口，应当事先向县以上公路管理机构提交申请书和设计图纸或者平面布置图，经批准，", "按照国家有关规定", .national, none, "办理相应手续后方可建设"⟩
theorem rule_fd7c93069473_30 (e : Evidence) :
    review check_fd7c93069473_30 e = .conforms ↔ aligned check_fd7c93069473_30 e :=
  aligned_iff check_fd7c93069473_30 e
example : tests check_fd7c93069473_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三十四条（节选）　公路养护资金按照国家有关规定筹集。
单类引用要求核对
-/
def check_fd7c93069473_34 : Rule :=
  ⟨"公路养护资金", "按照国家有关规定", .national, none, "筹集"⟩
theorem rule_fd7c93069473_34 (e : Evidence) :
    review check_fd7c93069473_34 e = .conforms ↔ aligned check_fd7c93069473_34 e :=
  aligned_iff check_fd7c93069473_34 e
example : tests check_fd7c93069473_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第八条（节选）　对养老服务工作成绩显著的单位、组织和个人，省、市、县人民政府和有关部门按照国家和本省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_a83ad8cdf931_8 : Rule :=
  ⟨"对养老服务工作成绩显著的单位、组织和个人，省、市、县人民政府和有关部门", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_a83ad8cdf931_8 (e : Evidence) :
    review check_a83ad8cdf931_8 e = .conforms ↔ aligned check_a83ad8cdf931_8 e :=
  aligned_iff check_a83ad8cdf931_8 e
example : tests check_a83ad8cdf931_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第二条（节选）　对劳动安全、卫生的监督管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_507fe8d4dca0_2 : Rule :=
  ⟨"对劳动安全、卫生的监督管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_507fe8d4dca0_2 (e : Evidence) :
    review check_507fe8d4dca0_2 e = .conforms ↔ aligned check_507fe8d4dca0_2 e :=
  aligned_iff check_507fe8d4dca0_2 e
example : tests check_507fe8d4dca0_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十五条（节选）　少数民族代表、归侨代表按照法律规定予以保证。
单类引用要求核对
-/
def check_d2e74a1f21c2_25 : Rule :=
  ⟨"少数民族代表、归侨代表", "按照法律规定", .laws, none, "予以保证"⟩
theorem rule_d2e74a1f21c2_25 (e : Evidence) :
    review check_d2e74a1f21c2_25 e = .conforms ↔ aligned check_d2e74a1f21c2_25 e :=
  aligned_iff check_d2e74a1f21c2_25 e
example : tests check_d2e74a1f21c2_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第十九条（节选）　在海关监管区外查获的非涉税走私物品的处理，依照国家有关规定执行。
单类引用要求核对
-/
def check_cbac84cf4eac_19 : Rule :=
  ⟨"在海关监管区外查获的非涉税走私物品的处理，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_cbac84cf4eac_19 (e : Evidence) :
    review check_cbac84cf4eac_19 e = .conforms ↔ aligned check_cbac84cf4eac_19 e :=
  aligned_iff check_cbac84cf4eac_19 e
example : tests check_cbac84cf4eac_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十三条（节选）　取水许可审批程序和监督管理按照国家有关规定执行。
单类引用要求核对
-/
def check_696461d51eb4_13 : Rule :=
  ⟨"取水许可审批程序和监督管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_696461d51eb4_13 (e : Evidence) :
    review check_696461d51eb4_13 e = .conforms ↔ aligned check_696461d51eb4_13 e :=
  aligned_iff check_696461d51eb4_13 e
example : tests check_696461d51eb4_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第九条（节选）　行政区划的命名、更名，按照国家有关规定审批。
单类引用要求核对
-/
def check_30a7c90e68c7_9 : Rule :=
  ⟨"行政区划的命名、更名，", "按照国家有关规定", .national, none, "审批"⟩
theorem rule_30a7c90e68c7_9 (e : Evidence) :
    review check_30a7c90e68c7_9 e = .conforms ↔ aligned check_30a7c90e68c7_9 e :=
  aligned_iff check_30a7c90e68c7_9 e
example : tests check_30a7c90e68c7_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第十四条（节选）　对供热专项规划中新增的供热区域，供热行政主管部门应当依据相关法律、法规规定，通过招投标方式确定供热单位。
两类引用要求核对
-/
def check_0020b69fd860_14 : Rule :=
  ⟨"对供热专项规划中新增的供热区域，供热行政主管部门应当", "依据相关法律、法规规定", .laws, (some .regulations), "通过招投标方式确定供热单位"⟩
theorem rule_0020b69fd860_14 (e : Evidence) :
    review check_0020b69fd860_14 e = .conforms ↔ aligned check_0020b69fd860_14 e :=
  aligned_iff check_0020b69fd860_14 e
example : tests check_0020b69fd860_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第十八条（节选）　依法应当实行招标的城镇绿化工程，按照国家和省有关规定进行招标。
两类引用要求核对
-/
def check_6dc80aa549da_18 : Rule :=
  ⟨"依法应当实行招标的城镇绿化工程，", "按照国家和省有关规定", .national, (some .provincial), "进行招标"⟩
theorem rule_6dc80aa549da_18 (e : Evidence) :
    review check_6dc80aa549da_18 e = .conforms ↔ aligned check_6dc80aa549da_18 e :=
  aligned_iff check_6dc80aa549da_18 e
example : tests check_6dc80aa549da_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十二条（节选）　对现有钢铁、水泥、化工、石化、有色金属冶炼等重点行业项目，按照国家和省有关规定开展清洁生产审核。
两类引用要求核对
-/
def check_c35d5f74b45e_32 : Rule :=
  ⟨"对现有钢铁、水泥、化工、石化、有色金属冶炼等重点行业项目，", "按照国家和省有关规定", .national, (some .provincial), "开展清洁生产审核"⟩
theorem rule_c35d5f74b45e_32 (e : Evidence) :
    review check_c35d5f74b45e_32 e = .conforms ↔ aligned check_c35d5f74b45e_32 e :=
  aligned_iff check_c35d5f74b45e_32 e
example : tests check_c35d5f74b45e_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第十二条（节选）　存入银行和按照国家规定购买国债的失业保险基金，分别按照城乡居民同期存款利率和国债利息计息。
单类引用要求核对
-/
def check_3aadb7c6210c_12 : Rule :=
  ⟨"存入银行和", "按照国家规定", .national, none, "购买国债的失业保险基金，分别按照城乡居民同期存款利率和国债利息计息"⟩
theorem rule_3aadb7c6210c_12 (e : Evidence) :
    review check_3aadb7c6210c_12 e = .conforms ↔ aligned check_3aadb7c6210c_12 e :=
  aligned_iff check_3aadb7c6210c_12 e
example : tests check_3aadb7c6210c_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十四条（节选）　对见义勇为人员的奖励抚慰金，经税务机关依照国家有关规定核准，免征个人所得税。
单类引用要求核对
-/
def check_d780a4c143d3_14 : Rule :=
  ⟨"对见义勇为人员的奖励抚慰金，经税务机关", "依照国家有关规定", .national, none, "核准，免征个人所得税"⟩
theorem rule_d780a4c143d3_14 (e : Evidence) :
    review check_d780a4c143d3_14 e = .conforms ↔ aligned check_d780a4c143d3_14 e :=
  aligned_iff check_d780a4c143d3_14 e
example : tests check_d780a4c143d3_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四十一条（节选）　从事特殊教育工作的保育教育人员，按照国家规定享受特殊教育津贴补助。
单类引用要求核对
-/
def check_c9f258317277_41 : Rule :=
  ⟨"从事特殊教育工作的保育教育人员，", "按照国家规定", .national, none, "享受特殊教育津贴补助"⟩
theorem rule_c9f258317277_41 (e : Evidence) :
    review check_c9f258317277_41 e = .conforms ↔ aligned check_c9f258317277_41 e :=
  aligned_iff check_c9f258317277_41 e
example : tests check_c9f258317277_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十五条（节选）　各级体育、市场监督管理、专利、版权等部门对在本行政区域内举办的重大体育竞赛活动的名称、徽记、旗帜及吉祥物等标志按照国家有关规定予以保护。
单类引用要求核对
-/
def check_2b8f86fdb8d7_15 : Rule :=
  ⟨"各级体育、市场监督管理、专利、版权等部门对在本行政区域内举办的重大体育竞赛活动的名称、徽记、旗帜及吉祥物等标志", "按照国家有关规定", .national, none, "予以保护"⟩
theorem rule_2b8f86fdb8d7_15 (e : Evidence) :
    review check_2b8f86fdb8d7_15 e = .conforms ↔ aligned check_2b8f86fdb8d7_15 e :=
  aligned_iff check_2b8f86fdb8d7_15 e
example : tests check_2b8f86fdb8d7_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十七条（节选）　体育经营活动的具体项目，由省人民政府根据国家有关规定确定。
单类引用要求核对
-/
def check_2b8f86fdb8d7_17 : Rule :=
  ⟨"体育经营活动的具体项目，由省人民政府", "根据国家有关规定", .national, none, "确定"⟩
theorem rule_2b8f86fdb8d7_17 (e : Evidence) :
    review check_2b8f86fdb8d7_17 e = .conforms ↔ aligned check_2b8f86fdb8d7_17 e :=
  aligned_iff check_2b8f86fdb8d7_17 e
example : tests check_2b8f86fdb8d7_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第二十二条（节选）　市级以上人民政府按照国家有关规定加强对体育基金和体育彩票的管理。
单类引用要求核对
-/
def check_2b8f86fdb8d7_22 : Rule :=
  ⟨"市级以上人民政府", "按照国家有关规定", .national, none, "加强对体育基金和体育彩票的管理"⟩
theorem rule_2b8f86fdb8d7_22 (e : Evidence) :
    review check_2b8f86fdb8d7_22 e = .conforms ↔ aligned check_2b8f86fdb8d7_22 e :=
  aligned_iff check_2b8f86fdb8d7_22 e
example : tests check_2b8f86fdb8d7_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十五条（节选）　企业、事业单位进行技术转让以及在技术转让过程中发生的与技术转让有关的技术培训、技术咨询、技术服务所取得的收入，按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_41c39ffe8a20_15 : Rule :=
  ⟨"企业、事业单位进行技术转让以及在技术转让过程中发生的与技术转让有关的技术培训、技术咨询、技术服务所取得的收入，", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_41c39ffe8a20_15 (e : Evidence) :
    review check_41c39ffe8a20_15 e = .conforms ↔ aligned check_41c39ffe8a20_15 e :=
  aligned_iff check_41c39ffe8a20_15 e
example : tests check_41c39ffe8a20_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十七条（节选）　农业技术推广机构、农业科研单位和有关学校开展技术物资结合的经营服务和举办为农业服务的企业，按照国家有关规定享受减免税待遇和银行优惠贷款，各级财政在支农周转金中安排一定数额给予扶持。
单类引用要求核对
-/
def check_32defba479e6_27 : Rule :=
  ⟨"农业技术推广机构、农业科研单位和有关学校开展技术物资结合的经营服务和举办为农业服务的企业，", "按照国家有关规定", .national, none, "享受减免税待遇和银行优惠贷款，各级财政在支农周转金中安排一定数额给予扶持"⟩
theorem rule_32defba479e6_27 (e : Evidence) :
    review check_32defba479e6_27 e = .conforms ↔ aligned check_32defba479e6_27 e :=
  aligned_iff check_32defba479e6_27 e
example : tests check_32defba479e6_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第十条（节选）　基层工会组织依照法律、行政法规的规定取得社会团体法人资格。
两类引用要求核对
-/
def check_d70e081f13f4_10 : Rule :=
  ⟨"基层工会组织", "依照法律、行政法规的规定", .laws, (some .administrative), "取得社会团体法人资格"⟩
theorem rule_d70e081f13f4_10 (e : Evidence) :
    review check_d70e081f13f4_10 e = .conforms ↔ aligned check_d70e081f13f4_10 e :=
  aligned_iff check_d70e081f13f4_10 e
example : tests check_d70e081f13f4_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十九条（节选）　依照国家和省的有关规定，有研究开发、生产经营、经费使用、内部机构设置、人员聘用等方面的自主权。
两类引用要求核对
-/
def check_6624395082bc_29 : Rule :=
  ⟨"", "依照国家和省的有关规定", .national, (some .provincial), "有研究开发、生产经营、经费使用、内部机构设置、人员聘用等方面的自主权"⟩
theorem rule_6624395082bc_29 (e : Evidence) :
    review check_6624395082bc_29 e = .conforms ↔ aligned check_6624395082bc_29 e :=
  aligned_iff check_6624395082bc_29 e
example : tests check_6624395082bc_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第十九条（节选）　侵占、挪用红十字会经费、财产以及捐赠款物的，按照有关法律、法规规定处理。
两类引用要求核对
-/
def check_1a986b50da23_19 : Rule :=
  ⟨"侵占、挪用红十字会经费、财产以及捐赠款物的，", "按照有关法律、法规规定", .laws, (some .regulations), "处理"⟩
theorem rule_1a986b50da23_19 (e : Evidence) :
    review check_1a986b50da23_19 e = .conforms ↔ aligned check_1a986b50da23_19 e :=
  aligned_iff check_1a986b50da23_19 e
example : tests check_1a986b50da23_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十六条（节选）　河道、水库管理范围由县以上水行政主管部门按照国家和省的规定划定，报本级人民政府批准。
两类引用要求核对
-/
def check_74cae7631d21_16 : Rule :=
  ⟨"河道、水库管理范围由县以上水行政主管部门", "按照国家和省的规定", .national, (some .provincial), "划定，报本级人民政府批准"⟩
theorem rule_74cae7631d21_16 (e : Evidence) :
    review check_74cae7631d21_16 e = .conforms ↔ aligned check_74cae7631d21_16 e :=
  aligned_iff check_74cae7631d21_16 e
example : tests check_74cae7631d21_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二十九条（节选）　因工程质量问题造成损害要求赔偿的，依据法律规定执行。
单类引用要求核对
-/
def check_9b8b0c46fd08_29 : Rule :=
  ⟨"因工程质量问题造成损害要求赔偿的，", "依据法律规定", .laws, none, "执行"⟩
theorem rule_9b8b0c46fd08_29 (e : Evidence) :
    review check_9b8b0c46fd08_29 e = .conforms ↔ aligned check_9b8b0c46fd08_29 e :=
  aligned_iff check_9b8b0c46fd08_29 e
example : tests check_9b8b0c46fd08_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第三十二条（节选）　从事房屋建筑工程和市政基础设施工程质量监督的机构，必须按照国家有关规定经省人民政府建设行政管理部门考核；
单类引用要求核对
-/
def check_9b8b0c46fd08_32 : Rule :=
  ⟨"从事房屋建筑工程和市政基础设施工程质量监督的机构，必须", "按照国家有关规定", .national, none, "经省人民政府建设行政管理部门考核"⟩
theorem rule_9b8b0c46fd08_32 (e : Evidence) :
    review check_9b8b0c46fd08_32 e = .conforms ↔ aligned check_9b8b0c46fd08_32 e :=
  aligned_iff check_9b8b0c46fd08_32 e
example : tests check_9b8b0c46fd08_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第三十五条（节选）　发生重大工程质量事故，按照国家和省有关规定处理。
两类引用要求核对
-/
def check_9b8b0c46fd08_35 : Rule :=
  ⟨"发生重大工程质量事故，", "按照国家和省有关规定", .national, (some .provincial), "处理"⟩
theorem rule_9b8b0c46fd08_35 (e : Evidence) :
    review check_9b8b0c46fd08_35 e = .conforms ↔ aligned check_9b8b0c46fd08_35 e :=
  aligned_iff check_9b8b0c46fd08_35 e
example : tests check_9b8b0c46fd08_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第十六条（节选）　技术合同的价款、报酬或者使用费结算支付办法，按照国家有关规定执行。
单类引用要求核对
-/
def check_7edd109c8392_16 : Rule :=
  ⟨"技术合同的价款、报酬或者使用费结算支付办法，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_7edd109c8392_16 (e : Evidence) :
    review check_7edd109c8392_16 e = .conforms ↔ aligned check_7edd109c8392_16 e :=
  aligned_iff check_7edd109c8392_16 e
example : tests check_7edd109c8392_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十四条（节选）　散居少数民族职工参加本民族的重大节日活动，其所在单位应当按照国家有关规定准假并照常支付工资。
单类引用要求核对
-/
def check_9c78eff26d9c_24 : Rule :=
  ⟨"散居少数民族职工参加本民族的重大节日活动，其所在单位应当", "按照国家有关规定", .national, none, "准假并照常支付工资"⟩
theorem rule_9c78eff26d9c_24 (e : Evidence) :
    review check_9c78eff26d9c_24 e = .conforms ↔ aligned check_9c78eff26d9c_24 e :=
  aligned_iff check_9c78eff26d9c_24 e
example : tests check_9c78eff26d9c_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第十四条（节选）　从事演出、音像、文物、电影和互联网上网服务经营活动的，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_808fd3eea8c1_14 : Rule :=
  ⟨"从事演出、音像、文物、电影和互联网上网服务经营活动的，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_808fd3eea8c1_14 (e : Evidence) :
    review check_808fd3eea8c1_14 e = .conforms ↔ aligned check_808fd3eea8c1_14 e :=
  aligned_iff check_808fd3eea8c1_14 e
example : tests check_808fd3eea8c1_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二十四条（节选）　对演出、音像、文物、电影和互联网上网服务经营活动中的违法行为，由有关部门按照相关法律、法规的规定处罚。
两类引用要求核对
-/
def check_808fd3eea8c1_24 : Rule :=
  ⟨"对演出、音像、文物、电影和互联网上网服务经营活动中的违法行为，由有关部门", "按照相关法律、法规的规定", .laws, (some .regulations), "处罚"⟩
theorem rule_808fd3eea8c1_24 (e : Evidence) :
    review check_808fd3eea8c1_24 e = .conforms ↔ aligned check_808fd3eea8c1_24 e :=
  aligned_iff check_808fd3eea8c1_24 e
example : tests check_808fd3eea8c1_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第三十三条（节选）　依法在工商行政管理部门登记的经营性民办培训机构的管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_91b213a26f54_33 : Rule :=
  ⟨"依法在工商行政管理部门登记的经营性民办培训机构的管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_91b213a26f54_33 (e : Evidence) :
    review check_91b213a26f54_33 e = .conforms ↔ aligned check_91b213a26f54_33 e :=
  aligned_iff check_91b213a26f54_33 e
example : tests check_91b213a26f54_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第三十四条（节选）　公益性为主的水利工程的管理、养护、维修以及更新改造经费由本级人民政府按照国家有关规定纳入财政预算。
单类引用要求核对
-/
def check_9e757a629462_34 : Rule :=
  ⟨"公益性为主的水利工程的管理、养护、维修以及更新改造经费由本级人民政府", "按照国家有关规定", .national, none, "纳入财政预算"⟩
theorem rule_9e757a629462_34 (e : Evidence) :
    review check_9e757a629462_34 e = .conforms ↔ aligned check_9e757a629462_34 e :=
  aligned_iff check_9e757a629462_34 e
example : tests check_9e757a629462_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十七条（节选）　生产建设项目的水土保持方案编制和审批程序，按照国家有关规定执行。
单类引用要求核对
-/
def check_f7223c0aa50d_17 : Rule :=
  ⟨"生产建设项目的水土保持方案编制和审批程序，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_f7223c0aa50d_17 (e : Evidence) :
    review check_f7223c0aa50d_17 e = .conforms ↔ aligned check_f7223c0aa50d_17 e :=
  aligned_iff check_f7223c0aa50d_17 e
example : tests check_f7223c0aa50d_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第八条（节选）　河道名录的编制和公布，按照国家有关规定执行。
单类引用要求核对
-/
def check_5f86fcfe0080_8 : Rule :=
  ⟨"河道名录的编制和公布，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5f86fcfe0080_8 (e : Evidence) :
    review check_5f86fcfe0080_8 e = .conforms ↔ aligned check_5f86fcfe0080_8 e :=
  aligned_iff check_5f86fcfe0080_8 e
example : tests check_5f86fcfe0080_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第七条（节选）　总河长、河长的具体设立和调整，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_a4039624d036_7 : Rule :=
  ⟨"总河长、河长的具体设立和调整，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_a4039624d036_7 (e : Evidence) :
    review check_a4039624d036_7 e = .conforms ↔ aligned check_a4039624d036_7 e :=
  aligned_iff check_a4039624d036_7 e
example : tests check_a4039624d036_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二十四条（节选）　涉及国家安全、国家秘密不适宜招标的测绘地理信息项目，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_fa85c2912a87_24 : Rule :=
  ⟨"涉及国家安全、国家秘密不适宜招标的测绘地理信息项目，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_fa85c2912a87_24 (e : Evidence) :
    review check_fa85c2912a87_24 e = .conforms ↔ aligned check_fa85c2912a87_24 e :=
  aligned_iff check_fa85c2912a87_24 e
example : tests check_fa85c2912a87_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十条（节选）　经营者向消费者提供商品或者服务，应当按照法律、法规的规定，与消费者的约定或者向消费者作出的承诺履行义务。
两类引用要求核对
-/
def check_7a9adcfda7c8_10 : Rule :=
  ⟨"经营者向消费者提供商品或者服务，应当", "按照法律、法规的规定", .laws, (some .regulations), "与消费者的约定或者向消费者作出的承诺履行义务"⟩
theorem rule_7a9adcfda7c8_10 (e : Evidence) :
    review check_7a9adcfda7c8_10 e = .conforms ↔ aligned check_7a9adcfda7c8_10 e :=
  aligned_iff check_7a9adcfda7c8_10 e
example : tests check_7a9adcfda7c8_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第八条（节选）　省、市、县人民政府按照国家和省的有关规定，对在知识产权保护工作中作出突出贡献的集体和个人给予表彰。
两类引用要求核对
-/
def check_250f920bf3a6_8 : Rule :=
  ⟨"省、市、县人民政府", "按照国家和省的有关规定", .national, (some .provincial), "对在知识产权保护工作中作出突出贡献的集体和个人给予表彰"⟩
theorem rule_250f920bf3a6_8 (e : Evidence) :
    review check_250f920bf3a6_8 e = .conforms ↔ aligned check_250f920bf3a6_8 e :=
  aligned_iff check_250f920bf3a6_8 e
example : tests check_250f920bf3a6_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十九条（节选）　捐赠财物用于科学技术公益性事业的，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_a273af02f0cb_29 : Rule :=
  ⟨"捐赠财物用于科学技术公益性事业的，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_a273af02f0cb_29 (e : Evidence) :
    review check_a273af02f0cb_29 e = .conforms ↔ aligned check_a273af02f0cb_29 e :=
  aligned_iff check_a273af02f0cb_29 e
example : tests check_a273af02f0cb_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第三十二条（节选）　对在科协工作和科学技术活动中作出突出贡献的组织和个人，按照国家和本省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_a273af02f0cb_32 : Rule :=
  ⟨"对在科协工作和科学技术活动中作出突出贡献的组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_a273af02f0cb_32 (e : Evidence) :
    review check_a273af02f0cb_32 e = .conforms ↔ aligned check_a273af02f0cb_32 e :=
  aligned_iff check_a273af02f0cb_32 e
example : tests check_a273af02f0cb_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二条（节选）　突发事件的等级和分级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_d8ce8b1f2201_2 : Rule :=
  ⟨"突发事件的等级和分级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_d8ce8b1f2201_2 (e : Evidence) :
    review check_d8ce8b1f2201_2 e = .conforms ↔ aligned check_d8ce8b1f2201_2 e :=
  aligned_iff check_d8ce8b1f2201_2 e
example : tests check_d8ce8b1f2201_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十一条（节选）　按照国家有关规定，对非营利性养老机构建设全额免征行政事业性收费，对营利性养老机构建设减半征收有关行政事业性收费，对养老机构提供的养老服务应当按照标准下限征收行政事业性收费。
单类引用要求核对
-/
def check_02b3454c6206_31 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "对非营利性养老机构建设全额免征行政事业性收费，对营利性养老机构建设减半征收有关行政事业性收费，对养老机构提供的养老服务应当按照标准下限征收行政事业性收费"⟩
theorem rule_02b3454c6206_31 (e : Evidence) :
    review check_02b3454c6206_31 e = .conforms ↔ aligned check_02b3454c6206_31 e :=
  aligned_iff check_02b3454c6206_31 e
example : tests check_02b3454c6206_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十六条（节选）　对在省级以上职业技能竞赛中获奖的选手，按照国家和省有关规定授予称号、晋升职业技能等级。
两类引用要求核对
-/
def check_b0b24fbeb586_16 : Rule :=
  ⟨"对在省级以上职业技能竞赛中获奖的选手，", "按照国家和省有关规定", .national, (some .provincial), "授予称号、晋升职业技能等级"⟩
theorem rule_b0b24fbeb586_16 (e : Evidence) :
    review check_b0b24fbeb586_16 e = .conforms ↔ aligned check_b0b24fbeb586_16 e :=
  aligned_iff check_b0b24fbeb586_16 e
example : tests check_b0b24fbeb586_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第二十四条（节选）　职业学校、职业培训机构和符合国家规定的专门机构应当按照国家有关规定，严格施行学历证书及其他学业证书、培训证书、职业资格证书和职业技能等级证书制度。
单类引用要求核对
-/
def check_b0b24fbeb586_24 : Rule :=
  ⟨"职业学校、职业培训机构和符合国家规定的专门机构应当", "按照国家有关规定", .national, none, "严格施行学历证书及其他学业证书、培训证书、职业资格证书和职业技能等级证书制度"⟩
theorem rule_b0b24fbeb586_24 (e : Evidence) :
    review check_b0b24fbeb586_24 e = .conforms ↔ aligned check_b0b24fbeb586_24 e :=
  aligned_iff check_b0b24fbeb586_24 e
example : tests check_b0b24fbeb586_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第四条（节选）　省、市、县人民政府部门领导所属机构的行政执法工作，并依照法律、行政法规的规定指导或者领导下级部门的行政执法工作。
两类引用要求核对
-/
def check_3c0159d4cd24_4 : Rule :=
  ⟨"省、市、县人民政府部门领导所属机构的行政执法工作，并", "依照法律、行政法规的规定", .laws, (some .administrative), "指导或者领导下级部门的行政执法工作"⟩
theorem rule_3c0159d4cd24_4 (e : Evidence) :
    review check_3c0159d4cd24_4 e = .conforms ↔ aligned check_3c0159d4cd24_4 e :=
  aligned_iff check_3c0159d4cd24_4 e
example : tests check_3c0159d4cd24_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第七条（节选）　出口商品、出版古籍和文学书籍及其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_f7b27afeea21_7 : Rule :=
  ⟨"出口商品、出版古籍和文学书籍及其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_f7b27afeea21_7 (e : Evidence) :
    review check_f7b27afeea21_7 e = .conforms ↔ aligned check_f7b27afeea21_7 e :=
  aligned_iff check_f7b27afeea21_7 e
example : tests check_f7b27afeea21_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第四十三条（节选）　道路运输价格形式、收费项目和标准，按照国家、省的规定执行。
两类引用要求核对
-/
def check_6d5bdf5144eb_43 : Rule :=
  ⟨"道路运输价格形式、收费项目和标准，", "按照国家、省的规定", .national, (some .provincial), "执行"⟩
theorem rule_6d5bdf5144eb_43 (e : Evidence) :
    review check_6d5bdf5144eb_43 e = .conforms ↔ aligned check_6d5bdf5144eb_43 e :=
  aligned_iff check_6d5bdf5144eb_43 e
example : tests check_6d5bdf5144eb_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第四条（节选）　按照国家有关规定设立的市、县邮政管理部门负责对本辖区的邮政普遍服务和邮政市场实施监督管理。
单类引用要求核对
-/
def check_d654b16c1caf_4 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "设立的市、县邮政管理部门负责对本辖区的邮政普遍服务和邮政市场实施监督管理"⟩
theorem rule_d654b16c1caf_4 (e : Evidence) :
    review check_d654b16c1caf_4 e = .conforms ↔ aligned check_d654b16c1caf_4 e :=
  aligned_iff check_d654b16c1caf_4 e
example : tests check_d654b16c1caf_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第十六条（节选）　省邮政管理部门应当按照国家有关规定，根据经济社会发展的需要，对省内邮件全程时限标准适时调整。
单类引用要求核对
-/
def check_d654b16c1caf_16 : Rule :=
  ⟨"省邮政管理部门应当", "按照国家有关规定", .national, none, "根据经济社会发展的需要，对省内邮件全程时限标准适时调整"⟩
theorem rule_d654b16c1caf_16 (e : Evidence) :
    review check_d654b16c1caf_16 e = .conforms ↔ aligned check_d654b16c1caf_16 e :=
  aligned_iff check_d654b16c1caf_16 e
example : tests check_d654b16c1caf_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第六条（节选）　中国人民银行派出机构按照国家有关规定承担防范化解系统性金融风险、维护金融稳定的责任。
单类引用要求核对
-/
def check_319c27a2b260_6 : Rule :=
  ⟨"中国人民银行派出机构", "按照国家有关规定", .national, none, "承担防范化解系统性金融风险、维护金融稳定的责任"⟩
theorem rule_319c27a2b260_6 (e : Evidence) :
    review check_319c27a2b260_6 e = .conforms ↔ aligned check_319c27a2b260_6 e :=
  aligned_iff check_319c27a2b260_6 e
example : tests check_319c27a2b260_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十二条（节选）　上市公司因欺诈发行、不满足交易标准要求、重大违法行为等造成暂停或者终止上市的，国务院证券监督管理机构的派出机构按照国家有关规定负责开展风险处置，加强风险动态监测，做好投资者关系管理工作。
单类引用要求核对
-/
def check_319c27a2b260_22 : Rule :=
  ⟨"上市公司因欺诈发行、不满足交易标准要求、重大违法行为等造成暂停或者终止上市的，国务院证券监督管理机构的派出机构", "按照国家有关规定", .national, none, "负责开展风险处置，加强风险动态监测，做好投资者关系管理工作"⟩
theorem rule_319c27a2b260_22 (e : Evidence) :
    review check_319c27a2b260_22 e = .conforms ↔ aligned check_319c27a2b260_22 e :=
  aligned_iff check_319c27a2b260_22 e
example : tests check_319c27a2b260_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
