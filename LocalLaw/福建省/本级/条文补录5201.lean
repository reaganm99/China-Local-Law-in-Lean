import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十一条（节选）　实验区按照国家有关规定，实施促进投资、贸易和金融的财税政策。
单类引用要求核对
-/
def check_f566009be44a_41 : Rule :=
  ⟨"实验区", "按照国家有关规定", .national, none, "实施促进投资、贸易和金融的财税政策"⟩
theorem rule_f566009be44a_41 (e : Evidence) :
    review check_f566009be44a_41 e = .conforms ↔ aligned check_f566009be44a_41 e :=
  aligned_iff check_f566009be44a_41 e
example : tests check_f566009be44a_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第三条（节选）　主席、副主席依照法律规定选举产生，任期同本级人民代表大会每届任期相同。
单类引用要求核对
-/
def check_69dc0f3d9009_3 : Rule :=
  ⟨"主席、副主席", "依照法律规定", .laws, none, "选举产生，任期同本级人民代表大会每届任期相同"⟩
theorem rule_69dc0f3d9009_3 (e : Evidence) :
    review check_69dc0f3d9009_3 e = .conforms ↔ aligned check_69dc0f3d9009_3 e :=
  aligned_iff check_69dc0f3d9009_3 e
example : tests check_69dc0f3d9009_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第二十五条（节选）　县级以上地方人民政府按照国家以及本省有关规定通过购买服务、财政补贴等方式，支持经营性人力资源服务机构提供公益性人力资源服务。
两类引用要求核对
-/
def check_863a85107256_25 : Rule :=
  ⟨"县级以上地方人民政府", "按照国家以及本省有关规定", .national, (some .provincial), "通过购买服务、财政补贴等方式，支持经营性人力资源服务机构提供公益性人力资源服务"⟩
theorem rule_863a85107256_25 (e : Evidence) :
    review check_863a85107256_25 e = .conforms ↔ aligned check_863a85107256_25 e :=
  aligned_iff check_863a85107256_25 e
example : tests check_863a85107256_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第四十一条（节选）　外国人在本省求职或者本省用人单位招用外国人，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_863a85107256_41 : Rule :=
  ⟨"外国人在本省求职或者本省用人单位招用外国人，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_863a85107256_41 (e : Evidence) :
    review check_863a85107256_41 e = .conforms ↔ aligned check_863a85107256_41 e :=
  aligned_iff check_863a85107256_41 e
example : tests check_863a85107256_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第五十五条（节选）　常务委员会会议通过的地方性法规和批准设区的市的地方性法规，依照有关法律法规的规定报全国人民代表大会常务委员会和国务院备案。
两类引用要求核对
-/
def check_4a0f2003a56d_55 : Rule :=
  ⟨"常务委员会会议通过的地方性法规和批准设区的市的地方性法规，", "依照有关法律法规的规定", .laws, (some .regulations), "报全国人民代表大会常务委员会和国务院备案"⟩
theorem rule_4a0f2003a56d_55 (e : Evidence) :
    review check_4a0f2003a56d_55 e = .conforms ↔ aligned check_4a0f2003a56d_55 e :=
  aligned_iff check_4a0f2003a56d_55 e
example : tests check_4a0f2003a56d_55 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十二条（节选）　体育竞赛和体育表演的名称、徽记、旗帜及吉祥物，按照国家有关规定予以保护。
单类引用要求核对
-/
def check_a3a2749317dd_12 : Rule :=
  ⟨"体育竞赛和体育表演的名称、徽记、旗帜及吉祥物，", "按照国家有关规定", .national, none, "予以保护"⟩
theorem rule_a3a2749317dd_12 (e : Evidence) :
    review check_a3a2749317dd_12 e = .conforms ↔ aligned check_a3a2749317dd_12 e :=
  aligned_iff check_a3a2749317dd_12 e
example : tests check_a3a2749317dd_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第十二条（节选）　因国家建设需要拆迁华侨投资企业和征用华侨投资开发农业用地的，应根据国家和本省的有关规定，给予相应的经济补偿。
两类引用要求核对
-/
def check_00e72ec6a4c3_12 : Rule :=
  ⟨"因国家建设需要拆迁华侨投资企业和征用华侨投资开发农业用地的，应", "根据国家和本省的有关规定", .national, (some .provincial), "给予相应的经济补偿"⟩
theorem rule_00e72ec6a4c3_12 (e : Evidence) :
    review check_00e72ec6a4c3_12 e = .conforms ↔ aligned check_00e72ec6a4c3_12 e :=
  aligned_iff check_00e72ec6a4c3_12 e
example : tests check_00e72ec6a4c3_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第六条（节选）　公路划定为城市道路的，依照国家有关规定实施城市道路的路政管理。
单类引用要求核对
-/
def check_aafcd7199ffd_6 : Rule :=
  ⟨"公路划定为城市道路的，", "依照国家有关规定", .national, none, "实施城市道路的路政管理"⟩
theorem rule_aafcd7199ffd_6 (e : Evidence) :
    review check_aafcd7199ffd_6 e = .conforms ↔ aligned check_aafcd7199ffd_6 e :=
  aligned_iff check_aafcd7199ffd_6 e
example : tests check_aafcd7199ffd_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十八条（节选）　用于农业项目的预算外资金、支援不发达地区资金，依照国家和省的有关规定安排使用。
两类引用要求核对
-/
def check_f9c95c2d7e41_18 : Rule :=
  ⟨"用于农业项目的预算外资金、支援不发达地区资金，", "依照国家和省的有关规定", .national, (some .provincial), "安排使用"⟩
theorem rule_f9c95c2d7e41_18 (e : Evidence) :
    review check_f9c95c2d7e41_18 e = .conforms ↔ aligned check_f9c95c2d7e41_18 e :=
  aligned_iff check_f9c95c2d7e41_18 e
example : tests check_f9c95c2d7e41_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第十九条（节选）　耕地开发、育林、水利建设等各项农业专项基金的使用，依照国家和省的有关规定执行。
两类引用要求核对
-/
def check_f9c95c2d7e41_19 : Rule :=
  ⟨"耕地开发、育林、水利建设等各项农业专项基金的使用，", "依照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f9c95c2d7e41_19 (e : Evidence) :
    review check_f9c95c2d7e41_19 e = .conforms ↔ aligned check_f9c95c2d7e41_19 e :=
  aligned_iff check_f9c95c2d7e41_19 e
example : tests check_f9c95c2d7e41_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十九条（节选）　农民专业合作社整车合法装载鲜活农产品的车辆及进行跨区作业的农业机械按照国家和本省的有关规定免缴道路通行费。
两类引用要求核对
-/
def check_a8884e08eb54_29 : Rule :=
  ⟨"农民专业合作社整车合法装载鲜活农产品的车辆及进行跨区作业的农业机械", "按照国家和本省的有关规定", .national, (some .provincial), "免缴道路通行费"⟩
theorem rule_a8884e08eb54_29 (e : Evidence) :
    review check_a8884e08eb54_29 e = .conforms ↔ aligned check_a8884e08eb54_29 e :=
  aligned_iff check_a8884e08eb54_29 e
example : tests check_a8884e08eb54_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十五条（节选）　海关按照国家有关规定，凭捐赠物资清单和确认文件审核验放。
单类引用要求核对
-/
def check_6549541c9c36_15 : Rule :=
  ⟨"海关", "按照国家有关规定", .national, none, "凭捐赠物资清单和确认文件审核验放"⟩
theorem rule_6549541c9c36_15 (e : Evidence) :
    review check_6549541c9c36_15 e = .conforms ↔ aligned check_6549541c9c36_15 e :=
  aligned_iff check_6549541c9c36_15 e
example : tests check_6549541c9c36_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十六条（节选）　捐赠人捐赠财产兴办公益事业，依照法律、法规的规定享受税收方面的优惠。
两类引用要求核对
-/
def check_6549541c9c36_16 : Rule :=
  ⟨"捐赠人捐赠财产兴办公益事业，", "依照法律、法规的规定", .laws, (some .regulations), "享受税收方面的优惠"⟩
theorem rule_6549541c9c36_16 (e : Evidence) :
    review check_6549541c9c36_16 e = .conforms ↔ aligned check_6549541c9c36_16 e :=
  aligned_iff check_6549541c9c36_16 e
example : tests check_6549541c9c36_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四十七条（节选）　电器电子、机动车、铅蓄电池、动力电池等产品的生产者应当按照国家规定，以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系。
单类引用要求核对
-/
def check_6ab292aad60d_47 : Rule :=
  ⟨"电器电子、机动车、铅蓄电池、动力电池等产品的生产者应当", "按照国家规定", .national, none, "以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系"⟩
theorem rule_6ab292aad60d_47 (e : Evidence) :
    review check_6ab292aad60d_47 e = .conforms ↔ aligned check_6ab292aad60d_47 e :=
  aligned_iff check_6ab292aad60d_47 e
example : tests check_6ab292aad60d_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十九条（节选）　电器电子产品生产者应当按照国家规定，以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系。
单类引用要求核对
-/
def check_d29a035b8004_29 : Rule :=
  ⟨"电器电子产品生产者应当", "按照国家规定", .national, none, "以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系"⟩
theorem rule_d29a035b8004_29 (e : Evidence) :
    review check_d29a035b8004_29 e = .conforms ↔ aligned check_d29a035b8004_29 e :=
  aligned_iff check_d29a035b8004_29 e
example : tests check_d29a035b8004_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第七十二条（节选）　城乡建筑垃圾的管理按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_d29a035b8004_72 : Rule :=
  ⟨"城乡建筑垃圾的管理", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d29a035b8004_72 (e : Evidence) :
    review check_d29a035b8004_72 e = .conforms ↔ aligned check_d29a035b8004_72 e :=
  aligned_iff check_d29a035b8004_72 e
example : tests check_d29a035b8004_72 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创建清洁、优美、文明的现代化城市，根据有关法律、法规规定，结合本省实际，制定本办法。
两类引用要求核对
-/
def check_a67a2579b4a4_1 : Rule :=
  ⟨"为加强城市市容和环境卫生管理，创建清洁、优美、文明的现代化城市，", "根据有关法律、法规规定", .laws, (some .regulations), "结合本省实际，制定本办法"⟩
theorem rule_a67a2579b4a4_1 (e : Evidence) :
    review check_a67a2579b4a4_1 e = .conforms ↔ aligned check_a67a2579b4a4_1 e :=
  aligned_iff check_a67a2579b4a4_1 e
example : tests check_a67a2579b4a4_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十条（节选）　省人民政府根据国家规定，结合本省经济社会发展状况、失业保险基金的承受能力等因素逐步提高失业保险金标准。
单类引用要求核对
-/
def check_0bf2f3cfdc27_20 : Rule :=
  ⟨"省人民政府", "根据国家规定", .national, none, "结合本省经济社会发展状况、失业保险基金的承受能力等因素逐步提高失业保险金标准"⟩
theorem rule_0bf2f3cfdc27_20 (e : Evidence) :
    review check_0bf2f3cfdc27_20 e = .conforms ↔ aligned check_0bf2f3cfdc27_20 e :=
  aligned_iff check_0bf2f3cfdc27_20 e
example : tests check_0bf2f3cfdc27_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第八条（节选）　应急管理部门、乡镇人民政府、街道办事处、功能区管理机构可以按照国家有关规定配备应急管理综合行政执法技术检查员，协助开展行政执法工作，所需经费依法予以保障。
单类引用要求核对
-/
def check_9fd29a9da5cc_8 : Rule :=
  ⟨"应急管理部门、乡镇人民政府、街道办事处、功能区管理机构可以", "按照国家有关规定", .national, none, "配备应急管理综合行政执法技术检查员，协助开展行政执法工作，所需经费依法予以保障"⟩
theorem rule_9fd29a9da5cc_8 (e : Evidence) :
    review check_9fd29a9da5cc_8 e = .conforms ↔ aligned check_9fd29a9da5cc_8 e :=
  aligned_iff check_9fd29a9da5cc_8 e
example : tests check_9fd29a9da5cc_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第六十一条（节选）　特别重大生产安全事故调查处理按照国家有关规定进行。
单类引用要求核对
-/
def check_9fd29a9da5cc_61 : Rule :=
  ⟨"特别重大生产安全事故调查处理", "按照国家有关规定", .national, none, "进行"⟩
theorem rule_9fd29a9da5cc_61 (e : Evidence) :
    review check_9fd29a9da5cc_61 e = .conforms ↔ aligned check_9fd29a9da5cc_61 e :=
  aligned_iff check_9fd29a9da5cc_61 e
example : tests check_9fd29a9da5cc_61 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二十七条（节选）　会计人员工作调动或者离职，应当按照国家规定办清移交手续；
单类引用要求核对
-/
def check_f07590512103_27 : Rule :=
  ⟨"会计人员工作调动或者离职，应当", "按照国家规定", .national, none, "办清移交手续"⟩
theorem rule_f07590512103_27 (e : Evidence) :
    review check_f07590512103_27 e = .conforms ↔ aligned check_f07590512103_27 e :=
  aligned_iff check_f07590512103_27 e
example : tests check_f07590512103_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第十八条（节选）　机关工会根据国家和本省有关规定配备相应专（兼）职工会工作人员。
两类引用要求核对
-/
def check_e6a3cf3b0c02_18 : Rule :=
  ⟨"机关工会", "根据国家和本省有关规定", .national, (some .provincial), "配备相应专（兼）职工会工作人员"⟩
theorem rule_e6a3cf3b0c02_18 (e : Evidence) :
    review check_e6a3cf3b0c02_18 e = .conforms ↔ aligned check_e6a3cf3b0c02_18 e :=
  aligned_iff check_e6a3cf3b0c02_18 e
example : tests check_e6a3cf3b0c02_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十五条（节选）　工会依照国家规定对新建、扩建、改建工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用的情况进行监督。
单类引用要求核对
-/
def check_e6a3cf3b0c02_35 : Rule :=
  ⟨"工会", "依照国家规定", .national, none, "对新建、扩建、改建工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用的情况进行监督"⟩
theorem rule_e6a3cf3b0c02_35 (e : Evidence) :
    review check_e6a3cf3b0c02_35 e = .conforms ↔ aligned check_e6a3cf3b0c02_35 e :=
  aligned_iff check_e6a3cf3b0c02_35 e
example : tests check_e6a3cf3b0c02_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五十一条（节选）　县级以上地方工会、产业工会机关及其所属事业单位离休、退休人员的费用，按照国家有关规定执行。
单类引用要求核对
-/
def check_e6a3cf3b0c02_51 : Rule :=
  ⟨"县级以上地方工会、产业工会机关及其所属事业单位离休、退休人员的费用，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e6a3cf3b0c02_51 (e : Evidence) :
    review check_e6a3cf3b0c02_51 e = .conforms ↔ aligned check_e6a3cf3b0c02_51 e :=
  aligned_iff check_e6a3cf3b0c02_51 e
example : tests check_e6a3cf3b0c02_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十七条（节选）　在国家机关和国有企业、事业单位工作的归侨、侨眷出境探望父母、配偶的，其探亲假期和工资、旅费待遇，按照国家及本省有关规定办理；
两类引用要求核对
-/
def check_1d876f5b6e0a_27 : Rule :=
  ⟨"在国家机关和国有企业、事业单位工作的归侨、侨眷出境探望父母、配偶的，其探亲假期和工资、旅费待遇，", "按照国家及本省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_1d876f5b6e0a_27 (e : Evidence) :
    review check_1d876f5b6e0a_27 e = .conforms ↔ aligned check_1d876f5b6e0a_27 e :=
  aligned_iff check_1d876f5b6e0a_27 e
example : tests check_1d876f5b6e0a_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第二十五条（节选）　残疾人就业保障金由各级地方税务机关统一征收，纳入各级财政预算，其使用、管理按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_1b7ae0a399a8_25 : Rule :=
  ⟨"残疾人就业保障金由各级地方税务机关统一征收，纳入各级财政预算，其使用、管理", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_1b7ae0a399a8_25 (e : Evidence) :
    review check_1b7ae0a399a8_25 e = .conforms ↔ aligned check_1b7ae0a399a8_25 e :=
  aligned_iff check_1b7ae0a399a8_25 e
example : tests check_1b7ae0a399a8_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十六条（节选）　约定或者承诺的内容不利于维护消费者合法权益且对经营者义务的要求低于法律、法规强制性规定的，按照法律、法规的规定履行。
两类引用要求核对
-/
def check_daa5c4dc28a9_16 : Rule :=
  ⟨"约定或者承诺的内容不利于维护消费者合法权益且对经营者义务的要求低于法律、法规强制性规定的，", "按照法律、法规的规定", .laws, (some .regulations), "履行"⟩
theorem rule_daa5c4dc28a9_16 (e : Evidence) :
    review check_daa5c4dc28a9_16 e = .conforms ↔ aligned check_daa5c4dc28a9_16 e :=
  aligned_iff check_daa5c4dc28a9_16 e
example : tests check_daa5c4dc28a9_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第七条（节选）　国家重点保护野生动物、省重点保护野生动物、三有保护野生动物名录，按照国家有关规定执行。
单类引用要求核对
-/
def check_428e7be28098_7 : Rule :=
  ⟨"国家重点保护野生动物、省重点保护野生动物、三有保护野生动物名录，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_428e7be28098_7 (e : Evidence) :
    review check_428e7be28098_7 e = .conforms ↔ aligned check_428e7be28098_7 e :=
  aligned_iff check_428e7be28098_7 e
example : tests check_428e7be28098_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十九条（节选）　新兵交接、输送的具体工作，按照国家有关规定执行。
单类引用要求核对
-/
def check_39a786f2b6fd_19 : Rule :=
  ⟨"新兵交接、输送的具体工作，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_39a786f2b6fd_19 (e : Evidence) :
    review check_39a786f2b6fd_19 e = .conforms ↔ aligned check_39a786f2b6fd_19 e :=
  aligned_iff check_39a786f2b6fd_19 e
example : tests check_39a786f2b6fd_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十九条（节选）　伤病残的退役士兵，由县（市、区）人民政府按照国家和本省有关规定给予妥善安置。
两类引用要求核对
-/
def check_39a786f2b6fd_29 : Rule :=
  ⟨"伤病残的退役士兵，由县（市、区）人民政府", "按照国家和本省有关规定", .national, (some .provincial), "给予妥善安置"⟩
theorem rule_39a786f2b6fd_29 (e : Evidence) :
    review check_39a786f2b6fd_29 e = .conforms ↔ aligned check_39a786f2b6fd_29 e :=
  aligned_iff check_39a786f2b6fd_29 e
example : tests check_39a786f2b6fd_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第二条（节选）　文物认定的标准和办法，按照国家有关规定执行。
单类引用要求核对
-/
def check_a0463a945a8f_2 : Rule :=
  ⟨"文物认定的标准和办法，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a0463a945a8f_2 (e : Evidence) :
    review check_a0463a945a8f_2 e = .conforms ↔ aligned check_a0463a945a8f_2 e :=
  aligned_iff check_a0463a945a8f_2 e
example : tests check_a0463a945a8f_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十六条（节选）　因建设需要，对不可移动文物必须进行迁移异地保护的，建设单位应当在报批前落实迁建地址和经费，并依照国家有关规定制定迁建保护方案，做好测绘、文字记录、登记、照相和摄像等工作。
单类引用要求核对
-/
def check_a0463a945a8f_16 : Rule :=
  ⟨"因建设需要，对不可移动文物必须进行迁移异地保护的，建设单位应当在报批前落实迁建地址和经费，并", "依照国家有关规定", .national, none, "制定迁建保护方案，做好测绘、文字记录、登记、照相和摄像等工作"⟩
theorem rule_a0463a945a8f_16 (e : Evidence) :
    review check_a0463a945a8f_16 e = .conforms ↔ aligned check_a0463a945a8f_16 e :=
  aligned_iff check_a0463a945a8f_16 e
example : tests check_a0463a945a8f_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十八条（节选）　无资产评估机构评估的，可由村集体组织评估小组按照国家有关规定进行评估，评估结果须经村民会议或者村民代表会议确认。
单类引用要求核对
-/
def check_a4e5b9f52cc8_18 : Rule :=
  ⟨"无资产评估机构评估的，可由村集体组织评估小组", "按照国家有关规定", .national, none, "进行评估，评估结果须经村民会议或者村民代表会议确认"⟩
theorem rule_a4e5b9f52cc8_18 (e : Evidence) :
    review check_a4e5b9f52cc8_18 e = .conforms ↔ aligned check_a4e5b9f52cc8_18 e :=
  aligned_iff check_a4e5b9f52cc8_18 e
example : tests check_a4e5b9f52cc8_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十九条（节选）　对执行预防和扑救森林火灾任务的专用车辆的购置税和车辆通行费、森林防火专用电台的无线电通讯频率占用费，按照国家和本省相关规定给予减免。
两类引用要求核对
-/
def check_7241dc953955_39 : Rule :=
  ⟨"对执行预防和扑救森林火灾任务的专用车辆的购置税和车辆通行费、森林防火专用电台的无线电通讯频率占用费，", "按照国家和本省相关规定", .national, (some .provincial), "给予减免"⟩
theorem rule_7241dc953955_39 (e : Evidence) :
    review check_7241dc953955_39 e = .conforms ↔ aligned check_7241dc953955_39 e :=
  aligned_iff check_7241dc953955_39 e
example : tests check_7241dc953955_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第二十二条（节选）　特许经营期限届满终止或者提前终止的，应当按照国家有关规定重新选择管道燃气经营者，同等条件下可以优先选择原管道燃气经营者。
单类引用要求核对
-/
def check_1289ae3a3fe4_22 : Rule :=
  ⟨"特许经营期限届满终止或者提前终止的，应当", "按照国家有关规定", .national, none, "重新选择管道燃气经营者，同等条件下可以优先选择原管道燃气经营者"⟩
theorem rule_1289ae3a3fe4_22 (e : Evidence) :
    review check_1289ae3a3fe4_22 e = .conforms ↔ aligned check_1289ae3a3fe4_22 e :=
  aligned_iff check_1289ae3a3fe4_22 e
example : tests check_1289ae3a3fe4_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十八条（节选）　本省按照国家有关规定推行牲畜定点屠宰厂（场）分级管理制度。
单类引用要求核对
-/
def check_f61940fa982d_38 : Rule :=
  ⟨"本省", "按照国家有关规定", .national, none, "推行牲畜定点屠宰厂（场）分级管理制度"⟩
theorem rule_f61940fa982d_38 (e : Evidence) :
    review check_f61940fa982d_38 e = .conforms ↔ aligned check_f61940fa982d_38 e :=
  aligned_iff check_f61940fa982d_38 e
example : tests check_f61940fa982d_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第六十二条（节选）　按照国家有关规定，对承担自然资源资产管理和生态环境保护工作的主要领导干部和有关负责人开展自然资源资产离任审计，审计结果以及整改情况作为考核、任免、奖惩领导干部的重要依据。
单类引用要求核对
-/
def check_a6d04900bfbf_62 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "对承担自然资源资产管理和生态环境保护工作的主要领导干部和有关负责人开展自然资源资产离任审计，审计结果以及整改情况作为考核、任免、奖惩领导干部的重要依据"⟩
theorem rule_a6d04900bfbf_62 (e : Evidence) :
    review check_a6d04900bfbf_62 e = .conforms ↔ aligned check_a6d04900bfbf_62 e :=
  aligned_iff check_a6d04900bfbf_62 e
example : tests check_a6d04900bfbf_62 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十二条（节选）　具体按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_476cf185ee3b_12 : Rule :=
  ⟨"具体", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_476cf185ee3b_12 (e : Evidence) :
    review check_476cf185ee3b_12 e = .conforms ↔ aligned check_476cf185ee3b_12 e :=
  aligned_iff check_476cf185ee3b_12 e
example : tests check_476cf185ee3b_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十三条（节选）　建立和完善生态环境保护督察制度，按照国家和本省有关规定对生态环境保护落实情况进行监督检查。
两类引用要求核对
-/
def check_476cf185ee3b_13 : Rule :=
  ⟨"建立和完善生态环境保护督察制度，", "按照国家和本省有关规定", .national, (some .provincial), "对生态环境保护落实情况进行监督检查"⟩
theorem rule_476cf185ee3b_13 (e : Evidence) :
    review check_476cf185ee3b_13 e = .conforms ↔ aligned check_476cf185ee3b_13 e :=
  aligned_iff check_476cf185ee3b_13 e
example : tests check_476cf185ee3b_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第五十三条（节选）　省人民政府电力行政主管部门会同有关部门按照国家和本省的有关规定，对能耗高、环境污染严重等列入淘汰类、限制类的企业或者生产设备的用电实行差别电价。
两类引用要求核对
-/
def check_e3195043a382_53 : Rule :=
  ⟨"省人民政府电力行政主管部门会同有关部门", "按照国家和本省的有关规定", .national, (some .provincial), "对能耗高、环境污染严重等列入淘汰类、限制类的企业或者生产设备的用电实行差别电价"⟩
theorem rule_e3195043a382_53 (e : Evidence) :
    review check_e3195043a382_53 e = .conforms ↔ aligned check_e3195043a382_53 e :=
  aligned_iff check_e3195043a382_53 e
example : tests check_e3195043a382_53 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三十九条（节选）　企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，按照国家有关规定享受研发费用加计扣除优惠。
单类引用要求核对
-/
def check_1a181ee11d8c_39 : Rule :=
  ⟨"企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，", "按照国家有关规定", .national, none, "享受研发费用加计扣除优惠"⟩
theorem rule_1a181ee11d8c_39 (e : Evidence) :
    review check_1a181ee11d8c_39 e = .conforms ↔ aligned check_1a181ee11d8c_39 e :=
  aligned_iff check_1a181ee11d8c_39 e
example : tests check_1a181ee11d8c_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第十九条（节选）　种子生产经营依法实行许可制度，种子生产经营许可管理按照国家有关规定执行。
单类引用要求核对
-/
def check_8bdf4ba8a836_19 : Rule :=
  ⟨"种子生产经营依法实行许可制度，种子生产经营许可管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_8bdf4ba8a836_19 (e : Evidence) :
    review check_8bdf4ba8a836_19 e = .conforms ↔ aligned check_8bdf4ba8a836_19 e :=
  aligned_iff check_8bdf4ba8a836_19 e
example : tests check_8bdf4ba8a836_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第五十三条（节选）　转基因植物品种的选育、引进及其种子生产、经营、使用、管理等活动按照国家有关规定执行。
单类引用要求核对
-/
def check_8bdf4ba8a836_53 : Rule :=
  ⟨"转基因植物品种的选育、引进及其种子生产、经营、使用、管理等活动", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_8bdf4ba8a836_53 (e : Evidence) :
    review check_8bdf4ba8a836_53 e = .conforms ↔ aligned check_8bdf4ba8a836_53 e :=
  aligned_iff check_8bdf4ba8a836_53 e
example : tests check_8bdf4ba8a836_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第二十五条（节选）　科普基地、科普活动等的认定工作按照国家有关规定执行。
单类引用要求核对
-/
def check_d253e906b541_25 : Rule :=
  ⟨"科普基地、科普活动等的认定工作", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_d253e906b541_25 (e : Evidence) :
    review check_d253e906b541_25 e = .conforms ↔ aligned check_d253e906b541_25 e :=
  aligned_iff check_d253e906b541_25 e
example : tests check_d253e906b541_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十七条（节选）　具备开放条件的不可移动红色文化遗存应当按照国家有关规定，免费或者优惠向社会公众开放，提供陈列展览、展示体验等服务，进行红色文化主题宣传。
单类引用要求核对
-/
def check_3e274fecfd86_27 : Rule :=
  ⟨"具备开放条件的不可移动红色文化遗存应当", "按照国家有关规定", .national, none, "免费或者优惠向社会公众开放，提供陈列展览、展示体验等服务，进行红色文化主题宣传"⟩
theorem rule_3e274fecfd86_27 (e : Evidence) :
    review check_3e274fecfd86_27 e = .conforms ↔ aligned check_3e274fecfd86_27 e :=
  aligned_iff check_3e274fecfd86_27 e
example : tests check_3e274fecfd86_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十三条（节选）　经县级以上地方人民政府有关部门认定，属于国家可再生能源产业发展指导目录中的节能项目，依照国家和本省有关规定，享受相关的优惠待遇。
两类引用要求核对
-/
def check_d3d7983851b4_43 : Rule :=
  ⟨"经县级以上地方人民政府有关部门认定，属于国家可再生能源产业发展指导目录中的节能项目，", "依照国家和本省有关规定", .national, (some .provincial), "享受相关的优惠待遇"⟩
theorem rule_d3d7983851b4_43 (e : Evidence) :
    review check_d3d7983851b4_43 e = .conforms ↔ aligned check_d3d7983851b4_43 e :=
  aligned_iff check_d3d7983851b4_43 e
example : tests check_d3d7983851b4_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十四条（节选）　对生产、使用列入国家节能技术、节能产品推广目录的技术和产品，县级以上地方人民政府有关部门按照国家和本省规定落实税收优惠、奖励等扶持政策。
两类引用要求核对
-/
def check_d3d7983851b4_44 : Rule :=
  ⟨"对生产、使用列入国家节能技术、节能产品推广目录的技术和产品，县级以上地方人民政府有关部门", "按照国家和本省规定", .national, (some .provincial), "落实税收优惠、奖励等扶持政策"⟩
theorem rule_d3d7983851b4_44 (e : Evidence) :
    review check_d3d7983851b4_44 e = .conforms ↔ aligned check_d3d7983851b4_44 e :=
  aligned_iff check_d3d7983851b4_44 e
example : tests check_d3d7983851b4_44 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处按照法律、法规规定履行行政管理职能和实施行政执法行为。
两类引用要求核对
-/
def check_10af3cef6da8_14 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "按照法律、法规规定", .laws, (some .regulations), "履行行政管理职能和实施行政执法行为"⟩
theorem rule_10af3cef6da8_14 (e : Evidence) :
    review check_10af3cef6da8_14 e = .conforms ↔ aligned check_10af3cef6da8_14 e :=
  aligned_iff check_10af3cef6da8_14 e
example : tests check_10af3cef6da8_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第五十六条（节选）　法制审核的具体范围由本系统省级行政执法机关依据国家、本省规定，结合各地区、各部门的执法实际确定，并向社会公告。
两类引用要求核对
-/
def check_10af3cef6da8_56 : Rule :=
  ⟨"法制审核的具体范围由本系统省级行政执法机关", "依据国家、本省规定", .national, (some .provincial), "结合各地区、各部门的执法实际确定，并向社会公告"⟩
theorem rule_10af3cef6da8_56 (e : Evidence) :
    review check_10af3cef6da8_56 e = .conforms ↔ aligned check_10af3cef6da8_56 e :=
  aligned_iff check_10af3cef6da8_56 e
example : tests check_10af3cef6da8_56 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第二十三条（节选）　从事出租汽车客运服务的驾驶人员应当按照国家有关规定取得《出租汽车驾驶员从业资格证》，由设区的市道路运输管理机构依法核发，并经从业资格注册后方可从事出租汽车客运服务。
单类引用要求核对
-/
def check_5a4237eca946_23 : Rule :=
  ⟨"从事出租汽车客运服务的驾驶人员应当", "按照国家有关规定", .national, none, "取得《出租汽车驾驶员从业资格证》，由设区的市道路运输管理机构依法核发，并经从业资格注册后方可从事出租汽车客运服务"⟩
theorem rule_5a4237eca946_23 (e : Evidence) :
    review check_5a4237eca946_23 e = .conforms ↔ aligned check_5a4237eca946_23 e :=
  aligned_iff check_5a4237eca946_23 e
example : tests check_5a4237eca946_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第二十四条（节选）　闽台关系档案同时是文物的，依照有关法律、法规的规定进行管理。
两类引用要求核对
-/
def check_ed8422b99659_24 : Rule :=
  ⟨"闽台关系档案同时是文物的，", "依照有关法律、法规的规定", .laws, (some .regulations), "进行管理"⟩
theorem rule_ed8422b99659_24 (e : Evidence) :
    review check_ed8422b99659_24 e = .conforms ↔ aligned check_ed8422b99659_24 e :=
  aligned_iff check_ed8422b99659_24 e
example : tests check_ed8422b99659_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第十九条（节选）　河道分级管理权限由省人民政府水行政主管部门根据国家有关规定依法确定。
单类引用要求核对
-/
def check_f0948cd3f72e_19 : Rule :=
  ⟨"河道分级管理权限由省人民政府水行政主管部门", "根据国家有关规定", .national, none, "依法确定"⟩
theorem rule_f0948cd3f72e_19 (e : Evidence) :
    review check_f0948cd3f72e_19 e = .conforms ↔ aligned check_f0948cd3f72e_19 e :=
  aligned_iff check_f0948cd3f72e_19 e
example : tests check_f0948cd3f72e_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十二条（节选）　本省行政区域内及毗邻海域的地震预报意见，由省人民政府按照国家有关规定发布。
单类引用要求核对
-/
def check_184ed64d7549_22 : Rule :=
  ⟨"本省行政区域内及毗邻海域的地震预报意见，由省人民政府", "按照国家有关规定", .national, none, "发布"⟩
theorem rule_184ed64d7549_22 (e : Evidence) :
    review check_184ed64d7549_22 e = .conforms ↔ aligned check_184ed64d7549_22 e :=
  aligned_iff check_184ed64d7549_22 e
example : tests check_184ed64d7549_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
