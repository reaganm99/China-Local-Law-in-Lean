import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二条（节选）　乡镇（指乡、民族乡、镇）人民代表大会是基层地方国家权力机关，依照《宪法》、《地方组织法》和本条例的规定行使职权。
明示办理依据和办理记录
-/
def check_adb475454362_2 : Rule :=
  ⟨"乡镇（指乡、民族乡、镇）人民代表大会是基层地方国家权力机关，", .standard, "依照《宪法》、《地方组织法》和本条例的规定", "行使职权"⟩
theorem rule_adb475454362_2 (e : Evidence) :
    review check_adb475454362_2 e = .recorded ↔ e.scope check_adb475454362_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_adb475454362_2 e = .yes ∧ e.record check_adb475454362_2.action = .yes ∧
      e.follows check_adb475454362_2.basis check_adb475454362_2.action = .yes :=
  recorded_iff check_adb475454362_2 e
example : tests check_adb475454362_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第二十九条（节选）　按照应公开尽公开的原则，代表建议、批评和意见办理情况在省人大常委会门户网站予以公开。
明示办理依据和办理记录
-/
def check_4a7ff8c618e2_29 : Rule :=
  ⟨"", .standard, "按照应公开尽公开的原则", "代表建议、批评和意见办理情况在省人大常委会门户网站予以公开"⟩
theorem rule_4a7ff8c618e2_29 (e : Evidence) :
    review check_4a7ff8c618e2_29 e = .recorded ↔ e.scope check_4a7ff8c618e2_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4a7ff8c618e2_29 e = .yes ∧ e.record check_4a7ff8c618e2_29.action = .yes ∧
      e.follows check_4a7ff8c618e2_29.basis check_4a7ff8c618e2_29.action = .yes :=
  recorded_iff check_4a7ff8c618e2_29 e
example : tests check_4a7ff8c618e2_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第三十条（节选）　河北雄安新区审判机关、检察机关工作人员的任免按照《河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安分院人事任免暂行办法》执行。
明示办理依据和办理记录
-/
def check_ed6cacded8fd_30 : Rule :=
  ⟨"河北雄安新区审判机关、检察机关工作人员的任免", .standard, "按照《河北省人民代表大会常务委员会关于河北雄安新区中级人民法院和河北省人民检察院雄安分院人事任免暂行办法》", "执行"⟩
theorem rule_ed6cacded8fd_30 (e : Evidence) :
    review check_ed6cacded8fd_30 e = .recorded ↔ e.scope check_ed6cacded8fd_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ed6cacded8fd_30 e = .yes ∧ e.record check_ed6cacded8fd_30.action = .yes ∧
      e.follows check_ed6cacded8fd_30.basis check_ed6cacded8fd_30.action = .yes :=
  recorded_iff check_ed6cacded8fd_30 e
example : tests check_ed6cacded8fd_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十八条（节选）　秦皇岛市、唐山市、沧州市根据本规定制定或者修订船舶大气污染防治具体管理办法。
明示办理依据和办理记录
-/
def check_af2fb4a244c4_18 : Rule :=
  ⟨"秦皇岛市、唐山市、沧州市", .standard, "根据本规定", "制定或者修订船舶大气污染防治具体管理办法"⟩
theorem rule_af2fb4a244c4_18 (e : Evidence) :
    review check_af2fb4a244c4_18 e = .recorded ↔ e.scope check_af2fb4a244c4_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af2fb4a244c4_18 e = .yes ∧ e.record check_af2fb4a244c4_18.action = .yes ∧
      e.follows check_af2fb4a244c4_18.basis check_af2fb4a244c4_18.action = .yes :=
  recorded_iff check_af2fb4a244c4_18 e
example : tests check_af2fb4a244c4_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第五条（节选）　企业规章制度与集体合同不一致的，按照集体合同执行。
明示办理依据和办理记录
-/
def check_2e375e61cdda_5 : Rule :=
  ⟨"企业规章制度与集体合同不一致的，", .standard, "按照集体合同", "执行"⟩
theorem rule_2e375e61cdda_5 (e : Evidence) :
    review check_2e375e61cdda_5 e = .recorded ↔ e.scope check_2e375e61cdda_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2e375e61cdda_5 e = .yes ∧ e.record check_2e375e61cdda_5.action = .yes ∧
      e.follows check_2e375e61cdda_5.basis check_2e375e61cdda_5.action = .yes :=
  recorded_iff check_2e375e61cdda_5 e
example : tests check_2e375e61cdda_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第五十一条（节选）　企业分支机构经企业授权同意，与分支机构的职工方就有关事项进行集体协商和签订、履行集体合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_2e375e61cdda_51 : Rule :=
  ⟨"企业分支机构经企业授权同意，与分支机构的职工方就有关事项进行集体协商和签订、履行集体合同，", .standard, "依照本条例", "执行"⟩
theorem rule_2e375e61cdda_51 (e : Evidence) :
    review check_2e375e61cdda_51 e = .recorded ↔ e.scope check_2e375e61cdda_51.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2e375e61cdda_51 e = .yes ∧ e.record check_2e375e61cdda_51.action = .yes ∧
      e.follows check_2e375e61cdda_51.basis check_2e375e61cdda_51.action = .yes :=
  recorded_iff check_2e375e61cdda_51 e
example : tests check_2e375e61cdda_51 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第六条（节选）　县级以上人民政府科学技术行政部门、经济综合管理部门和其他有关行政部门按照职责，做好促进科技成果转化工作。
授权范围和办理记录
-/
def check_71bf86719977_6 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门、经济综合管理部门和其他有关行政部门", .authorization, "按照职责", "做好促进科技成果转化工作"⟩
theorem rule_71bf86719977_6 (e : Evidence) :
    review check_71bf86719977_6 e = .recorded ↔ e.scope check_71bf86719977_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_71bf86719977_6 e = .yes ∧ e.record check_71bf86719977_6.action = .yes ∧
      e.follows check_71bf86719977_6.basis check_71bf86719977_6.action = .yes :=
  recorded_iff check_71bf86719977_6 e
example : tests check_71bf86719977_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第四条（节选）　县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）按照职责分工，负责对相关规范性文件开展审查工作。
授权范围和办理记录
-/
def check_947ea75fd192_4 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常务委员会其他工作机构（以下称相关专工委）", .authorization, "按照职责分工", "负责对相关规范性文件开展审查工作"⟩
theorem rule_947ea75fd192_4 (e : Evidence) :
    review check_947ea75fd192_4 e = .recorded ↔ e.scope check_947ea75fd192_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_947ea75fd192_4 e = .yes ∧ e.record check_947ea75fd192_4.action = .yes ∧
      e.follows check_947ea75fd192_4.basis check_947ea75fd192_4.action = .yes :=
  recorded_iff check_947ea75fd192_4 e
example : tests check_947ea75fd192_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第六十四条（节选）　省人民政府根据本条例制定实施办法。
明示办理依据和办理记录
-/
def check_205d0eab00a0_64 : Rule :=
  ⟨"省人民政府", .standard, "根据本条例", "制定实施办法"⟩
theorem rule_205d0eab00a0_64 (e : Evidence) :
    review check_205d0eab00a0_64 e = .recorded ↔ e.scope check_205d0eab00a0_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_205d0eab00a0_64 e = .yes ∧ e.record check_205d0eab00a0_64.action = .yes ∧
      e.follows check_205d0eab00a0_64.basis check_205d0eab00a0_64.action = .yes :=
  recorded_iff check_205d0eab00a0_64 e
example : tests check_205d0eab00a0_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六十六条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员和有关方面的意见进行审议、修改，提出审议结果的报告和解释草案表决稿。
所据情况和办理记录
-/
def check_acb76ce5812d_66 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员和有关方面的意见", "进行审议、修改，提出审议结果的报告和解释草案表决稿"⟩
theorem rule_acb76ce5812d_66 (e : Evidence) :
    review check_acb76ce5812d_66 e = .recorded ↔ e.scope check_acb76ce5812d_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_acb76ce5812d_66 e = .yes ∧ e.record check_acb76ce5812d_66.action = .yes ∧
      e.follows check_acb76ce5812d_66.basis check_acb76ce5812d_66.action = .yes :=
  recorded_iff check_acb76ce5812d_66 e
example : tests check_acb76ce5812d_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第六十六条（节选）　设区的市根据本条例制定生活垃圾分类具体管理办法。
明示办理依据和办理记录
-/
def check_8b9a2175b1ed_66 : Rule :=
  ⟨"设区的市", .standard, "根据本条例", "制定生活垃圾分类具体管理办法"⟩
theorem rule_8b9a2175b1ed_66 (e : Evidence) :
    review check_8b9a2175b1ed_66 e = .recorded ↔ e.scope check_8b9a2175b1ed_66.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8b9a2175b1ed_66 e = .yes ∧ e.record check_8b9a2175b1ed_66.action = .yes ∧
      e.follows check_8b9a2175b1ed_66.basis check_8b9a2175b1ed_66.action = .yes :=
  recorded_iff check_8b9a2175b1ed_66 e
example : tests check_8b9a2175b1ed_66 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十七条（节选）　企事业单位根据需要设立调解组织，负责调解本单位的劳动、人事等纠纷。
所据情况和办理记录
-/
def check_e8c1c5396bf2_27 : Rule :=
  ⟨"企事业单位", .circumstance, "根据需要", "设立调解组织，负责调解本单位的劳动、人事等纠纷"⟩
theorem rule_e8c1c5396bf2_27 (e : Evidence) :
    review check_e8c1c5396bf2_27 e = .recorded ↔ e.scope check_e8c1c5396bf2_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e8c1c5396bf2_27 e = .yes ∧ e.record check_e8c1c5396bf2_27.action = .yes ∧
      e.follows check_e8c1c5396bf2_27.basis check_e8c1c5396bf2_27.action = .yes :=
  recorded_iff check_e8c1c5396bf2_27 e
example : tests check_e8c1c5396bf2_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十七条（节选）　交通运输部门依照国务院《校车安全管理条例》履行校车安全管理的相关职责。
明示办理依据和办理记录
-/
def check_e731cc5329d4_17 : Rule :=
  ⟨"交通运输部门", .standard, "依照国务院《校车安全管理条例》", "履行校车安全管理的相关职责"⟩
theorem rule_e731cc5329d4_17 (e : Evidence) :
    review check_e731cc5329d4_17 e = .recorded ↔ e.scope check_e731cc5329d4_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e731cc5329d4_17 e = .yes ∧ e.record check_e731cc5329d4_17.action = .yes ∧
      e.follows check_e731cc5329d4_17.basis check_e731cc5329d4_17.action = .yes :=
  recorded_iff check_e731cc5329d4_17 e
example : tests check_e731cc5329d4_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第九十九条（节选）　（二）小型、微型企业，按照国家有关中小企业划型标准执行。
明示办理依据和办理记录
-/
def check_16c5d607e5bb_99 : Rule :=
  ⟨"（二）小型、微型企业，", .standard, "按照国家有关中小企业划型标准", "执行"⟩
theorem rule_16c5d607e5bb_99 (e : Evidence) :
    review check_16c5d607e5bb_99 e = .recorded ↔ e.scope check_16c5d607e5bb_99.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_16c5d607e5bb_99 e = .yes ∧ e.record check_16c5d607e5bb_99.action = .yes ∧
      e.follows check_16c5d607e5bb_99.basis check_16c5d607e5bb_99.action = .yes :=
  recorded_iff check_16c5d607e5bb_99 e
example : tests check_16c5d607e5bb_99 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十九条（节选）　县级以上的各级人民代表大会代表根据本级人民代表大会常务委员会的安排，参加对本级人民政府、监察委员会、人民法院、人民检察院有关专项工作的专题询问，参加本级人民代表大会常务委员会组织的执法检查和其他活动。
明示办理依据和办理记录
-/
def check_ba99343dfed8_29 : Rule :=
  ⟨"县级以上的各级人民代表大会代表", .standard, "根据本级人民代表大会常务委员会的安排", "参加对本级人民政府、监察委员会、人民法院、人民检察院有关专项工作的专题询问，参加本级人民代表大会常务委员会组织的执法检查和其他活动"⟩
theorem rule_ba99343dfed8_29 (e : Evidence) :
    review check_ba99343dfed8_29 e = .recorded ↔ e.scope check_ba99343dfed8_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ba99343dfed8_29 e = .yes ∧ e.record check_ba99343dfed8_29.action = .yes ∧
      e.follows check_ba99343dfed8_29.basis check_ba99343dfed8_29.action = .yes :=
  recorded_iff check_ba99343dfed8_29 e
example : tests check_ba99343dfed8_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十一条（节选）　常务委员会组成人员对国民经济和社会发展计划执行情况报告、预算执行情况报告和审计工作报告的审议意见，按照本办法第十四条、第十五条规定的程序执行。
明示办理依据和办理记录
-/
def check_8d5e0ad5b425_31 : Rule :=
  ⟨"常务委员会组成人员对国民经济和社会发展计划执行情况报告、预算执行情况报告和审计工作报告的审议意见，", .standard, "按照本办法第十四条、第十五条规定的程序", "执行"⟩
theorem rule_8d5e0ad5b425_31 (e : Evidence) :
    review check_8d5e0ad5b425_31 e = .recorded ↔ e.scope check_8d5e0ad5b425_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d5e0ad5b425_31 e = .yes ∧ e.record check_8d5e0ad5b425_31.action = .yes ∧
      e.follows check_8d5e0ad5b425_31.basis check_8d5e0ad5b425_31.action = .yes :=
  recorded_iff check_8d5e0ad5b425_31 e
example : tests check_8d5e0ad5b425_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十六条（节选）　省、设区的市的人民代表大会常务委员会对地方政府规章的备案审查，依照《河北省各级人民代表大会常务委员会规范性文件备案审查条例》执行。
明示办理依据和办理记录
-/
def check_8d5e0ad5b425_46 : Rule :=
  ⟨"省、设区的市的人民代表大会常务委员会对地方政府规章的备案审查，", .standard, "依照《河北省各级人民代表大会常务委员会规范性文件备案审查条例》", "执行"⟩
theorem rule_8d5e0ad5b425_46 (e : Evidence) :
    review check_8d5e0ad5b425_46 e = .recorded ↔ e.scope check_8d5e0ad5b425_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8d5e0ad5b425_46 e = .yes ∧ e.record check_8d5e0ad5b425_46.action = .yes ∧
      e.follows check_8d5e0ad5b425_46.basis check_8d5e0ad5b425_46.action = .yes :=
  recorded_iff check_8d5e0ad5b425_46 e
example : tests check_8d5e0ad5b425_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第十四条（节选）　学校各级教师职务的岗位设置，由省、市（地）教育行政部门会同学校举办单位，依据国家教师职务设置和结构比例的规定进行核定。
明示办理依据和办理记录
-/
def check_63b1c111e238_14 : Rule :=
  ⟨"学校各级教师职务的岗位设置，由省、市（地）教育行政部门会同学校举办单位，", .standard, "依据国家教师职务设置和结构比例的规定", "进行核定"⟩
theorem rule_63b1c111e238_14 (e : Evidence) :
    review check_63b1c111e238_14 e = .recorded ↔ e.scope check_63b1c111e238_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_63b1c111e238_14 e = .yes ∧ e.record check_63b1c111e238_14.action = .yes ∧
      e.follows check_63b1c111e238_14.basis check_63b1c111e238_14.action = .yes :=
  recorded_iff check_63b1c111e238_14 e
example : tests check_63b1c111e238_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第三十四条（节选）　省人民政府有关部门和辖有自治县的市人民政府在职权范围内，根据本规定制订具体办法。
明示办理依据和办理记录
-/
def check_5756c71ddf44_34 : Rule :=
  ⟨"省人民政府有关部门和辖有自治县的市人民政府在职权范围内，", .standard, "根据本规定", "制订具体办法"⟩
theorem rule_5756c71ddf44_34 (e : Evidence) :
    review check_5756c71ddf44_34 e = .recorded ↔ e.scope check_5756c71ddf44_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5756c71ddf44_34 e = .yes ∧ e.record check_5756c71ddf44_34.action = .yes ∧
      e.follows check_5756c71ddf44_34.basis check_5756c71ddf44_34.action = .yes :=
  recorded_iff check_5756c71ddf44_34 e
example : tests check_5756c71ddf44_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第三条（节选）　县级以上人民政府其他有关部门按照职责分工，负责本行政区域内水资源开发、利用、节约和保护的有关工作。
授权范围和办理记录
-/
def check_68cbbe0d7045_3 : Rule :=
  ⟨"县级以上人民政府其他有关部门", .authorization, "按照职责分工", "负责本行政区域内水资源开发、利用、节约和保护的有关工作"⟩
theorem rule_68cbbe0d7045_3 (e : Evidence) :
    review check_68cbbe0d7045_3 e = .recorded ↔ e.scope check_68cbbe0d7045_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_68cbbe0d7045_3 e = .yes ∧ e.record check_68cbbe0d7045_3.action = .yes ∧
      e.follows check_68cbbe0d7045_3.basis check_68cbbe0d7045_3.action = .yes :=
  recorded_iff check_68cbbe0d7045_3 e
example : tests check_68cbbe0d7045_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第三十六条（节选）　本省与北京市、天津市共同实行非道路移动机械使用登记管理制度，建立和使用统一登记管理系统，按照相关要求加强非道路移动机械监督管理。
明示办理依据和办理记录
-/
def check_a72f1bb9e6b2_36 : Rule :=
  ⟨"本省与北京市、天津市共同实行非道路移动机械使用登记管理制度，建立和使用统一登记管理系统，", .standard, "按照相关要求", "加强非道路移动机械监督管理"⟩
theorem rule_a72f1bb9e6b2_36 (e : Evidence) :
    review check_a72f1bb9e6b2_36 e = .recorded ↔ e.scope check_a72f1bb9e6b2_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a72f1bb9e6b2_36 e = .yes ∧ e.record check_a72f1bb9e6b2_36.action = .yes ∧
      e.follows check_a72f1bb9e6b2_36.basis check_a72f1bb9e6b2_36.action = .yes :=
  recorded_iff check_a72f1bb9e6b2_36 e
example : tests check_a72f1bb9e6b2_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第三条（节选）　县级以上人民政府价格主管部门依照规定权限开展价格认定。
授权范围和办理记录
-/
def check_a2ba1dbb9968_3 : Rule :=
  ⟨"县级以上人民政府价格主管部门", .authorization, "依照规定权限", "开展价格认定"⟩
theorem rule_a2ba1dbb9968_3 (e : Evidence) :
    review check_a2ba1dbb9968_3 e = .recorded ↔ e.scope check_a2ba1dbb9968_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a2ba1dbb9968_3 e = .yes ∧ e.record check_a2ba1dbb9968_3.action = .yes ∧
      e.follows check_a2ba1dbb9968_3.basis check_a2ba1dbb9968_3.action = .yes :=
  recorded_iff check_a2ba1dbb9968_3 e
example : tests check_a2ba1dbb9968_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
