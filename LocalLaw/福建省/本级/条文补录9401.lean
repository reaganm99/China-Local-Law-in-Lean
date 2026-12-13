import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十六条（节选）　自贸试验区应当实施促进投资、贸易和金融的有关税收政策，并按照国家规定进行税收政策试点。
按明文援引核对办理
-/
def check_8238a70eabf2_36 : Rule :=
  ⟨"自贸试验区应当实施促进投资、贸易和金融的有关税收政策，并", "按照", "国家规定", "进行税收政策试点", .direct⟩
theorem rule_8238a70eabf2_36 (e : Evidence) :
    review check_8238a70eabf2_36 e = success check_8238a70eabf2_36.mode ↔
    e.scope check_8238a70eabf2_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8238a70eabf2_36.authority = .yes ∧ e.version check_8238a70eabf2_36.authority = .yes ∧
    route check_8238a70eabf2_36 e = .yes ∧ e.performed check_8238a70eabf2_36.act = .yes ∧
    e.conformity check_8238a70eabf2_36.authority check_8238a70eabf2_36.act = .yes :=
  success_iff check_8238a70eabf2_36 e
example : tests check_8238a70eabf2_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十九条（节选）　实验区按照国家有关规定实行外商投资准入前国民待遇加负面清单管理模式。
按明文援引核对办理
-/
def check_f566009be44a_29 : Rule :=
  ⟨"实验区", "按照", "国家有关规定", "实行外商投资准入前国民待遇加负面清单管理模式", .direct⟩
theorem rule_f566009be44a_29 (e : Evidence) :
    review check_f566009be44a_29 e = success check_f566009be44a_29.mode ↔
    e.scope check_f566009be44a_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f566009be44a_29.authority = .yes ∧ e.version check_f566009be44a_29.authority = .yes ∧
    route check_f566009be44a_29 e = .yes ∧ e.performed check_f566009be44a_29.act = .yes ∧
    e.conformity check_f566009be44a_29.authority check_f566009be44a_29.act = .yes :=
  success_iff check_f566009be44a_29 e
example : tests check_f566009be44a_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案，批准设区的市的地方性法规，审议人事任免案，讨论决定重大事项等，依照有关法律法规的规定办理。
按明文援引核对办理
-/
def check_4a0f2003a56d_31 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，批准设区的市的地方性法规，审议人事任免案，讨论决定重大事项等，", "依照", "有关法律法规的规定", "办理", .direct⟩
theorem rule_4a0f2003a56d_31 (e : Evidence) :
    review check_4a0f2003a56d_31 e = success check_4a0f2003a56d_31.mode ↔
    e.scope check_4a0f2003a56d_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4a0f2003a56d_31.authority = .yes ∧ e.version check_4a0f2003a56d_31.authority = .yes ∧
    route check_4a0f2003a56d_31 e = .yes ∧ e.performed check_4a0f2003a56d_31.act = .yes ∧
    e.conformity check_4a0f2003a56d_31.authority check_4a0f2003a56d_31.act = .yes :=
  success_iff check_4a0f2003a56d_31 e
example : tests check_4a0f2003a56d_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十五条（节选）　调查委员会组成人员的产生和工作程序，依照有关法律法规的规定进行。
按明文援引核对办理
-/
def check_4a0f2003a56d_45 : Rule :=
  ⟨"调查委员会组成人员的产生和工作程序，", "依照", "有关法律法规的规定", "进行", .direct⟩
theorem rule_4a0f2003a56d_45 (e : Evidence) :
    review check_4a0f2003a56d_45 e = success check_4a0f2003a56d_45.mode ↔
    e.scope check_4a0f2003a56d_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4a0f2003a56d_45.authority = .yes ∧ e.version check_4a0f2003a56d_45.authority = .yes ∧
    route check_4a0f2003a56d_45 e = .yes ∧ e.performed check_4a0f2003a56d_45.act = .yes ∧
    e.conformity check_4a0f2003a56d_45.authority check_4a0f2003a56d_45.act = .yes :=
  success_iff check_4a0f2003a56d_45 e
example : tests check_4a0f2003a56d_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十一条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_5c39907991c8_41 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_5c39907991c8_41 (e : Evidence) :
    review check_5c39907991c8_41 e = success check_5c39907991c8_41.mode ↔
    e.scope check_5c39907991c8_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5c39907991c8_41.authority = .yes ∧ e.version check_5c39907991c8_41.authority = .yes ∧
    route check_5c39907991c8_41 e = .yes ∧ e.performed check_5c39907991c8_41.act = .yes ∧
    e.conformity check_5c39907991c8_41.authority check_5c39907991c8_41.act = .yes :=
  success_iff check_5c39907991c8_41 e
example : tests check_5c39907991c8_41 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第九条（节选）　预拌混凝土和预拌砂浆生产企业，当年研究开发新产品、新技术、新工艺实际发生的研究开发费用，符合规定的，按照规定在企业计算应纳税所得额时加计扣除。
按明文援引核对办理
-/
def check_c40d9fef15ef_9 : Rule :=
  ⟨"预拌混凝土和预拌砂浆生产企业，当年研究开发新产品、新技术、新工艺实际发生的研究开发费用，符合规定的，", "按照", "规定", "在企业计算应纳税所得额时加计扣除", .direct⟩
theorem rule_c40d9fef15ef_9 (e : Evidence) :
    review check_c40d9fef15ef_9 e = success check_c40d9fef15ef_9.mode ↔
    e.scope check_c40d9fef15ef_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c40d9fef15ef_9.authority = .yes ∧ e.version check_c40d9fef15ef_9.authority = .yes ∧
    route check_c40d9fef15ef_9 e = .yes ∧ e.performed check_c40d9fef15ef_9.act = .yes ∧
    e.conformity check_c40d9fef15ef_9.authority check_c40d9fef15ef_9.act = .yes :=
  success_iff check_c40d9fef15ef_9 e
example : tests check_c40d9fef15ef_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第二十三条（节选）　依法必须招标的工程建设项目，招标人或者招标代理机构应当按照本条例的规定将使用散装水泥、预拌混凝土或者预拌砂浆的要求列入招标文件。
按明文援引核对办理
-/
def check_c40d9fef15ef_23 : Rule :=
  ⟨"依法必须招标的工程建设项目，招标人或者招标代理机构应当", "按照", "本条例的规定", "将使用散装水泥、预拌混凝土或者预拌砂浆的要求列入招标文件", .direct⟩
theorem rule_c40d9fef15ef_23 (e : Evidence) :
    review check_c40d9fef15ef_23 e = success check_c40d9fef15ef_23.mode ↔
    e.scope check_c40d9fef15ef_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c40d9fef15ef_23.authority = .yes ∧ e.version check_c40d9fef15ef_23.authority = .yes ∧
    route check_c40d9fef15ef_23 e = .yes ∧ e.performed check_c40d9fef15ef_23.act = .yes ∧
    e.conformity check_c40d9fef15ef_23.authority check_c40d9fef15ef_23.act = .yes :=
  success_iff check_c40d9fef15ef_23 e
example : tests check_c40d9fef15ef_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第三十三条（节选）　涉及闽台农业合作的行政事业性收费项目和标准，应当按照法律、法规、规章的规定执行。
按明文援引核对办理
-/
def check_ef0f175013c2_33 : Rule :=
  ⟨"涉及闽台农业合作的行政事业性收费项目和标准，应当", "按照", "法律、法规、规章的规定", "执行", .direct⟩
theorem rule_ef0f175013c2_33 (e : Evidence) :
    review check_ef0f175013c2_33 e = success check_ef0f175013c2_33.mode ↔
    e.scope check_ef0f175013c2_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ef0f175013c2_33.authority = .yes ∧ e.version check_ef0f175013c2_33.authority = .yes ∧
    route check_ef0f175013c2_33 e = .yes ∧ e.performed check_ef0f175013c2_33.act = .yes ∧
    e.conformity check_ef0f175013c2_33.authority check_ef0f175013c2_33.act = .yes :=
  success_iff check_ef0f175013c2_33 e
example : tests check_ef0f175013c2_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第三十六条（节选）　省人民政府根据本条例规定制定实施细则。
按明文援引核对办理
-/
def check_ef0f175013c2_36 : Rule :=
  ⟨"省人民政府", "根据", "本条例规定", "制定实施细则", .direct⟩
theorem rule_ef0f175013c2_36 (e : Evidence) :
    review check_ef0f175013c2_36 e = success check_ef0f175013c2_36.mode ↔
    e.scope check_ef0f175013c2_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ef0f175013c2_36.authority = .yes ∧ e.version check_ef0f175013c2_36.authority = .yes ∧
    route check_ef0f175013c2_36 e = .yes ∧ e.performed check_ef0f175013c2_36.act = .yes ∧
    e.conformity check_ef0f175013c2_36.authority check_ef0f175013c2_36.act = .yes :=
  success_iff check_ef0f175013c2_36 e
example : tests check_ef0f175013c2_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省保护华侨房屋租赁权益的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285452fc13d4
原文节选
第十一条（节选）　房屋承租人确无其他住处的，拆迁人应参照房屋拆迁的有关规定予以安置。
按参照援引核对办理
-/
def check_6e78ac9ad7a7_11 : Rule :=
  ⟨"房屋承租人确无其他住处的，拆迁人应", "参照", "房屋拆迁的有关规定", "予以安置", .analogous⟩
theorem rule_6e78ac9ad7a7_11 (e : Evidence) :
    review check_6e78ac9ad7a7_11 e = success check_6e78ac9ad7a7_11.mode ↔
    e.scope check_6e78ac9ad7a7_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6e78ac9ad7a7_11.authority = .yes ∧ e.version check_6e78ac9ad7a7_11.authority = .yes ∧
    route check_6e78ac9ad7a7_11 e = .yes ∧ e.performed check_6e78ac9ad7a7_11.act = .yes ∧
    e.conformity check_6e78ac9ad7a7_11.authority check_6e78ac9ad7a7_11.act = .yes :=
  success_iff check_6e78ac9ad7a7_11 e
example : tests check_6e78ac9ad7a7_11 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第十九条（节选）　本条例第十八条规定的审查要求，由人大常委会指定的工作机构接收、登记后，分送有关人大专门委员会、人大常委会工作机构依照第十六条、第十七条的规定进行审查。
按明文援引核对办理
-/
def check_74d45ed4ac3e_19 : Rule :=
  ⟨"本条例第十八条规定的审查要求，由人大常委会指定的工作机构接收、登记后，分送有关人大专门委员会、人大常委会工作机构", "依照", "第十六条、第十七条的规定", "进行审查", .direct⟩
theorem rule_74d45ed4ac3e_19 (e : Evidence) :
    review check_74d45ed4ac3e_19 e = success check_74d45ed4ac3e_19.mode ↔
    e.scope check_74d45ed4ac3e_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_74d45ed4ac3e_19.authority = .yes ∧ e.version check_74d45ed4ac3e_19.authority = .yes ∧
    route check_74d45ed4ac3e_19 e = .yes ∧ e.performed check_74d45ed4ac3e_19.act = .yes ∧
    e.conformity check_74d45ed4ac3e_19.authority check_74d45ed4ac3e_19.act = .yes :=
  success_iff check_74d45ed4ac3e_19 e
example : tests check_74d45ed4ac3e_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第十四条（节选）　外资企业可以参照前款规定执行。
按参照援引核对办理
-/
def check_397580c0f0a6_14 : Rule :=
  ⟨"外资企业可以", "参照", "前款规定", "执行", .analogous⟩
theorem rule_397580c0f0a6_14 (e : Evidence) :
    review check_397580c0f0a6_14 e = success check_397580c0f0a6_14.mode ↔
    e.scope check_397580c0f0a6_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_397580c0f0a6_14.authority = .yes ∧ e.version check_397580c0f0a6_14.authority = .yes ∧
    route check_397580c0f0a6_14 e = .yes ∧ e.performed check_397580c0f0a6_14.act = .yes ∧
    e.conformity check_397580c0f0a6_14.authority check_397580c0f0a6_14.act = .yes :=
  success_iff check_397580c0f0a6_14 e
example : tests check_397580c0f0a6_14 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第二十二条（节选）　失业人员在领取失业保险金期间死亡的，参照当地对在职职工的规定，对其家属一次性发给丧葬补助金和抚恤金。
按参照援引核对办理
-/
def check_0bf2f3cfdc27_22 : Rule :=
  ⟨"失业人员在领取失业保险金期间死亡的，", "参照", "当地对在职职工的规定", "对其家属一次性发给丧葬补助金和抚恤金", .analogous⟩
theorem rule_0bf2f3cfdc27_22 (e : Evidence) :
    review check_0bf2f3cfdc27_22 e = success check_0bf2f3cfdc27_22.mode ↔
    e.scope check_0bf2f3cfdc27_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0bf2f3cfdc27_22.authority = .yes ∧ e.version check_0bf2f3cfdc27_22.authority = .yes ∧
    route check_0bf2f3cfdc27_22 e = .yes ∧ e.performed check_0bf2f3cfdc27_22.act = .yes ∧
    e.conformity check_0bf2f3cfdc27_22.authority check_0bf2f3cfdc27_22.act = .yes :=
  success_iff check_0bf2f3cfdc27_22 e
example : tests check_0bf2f3cfdc27_22 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第三十一条（节选）　县级以上地方人民政府社会保险委员会及其监督机构依照本条例和国家有关规定，实施对失业保险基金管理的指导和监督，维护失业保险各方的合法权益。
按明文援引核对办理
-/
def check_0bf2f3cfdc27_31 : Rule :=
  ⟨"县级以上地方人民政府社会保险委员会及其监督机构", "依照", "本条例和国家有关规定", "实施对失业保险基金管理的指导和监督，维护失业保险各方的合法权益", .direct⟩
theorem rule_0bf2f3cfdc27_31 (e : Evidence) :
    review check_0bf2f3cfdc27_31 e = success check_0bf2f3cfdc27_31.mode ↔
    e.scope check_0bf2f3cfdc27_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0bf2f3cfdc27_31.authority = .yes ∧ e.version check_0bf2f3cfdc27_31.authority = .yes ∧
    route check_0bf2f3cfdc27_31 e = .yes ∧ e.performed check_0bf2f3cfdc27_31.act = .yes ∧
    e.conformity check_0bf2f3cfdc27_31.authority check_0bf2f3cfdc27_31.act = .yes :=
  success_iff check_0bf2f3cfdc27_31 e
example : tests check_0bf2f3cfdc27_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第三十条（节选）　因父母或者其他法定监护人在非户籍所在地工作或者居住，需要在当地接受义务教育的适龄女性未成年人，当地县级人民政府教育行政部门应当统筹安排其就学，学校应当按照有关规定予以接收。
按明文援引核对办理
-/
def check_6b6067f62677_30 : Rule :=
  ⟨"因父母或者其他法定监护人在非户籍所在地工作或者居住，需要在当地接受义务教育的适龄女性未成年人，当地县级人民政府教育行政部门应当统筹安排其就学，学校应当", "按照", "有关规定", "予以接收", .direct⟩
theorem rule_6b6067f62677_30 (e : Evidence) :
    review check_6b6067f62677_30 e = success check_6b6067f62677_30.mode ↔
    e.scope check_6b6067f62677_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6b6067f62677_30.authority = .yes ∧ e.version check_6b6067f62677_30.authority = .yes ∧
    route check_6b6067f62677_30 e = .yes ∧ e.performed check_6b6067f62677_30.act = .yes ∧
    e.conformity check_6b6067f62677_30.authority check_6b6067f62677_30.act = .yes :=
  success_iff check_6b6067f62677_30 e
example : tests check_6b6067f62677_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第二十九条（节选）　允许电动自行车通行的高等学校应当建立健全电动自行车管理制度，按照有关规定设置电动自行车集中停放、充电场所，规范停放、充电等行为。
按明文援引核对办理
-/
def check_b5496b09eb24_29 : Rule :=
  ⟨"允许电动自行车通行的高等学校应当建立健全电动自行车管理制度，", "按照", "有关规定", "设置电动自行车集中停放、充电场所，规范停放、充电等行为", .direct⟩
theorem rule_b5496b09eb24_29 (e : Evidence) :
    review check_b5496b09eb24_29 e = success check_b5496b09eb24_29.mode ↔
    e.scope check_b5496b09eb24_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b5496b09eb24_29.authority = .yes ∧ e.version check_b5496b09eb24_29.authority = .yes ∧
    route check_b5496b09eb24_29 e = .yes ∧ e.performed check_b5496b09eb24_29.act = .yes ∧
    e.conformity check_b5496b09eb24_29.authority check_b5496b09eb24_29.act = .yes :=
  success_iff check_b5496b09eb24_29 e
example : tests check_b5496b09eb24_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十条（节选）　对上级和本级人民代表大会及其常务委员会的决议、决定在本行政区域内贯彻执行情况进行检查监督，参照本章规定执行。
按参照援引核对办理
-/
def check_0b08bedcdc43_30 : Rule :=
  ⟨"对上级和本级人民代表大会及其常务委员会的决议、决定在本行政区域内贯彻执行情况进行检查监督，", "参照", "本章规定", "执行", .analogous⟩
theorem rule_0b08bedcdc43_30 (e : Evidence) :
    review check_0b08bedcdc43_30 e = success check_0b08bedcdc43_30.mode ↔
    e.scope check_0b08bedcdc43_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b08bedcdc43_30.authority = .yes ∧ e.version check_0b08bedcdc43_30.authority = .yes ∧
    route check_0b08bedcdc43_30 e = .yes ∧ e.performed check_0b08bedcdc43_30.act = .yes ∧
    e.conformity check_0b08bedcdc43_30.authority check_0b08bedcdc43_30.act = .yes :=
  success_iff check_0b08bedcdc43_30 e
example : tests check_0b08bedcdc43_30 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第三十二条（节选）　在本省合法临时居住的少数民族公民的权益参照本条例有关规定予以保障。
按参照援引核对办理
-/
def check_1c6b2fd5b196_32 : Rule :=
  ⟨"在本省合法临时居住的少数民族公民的权益", "参照", "本条例有关规定", "予以保障", .analogous⟩
theorem rule_1c6b2fd5b196_32 (e : Evidence) :
    review check_1c6b2fd5b196_32 e = success check_1c6b2fd5b196_32.mode ↔
    e.scope check_1c6b2fd5b196_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1c6b2fd5b196_32.authority = .yes ∧ e.version check_1c6b2fd5b196_32.authority = .yes ∧
    route check_1c6b2fd5b196_32 e = .yes ∧ e.performed check_1c6b2fd5b196_32.act = .yes ∧
    e.conformity check_1c6b2fd5b196_32.authority check_1c6b2fd5b196_32.act = .yes :=
  success_iff check_1c6b2fd5b196_32 e
example : tests check_1c6b2fd5b196_32 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第三十七条（节选）　非中央苏区的革命文物保护，参照本章的有关规定执行。
按参照援引核对办理
-/
def check_a0463a945a8f_37 : Rule :=
  ⟨"非中央苏区的革命文物保护，", "参照", "本章的有关规定", "执行", .analogous⟩
theorem rule_a0463a945a8f_37 (e : Evidence) :
    review check_a0463a945a8f_37 e = success check_a0463a945a8f_37.mode ↔
    e.scope check_a0463a945a8f_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a0463a945a8f_37.authority = .yes ∧ e.version check_a0463a945a8f_37.authority = .yes ∧
    route check_a0463a945a8f_37 e = .yes ∧ e.performed check_a0463a945a8f_37.act = .yes ∧
    e.conformity check_a0463a945a8f_37.authority check_a0463a945a8f_37.act = .yes :=
  success_iff check_a0463a945a8f_37 e
example : tests check_a0463a945a8f_37 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二条（节选）　本省行政区域内的林权设立、变更、消灭，以及依法将林权进行抵押的，按照本条例的规定进行登记。
按明文援引核对办理
-/
def check_b1c0ba6a5e92_2 : Rule :=
  ⟨"本省行政区域内的林权设立、变更、消灭，以及依法将林权进行抵押的，", "按照", "本条例的规定", "进行登记", .direct⟩
theorem rule_b1c0ba6a5e92_2 (e : Evidence) :
    review check_b1c0ba6a5e92_2 e = success check_b1c0ba6a5e92_2.mode ↔
    e.scope check_b1c0ba6a5e92_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b1c0ba6a5e92_2.authority = .yes ∧ e.version check_b1c0ba6a5e92_2.authority = .yes ∧
    route check_b1c0ba6a5e92_2 e = .yes ∧ e.performed check_b1c0ba6a5e92_2.act = .yes ∧
    e.conformity check_b1c0ba6a5e92_2.authority check_b1c0ba6a5e92_2.act = .yes :=
  success_iff check_b1c0ba6a5e92_2 e
example : tests check_b1c0ba6a5e92_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第四十一条（节选）　武夷山国家公园内景区门票价格以及景区内的游览场所、交通工具等另行收费项目，按照国家和省价格管理规定执行。
按明文援引核对办理
-/
def check_3111ea86d4ef_41 : Rule :=
  ⟨"武夷山国家公园内景区门票价格以及景区内的游览场所、交通工具等另行收费项目，", "按照", "国家和省价格管理规定", "执行", .direct⟩
theorem rule_3111ea86d4ef_41 (e : Evidence) :
    review check_3111ea86d4ef_41 e = success check_3111ea86d4ef_41.mode ↔
    e.scope check_3111ea86d4ef_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3111ea86d4ef_41.authority = .yes ∧ e.version check_3111ea86d4ef_41.authority = .yes ∧
    route check_3111ea86d4ef_41 e = .yes ∧ e.performed check_3111ea86d4ef_41.act = .yes ∧
    e.conformity check_3111ea86d4ef_41.authority check_3111ea86d4ef_41.act = .yes :=
  success_iff check_3111ea86d4ef_41 e
example : tests check_3111ea86d4ef_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十七条（节选）　香港特别行政区、澳门特别行政区、台湾地区的组织或者个人在本省从事测绘地理信息活动的，参照前款规定进行管理。
按参照援引核对办理
-/
def check_5ca802163610_27 : Rule :=
  ⟨"香港特别行政区、澳门特别行政区、台湾地区的组织或者个人在本省从事测绘地理信息活动的，", "参照", "前款规定", "进行管理", .analogous⟩
theorem rule_5ca802163610_27 (e : Evidence) :
    review check_5ca802163610_27 e = success check_5ca802163610_27.mode ↔
    e.scope check_5ca802163610_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5ca802163610_27.authority = .yes ∧ e.version check_5ca802163610_27.authority = .yes ∧
    route check_5ca802163610_27 e = .yes ∧ e.performed check_5ca802163610_27.act = .yes ∧
    e.conformity check_5ca802163610_27.authority check_5ca802163610_27.act = .yes :=
  success_iff check_5ca802163610_27 e
example : tests check_5ca802163610_27 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十九条（节选）　县级以上地方人民政府驻地海岛内的海岸带保护与利用管理，按照本条例有关规定执行。
按明文援引核对办理
-/
def check_f2574a4b8563_49 : Rule :=
  ⟨"县级以上地方人民政府驻地海岛内的海岸带保护与利用管理，", "按照", "本条例有关规定", "执行", .direct⟩
theorem rule_f2574a4b8563_49 (e : Evidence) :
    review check_f2574a4b8563_49 e = success check_f2574a4b8563_49.mode ↔
    e.scope check_f2574a4b8563_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f2574a4b8563_49.authority = .yes ∧ e.version check_f2574a4b8563_49.authority = .yes ∧
    route check_f2574a4b8563_49 e = .yes ∧ e.performed check_f2574a4b8563_49.act = .yes ∧
    e.conformity check_f2574a4b8563_49.authority check_f2574a4b8563_49.act = .yes :=
  success_iff check_f2574a4b8563_49 e
example : tests check_f2574a4b8563_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第六十四条（节选）　业主大会决定对共有车位车辆停放收取场地使用费的，可以将共有车位委托物业服务企业进行经营管理，取得的场地使用费按照本条例第六十三条第三款的规定执行。
按明文援引核对办理
-/
def check_52156570acf2_64 : Rule :=
  ⟨"业主大会决定对共有车位车辆停放收取场地使用费的，可以将共有车位委托物业服务企业进行经营管理，取得的场地使用费", "按照", "本条例第六十三条第三款的规定", "执行", .direct⟩
theorem rule_52156570acf2_64 (e : Evidence) :
    review check_52156570acf2_64 e = success check_52156570acf2_64.mode ↔
    e.scope check_52156570acf2_64.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_52156570acf2_64.authority = .yes ∧ e.version check_52156570acf2_64.authority = .yes ∧
    route check_52156570acf2_64 e = .yes ∧ e.performed check_52156570acf2_64.act = .yes ∧
    e.conformity check_52156570acf2_64.authority check_52156570acf2_64.act = .yes :=
  success_iff check_52156570acf2_64 e
example : tests check_52156570acf2_64 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第五十二条（节选）　征信业的监督管理，依照国务院《征信业管理条例》等有关法律法规的规定执行。
按明文援引核对办理
-/
def check_57dff31da651_52 : Rule :=
  ⟨"征信业的监督管理，", "依照", "国务院《征信业管理条例》等有关法律法规的规定", "执行", .direct⟩
theorem rule_57dff31da651_52 (e : Evidence) :
    review check_57dff31da651_52 e = success check_57dff31da651_52.mode ↔
    e.scope check_57dff31da651_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_57dff31da651_52.authority = .yes ∧ e.version check_57dff31da651_52.authority = .yes ∧
    route check_57dff31da651_52 e = .yes ∧ e.performed check_57dff31da651_52.act = .yes ∧
    e.conformity check_57dff31da651_52.authority check_57dff31da651_52.act = .yes :=
  success_iff check_57dff31da651_52 e
example : tests check_57dff31da651_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第五十二条（节选）　本条例所称种质资源、种子、品种、主要农作物、主要林木、林木良种按照《中华人民共和国种子法》规定确定。
按明文援引核对办理
-/
def check_8bdf4ba8a836_52 : Rule :=
  ⟨"本条例所称种质资源、种子、品种、主要农作物、主要林木、林木良种", "按照", "《中华人民共和国种子法》规定", "确定", .direct⟩
theorem rule_8bdf4ba8a836_52 (e : Evidence) :
    review check_8bdf4ba8a836_52 e = success check_8bdf4ba8a836_52.mode ↔
    e.scope check_8bdf4ba8a836_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8bdf4ba8a836_52.authority = .yes ∧ e.version check_8bdf4ba8a836_52.authority = .yes ∧
    route check_8bdf4ba8a836_52 e = .yes ∧ e.performed check_8bdf4ba8a836_52.act = .yes ∧
    e.conformity check_8bdf4ba8a836_52.authority check_8bdf4ba8a836_52.act = .yes :=
  success_iff check_8bdf4ba8a836_52 e
example : tests check_8bdf4ba8a836_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十六条（节选）　无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养、扶养能力的老年人，由地方各级人民政府依照有关规定给予供养，供养标准由县级以上地方人民政府确定并适时公布。
按明文援引核对办理
-/
def check_852b3b54a213_26 : Rule :=
  ⟨"无劳动能力、无生活来源、无赡养人和扶养人，或者其赡养人和扶养人确无赡养、扶养能力的老年人，由地方各级人民政府", "依照", "有关规定", "给予供养，供养标准由县级以上地方人民政府确定并适时公布", .direct⟩
theorem rule_852b3b54a213_26 (e : Evidence) :
    review check_852b3b54a213_26 e = success check_852b3b54a213_26.mode ↔
    e.scope check_852b3b54a213_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_852b3b54a213_26.authority = .yes ∧ e.version check_852b3b54a213_26.authority = .yes ∧
    route check_852b3b54a213_26 e = .yes ∧ e.performed check_852b3b54a213_26.act = .yes ∧
    e.conformity check_852b3b54a213_26.authority check_852b3b54a213_26.act = .yes :=
  success_iff check_852b3b54a213_26 e
example : tests check_852b3b54a213_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第十三条（节选）　财政部门应当规范各项资金拨付的审核工作，对符合年度预算用款要求和用款计划的，应当按照有关规定及时拨付资金。
按明文援引核对办理
-/
def check_69957600e75c_13 : Rule :=
  ⟨"财政部门应当规范各项资金拨付的审核工作，对符合年度预算用款要求和用款计划的，应当", "按照", "有关规定", "及时拨付资金", .direct⟩
theorem rule_69957600e75c_13 (e : Evidence) :
    review check_69957600e75c_13 e = success check_69957600e75c_13.mode ↔
    e.scope check_69957600e75c_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_69957600e75c_13.authority = .yes ∧ e.version check_69957600e75c_13.authority = .yes ∧
    route check_69957600e75c_13 e = .yes ∧ e.performed check_69957600e75c_13.act = .yes ∧
    e.conformity check_69957600e75c_13.authority check_69957600e75c_13.act = .yes :=
  success_iff check_69957600e75c_13 e
example : tests check_69957600e75c_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十一条（节选）　涉及使用海域的，按照《中华人民共和国海域使用管理法》规定执行。
按明文援引核对办理
-/
def check_f0948cd3f72e_21 : Rule :=
  ⟨"涉及使用海域的，", "按照", "《中华人民共和国海域使用管理法》规定", "执行", .direct⟩
theorem rule_f0948cd3f72e_21 (e : Evidence) :
    review check_f0948cd3f72e_21 e = success check_f0948cd3f72e_21.mode ↔
    e.scope check_f0948cd3f72e_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f0948cd3f72e_21.authority = .yes ∧ e.version check_f0948cd3f72e_21.authority = .yes ∧
    route check_f0948cd3f72e_21 e = .yes ∧ e.performed check_f0948cd3f72e_21.act = .yes ∧
    e.conformity check_f0948cd3f72e_21.authority check_f0948cd3f72e_21.act = .yes :=
  success_iff check_f0948cd3f72e_21 e
example : tests check_f0948cd3f72e_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
