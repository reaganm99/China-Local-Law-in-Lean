import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第七条（节选）　养犬一般管理区内的城镇和人口聚集的区域，经不设区的市、区人民政府确定，按照养犬重点管理区的规定进行管理。
按明文援引核对办理
-/
def check_5109e43796b2_7 : Rule :=
  ⟨"养犬一般管理区内的城镇和人口聚集的区域，经不设区的市、区人民政府确定，", "按照", "养犬重点管理区的规定", "进行管理", .direct⟩
theorem rule_5109e43796b2_7 (e : Evidence) :
    review check_5109e43796b2_7 e = success check_5109e43796b2_7.mode ↔
    e.scope check_5109e43796b2_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5109e43796b2_7.authority = .yes ∧ e.version check_5109e43796b2_7.authority = .yes ∧
    route check_5109e43796b2_7 e = .yes ∧ e.performed check_5109e43796b2_7.act = .yes ∧
    e.conformity check_5109e43796b2_7.authority check_5109e43796b2_7.act = .yes :=
  success_iff check_5109e43796b2_7 e
example : tests check_5109e43796b2_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第十二条（节选）　申请领取客运出租汽车经营资格证的，经营企业除具备本条例第十条第一款规定的条件、个体工商户除具备本条例第十一条规定的条件外，还应当按照规定取得客运出租汽车经营权。
按明文援引核对办理
-/
def check_75b813b18933_12 : Rule :=
  ⟨"申请领取客运出租汽车经营资格证的，经营企业除具备本条例第十条第一款规定的条件、个体工商户除具备本条例第十一条规定的条件外，还应当", "按照", "规定", "取得客运出租汽车经营权", .direct⟩
theorem rule_75b813b18933_12 (e : Evidence) :
    review check_75b813b18933_12 e = success check_75b813b18933_12.mode ↔
    e.scope check_75b813b18933_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_75b813b18933_12.authority = .yes ∧ e.version check_75b813b18933_12.authority = .yes ∧
    route check_75b813b18933_12 e = .yes ∧ e.performed check_75b813b18933_12.act = .yes ∧
    e.conformity check_75b813b18933_12.authority check_75b813b18933_12.act = .yes :=
  success_iff check_75b813b18933_12 e
example : tests check_75b813b18933_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十八条（节选）　常务委员会会议第一次审议地方性法规案，按照本条例第二十七条第二款规定进行审议。
按明文援引核对办理
-/
def check_277a9dd402aa_28 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，", "按照", "本条例第二十七条第二款规定", "进行审议", .direct⟩
theorem rule_277a9dd402aa_28 (e : Evidence) :
    review check_277a9dd402aa_28 e = success check_277a9dd402aa_28.mode ↔
    e.scope check_277a9dd402aa_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_277a9dd402aa_28.authority = .yes ∧ e.version check_277a9dd402aa_28.authority = .yes ∧
    route check_277a9dd402aa_28 e = .yes ∧ e.performed check_277a9dd402aa_28.act = .yes ∧
    e.conformity check_277a9dd402aa_28.authority check_277a9dd402aa_28.act = .yes :=
  success_iff check_277a9dd402aa_28 e
example : tests check_277a9dd402aa_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第十九条（节选）　对符合条件的老年人家庭进行适老化改造的，按照相关规定给予财政补贴。
按明文援引核对办理
-/
def check_61d4f2868fa2_19 : Rule :=
  ⟨"对符合条件的老年人家庭进行适老化改造的，", "按照", "相关规定", "给予财政补贴", .direct⟩
theorem rule_61d4f2868fa2_19 (e : Evidence) :
    review check_61d4f2868fa2_19 e = success check_61d4f2868fa2_19.mode ↔
    e.scope check_61d4f2868fa2_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61d4f2868fa2_19.authority = .yes ∧ e.version check_61d4f2868fa2_19.authority = .yes ∧
    route check_61d4f2868fa2_19 e = .yes ∧ e.performed check_61d4f2868fa2_19.act = .yes ∧
    e.conformity check_61d4f2868fa2_19.authority check_61d4f2868fa2_19.act = .yes :=
  success_iff check_61d4f2868fa2_19 e
example : tests check_61d4f2868fa2_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十条（节选）　建设工程勘察、设计文件应当注明重点部位和环节，并按照规定经审查合格后方可使用。
按明文援引核对办理
-/
def check_baea46f1855e_30 : Rule :=
  ⟨"建设工程勘察、设计文件应当注明重点部位和环节，并", "按照", "规定", "经审查合格后方可使用", .direct⟩
theorem rule_baea46f1855e_30 (e : Evidence) :
    review check_baea46f1855e_30 e = success check_baea46f1855e_30.mode ↔
    e.scope check_baea46f1855e_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_baea46f1855e_30.authority = .yes ∧ e.version check_baea46f1855e_30.authority = .yes ∧
    route check_baea46f1855e_30 e = .yes ∧ e.performed check_baea46f1855e_30.act = .yes ∧
    e.conformity check_baea46f1855e_30.authority check_baea46f1855e_30.act = .yes :=
  success_iff check_baea46f1855e_30 e
example : tests check_baea46f1855e_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第二十三条（节选）　但宅基地自建房屋改变用途用于经营民宿、农家乐等，可能影响公共安全的，应当按照本条例规定进行房屋安全鉴定。
按明文援引核对办理
-/
def check_f073d67d341c_23 : Rule :=
  ⟨"但宅基地自建房屋改变用途用于经营民宿、农家乐等，可能影响公共安全的，应当", "按照", "本条例规定", "进行房屋安全鉴定", .direct⟩
theorem rule_f073d67d341c_23 (e : Evidence) :
    review check_f073d67d341c_23 e = success check_f073d67d341c_23.mode ↔
    e.scope check_f073d67d341c_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f073d67d341c_23.authority = .yes ∧ e.version check_f073d67d341c_23.authority = .yes ∧
    route check_f073d67d341c_23 e = .yes ∧ e.performed check_f073d67d341c_23.act = .yes ∧
    e.conformity check_f073d67d341c_23.authority check_f073d67d341c_23.act = .yes :=
  success_iff check_f073d67d341c_23 e
example : tests check_f073d67d341c_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十条（节选）　饮用水水源的保护应当按照国家和省饮用水水源保护的相关法律、法规规定执行。
按明文援引核对办理
-/
def check_163d6b0a7b41_40 : Rule :=
  ⟨"饮用水水源的保护应当", "按照", "国家和省饮用水水源保护的相关法律、法规规定", "执行", .direct⟩
theorem rule_163d6b0a7b41_40 (e : Evidence) :
    review check_163d6b0a7b41_40 e = success check_163d6b0a7b41_40.mode ↔
    e.scope check_163d6b0a7b41_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_163d6b0a7b41_40.authority = .yes ∧ e.version check_163d6b0a7b41_40.authority = .yes ∧
    route check_163d6b0a7b41_40 e = .yes ∧ e.performed check_163d6b0a7b41_40.act = .yes ∧
    e.conformity check_163d6b0a7b41_40.authority check_163d6b0a7b41_40.act = .yes :=
  success_iff check_163d6b0a7b41_40 e
example : tests check_163d6b0a7b41_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十九条（节选）　河道管理范围内的土地登记，由自然资源规划部门按照有关规定办理。
按明文援引核对办理
-/
def check_5aba2b9d4b26_29 : Rule :=
  ⟨"河道管理范围内的土地登记，由自然资源规划部门", "按照", "有关规定", "办理", .direct⟩
theorem rule_5aba2b9d4b26_29 (e : Evidence) :
    review check_5aba2b9d4b26_29 e = success check_5aba2b9d4b26_29.mode ↔
    e.scope check_5aba2b9d4b26_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5aba2b9d4b26_29.authority = .yes ∧ e.version check_5aba2b9d4b26_29.authority = .yes ∧
    route check_5aba2b9d4b26_29 e = .yes ∧ e.performed check_5aba2b9d4b26_29.act = .yes ∧
    e.conformity check_5aba2b9d4b26_29.authority check_5aba2b9d4b26_29.act = .yes :=
  success_iff check_5aba2b9d4b26_29 e
example : tests check_5aba2b9d4b26_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第二十七条（节选）　高新技术企业给予技术人员股权奖励以及中小高新技术企业以未分配利润、盈余公积、资本公积向个人股东转增股本，个人股东一次性缴纳个人所得税确有困难的，按照国家递延纳税等相关规定执行。
按明文援引核对办理
-/
def check_89eadd110cc4_27 : Rule :=
  ⟨"高新技术企业给予技术人员股权奖励以及中小高新技术企业以未分配利润、盈余公积、资本公积向个人股东转增股本，个人股东一次性缴纳个人所得税确有困难的，", "按照", "国家递延纳税等相关规定", "执行", .direct⟩
theorem rule_89eadd110cc4_27 (e : Evidence) :
    review check_89eadd110cc4_27 e = success check_89eadd110cc4_27.mode ↔
    e.scope check_89eadd110cc4_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_89eadd110cc4_27.authority = .yes ∧ e.version check_89eadd110cc4_27.authority = .yes ∧
    route check_89eadd110cc4_27 e = .yes ∧ e.performed check_89eadd110cc4_27.act = .yes ∧
    e.conformity check_89eadd110cc4_27.authority check_89eadd110cc4_27.act = .yes :=
  success_iff check_89eadd110cc4_27 e
example : tests check_89eadd110cc4_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十五条（节选）　对参加各类职业技能竞赛、技术开发创新竞赛的优胜者，应当按照规定给予奖励。
按明文援引核对办理
-/
def check_1b9d89d6a25f_45 : Rule :=
  ⟨"对参加各类职业技能竞赛、技术开发创新竞赛的优胜者，应当", "按照", "规定", "给予奖励", .direct⟩
theorem rule_1b9d89d6a25f_45 (e : Evidence) :
    review check_1b9d89d6a25f_45 e = success check_1b9d89d6a25f_45.mode ↔
    e.scope check_1b9d89d6a25f_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1b9d89d6a25f_45.authority = .yes ∧ e.version check_1b9d89d6a25f_45.authority = .yes ∧
    route check_1b9d89d6a25f_45 e = .yes ∧ e.performed check_1b9d89d6a25f_45.act = .yes ∧
    e.conformity check_1b9d89d6a25f_45.authority check_1b9d89d6a25f_45.act = .yes :=
  success_iff check_1b9d89d6a25f_45 e
example : tests check_1b9d89d6a25f_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
