import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十一条（节选）　当事人因客观原因不能自行收集证据的，可以书面申请专利管理部门调查收集。
条件许可行为
-/
def check_51601a62dbff_21 : Rule := ⟨.may, some "当事人因客观原因不能自行收集证据的", none, "书面申请专利管理部门调查收集"⟩
theorem rule_51601a62dbff_21 (x : Request) :
    basis check_51601a62dbff_21 x = .allowed ↔ established check_51601a62dbff_21 x :=
  basis_iff check_51601a62dbff_21 x
example : tests check_51601a62dbff_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十四条（节选）　调解书中具有给付内容的，当事人可以依法申请公证确认或者请求人民法院予以确认。
条件许可行为
-/
def check_51601a62dbff_24 : Rule := ⟨.may, some "调解书中具有给付内容的", some "当事人", "依法申请公证确认或者请求人民法院予以确认"⟩
theorem rule_51601a62dbff_24 (x : Request) :
    basis check_51601a62dbff_24 x = .allowed ↔ established check_51601a62dbff_24 x :=
  basis_iff check_51601a62dbff_24 x
example : tests check_51601a62dbff_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十五条（节选）　不能达成协议的，处理专利侵权纠纷的专利管理部门可以责令侵权人销毁或者拆解侵权产品。
条件许可行为
-/
def check_51601a62dbff_25 : Rule := ⟨.may, some "不能达成协议的", some "处理专利侵权纠纷的专利管理部门", "责令侵权人销毁或者拆解侵权产品"⟩
theorem rule_51601a62dbff_25 (x : Request) :
    basis check_51601a62dbff_25 x = .allowed ↔ established check_51601a62dbff_25 x :=
  basis_iff check_51601a62dbff_25 x
example : tests check_51601a62dbff_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十六条（节选）　因特殊原因不能完成植树任务的，可以自愿向县级以上人民政府绿化委员会办公室提出请有关单位代为完成义务植树任务的申请。
条件许可行为
-/
def check_2893ef6bba5b_16 : Rule := ⟨.may, some "因特殊原因不能完成植树任务的", none, "自愿向县级以上人民政府绿化委员会办公室提出请有关单位代为完成义务植树任务的申请"⟩
theorem rule_2893ef6bba5b_16 (x : Request) :
    basis check_2893ef6bba5b_16 x = .allowed ↔ established check_2893ef6bba5b_16 x :=
  basis_iff check_2893ef6bba5b_16 x
example : tests check_2893ef6bba5b_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第九条（节选）　任何单位和个人有权依法劝阻、举报破坏乌江流域自然资源、污染流域生态环境、损害流域生态系统等违法行为。
主体权利行使
-/
def check_560d0390d2af_9 : Rule := ⟨.right, none, some "任何单位和个人", "依法劝阻、举报破坏乌江流域自然资源、污染流域生态环境、损害流域生态系统等违法行为"⟩
theorem rule_560d0390d2af_9 (x : Request) :
    basis check_560d0390d2af_9 x = .entitled ↔ established check_560d0390d2af_9 x :=
  basis_iff check_560d0390d2af_9 x
example : tests check_560d0390d2af_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十条（节选）　协商不成的，可以申请市场监督管理部门及用户委员会、消费者协会等社会团体调解解决。
条件许可行为
-/
def check_aa7ebbb6ff91_20 : Rule := ⟨.may, some "协商不成的", none, "申请市场监督管理部门及用户委员会、消费者协会等社会团体调解解决"⟩
theorem rule_aa7ebbb6ff91_20 (x : Request) :
    basis check_aa7ebbb6ff91_20 x = .allowed ↔ established check_aa7ebbb6ff91_20 x :=
  basis_iff check_aa7ebbb6ff91_20 x
example : tests check_aa7ebbb6ff91_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十一条（节选）　当事人不愿通过协商、调解解决或者协商、调解无效的，可以向仲裁机构申请产品质量仲裁。
条件许可行为
-/
def check_aa7ebbb6ff91_21 : Rule := ⟨.may, some "当事人不愿通过协商、调解解决或者协商、调解无效的", none, "向仲裁机构申请产品质量仲裁"⟩
theorem rule_aa7ebbb6ff91_21 (x : Request) :
    basis check_aa7ebbb6ff91_21 x = .allowed ↔ established check_aa7ebbb6ff91_21 x :=
  basis_iff check_aa7ebbb6ff91_21 x
example : tests check_aa7ebbb6ff91_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十二条（节选）　当事人各方没有达成仲裁协议的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_aa7ebbb6ff91_22 : Rule := ⟨.may, some "当事人各方没有达成仲裁协议的", none, "依法向人民法院提起诉讼"⟩
theorem rule_aa7ebbb6ff91_22 (x : Request) :
    basis check_aa7ebbb6ff91_22 x = .allowed ↔ established check_aa7ebbb6ff91_22 x :=
  basis_iff check_aa7ebbb6ff91_22 x
example : tests check_aa7ebbb6ff91_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十五条（节选）　生产者、销售者对监督检查的手段和方法有异议的，可以向实施检查部门的上一级机关反映；
条件许可行为
-/
def check_aa7ebbb6ff91_25 : Rule := ⟨.may, some "生产者、销售者对监督检查的手段和方法有异议的", none, "向实施检查部门的上一级机关反映"⟩
theorem rule_aa7ebbb6ff91_25 (x : Request) :
    basis check_aa7ebbb6ff91_25 x = .allowed ↔ established check_aa7ebbb6ff91_25 x :=
  basis_iff check_aa7ebbb6ff91_25 x
example : tests check_aa7ebbb6ff91_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第三十一条（节选）　人力资源服务机构可以依法成立行业协会。
主体许可行为
-/
def check_2b19ec6605ac_31 : Rule := ⟨.may, none, some "人力资源服务机构", "依法成立行业协会"⟩
theorem rule_2b19ec6605ac_31 (x : Request) :
    basis check_2b19ec6605ac_31 x = .allowed ↔ established check_2b19ec6605ac_31 x :=
  basis_iff check_2b19ec6605ac_31 x
example : tests check_2b19ec6605ac_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十六条（节选）　省人大有关专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_50fde4d989b9_26 : Rule := ⟨.may, none, some "省人大有关专门委员会", "决定举行秘密会议"⟩
theorem rule_50fde4d989b9_26 (x : Request) :
    basis check_50fde4d989b9_26 x = .allowed ↔ established check_50fde4d989b9_26 x :=
  basis_iff check_50fde4d989b9_26 x
example : tests check_50fde4d989b9_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十六条（节选）　代表可以就所提建议办理情况书面提出约见省级有关国家机关负责人。
主体许可行为
-/
def check_50fde4d989b9_46 : Rule := ⟨.may, none, some "代表", "就所提建议办理情况书面提出约见省级有关国家机关负责人"⟩
theorem rule_50fde4d989b9_46 (x : Request) :
    basis check_50fde4d989b9_46 x = .allowed ↔ established check_50fde4d989b9_46 x :=
  basis_iff check_50fde4d989b9_46 x
example : tests check_50fde4d989b9_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院可以向省人大常委会提出有关重大事项的报告。
主体许可行为
-/
def check_a4ac14d3c07d_10 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院", "向省人大常委会提出有关重大事项的报告"⟩
theorem rule_a4ac14d3c07d_10 (x : Request) :
    basis check_a4ac14d3c07d_10 x = .allowed ↔ established check_a4ac14d3c07d_10 x :=
  basis_iff check_a4ac14d3c07d_10 x
example : tests check_a4ac14d3c07d_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十五条（节选）　存在较大意见分歧的，可以经两次省人大常委会会议审议后交付表决。
条件许可行为
-/
def check_a4ac14d3c07d_15 : Rule := ⟨.may, some "存在较大意见分歧的", none, "经两次省人大常委会会议审议后交付表决"⟩
theorem rule_a4ac14d3c07d_15 (x : Request) :
    basis check_a4ac14d3c07d_15 x = .allowed ↔ established check_a4ac14d3c07d_15 x :=
  basis_iff check_a4ac14d3c07d_15 x
example : tests check_a4ac14d3c07d_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十三条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_98c09cfc92aa_33 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_98c09cfc92aa_33 (x : Request) :
    basis check_98c09cfc92aa_33 x = .allowed ↔ established check_98c09cfc92aa_33 x :=
  basis_iff check_98c09cfc92aa_33 x
example : tests check_98c09cfc92aa_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六十二条（节选）　省人民代表大会举行会议期间，省人民代表大会代表可以对各方面的工作提出建议、批评和意见。
条件许可行为
-/
def check_98c09cfc92aa_62 : Rule := ⟨.may, some "省人民代表大会举行会议期间", some "省人民代表大会代表", "对各方面的工作提出建议、批评和意见"⟩
theorem rule_98c09cfc92aa_62 (x : Request) :
    basis check_98c09cfc92aa_62 x = .allowed ↔ established check_98c09cfc92aa_62 x :=
  basis_iff check_98c09cfc92aa_62 x
example : tests check_98c09cfc92aa_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六十六条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_98c09cfc92aa_66 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_98c09cfc92aa_66 (x : Request) :
    basis check_98c09cfc92aa_66 x = .allowed ↔ established check_98c09cfc92aa_66 x :=
  basis_iff check_98c09cfc92aa_66 x
example : tests check_98c09cfc92aa_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十九条（节选）　当事人可以协商选择人民调解委员会调解民间纠纷。
主体许可行为
-/
def check_b073536c1d8f_29 : Rule := ⟨.may, none, some "当事人", "协商选择人民调解委员会调解民间纠纷"⟩
theorem rule_b073536c1d8f_29 (x : Request) :
    basis check_b073536c1d8f_29 x = .allowed ↔ established check_b073536c1d8f_29 x :=
  basis_iff check_b073536c1d8f_29 x
example : tests check_b073536c1d8f_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第五十五条（节选）　司法行政部门可以向设立单位或者设立组织提出处理建议。
主体许可行为
-/
def check_b073536c1d8f_55 : Rule := ⟨.may, none, some "司法行政部门", "向设立单位或者设立组织提出处理建议"⟩
theorem rule_b073536c1d8f_55 (x : Request) :
    basis check_b073536c1d8f_55 x = .allowed ↔ established check_b073536c1d8f_55 x :=
  basis_iff check_b073536c1d8f_55 x
example : tests check_b073536c1d8f_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第五十六条（节选）　司法行政部门可以向设立单位或者设立组织提出处理建议。
主体许可行为
-/
def check_b073536c1d8f_56 : Rule := ⟨.may, none, some "司法行政部门", "向设立单位或者设立组织提出处理建议"⟩
theorem rule_b073536c1d8f_56 (x : Request) :
    basis check_b073536c1d8f_56 x = .allowed ↔ established check_b073536c1d8f_56 x :=
  basis_iff check_b073536c1d8f_56 x
example : tests check_b073536c1d8f_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第十条（节选）　县级人民政府价格主管部门可以在乡、镇、村和城市社区居民中聘请义务价格监督员。
主体许可行为
-/
def check_8eee5ecba6a4_10 : Rule := ⟨.may, none, some "县级人民政府价格主管部门", "在乡、镇、村和城市社区居民中聘请义务价格监督员"⟩
theorem rule_8eee5ecba6a4_10 (x : Request) :
    basis check_8eee5ecba6a4_10 x = .allowed ↔ established check_8eee5ecba6a4_10 x :=
  basis_iff check_8eee5ecba6a4_10 x
example : tests check_8eee5ecba6a4_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第五条（节选）　乡、镇、街道等基层工会组织可以在本区域范围内与企业或者企业组织签订区域性集体合同。
主体许可行为
-/
def check_6b718a41a3f5_5 : Rule := ⟨.may, none, some "乡、镇、街道等基层工会组织", "在本区域范围内与企业或者企业组织签订区域性集体合同"⟩
theorem rule_6b718a41a3f5_5 (x : Request) :
    basis check_6b718a41a3f5_5 x = .allowed ↔ established check_6b718a41a3f5_5 x :=
  basis_iff check_6b718a41a3f5_5 x
example : tests check_6b718a41a3f5_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第五十三条（节选）　动产担保双方当事人可以约定担保权益涵盖担保物本身及其将来产生的产品、收益、替代品等资产。
主体许可行为
-/
def check_dfdc5c01499e_53 : Rule := ⟨.may, none, some "动产担保双方当事人", "约定担保权益涵盖担保物本身及其将来产生的产品、收益、替代品等资产"⟩
theorem rule_dfdc5c01499e_53 (x : Request) :
    basis check_dfdc5c01499e_53 x = .allowed ↔ established check_dfdc5c01499e_53 x :=
  basis_iff check_dfdc5c01499e_53 x
example : tests check_dfdc5c01499e_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第六十九条（节选）　市场主体认为省人民政府和市、州人民政府制定的规章同法律、法规相抵触的，可以向制定机关书面提出进行审查的建议；
条件许可行为
-/
def check_dfdc5c01499e_69 : Rule := ⟨.may, some "市场主体认为省人民政府和市、州人民政府制定的规章同法律、法规相抵触的", none, "向制定机关书面提出进行审查的建议"⟩
theorem rule_dfdc5c01499e_69 (x : Request) :
    basis check_dfdc5c01499e_69 x = .allowed ↔ established check_dfdc5c01499e_69 x :=
  basis_iff check_dfdc5c01499e_69 x
example : tests check_dfdc5c01499e_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第二十七条（节选）　县级人民政府可以根据实际定期举办综合性运动会。
主体许可行为
-/
def check_c455b91e5b79_27 : Rule := ⟨.may, none, some "县级人民政府", "根据实际定期举办综合性运动会"⟩
theorem rule_c455b91e5b79_27 (x : Request) :
    basis check_c455b91e5b79_27 x = .allowed ↔ established check_c455b91e5b79_27 x :=
  basis_iff check_c455b91e5b79_27 x
example : tests check_c455b91e5b79_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第二十四条（节选）　符合条件的，可以开展职业技能鉴定工作。
条件许可行为
-/
def check_8cb4a4378733_24 : Rule := ⟨.may, some "符合条件的", none, "开展职业技能鉴定工作"⟩
theorem rule_8cb4a4378733_24 (x : Request) :
    basis check_8cb4a4378733_24 x = .allowed ↔ established check_8cb4a4378733_24 x :=
  basis_iff check_8cb4a4378733_24 x
example : tests check_8cb4a4378733_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第十条（节选）　申请人可以自愿选择具备资质的检验机构对保健用品进行检验。
主体许可行为
-/
def check_a61d605622df_10 : Rule := ⟨.may, none, some "申请人", "自愿选择具备资质的检验机构对保健用品进行检验"⟩
theorem rule_a61d605622df_10 (x : Request) :
    basis check_a61d605622df_10 x = .allowed ↔ established check_a61d605622df_10 x :=
  basis_iff check_a61d605622df_10 x
example : tests check_a61d605622df_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第十八条（节选）　公共文化设施原有场馆能够继续发挥作用的，可以保留并对公众开放。
条件许可行为
-/
def check_9e8339ab0789_18 : Rule := ⟨.may, some "公共文化设施原有场馆能够继续发挥作用的", none, "保留并对公众开放"⟩
theorem rule_9e8339ab0789_18 (x : Request) :
    basis check_9e8339ab0789_18 x = .allowed ↔ established check_9e8339ab0789_18 x :=
  basis_iff check_9e8339ab0789_18 x
example : tests check_9e8339ab0789_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第三十六条（节选）　公民、法人和其他组织有权向公安机关、纪检监察机关投诉举报辅警涉嫌违纪违法行为。
主体权利行使
-/
def check_0eed7c43ff5b_36 : Rule := ⟨.right, none, some "公民、法人和其他组织", "向公安机关、纪检监察机关投诉举报辅警涉嫌违纪违法行为"⟩
theorem rule_0eed7c43ff5b_36 (x : Request) :
    basis check_0eed7c43ff5b_36 x = .entitled ↔ established check_0eed7c43ff5b_36 x :=
  basis_iff check_0eed7c43ff5b_36 x
example : tests check_0eed7c43ff5b_36 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十五条（节选）　当事人确有困难不能亲自到公证机构申请的，公证机构可以派2名以上公证人员到其处所办理。
条件许可行为
-/
def check_a9b8c7ab3dbf_15 : Rule := ⟨.may, some "当事人确有困难不能亲自到公证机构申请的", some "公证机构", "派2名以上公证人员到其处所办理"⟩
theorem rule_a9b8c7ab3dbf_15 (x : Request) :
    basis check_a9b8c7ab3dbf_15 x = .allowed ↔ established check_a9b8c7ab3dbf_15 x :=
  basis_iff check_a9b8c7ab3dbf_15 x
example : tests check_a9b8c7ab3dbf_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第二十八条（节选）　当事人、公证事项的利害关系人认为公证书确有错误的，可以向出具该公证书的公证机构提出复查。
条件许可行为
-/
def check_a9b8c7ab3dbf_28 : Rule := ⟨.may, some "当事人、公证事项的利害关系人认为公证书确有错误的", none, "向出具该公证书的公证机构提出复查"⟩
theorem rule_a9b8c7ab3dbf_28 (x : Request) :
    basis check_a9b8c7ab3dbf_28 x = .allowed ↔ established check_a9b8c7ab3dbf_28 x :=
  basis_iff check_a9b8c7ab3dbf_28 x
example : tests check_a9b8c7ab3dbf_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十九条（节选）　乡道和村道难以通过公开竞争方式选择承包人承担小修保养工作的，可以择优选择承包人。
条件许可行为
-/
def check_fe13ece2359a_49 : Rule := ⟨.may, some "乡道和村道难以通过公开竞争方式选择承包人承担小修保养工作的", none, "择优选择承包人"⟩
theorem rule_fe13ece2359a_49 (x : Request) :
    basis check_fe13ece2359a_49 x = .allowed ↔ established check_fe13ece2359a_49 x :=
  basis_iff check_fe13ece2359a_49 x
example : tests check_fe13ece2359a_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第三十二条（节选）　居家社区养老服务组织为社区老年人提供居家社区养老服务的，可以与接受服务的老年人或者其代理人签订养老服务合同。
条件许可行为
-/
def check_452161a4cf5b_32 : Rule := ⟨.may, some "居家社区养老服务组织为社区老年人提供居家社区养老服务的", none, "与接受服务的老年人或者其代理人签订养老服务合同"⟩
theorem rule_452161a4cf5b_32 (x : Request) :
    basis check_452161a4cf5b_32 x = .allowed ↔ established check_452161a4cf5b_32 x :=
  basis_iff check_452161a4cf5b_32 x
example : tests check_452161a4cf5b_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第四十二条（节选）　床位有剩余的，可以向社会开放。
条件许可行为
-/
def check_452161a4cf5b_42 : Rule := ⟨.may, some "床位有剩余的", none, "向社会开放"⟩
theorem rule_452161a4cf5b_42 (x : Request) :
    basis check_452161a4cf5b_42 x = .allowed ↔ established check_452161a4cf5b_42 x :=
  basis_iff check_452161a4cf5b_42 x
example : tests check_452161a4cf5b_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第六条（节选）　农产品生产经营行业协会可以制定并推行农产品质量安全行业规范。
主体许可行为
-/
def check_3e277fbdb6ae_6 : Rule := ⟨.may, none, some "农产品生产经营行业协会", "制定并推行农产品质量安全行业规范"⟩
theorem rule_3e277fbdb6ae_6 (x : Request) :
    basis check_3e277fbdb6ae_6 x = .allowed ↔ established check_3e277fbdb6ae_6 x :=
  basis_iff check_3e277fbdb6ae_6 x
example : tests check_3e277fbdb6ae_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二十九条（节选）　县级以上人民政府农业行政主管部门监督抽查检测农产品质量安全状况时，可以采用国务院农业行政主管部门会同有关部门认定的快速检测方法进行检测。
条件许可行为
-/
def check_3e277fbdb6ae_29 : Rule := ⟨.may, some "县级以上人民政府农业行政主管部门监督抽查检测农产品质量安全状况时", none, "采用国务院农业行政主管部门会同有关部门认定的快速检测方法进行检测"⟩
theorem rule_3e277fbdb6ae_29 (x : Request) :
    basis check_3e277fbdb6ae_29 x = .allowed ↔ established check_3e277fbdb6ae_29 x :=
  basis_iff check_3e277fbdb6ae_29 x
example : tests check_3e277fbdb6ae_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第十二条（节选）　农村供水工程建设使用国有土地的，可以通过划拨方式取得。
条件许可行为
-/
def check_3d1bfafba0a0_12 : Rule := ⟨.may, some "农村供水工程建设使用国有土地的", none, "通过划拨方式取得"⟩
theorem rule_3d1bfafba0a0_12 (x : Request) :
    basis check_3d1bfafba0a0_12 x = .allowed ↔ established check_3d1bfafba0a0_12 x :=
  basis_iff check_3d1bfafba0a0_12 x
example : tests check_3d1bfafba0a0_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第八条（节选）　县级以上人民政府可以通过购买服务、项目合作等方式支持企业事业单位、社会组织参与反家庭暴力工作。
主体许可行为
-/
def check_3bca8d2c5830_8 : Rule := ⟨.may, none, some "县级以上人民政府", "通过购买服务、项目合作等方式支持企业事业单位、社会组织参与反家庭暴力工作"⟩
theorem rule_3bca8d2c5830_8 (x : Request) :
    basis check_3bca8d2c5830_8 x = .allowed ↔ established check_3bca8d2c5830_8 x :=
  basis_iff check_3bca8d2c5830_8 x
example : tests check_3bca8d2c5830_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十二条（节选）　当事人因遭受家庭暴力或者面临家庭暴力现实危险的，可以依法向申请人或者被申请人居住地、家庭暴力发生地的基层人民法院申请人身安全保护令。
条件许可行为
-/
def check_3bca8d2c5830_32 : Rule := ⟨.may, some "当事人因遭受家庭暴力或者面临家庭暴力现实危险的", none, "依法向申请人或者被申请人居住地、家庭暴力发生地的基层人民法院申请人身安全保护令"⟩
theorem rule_3bca8d2c5830_32 (x : Request) :
    basis check_3bca8d2c5830_32 x = .allowed ↔ established check_3bca8d2c5830_32 x :=
  basis_iff check_3bca8d2c5830_32 x
example : tests check_3bca8d2c5830_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第十八条（节选）　电力行政管理部门可以聘请社会监督员对供电企业的用电检查工作进行监督。
主体许可行为
-/
def check_2774958a63df_18 : Rule := ⟨.may, none, some "电力行政管理部门", "聘请社会监督员对供电企业的用电检查工作进行监督"⟩
theorem rule_2774958a63df_18 (x : Request) :
    basis check_2774958a63df_18 x = .allowed ↔ established check_2774958a63df_18 x :=
  basis_iff check_2774958a63df_18 x
example : tests check_2774958a63df_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第九条（节选）　单位和个人有权劝阻和举报损害古树名木大树的行为。
主体权利行使
-/
def check_e79eae5b1b8a_9 : Rule := ⟨.right, none, some "单位和个人", "劝阻和举报损害古树名木大树的行为"⟩
theorem rule_e79eae5b1b8a_9 (x : Request) :
    basis check_e79eae5b1b8a_9 x = .entitled ↔ established check_e79eae5b1b8a_9 x :=
  basis_iff check_e79eae5b1b8a_9 x
example : tests check_e79eae5b1b8a_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第十三条（节选）　情况特殊或者认定难度较大的，可以聘请专家组进行论证。
条件许可行为
-/
def check_e79eae5b1b8a_13 : Rule := ⟨.may, some "情况特殊或者认定难度较大的", none, "聘请专家组进行论证"⟩
theorem rule_e79eae5b1b8a_13 (x : Request) :
    basis check_e79eae5b1b8a_13 x = .allowed ↔ established check_e79eae5b1b8a_13 x :=
  basis_iff check_e79eae5b1b8a_13 x
example : tests check_e79eae5b1b8a_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第八条（节选）　公民、法人和其他组织有权对破坏古茶树的行为进行举报。
主体权利行使
-/
def check_6ef9cc845d8f_8 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对破坏古茶树的行为进行举报"⟩
theorem rule_6ef9cc845d8f_8 (x : Request) :
    basis check_6ef9cc845d8f_8 x = .entitled ↔ established check_6ef9cc845d8f_8 x :=
  basis_iff check_6ef9cc845d8f_8 x
example : tests check_6ef9cc845d8f_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第四十八条（节选）　与司法鉴定事项有利害关系的公民、法人和其他组织认为司法鉴定人、司法鉴定机构在执业活动中有违法违规行为的，可以向司法行政部门或者有关部门投诉。
条件许可行为
-/
def check_7c4598d5db53_48 : Rule := ⟨.may, some "与司法鉴定事项有利害关系的公民、法人和其他组织认为司法鉴定人、司法鉴定机构在执业活动中有违法违规行为的", none, "向司法行政部门或者有关部门投诉"⟩
theorem rule_7c4598d5db53_48 (x : Request) :
    basis check_7c4598d5db53_48 x = .allowed ↔ established check_7c4598d5db53_48 x :=
  basis_iff check_7c4598d5db53_48 x
example : tests check_7c4598d5db53_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第二十九条（节选）　各政党、各人民团体可以联合或者单独向选举委员会或者本级人民代表大会主席团推荐代表候选人。
主体许可行为
-/
def check_e5d95655f0a8_29 : Rule := ⟨.may, none, some "各政党、各人民团体", "联合或者单独向选举委员会或者本级人民代表大会主席团推荐代表候选人"⟩
theorem rule_e5d95655f0a8_29 (x : Request) :
    basis check_e5d95655f0a8_29 x = .allowed ↔ established check_e5d95655f0a8_29 x :=
  basis_iff check_e5d95655f0a8_29 x
example : tests check_e5d95655f0a8_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十六条（节选）　在选举期间，可以向主持选举的该级选举委员会或者人民代表大会主席团提出；
条件许可行为
-/
def check_e5d95655f0a8_56 : Rule := ⟨.may, some "在选举期间", none, "向主持选举的该级选举委员会或者人民代表大会主席团提出"⟩
theorem rule_e5d95655f0a8_56 (x : Request) :
    basis check_e5d95655f0a8_56 x = .allowed ↔ established check_e5d95655f0a8_56 x :=
  basis_iff check_e5d95655f0a8_56 x
example : tests check_e5d95655f0a8_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十条（节选）　人民政府、监察委员会、人民法院和人民检察院可以向本级人民代表大会常务委员会要求报告专项工作。
主体许可行为
-/
def check_dd21c7ed0347_10 : Rule := ⟨.may, none, some "人民政府、监察委员会、人民法院和人民检察院", "向本级人民代表大会常务委员会要求报告专项工作"⟩
theorem rule_dd21c7ed0347_10 (x : Request) :
    basis check_dd21c7ed0347_10 x = .allowed ↔ established check_dd21c7ed0347_10 x :=
  basis_iff check_dd21c7ed0347_10 x
example : tests check_dd21c7ed0347_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十一条（节选）　执法检查前，本级人民代表大会有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_dd21c7ed0347_31 : Rule := ⟨.may, some "执法检查前", some "本级人民代表大会有关专门委员会或者常务委员会有关工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_dd21c7ed0347_31 (x : Request) :
    basis check_dd21c7ed0347_31 x = .allowed ↔ established check_dd21c7ed0347_31 x :=
  basis_iff check_dd21c7ed0347_31 x
example : tests check_dd21c7ed0347_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十八条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_dd21c7ed0347_48 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_dd21c7ed0347_48 (x : Request) :
    basis check_dd21c7ed0347_48 x = .allowed ↔ established check_dd21c7ed0347_48 x :=
  basis_iff check_dd21c7ed0347_48 x
example : tests check_dd21c7ed0347_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第五十一条（节选）　县级以上人民代表大会常务委员会在本级人民代表大会闭会期间，可以决定撤销本级人民政府个别副省长、副市长、副州长、副县长、副区长的职务；
条件许可行为
-/
def check_dd21c7ed0347_51 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会在本级人民代表大会闭会期间", none, "决定撤销本级人民政府个别副省长、副市长、副州长、副县长、副区长的职务"⟩
theorem rule_dd21c7ed0347_51 (x : Request) :
    basis check_dd21c7ed0347_51 x = .allowed ↔ established check_dd21c7ed0347_51 x :=
  basis_iff check_dd21c7ed0347_51 x
example : tests check_dd21c7ed0347_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第二十七条（节选）　备案审查工作机构、专门委员会、常委会其他工作机构在审查中遇有重要问题和重要情况的，可以共同研究和协调；
条件许可行为
-/
def check_934a29169caa_27 : Rule := ⟨.may, some "备案审查工作机构、专门委员会、常委会其他工作机构在审查中遇有重要问题和重要情况的", none, "共同研究和协调"⟩
theorem rule_934a29169caa_27 (x : Request) :
    basis check_934a29169caa_27 x = .allowed ↔ established check_934a29169caa_27 x :=
  basis_iff check_934a29169caa_27 x
example : tests check_934a29169caa_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十四条（节选）　备案审查工作机构、专门委员会、常委会其他工作机构对需要予以纠正的规范性文件提出书面审查意见前，可以采取召开座谈会、情况通报会等方式与制定机关沟通。
条件许可行为
-/
def check_934a29169caa_34 : Rule := ⟨.may, some "备案审查工作机构、专门委员会、常委会其他工作机构对需要予以纠正的规范性文件提出书面审查意见前", none, "采取召开座谈会、情况通报会等方式与制定机关沟通"⟩
theorem rule_934a29169caa_34 (x : Request) :
    basis check_934a29169caa_34 x = .allowed ↔ established check_934a29169caa_34 x :=
  basis_iff check_934a29169caa_34 x
example : tests check_934a29169caa_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四十四条（节选）　县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_934a29169caa_44 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_934a29169caa_44 (x : Request) :
    basis check_934a29169caa_44 x = .allowed ↔ established check_934a29169caa_44 x :=
  basis_iff check_934a29169caa_44 x
example : tests check_934a29169caa_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第五条（节选）　自然人、法人及其他组织有权向市场监管部门和其他有关行政主管部门举报合同违法行为。
主体权利行使
-/
def check_a9fce0a19e17_5 : Rule := ⟨.right, none, some "自然人、法人及其他组织", "向市场监管部门和其他有关行政主管部门举报合同违法行为"⟩
theorem rule_a9fce0a19e17_5 (x : Request) :
    basis check_a9fce0a19e17_5 x = .entitled ↔ established check_a9fce0a19e17_5 x :=
  basis_iff check_a9fce0a19e17_5 x
example : tests check_a9fce0a19e17_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十三条（节选）　国有林场管理机构可以采取购买社会服务的方式进行森林资源的培育和管护工作。
主体许可行为
-/
def check_d2f6205bd09d_23 : Rule := ⟨.may, none, some "国有林场管理机构", "采取购买社会服务的方式进行森林资源的培育和管护工作"⟩
theorem rule_d2f6205bd09d_23 (x : Request) :
    basis check_d2f6205bd09d_23 x = .allowed ↔ established check_d2f6205bd09d_23 x :=
  basis_iff check_d2f6205bd09d_23 x
example : tests check_d2f6205bd09d_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十七条（节选）　县级以上人民政府林业主管部门可以按照管理权限委托国有林场管理机构在其管理的国有林场范围内开展行政执法活动。
主体许可行为
-/
def check_d2f6205bd09d_27 : Rule := ⟨.may, none, some "县级以上人民政府林业主管部门", "按照管理权限委托国有林场管理机构在其管理的国有林场范围内开展行政执法活动"⟩
theorem rule_d2f6205bd09d_27 (x : Request) :
    basis check_d2f6205bd09d_27 x = .allowed ↔ established check_d2f6205bd09d_27 x :=
  basis_iff check_d2f6205bd09d_27 x
example : tests check_d2f6205bd09d_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十五条（节选）　省人民政府自然资源主管部门开展土地督察时，有权向有关单位和个人了解督察事项有关情况。
条件权利行使
-/
def check_8fb18be3bb51_55 : Rule := ⟨.right, some "省人民政府自然资源主管部门开展土地督察时", none, "向有关单位和个人了解督察事项有关情况"⟩
theorem rule_8fb18be3bb51_55 (x : Request) :
    basis check_8fb18be3bb51_55 x = .entitled ↔ established check_8fb18be3bb51_55 x :=
  basis_iff check_8fb18be3bb51_55 x
example : tests check_8fb18be3bb51_55 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十八条（节选）　常务委员会审议法规案时，可以采取分组会议、联组会议、全体会议的形式进行。
条件许可行为
-/
def check_3f94a88eb82f_28 : Rule := ⟨.may, some "常务委员会审议法规案时", none, "采取分组会议、联组会议、全体会议的形式进行"⟩
theorem rule_3f94a88eb82f_28 (x : Request) :
    basis check_3f94a88eb82f_28 x = .allowed ↔ established check_3f94a88eb82f_28 x :=
  basis_iff check_3f94a88eb82f_28 x
example : tests check_3f94a88eb82f_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十条（节选）　有关专门委员会、法制工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_3f94a88eb82f_60 : Rule := ⟨.may, none, some "有关专门委员会、法制工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_3f94a88eb82f_60 (x : Request) :
    basis check_3f94a88eb82f_60 x = .allowed ↔ established check_3f94a88eb82f_60 x :=
  basis_iff check_3f94a88eb82f_60 x
example : tests check_3f94a88eb82f_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第十九条（节选）　省人民政府确定审批总体规划的镇以外的县级人民政府所在地的镇的总体规划批准前，可以报送省人民政府城乡规划主管部门组织专家和有关部门进行技术评审。
条件许可行为
-/
def check_92bb440979f4_19 : Rule := ⟨.may, some "省人民政府确定审批总体规划的镇以外的县级人民政府所在地的镇的总体规划批准前", none, "报送省人民政府城乡规划主管部门组织专家和有关部门进行技术评审"⟩
theorem rule_92bb440979f4_19 (x : Request) :
    basis check_92bb440979f4_19 x = .allowed ↔ established check_92bb440979f4_19 x :=
  basis_iff check_92bb440979f4_19 x
example : tests check_92bb440979f4_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二十四条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_4b702b7d787b_24 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_4b702b7d787b_24 (x : Request) :
    basis check_4b702b7d787b_24 x = .allowed ↔ established check_4b702b7d787b_24 x :=
  basis_iff check_4b702b7d787b_24 x
example : tests check_4b702b7d787b_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十七条（节选）　任何单位和个人有权对危害数据安全的行为向有关部门投诉、举报。
主体权利行使
-/
def check_825fbb2010b8_47 : Rule := ⟨.right, none, some "任何单位和个人", "对危害数据安全的行为向有关部门投诉、举报"⟩
theorem rule_825fbb2010b8_47 (x : Request) :
    basis check_825fbb2010b8_47 x = .entitled ↔ established check_825fbb2010b8_47 x :=
  basis_iff check_825fbb2010b8_47 x
example : tests check_825fbb2010b8_47 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第四十二条（节选）　学生对学生人身伤害事故负有责任的，学校可以按照学籍管理的规定给予相应处分；
条件许可行为
-/
def check_df810be7c986_42 : Rule := ⟨.may, some "学生对学生人身伤害事故负有责任的", some "学校", "按照学籍管理的规定给予相应处分"⟩
theorem rule_df810be7c986_42 (x : Request) :
    basis check_df810be7c986_42 x = .allowed ↔ established check_df810be7c986_42 x :=
  basis_iff check_df810be7c986_42 x
example : tests check_df810be7c986_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十五条（节选）　对丧失传承能力或者不履行传承责任的，可以重新认定该项目的代表性传承人。
条件许可行为
-/
def check_f0a9db752601_25 : Rule := ⟨.may, some "对丧失传承能力或者不履行传承责任的", none, "重新认定该项目的代表性传承人"⟩
theorem rule_f0a9db752601_25 (x : Request) :
    basis check_f0a9db752601_25 x = .allowed ↔ established check_f0a9db752601_25 x :=
  basis_iff check_f0a9db752601_25 x
example : tests check_f0a9db752601_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_e614d2d8eabb_20 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_e614d2d8eabb_20 (x : Request) :
    basis check_e614d2d8eabb_20 x = .allowed ↔ established check_e614d2d8eabb_20 x :=
  basis_iff check_e614d2d8eabb_20 x
example : tests check_e614d2d8eabb_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十三条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_e614d2d8eabb_23 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_e614d2d8eabb_23 (x : Request) :
    basis check_e614d2d8eabb_23 x = .allowed ↔ established check_e614d2d8eabb_23 x :=
  basis_iff check_e614d2d8eabb_23 x
example : tests check_e614d2d8eabb_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十六条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_e614d2d8eabb_26 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_e614d2d8eabb_26 (x : Request) :
    basis check_e614d2d8eabb_26 x = .allowed ↔ established check_e614d2d8eabb_26 x :=
  basis_iff check_e614d2d8eabb_26 x
example : tests check_e614d2d8eabb_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十九条（节选）　县级人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_e614d2d8eabb_29 : Rule := ⟨.may, none, some "县级人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_e614d2d8eabb_29 (x : Request) :
    basis check_e614d2d8eabb_29 x = .allowed ↔ established check_e614d2d8eabb_29 x :=
  basis_iff check_e614d2d8eabb_29 x
example : tests check_e614d2d8eabb_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_e614d2d8eabb_30 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_e614d2d8eabb_30 (x : Request) :
    basis check_e614d2d8eabb_30 x = .entitled ↔ established check_e614d2d8eabb_30 x :=
  basis_iff check_e614d2d8eabb_30 x
example : tests check_e614d2d8eabb_30 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十一条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_8c87335f528a_11 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_8c87335f528a_11 (x : Request) :
    basis check_8c87335f528a_11 x = .entitled ↔ established check_8c87335f528a_11 x :=
  basis_iff check_8c87335f528a_11 x
example : tests check_8c87335f528a_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第十七条（节选）　基层群众自治指导监督部门可以对授权的事项、程序和方式等进行指导。
主体许可行为
-/
def check_9c33de8baf07_17 : Rule := ⟨.may, none, some "基层群众自治指导监督部门", "对授权的事项、程序和方式等进行指导"⟩
theorem rule_9c33de8baf07_17 (x : Request) :
    basis check_9c33de8baf07_17 x = .allowed ↔ established check_9c33de8baf07_17 x :=
  basis_iff check_9c33de8baf07_17 x
example : tests check_9c33de8baf07_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十一条（节选）　烟草制品零售经营者纠正失信行为、消除不良影响、符合信用修复条件的，可以提出信用修复申请。
条件许可行为
-/
def check_ed63417f03ac_21 : Rule := ⟨.may, some "烟草制品零售经营者纠正失信行为、消除不良影响、符合信用修复条件的", none, "提出信用修复申请"⟩
theorem rule_ed63417f03ac_21 (x : Request) :
    basis check_ed63417f03ac_21 x = .allowed ↔ established check_ed63417f03ac_21 x :=
  basis_iff check_ed63417f03ac_21 x
example : tests check_ed63417f03ac_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十四条（节选）　扰乱、冲击或者以其他手段破坏依法举行的集会、游行、示威的，公安机关可以依照治安管理处罚的有关规定予以处罚。
条件许可行为
-/
def check_e270f298d61e_24 : Rule := ⟨.may, some "扰乱、冲击或者以其他手段破坏依法举行的集会、游行、示威的", some "公安机关", "依照治安管理处罚的有关规定予以处罚"⟩
theorem rule_e270f298d61e_24 (x : Request) :
    basis check_e270f298d61e_24 x = .allowed ↔ established check_e270f298d61e_24 x :=
  basis_iff check_e270f298d61e_24 x
example : tests check_e270f298d61e_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十七条（节选）　公民在本人居住地以外的城镇非法发动、组织、参加当地居民的集会、游行、示威的，公安机关有权依照治安管理处罚的有关规定予以处罚。
条件权利行使
-/
def check_e270f298d61e_27 : Rule := ⟨.right, some "公民在本人居住地以外的城镇非法发动、组织、参加当地居民的集会、游行、示威的", some "公安机关", "依照治安管理处罚的有关规定予以处罚"⟩
theorem rule_e270f298d61e_27 (x : Request) :
    basis check_e270f298d61e_27 x = .entitled ↔ established check_e270f298d61e_27 x :=
  basis_iff check_e270f298d61e_27 x
example : tests check_e270f298d61e_27 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十二条（节选）　女会员人数在十人以下的，可以在工会委员会中设女职工委员。
条件许可行为
-/
def check_43176c0f8570_12 : Rule := ⟨.may, some "女会员人数在十人以下的", none, "在工会委员会中设女职工委员"⟩
theorem rule_43176c0f8570_12 (x : Request) :
    basis check_43176c0f8570_12 x = .allowed ↔ established check_43176c0f8570_12 x :=
  basis_iff check_43176c0f8570_12 x
example : tests check_43176c0f8570_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十八条（节选）　用人单位不偿还的，社会保险行政部门可以依照国家有关规定追偿。
条件许可行为
-/
def check_7494040a8b7c_28 : Rule := ⟨.may, some "用人单位不偿还的", some "社会保险行政部门", "依照国家有关规定追偿"⟩
theorem rule_7494040a8b7c_28 (x : Request) :
    basis check_7494040a8b7c_28 x = .allowed ↔ established check_7494040a8b7c_28 x :=
  basis_iff check_7494040a8b7c_28 x
example : tests check_7494040a8b7c_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十三条（节选）　有线广播电视传输机构可以向有线电视终端用户收取有线电视建设费、收视维护费。
主体许可行为
-/
def check_375899f30040_23 : Rule := ⟨.may, none, some "有线广播电视传输机构", "向有线电视终端用户收取有线电视建设费、收视维护费"⟩
theorem rule_375899f30040_23 (x : Request) :
    basis check_375899f30040_23 x = .allowed ↔ established check_375899f30040_23 x :=
  basis_iff check_375899f30040_23 x
example : tests check_375899f30040_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十一条（节选）　建设工程执业资格人员可以在建设工程勘察、设计、施工、监理、造价咨询、招标代理、工程项目管理和建设单位申请注册并执业；
主体许可行为
-/
def check_314e16b7b217_11 : Rule := ⟨.may, none, some "建设工程执业资格人员", "在建设工程勘察、设计、施工、监理、造价咨询、招标代理、工程项目管理和建设单位申请注册并执业"⟩
theorem rule_314e16b7b217_11 (x : Request) :
    basis check_314e16b7b217_11 x = .allowed ↔ established check_314e16b7b217_11 x :=
  basis_iff check_314e16b7b217_11 x
example : tests check_314e16b7b217_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十四条（节选）　建设单位可以申请整个建设工程项目施工许可；
主体许可行为
-/
def check_314e16b7b217_14 : Rule := ⟨.may, none, some "建设单位", "申请整个建设工程项目施工许可"⟩
theorem rule_314e16b7b217_14 (x : Request) :
    basis check_314e16b7b217_14 x = .allowed ↔ established check_314e16b7b217_14 x :=
  basis_iff check_314e16b7b217_14 x
example : tests check_314e16b7b217_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十一条（节选）　列入全省通办的政务服务事项,申请人可以自主选择政务服务大厅办理,有关政务服务机构实行异地收件与受理、远程审查与决定,协同联动提供服务。
主体许可行为
-/
def check_8c04426c8c57_41 : Rule := ⟨.may, none, some "列入全省通办的政务服务事项,申请人", "自主选择政务服务大厅办理,有关政务服务机构实行异地收件与受理、远程审查与决定,协同联动提供服务"⟩
theorem rule_8c04426c8c57_41 (x : Request) :
    basis check_8c04426c8c57_41 x = .allowed ↔ established check_8c04426c8c57_41 x :=
  basis_iff check_8c04426c8c57_41 x
example : tests check_8c04426c8c57_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第十九条（节选）　行政机关需要使用国家部委或者中央在黔单位政府数据的，可以提请省人民政府大数据主管部门与相关单位协调获取。
条件许可行为
-/
def check_edf5d9e01731_19 : Rule := ⟨.may, some "行政机关需要使用国家部委或者中央在黔单位政府数据的", none, "提请省人民政府大数据主管部门与相关单位协调获取"⟩
theorem rule_edf5d9e01731_19 (x : Request) :
    basis check_edf5d9e01731_19 x = .allowed ↔ established check_edf5d9e01731_19 x :=
  basis_iff check_edf5d9e01731_19 x
example : tests check_edf5d9e01731_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十七条（节选）　政府数据共享时，数据提供部门有权了解数据使用部门使用相关数据的情况。
条件权利行使
-/
def check_edf5d9e01731_37 : Rule := ⟨.right, some "政府数据共享时", some "数据提供部门", "了解数据使用部门使用相关数据的情况"⟩
theorem rule_edf5d9e01731_37 (x : Request) :
    basis check_edf5d9e01731_37 x = .entitled ↔ established check_edf5d9e01731_37 x :=
  basis_iff check_edf5d9e01731_37 x
example : tests check_edf5d9e01731_37 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十六条（节选）　上级精神文明建设工作指导机构可以对下级精神文明建设工作指导机构文明行为促进工作进行考核。
主体许可行为
-/
def check_0b7bbd2bd614_46 : Rule := ⟨.may, none, some "上级精神文明建设工作指导机构", "对下级精神文明建设工作指导机构文明行为促进工作进行考核"⟩
theorem rule_0b7bbd2bd614_46 (x : Request) :
    basis check_0b7bbd2bd614_46 x = .allowed ↔ established check_0b7bbd2bd614_46 x :=
  basis_iff check_0b7bbd2bd614_46 x
example : tests check_0b7bbd2bd614_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十八条（节选）　情节严重、影响恶劣的，可以予以公开曝光。
条件许可行为
-/
def check_0b7bbd2bd614_48 : Rule := ⟨.may, some "情节严重、影响恶劣的", none, "予以公开曝光"⟩
theorem rule_0b7bbd2bd614_48 (x : Request) :
    basis check_0b7bbd2bd614_48 x = .allowed ↔ established check_0b7bbd2bd614_48 x :=
  basis_iff check_0b7bbd2bd614_48 x
example : tests check_0b7bbd2bd614_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第六十八条（节选）　旅游经营者和旅游从业人员可以依法成立或者加入旅游行业协会。
主体许可行为
-/
def check_c368abf7ef45_68 : Rule := ⟨.may, none, some "旅游经营者和旅游从业人员", "依法成立或者加入旅游行业协会"⟩
theorem rule_c368abf7ef45_68 (x : Request) :
    basis check_c368abf7ef45_68 x = .allowed ↔ established check_c368abf7ef45_68 x :=
  basis_iff check_c368abf7ef45_68 x
example : tests check_c368abf7ef45_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十条（节选）　民政部门对收养申请人的道德品行、健康状况、经济及住房条件、家庭氛围、邻里关系、有无违法犯罪记录以及共同生活的家庭成员相关情况等进行综合评估后，可以依法将长期监护的未成年人择优交由符合条件的申请人收养。
条件许可行为
-/
def check_89d8fa268aac_60 : Rule := ⟨.may, some "民政部门对收养申请人的道德品行、健康状况、经济及住房条件、家庭氛围、邻里关系、有无违法犯罪记录以及共同生活的家庭成员相关情况等进行综合评估后", none, "依法将长期监护的未成年人择优交由符合条件的申请人收养"⟩
theorem rule_89d8fa268aac_60 (x : Request) :
    basis check_89d8fa268aac_60 x = .allowed ↔ established check_89d8fa268aac_60 x :=
  basis_iff check_89d8fa268aac_60 x
example : tests check_89d8fa268aac_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二十三条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_62ffca8ef43f_23 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_62ffca8ef43f_23 (x : Request) :
    basis check_62ffca8ef43f_23 x = .allowed ↔ established check_62ffca8ef43f_23 x :=
  basis_iff check_62ffca8ef43f_23 x
example : tests check_62ffca8ef43f_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第四十条（节选）　法律法规没有规定且情节显著轻微的，可以通过村规民约予以规范。
条件许可行为
-/
def check_11dd5901e280_40 : Rule := ⟨.may, some "法律法规没有规定且情节显著轻微的", none, "通过村规民约予以规范"⟩
theorem rule_11dd5901e280_40 (x : Request) :
    basis check_11dd5901e280_40 x = .allowed ↔ established check_11dd5901e280_40 x :=
  basis_iff check_11dd5901e280_40 x
example : tests check_11dd5901e280_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十四条（节选）　需要追究有关责任人责任的，可以依法向其所在单位或者任免机关、单位提出处理建议。
条件许可行为
-/
def check_97a7792f7b11_44 : Rule := ⟨.may, some "需要追究有关责任人责任的", none, "依法向其所在单位或者任免机关、单位提出处理建议"⟩
theorem rule_97a7792f7b11_44 (x : Request) :
    basis check_97a7792f7b11_44 x = .allowed ↔ established check_97a7792f7b11_44 x :=
  basis_iff check_97a7792f7b11_44 x
example : tests check_97a7792f7b11_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十三条（节选）　当事人对人民政府的处理决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_99079c04de67_23 : Rule := ⟨.may, some "当事人对人民政府的处理决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_99079c04de67_23 (x : Request) :
    basis check_99079c04de67_23 x = .allowed ↔ established check_99079c04de67_23 x :=
  basis_iff check_99079c04de67_23 x
example : tests check_99079c04de67_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十六条（节选）　一方当事人逾期不履行的，另一方当事人可以向有管辖权的基层人民法院申请执行。
条件许可行为
-/
def check_99079c04de67_26 : Rule := ⟨.may, some "一方当事人逾期不履行的", some "另一方当事人", "向有管辖权的基层人民法院申请执行"⟩
theorem rule_99079c04de67_26 (x : Request) :
    basis check_99079c04de67_26 x = .allowed ↔ established check_99079c04de67_26 x :=
  basis_iff check_99079c04de67_26 x
example : tests check_99079c04de67_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第七条（节选）　村（居）民委员会可以建立森林火灾群众综合应急救援扑救队伍。
主体许可行为
-/
def check_ac5a545a3520_7 : Rule := ⟨.may, none, some "村（居）民委员会", "建立森林火灾群众综合应急救援扑救队伍"⟩
theorem rule_ac5a545a3520_7 (x : Request) :
    basis check_ac5a545a3520_7 x = .allowed ↔ established check_ac5a545a3520_7 x :=
  basis_iff check_ac5a545a3520_7 x
example : tests check_ac5a545a3520_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第十九条（节选）　实施高等学历教育的民办高校符合国家规定条件的，可以依法申请获得毕业生学位授予资格。
条件许可行为
-/
def check_eaf112ff735c_19 : Rule := ⟨.may, some "实施高等学历教育的民办高校符合国家规定条件的", none, "依法申请获得毕业生学位授予资格"⟩
theorem rule_eaf112ff735c_19 (x : Request) :
    basis check_eaf112ff735c_19 x = .allowed ↔ established check_eaf112ff735c_19 x :=
  basis_iff check_eaf112ff735c_19 x
example : tests check_eaf112ff735c_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第二十七条（节选）　以少数民族语言为主要交际用语的民族乡国家机关、事业单位招录、招聘工作人员时，可以确定一定岗位放宽条件定向招录、招聘建立民族乡的少数民族考生。
条件许可行为
-/
def check_ed8ac5f24ffd_27 : Rule := ⟨.may, some "以少数民族语言为主要交际用语的民族乡国家机关、事业单位招录、招聘工作人员时", none, "确定一定岗位放宽条件定向招录、招聘建立民族乡的少数民族考生"⟩
theorem rule_ed8ac5f24ffd_27 (x : Request) :
    basis check_ed8ac5f24ffd_27 x = .allowed ↔ established check_ed8ac5f24ffd_27 x :=
  basis_iff check_ed8ac5f24ffd_27 x
example : tests check_ed8ac5f24ffd_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三十六条（节选）　施工图设计文件经审查合格的，绿色建筑项目的建设单位可以按照国家规定申请绿色建筑设计评价标识。
条件许可行为
-/
def check_0149c14be79d_36 : Rule := ⟨.may, some "施工图设计文件经审查合格的", some "绿色建筑项目的建设单位", "按照国家规定申请绿色建筑设计评价标识"⟩
theorem rule_0149c14be79d_36 (x : Request) :
    basis check_0149c14be79d_36 x = .allowed ↔ established check_0149c14be79d_36 x :=
  basis_iff check_0149c14be79d_36 x
example : tests check_0149c14be79d_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三十九条（节选）　绿色建筑项目竣工验收一年后，可以按照国家规定申请绿色建筑标识。
条件许可行为
-/
def check_0149c14be79d_39 : Rule := ⟨.may, some "绿色建筑项目竣工验收一年后", none, "按照国家规定申请绿色建筑标识"⟩
theorem rule_0149c14be79d_39 (x : Request) :
    basis check_0149c14be79d_39 x = .allowed ↔ established check_0149c14be79d_39 x :=
  basis_iff check_0149c14be79d_39 x
example : tests check_0149c14be79d_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十八条（节选）　民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的，可以提出信用修复申请。
条件许可行为
-/
def check_8717252db81a_48 : Rule := ⟨.may, some "民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的", none, "提出信用修复申请"⟩
theorem rule_8717252db81a_48 (x : Request) :
    basis check_8717252db81a_48 x = .allowed ↔ established check_8717252db81a_48 x :=
  basis_iff check_8717252db81a_48 x
example : tests check_8717252db81a_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第三十八条（节选）　任何单位和个人有权对破坏水土资源、造成水土流失的行为向县级以上人民政府水行政主管部门举报。
主体权利行使
-/
def check_3fbbf88a4ed3_38 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏水土资源、造成水土流失的行为向县级以上人民政府水行政主管部门举报"⟩
theorem rule_3fbbf88a4ed3_38 (x : Request) :
    basis check_3fbbf88a4ed3_38 x = .entitled ↔ established check_3fbbf88a4ed3_38 x :=
  basis_iff check_3fbbf88a4ed3_38 x
example : tests check_3fbbf88a4ed3_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第十九条（节选）　不具备监测能力的，可以委托有资质的环境监测机构进行监测。
条件许可行为
-/
def check_065fd24002b8_19 : Rule := ⟨.may, some "不具备监测能力的", none, "委托有资质的环境监测机构进行监测"⟩
theorem rule_065fd24002b8_19 (x : Request) :
    basis check_065fd24002b8_19 x = .allowed ↔ established check_065fd24002b8_19 x :=
  basis_iff check_065fd24002b8_19 x
example : tests check_065fd24002b8_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第二条（节选）　法律援助机构中具有律师资格或者法律职业资格的工作人员可以根据工作安排依法提供法律援助。
主体许可行为
-/
def check_be512f61fbd4_2 : Rule := ⟨.may, none, some "法律援助机构中具有律师资格或者法律职业资格的工作人员", "根据工作安排依法提供法律援助"⟩
theorem rule_be512f61fbd4_2 (x : Request) :
    basis check_be512f61fbd4_2 x = .allowed ↔ established check_be512f61fbd4_2 x :=
  basis_iff check_be512f61fbd4_2 x
example : tests check_be512f61fbd4_2 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第二十五条（节选）　对测绘成果质量有异议的，可以向具有资质的测绘成果质量检验机构申请检验。
条件许可行为
-/
def check_67148e06e594_25 : Rule := ⟨.may, some "对测绘成果质量有异议的", none, "向具有资质的测绘成果质量检验机构申请检验"⟩
theorem rule_67148e06e594_25 (x : Request) :
    basis check_67148e06e594_25 x = .allowed ↔ established check_67148e06e594_25 x :=
  basis_iff check_67148e06e594_25 x
example : tests check_67148e06e594_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十条（节选）　消费者有权对消费者协会和其他消费者组织保护消费者权益的工作提出意见和建议。
主体权利行使
-/
def check_e89378e5bdcf_10 : Rule := ⟨.right, none, some "消费者", "对消费者协会和其他消费者组织保护消费者权益的工作提出意见和建议"⟩
theorem rule_e89378e5bdcf_10 (x : Request) :
    basis check_e89378e5bdcf_10 x = .entitled ↔ established check_e89378e5bdcf_10 x :=
  basis_iff check_e89378e5bdcf_10 x
example : tests check_e89378e5bdcf_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第五十六条（节选）　因消费争议需要对商品或者服务质量进行鉴定、检测的，消费者和经营者可以协商确定鉴定、检测机构。
条件许可行为
-/
def check_e89378e5bdcf_56 : Rule := ⟨.may, some "因消费争议需要对商品或者服务质量进行鉴定、检测的", some "消费者和经营者", "协商确定鉴定、检测机构"⟩
theorem rule_e89378e5bdcf_56 (x : Request) :
    basis check_e89378e5bdcf_56 x = .allowed ↔ established check_e89378e5bdcf_56 x :=
  basis_iff check_e89378e5bdcf_56 x
example : tests check_e89378e5bdcf_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第六十三条（节选）　任何单位和个人有权对消防救援机构、住房和城乡建设有关单位及其工作人员在执法中的违法行为进行检举和控告。
主体权利行使
-/
def check_662daf1c56b6_63 : Rule := ⟨.right, none, some "任何单位和个人", "对消防救援机构、住房和城乡建设有关单位及其工作人员在执法中的违法行为进行检举和控告"⟩
theorem rule_662daf1c56b6_63 (x : Request) :
    basis check_662daf1c56b6_63 x = .entitled ↔ established check_662daf1c56b6_63 x :=
  basis_iff check_662daf1c56b6_63 x
example : tests check_662daf1c56b6_63 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第二十条（节选）　乡级人民政府、街道办事处和机关、团体、企业事业单位、村（居）民委员会可以聘任专、兼职爱国卫生检查员。
主体许可行为
-/
def check_75633743746a_20 : Rule := ⟨.may, none, some "乡级人民政府、街道办事处和机关、团体、企业事业单位、村（居）民委员会", "聘任专、兼职爱国卫生检查员"⟩
theorem rule_75633743746a_20 (x : Request) :
    basis check_75633743746a_20 x = .allowed ↔ established check_75633743746a_20 x :=
  basis_iff check_75633743746a_20 x
example : tests check_75633743746a_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第四十三条（节选）　物业管理委员会可以持街道办事处或者乡镇人民政府出具的证明申请刻制物业管理委员会印章。
主体许可行为
-/
def check_6294190bf7d2_43 : Rule := ⟨.may, none, some "物业管理委员会", "持街道办事处或者乡镇人民政府出具的证明申请刻制物业管理委员会印章"⟩
theorem rule_6294190bf7d2_43 (x : Request) :
    basis check_6294190bf7d2_43 x = .allowed ↔ established check_6294190bf7d2_43 x :=
  basis_iff check_6294190bf7d2_43 x
example : tests check_6294190bf7d2_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第四十九条（节选）　业主大会、业主委员会或者物业管理委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_6294190bf7d2_49 : Rule := ⟨.may, some "业主大会、业主委员会或者物业管理委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_6294190bf7d2_49 (x : Request) :
    basis check_6294190bf7d2_49 x = .allowed ↔ established check_6294190bf7d2_49 x :=
  basis_iff check_6294190bf7d2_49 x
example : tests check_6294190bf7d2_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第七条（节选）　公民、法人和其他组织有权检举、投诉和控告危害生态文明建设的行为。
主体权利行使
-/
def check_7dcdcdea39ef_7 : Rule := ⟨.right, none, some "公民、法人和其他组织", "检举、投诉和控告危害生态文明建设的行为"⟩
theorem rule_7dcdcdea39ef_7 (x : Request) :
    basis check_7dcdcdea39ef_7 x = .entitled ↔ established check_7dcdcdea39ef_7 x :=
  basis_iff check_7dcdcdea39ef_7 x
example : tests check_7dcdcdea39ef_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五十九条（节选）　公民、法人和其他组织发现污染环境和破坏生态行为的，有权向环境保护主管部门或者其他负有环境保护监督管理职责的部门举报。
条件权利行使
-/
def check_7dcdcdea39ef_59 : Rule := ⟨.right, some "公民、法人和其他组织发现污染环境和破坏生态行为的", none, "向环境保护主管部门或者其他负有环境保护监督管理职责的部门举报"⟩
theorem rule_7dcdcdea39ef_59 (x : Request) :
    basis check_7dcdcdea39ef_59 x = .entitled ↔ established check_7dcdcdea39ef_59 x :=
  basis_iff check_7dcdcdea39ef_59 x
example : tests check_7dcdcdea39ef_59 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十七条（节选）　县级以上人民政府卫生行政部门进行卫生检查时，可以依法查阅或者要求供水单位报送有关材料；
条件许可行为
-/
def check_801b24a25628_17 : Rule := ⟨.may, some "县级以上人民政府卫生行政部门进行卫生检查时", none, "依法查阅或者要求供水单位报送有关材料"⟩
theorem rule_801b24a25628_17 (x : Request) :
    basis check_801b24a25628_17 x = .allowed ↔ established check_801b24a25628_17 x :=
  basis_iff check_801b24a25628_17 x
example : tests check_801b24a25628_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第九条（节选）　任何单位和个人有权向市场监管部门和有关部门投诉举报电梯违法行为。
主体权利行使
-/
def check_66b9ba44518c_9 : Rule := ⟨.right, none, some "任何单位和个人", "向市场监管部门和有关部门投诉举报电梯违法行为"⟩
theorem rule_66b9ba44518c_9 (x : Request) :
    basis check_66b9ba44518c_9 x = .entitled ↔ established check_66b9ba44518c_9 x :=
  basis_iff check_66b9ba44518c_9 x
example : tests check_66b9ba44518c_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十三条（节选）　学会、科协基层组织符合有关条件的，可以依法接受委托开展工作并取得收益。
条件许可行为
-/
def check_bd5939e331e1_23 : Rule := ⟨.may, some "学会、科协基层组织符合有关条件的", none, "依法接受委托开展工作并取得收益"⟩
theorem rule_bd5939e331e1_23 (x : Request) :
    basis check_bd5939e331e1_23 x = .allowed ↔ established check_bd5939e331e1_23 x :=
  basis_iff check_bd5939e331e1_23 x
example : tests check_bd5939e331e1_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第十八条（节选）　有条件的地方和单位可以将心理健康评估纳入健康体检项目范围。
主体许可行为
-/
def check_5022c4c628c6_18 : Rule := ⟨.may, none, some "有条件的地方和单位", "将心理健康评估纳入健康体检项目范围"⟩
theorem rule_5022c4c628c6_18 (x : Request) :
    basis check_5022c4c628c6_18 x = .allowed ↔ established check_5022c4c628c6_18 x :=
  basis_iff check_5022c4c628c6_18 x
example : tests check_5022c4c628c6_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第三条（节选）　乡（镇）、街道、社区、机关、团体、企业、事业单位可以建立红十字会基层组织。
主体许可行为
-/
def check_3f23b75b7416_3 : Rule := ⟨.may, none, some "乡（镇）、街道、社区、机关、团体、企业、事业单位", "建立红十字会基层组织"⟩
theorem rule_3f23b75b7416_3 (x : Request) :
    basis check_3f23b75b7416_3 x = .allowed ↔ established check_3f23b75b7416_3 x :=
  basis_iff check_3f23b75b7416_3 x
example : tests check_3f23b75b7416_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第七条（节选）　红十字会的理事会可以聘请名誉会长和名誉副会长。
主体许可行为
-/
def check_3f23b75b7416_7 : Rule := ⟨.may, none, some "红十字会的理事会", "聘请名誉会长和名誉副会长"⟩
theorem rule_3f23b75b7416_7 (x : Request) :
    basis check_3f23b75b7416_7 x = .allowed ↔ established check_3f23b75b7416_7 x :=
  basis_iff check_3f23b75b7416_7 x
example : tests check_3f23b75b7416_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第二十七条（节选）　国家机关、企业事业单位及其他组织或者个人需要了解有关统计资料的，可以依法向当地人民政府统计机构或者有关部门查询。
条件许可行为
-/
def check_5cb2b48239ab_27 : Rule := ⟨.may, some "国家机关、企业事业单位及其他组织或者个人需要了解有关统计资料的", none, "依法向当地人民政府统计机构或者有关部门查询"⟩
theorem rule_5cb2b48239ab_27 (x : Request) :
    basis check_5cb2b48239ab_27 x = .allowed ↔ established check_5cb2b48239ab_27 x :=
  basis_iff check_5cb2b48239ab_27 x
example : tests check_5cb2b48239ab_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第三十一条（节选）　企业事业单位和其他组织可以委托社会服务机构代理本单位的统计工作。
主体许可行为
-/
def check_5cb2b48239ab_31 : Rule := ⟨.may, none, some "企业事业单位和其他组织", "委托社会服务机构代理本单位的统计工作"⟩
theorem rule_5cb2b48239ab_31 (x : Request) :
    basis check_5cb2b48239ab_31 x = .allowed ↔ established check_5cb2b48239ab_31 x :=
  basis_iff check_5cb2b48239ab_31 x
example : tests check_5cb2b48239ab_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第二十三条（节选）　本科层次的高等职业学校可以按照国家规定与具有相应学位授予资格的单位联合培养专业硕士、博士；
主体许可行为
-/
def check_9955a6bf07c3_23 : Rule := ⟨.may, none, some "本科层次的高等职业学校", "按照国家规定与具有相应学位授予资格的单位联合培养专业硕士、博士"⟩
theorem rule_9955a6bf07c3_23 (x : Request) :
    basis check_9955a6bf07c3_23 x = .allowed ↔ established check_9955a6bf07c3_23 x :=
  basis_iff check_9955a6bf07c3_23 x
example : tests check_9955a6bf07c3_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第二十七条（节选）　符合相关条件的，可以申请相应的专项救助和临时救助。
条件许可行为
-/
def check_fd11b7e61055_27 : Rule := ⟨.may, some "符合相关条件的", none, "申请相应的专项救助和临时救助"⟩
theorem rule_fd11b7e61055_27 (x : Request) :
    basis check_fd11b7e61055_27 x = .allowed ↔ established check_fd11b7e61055_27 x :=
  basis_iff check_fd11b7e61055_27 x
example : tests check_fd11b7e61055_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十二条（节选）　非机动车驾驶人拒绝接受处罚的，可以扣留其非机动车。
条件许可行为
-/
def check_38af5d638033_72 : Rule := ⟨.may, some "非机动车驾驶人拒绝接受处罚的", none, "扣留其非机动车"⟩
theorem rule_38af5d638033_72 (x : Request) :
    basis check_38af5d638033_72 x = .allowed ↔ established check_38af5d638033_72 x :=
  basis_iff check_38af5d638033_72 x
example : tests check_38af5d638033_72 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第五十四条（节选）　当事人逾期不履行行政处罚决定的，道路运输管理机构可以申请人民法院强制执行。
条件许可行为
-/
def check_af7c70afe5e8_54 : Rule := ⟨.may, some "当事人逾期不履行行政处罚决定的", some "道路运输管理机构", "申请人民法院强制执行"⟩
theorem rule_af7c70afe5e8_54 (x : Request) :
    basis check_af7c70afe5e8_54 x = .allowed ↔ established check_af7c70afe5e8_54 x :=
  basis_iff check_af7c70afe5e8_54 x
example : tests check_af7c70afe5e8_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第十一条（节选）　已建成使用的城镇居民楼未设置信报箱的，产权人可以补设和明确方便投递的接收邮件场所。
条件许可行为
-/
def check_9f258ebe6e1e_11 : Rule := ⟨.may, some "已建成使用的城镇居民楼未设置信报箱的", some "产权人", "补设和明确方便投递的接收邮件场所"⟩
theorem rule_9f258ebe6e1e_11 (x : Request) :
    basis check_9f258ebe6e1e_11 x = .allowed ↔ established check_9f258ebe6e1e_11 x :=
  basis_iff check_9f258ebe6e1e_11 x
example : tests check_9f258ebe6e1e_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十一条（节选）　邮政企业可以在所在地县级以上市场监督管理部门统一办理本企业所属各营业网点的注册登记、变更、年检等手续。
主体许可行为
-/
def check_9f258ebe6e1e_31 : Rule := ⟨.may, none, some "邮政企业", "在所在地县级以上市场监督管理部门统一办理本企业所属各营业网点的注册登记、变更、年检等手续"⟩
theorem rule_9f258ebe6e1e_31 (x : Request) :
    basis check_9f258ebe6e1e_31 x = .allowed ↔ established check_9f258ebe6e1e_31 x :=
  basis_iff check_9f258ebe6e1e_31 x
example : tests check_9f258ebe6e1e_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十七条（节选）　邮政管理部门和有关部门可以要求经营国际快递业务的企业或者分支机构提供报关数据。
主体许可行为
-/
def check_9f258ebe6e1e_37 : Rule := ⟨.may, none, some "邮政管理部门和有关部门", "要求经营国际快递业务的企业或者分支机构提供报关数据"⟩
theorem rule_9f258ebe6e1e_37 (x : Request) :
    basis check_9f258ebe6e1e_37 x = .allowed ↔ established check_9f258ebe6e1e_37 x :=
  basis_iff check_9f258ebe6e1e_37 x
example : tests check_9f258ebe6e1e_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第十三条（节选）　对不具备划定自然保护地条件的，县级以上人民政府可以采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护。
条件许可行为
-/
def check_e5c89c2fbe26_13 : Rule := ⟨.may, some "对不具备划定自然保护地条件的", some "县级以上人民政府", "采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护"⟩
theorem rule_e5c89c2fbe26_13 (x : Request) :
    basis check_e5c89c2fbe26_13 x = .allowed ↔ established check_e5c89c2fbe26_13 x :=
  basis_iff check_e5c89c2fbe26_13 x
example : tests check_e5c89c2fbe26_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第十六条（节选）　单位和个人可以向所在地人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的申请。
主体许可行为
-/
def check_7fb59c48724e_16 : Rule := ⟨.may, none, some "单位和个人", "向所在地人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的申请"⟩
theorem rule_7fb59c48724e_16 (x : Request) :
    basis check_7fb59c48724e_16 x = .allowed ↔ established check_7fb59c48724e_16 x :=
  basis_iff check_7fb59c48724e_16 x
example : tests check_7fb59c48724e_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二十二条（节选）　市、州、县级人民政府可以从本级非物质文化遗产代表性项目名录中向上一级文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目。
主体许可行为
-/
def check_7fb59c48724e_22 : Rule := ⟨.may, none, some "市、州、县级人民政府", "从本级非物质文化遗产代表性项目名录中向上一级文化主管部门推荐列入上一级非物质文化遗产代表性项目名录的项目"⟩
theorem rule_7fb59c48724e_22 (x : Request) :
    basis check_7fb59c48724e_22 x = .allowed ↔ established check_7fb59c48724e_22 x :=
  basis_iff check_7fb59c48724e_22 x
example : tests check_7fb59c48724e_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二十四条（节选）　符合条件的个人可以申请非物质文化遗产代表性项目的代表性传承人。
主体许可行为
-/
def check_7fb59c48724e_24 : Rule := ⟨.may, none, some "符合条件的个人", "申请非物质文化遗产代表性项目的代表性传承人"⟩
theorem rule_7fb59c48724e_24 (x : Request) :
    basis check_7fb59c48724e_24 x = .allowed ↔ established check_7fb59c48724e_24 x :=
  basis_iff check_7fb59c48724e_24 x
example : tests check_7fb59c48724e_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三十条（节选）　文化生态保护区跨两个以上县级行政区域的，可以联合申报。
条件许可行为
-/
def check_7fb59c48724e_30 : Rule := ⟨.may, some "文化生态保护区跨两个以上县级行政区域的", none, "联合申报"⟩
theorem rule_7fb59c48724e_30 (x : Request) :
    basis check_7fb59c48724e_30 x = .allowed ↔ established check_7fb59c48724e_30 x :=
  basis_iff check_7fb59c48724e_30 x
example : tests check_7fb59c48724e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第三条（节选）　具有区域代表性的，可以申请设立省级风景名胜区。
条件许可行为
-/
def check_5398ec2875e1_3 : Rule := ⟨.may, some "具有区域代表性的", none, "申请设立省级风景名胜区"⟩
theorem rule_5398ec2875e1_3 (x : Request) :
    basis check_5398ec2875e1_3 x = .allowed ↔ established check_5398ec2875e1_3 x :=
  basis_iff check_5398ec2875e1_3 x
example : tests check_5398ec2875e1_3 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十三条（节选）　高新技术企业可以把引进高新技术产业人才的住房补贴、安家费列入生产经营成本。
主体许可行为
-/
def check_bb0aaecca007_23 : Rule := ⟨.may, none, some "高新技术企业", "把引进高新技术产业人才的住房补贴、安家费列入生产经营成本"⟩
theorem rule_bb0aaecca007_23 (x : Request) :
    basis check_bb0aaecca007_23 x = .allowed ↔ established check_bb0aaecca007_23 x :=
  basis_iff check_bb0aaecca007_23 x
example : tests check_bb0aaecca007_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
