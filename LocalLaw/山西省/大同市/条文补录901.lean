import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十九条（节选）　代表不足三人的，可以和邻近村或者各级人民代表大会代表联合编组。
条件许可行为
-/
def check_5b8472ceeae1_39 : Rule := ⟨.may, some "代表不足三人的", none, "和邻近村或者各级人民代表大会代表联合编组"⟩
theorem rule_5b8472ceeae1_39 (x : Request) :
    basis check_5b8472ceeae1_39 x = .allowed ↔ established check_5b8472ceeae1_39 x :=
  basis_iff check_5b8472ceeae1_39 x
example : tests check_5b8472ceeae1_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会加强同代表联系充分发挥代表作用的办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fa1fa5131f39
原文节选
第十二条（节选）　市人民代表大会代表可以单独或几人约集持代表证在本市行政区域内进行视察。
主体许可行为
-/
def check_342ec474b78a_12 : Rule := ⟨.may, none, some "市人民代表大会代表", "单独或几人约集持代表证在本市行政区域内进行视察"⟩
theorem rule_342ec474b78a_12 (x : Request) :
    basis check_342ec474b78a_12 x = .allowed ↔ established check_342ec474b78a_12 x :=
  basis_iff check_342ec474b78a_12 x
example : tests check_342ec474b78a_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第十二条（节选）　市人民政府、市中级人民法院和市人民检察院可以向市人民代表大会常务委员会要求报告专项工作。
主体许可行为
-/
def check_d204bd00ac2f_12 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院和市人民检察院", "向市人民代表大会常务委员会要求报告专项工作"⟩
theorem rule_d204bd00ac2f_12 (x : Request) :
    basis check_d204bd00ac2f_12 x = .allowed ↔ established check_d204bd00ac2f_12 x :=
  basis_iff check_d204bd00ac2f_12 x
example : tests check_d204bd00ac2f_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四十八条（节选）　市人民代表大会常务委员会听取和审议专项工作报告前，可以组织本级人民代表大会常务委员会组成人员和部分市人民代表大会代表进行视察。
条件许可行为
-/
def check_d204bd00ac2f_48 : Rule := ⟨.may, some "市人民代表大会常务委员会听取和审议专项工作报告前", none, "组织本级人民代表大会常务委员会组成人员和部分市人民代表大会代表进行视察"⟩
theorem rule_d204bd00ac2f_48 (x : Request) :
    basis check_d204bd00ac2f_48 x = .allowed ↔ established check_d204bd00ac2f_48 x :=
  basis_iff check_d204bd00ac2f_48 x
example : tests check_d204bd00ac2f_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十条（节选）　市人民代表大会有关专门委员会或者常务委员会有关工作机构可以根据市人民代表大会常务委员会工作计划以及社会经济生活中的一些突出问题和重点工作提出视察内容。
主体许可行为
-/
def check_d204bd00ac2f_50 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会或者常务委员会有关工作机构", "根据市人民代表大会常务委员会工作计划以及社会经济生活中的一些突出问题和重点工作提出视察内容"⟩
theorem rule_d204bd00ac2f_50 (x : Request) :
    basis check_d204bd00ac2f_50 x = .allowed ↔ established check_d204bd00ac2f_50 x :=
  basis_iff check_d204bd00ac2f_50 x
example : tests check_d204bd00ac2f_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十五条（节选）　视察期间，可以请本级或者下级国家机关负责人报告或者汇报工作情况。
条件许可行为
-/
def check_d204bd00ac2f_55 : Rule := ⟨.may, some "视察期间", none, "请本级或者下级国家机关负责人报告或者汇报工作情况"⟩
theorem rule_d204bd00ac2f_55 (x : Request) :
    basis check_d204bd00ac2f_55 x = .allowed ↔ established check_d204bd00ac2f_55 x :=
  basis_iff check_d204bd00ac2f_55 x
example : tests check_d204bd00ac2f_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十五条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_d204bd00ac2f_65 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_d204bd00ac2f_65 (x : Request) :
    basis check_d204bd00ac2f_65 x = .allowed ↔ established check_d204bd00ac2f_65 x :=
  basis_iff check_d204bd00ac2f_65 x
example : tests check_d204bd00ac2f_65 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十七条（节选）　市人民代表大会常务委员会可以受理人民群众提出的申诉和意见。
主体许可行为
-/
def check_d204bd00ac2f_67 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "受理人民群众提出的申诉和意见"⟩
theorem rule_d204bd00ac2f_67 (x : Request) :
    basis check_d204bd00ac2f_67 x = .allowed ↔ established check_d204bd00ac2f_67 x :=
  basis_iff check_d204bd00ac2f_67 x
example : tests check_d204bd00ac2f_67 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第七十条（节选）　市人民代表大会常务委员会在市人民代表大会闭会期间，可以决定撤销市人民政府个别副市长的职务；
条件许可行为
-/
def check_d204bd00ac2f_70 : Rule := ⟨.may, some "市人民代表大会常务委员会在市人民代表大会闭会期间", none, "决定撤销市人民政府个别副市长的职务"⟩
theorem rule_d204bd00ac2f_70 (x : Request) :
    basis check_d204bd00ac2f_70 x = .allowed ↔ established check_d204bd00ac2f_70 x :=
  basis_iff check_d204bd00ac2f_70 x
example : tests check_d204bd00ac2f_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第十三条（节选）　本市公民可以按照常务委员会有关规定旁听常务委员会全体会议。
主体许可行为
-/
def check_37b178b023ed_13 : Rule := ⟨.may, none, some "本市公民", "按照常务委员会有关规定旁听常务委员会全体会议"⟩
theorem rule_37b178b023ed_13 (x : Request) :
    basis check_37b178b023ed_13 x = .allowed ↔ established check_37b178b023ed_13 x :=
  basis_iff check_37b178b023ed_13 x
example : tests check_37b178b023ed_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十六条（节选）　有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时，可以邀请提案人、有关方面的代表列席会议并发表意见。
条件许可行为
-/
def check_c1021ec9d121_26 : Rule := ⟨.may, some "有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时", none, "邀请提案人、有关方面的代表列席会议并发表意见"⟩
theorem rule_c1021ec9d121_26 (x : Request) :
    basis check_c1021ec9d121_26 x = .allowed ↔ established check_c1021ec9d121_26 x :=
  basis_iff check_c1021ec9d121_26 x
example : tests check_c1021ec9d121_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十三条（节选）　各代表团审议议案和有关报告时，代表可以向有关国家机关提出询问；
条件许可行为
-/
def check_c1021ec9d121_53 : Rule := ⟨.may, some "各代表团审议议案和有关报告时", some "代表", "向有关国家机关提出询问"⟩
theorem rule_c1021ec9d121_53 (x : Request) :
    basis check_c1021ec9d121_53 x = .allowed ↔ established check_c1021ec9d121_53 x :=
  basis_iff check_c1021ec9d121_53 x
example : tests check_c1021ec9d121_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_c1021ec9d121_60 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_c1021ec9d121_60 (x : Request) :
    basis check_c1021ec9d121_60 x = .allowed ↔ established check_c1021ec9d121_60 x :=
  basis_iff check_c1021ec9d121_60 x
example : tests check_c1021ec9d121_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十八条（节选）　提出质询案的代表半数以上对受质询机关的答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_d7a4c312e6e7_28 : Rule := ⟨.may, some "提出质询案的代表半数以上对受质询机关的答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_d7a4c312e6e7_28 (x : Request) :
    basis check_d7a4c312e6e7_28 x = .allowed ↔ established check_d7a4c312e6e7_28 x :=
  basis_iff check_d7a4c312e6e7_28 x
example : tests check_d7a4c312e6e7_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十九条（节选）　拒绝代表质询或者敷衍塞责的，代表可以依法提出处理要求。
条件许可行为
-/
def check_d7a4c312e6e7_29 : Rule := ⟨.may, some "拒绝代表质询或者敷衍塞责的", some "代表", "依法提出处理要求"⟩
theorem rule_d7a4c312e6e7_29 (x : Request) :
    basis check_d7a4c312e6e7_29 x = .allowed ↔ established check_d7a4c312e6e7_29 x :=
  basis_iff check_d7a4c312e6e7_29 x
example : tests check_d7a4c312e6e7_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第十二条（节选）　非国有博物馆专业技术人员可以参加文物博物馆专业技术职务任职资格评审。
主体许可行为
-/
def check_40e50f5f2d1b_12 : Rule := ⟨.may, none, some "非国有博物馆专业技术人员", "参加文物博物馆专业技术职务任职资格评审"⟩
theorem rule_40e50f5f2d1b_12 (x : Request) :
    basis check_40e50f5f2d1b_12 x = .allowed ↔ established check_40e50f5f2d1b_12 x :=
  basis_iff check_40e50f5f2d1b_12 x
example : tests check_40e50f5f2d1b_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十七条（节选）　符合有关规定的，可以享受高新技术企业、项目和技术改造项目的相关优惠政策。
条件许可行为
-/
def check_b32ac3500a45_27 : Rule := ⟨.may, some "符合有关规定的", none, "享受高新技术企业、项目和技术改造项目的相关优惠政策"⟩
theorem rule_b32ac3500a45_27 (x : Request) :
    basis check_b32ac3500a45_27 x = .allowed ↔ established check_b32ac3500a45_27 x :=
  basis_iff check_b32ac3500a45_27 x
example : tests check_b32ac3500a45_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四十七条（节选）　市人民代表大会常务委员会认为具体应用问题的解释不适当的，可以责令纠正或者依法予以撤销。
条件许可行为
-/
def check_96651660d287_47 : Rule := ⟨.may, some "市人民代表大会常务委员会认为具体应用问题的解释不适当的", none, "责令纠正或者依法予以撤销"⟩
theorem rule_96651660d287_47 (x : Request) :
    basis check_96651660d287_47 x = .allowed ↔ established check_96651660d287_47 x :=
  basis_iff check_96651660d287_47 x
example : tests check_96651660d287_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第六十二条（节选）　市人民代表大会法制委员会审查认为市人民政府规章同法律、行政法规和本省、市地方性法规相抵触而市人民政府不予修改的，可以提出予以撤销的议案。
条件许可行为
-/
def check_96651660d287_62 : Rule := ⟨.may, some "市人民代表大会法制委员会审查认为市人民政府规章同法律、行政法规和本省、市地方性法规相抵触而市人民政府不予修改的", none, "提出予以撤销的议案"⟩
theorem rule_96651660d287_62 (x : Request) :
    basis check_96651660d287_62 x = .allowed ↔ established check_96651660d287_62 x :=
  basis_iff check_96651660d287_62 x
example : tests check_96651660d287_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第五条（节选）　任何单位和个人有权向城乡规划主管部门举报或者控告违反城乡规划的行为。
主体权利行使
-/
def check_f61218c63b89_5 : Rule := ⟨.right, none, some "任何单位和个人", "向城乡规划主管部门举报或者控告违反城乡规划的行为"⟩
theorem rule_f61218c63b89_5 (x : Request) :
    basis check_f61218c63b89_5 x = .entitled ↔ established check_f61218c63b89_5 x :=
  basis_iff check_f61218c63b89_5 x
example : tests check_f61218c63b89_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第九十条（节选）　城乡规划主管部门在对违法建设处理结案前，可以暂不受理相关违法建设单位或者个人的其他规划许可申请。
条件许可行为
-/
def check_f61218c63b89_90 : Rule := ⟨.may, some "城乡规划主管部门在对违法建设处理结案前", none, "暂不受理相关违法建设单位或者个人的其他规划许可申请"⟩
theorem rule_f61218c63b89_90 (x : Request) :
    basis check_f61218c63b89_90 x = .allowed ↔ established check_f61218c63b89_90 x :=
  basis_iff check_f61218c63b89_90 x
example : tests check_f61218c63b89_90 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。
条件许可行为
-/
def check_ad8cd816021b_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_ad8cd816021b_37 (x : Request) :
    basis check_ad8cd816021b_37 x = .allowed ↔ established check_ad8cd816021b_37 x :=
  basis_iff check_ad8cd816021b_37 x
example : tests check_ad8cd816021b_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四十五条（节选）　旅游不文明行为记录形成后，旅游主管部门可以依法将旅游不文明行为记录信息向社会公布。
条件许可行为
-/
def check_6749ea80942f_45 : Rule := ⟨.may, some "旅游不文明行为记录形成后", some "旅游主管部门", "依法将旅游不文明行为记录信息向社会公布"⟩
theorem rule_6749ea80942f_45 (x : Request) :
    basis check_6749ea80942f_45 x = .allowed ↔ established check_6749ea80942f_45 x :=
  basis_iff check_6749ea80942f_45 x
example : tests check_6749ea80942f_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第十九条（节选）　复议申请人对复议决定不服的，可以在接到复议决定书之日起十五日内向人民法院起诉；
条件许可行为
-/
def check_4282971dfe6b_19 : Rule := ⟨.may, some "复议申请人对复议决定不服的", none, "在接到复议决定书之日起十五日内向人民法院起诉"⟩
theorem rule_4282971dfe6b_19 (x : Request) :
    basis check_4282971dfe6b_19 x = .allowed ↔ established check_4282971dfe6b_19 x :=
  basis_iff check_4282971dfe6b_19 x
example : tests check_4282971dfe6b_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第十五条（节选）　业主可以书面委托代理人参加业主大会。
主体许可行为
-/
def check_e3545483c009_15 : Rule := ⟨.may, none, some "业主", "书面委托代理人参加业主大会"⟩
theorem rule_e3545483c009_15 (x : Request) :
    basis check_e3545483c009_15 x = .allowed ↔ established check_e3545483c009_15 x :=
  basis_iff check_e3545483c009_15 x
example : tests check_e3545483c009_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第二十八条（节选）　驾驶人拒绝接受罚款的，可以扣留其电动自行车。
条件许可行为
-/
def check_e5991f501558_28 : Rule := ⟨.may, some "驾驶人拒绝接受罚款的", none, "扣留其电动自行车"⟩
theorem rule_e5991f501558_28 (x : Request) :
    basis check_e5991f501558_28 x = .allowed ↔ established check_e5991f501558_28 x :=
  basis_iff check_e5991f501558_28 x
example : tests check_e5991f501558_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第十一条（节选）　电梯因产品质量缺陷造成不能正常使用甚至人身伤害、财产损失的，电梯使用单位可以要求制造单位或者经营单位免费修理、更换、退货及赔偿。
条件许可行为
-/
def check_939d1fcd30ea_11 : Rule := ⟨.may, some "电梯因产品质量缺陷造成不能正常使用甚至人身伤害、财产损失的", some "电梯使用单位", "要求制造单位或者经营单位免费修理、更换、退货及赔偿"⟩
theorem rule_939d1fcd30ea_11 (x : Request) :
    basis check_939d1fcd30ea_11 x = .allowed ↔ established check_939d1fcd30ea_11 x :=
  basis_iff check_939d1fcd30ea_11 x
example : tests check_939d1fcd30ea_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
