import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十条（节选）　乡镇人民代表大会一般在举行会议的十日前，由主席团将开会时间和会议事项通知代表。
所列节点之前的承办核对
-/
def check_adb475454362_10 : Rule :=
  ⟨"乡镇人民代表大会一般在举行会议的十日前", .earlier, "主席团将开会时间和会议事项通知代表"⟩
theorem rule_adb475454362_10 (e : Evidence) :
    review check_adb475454362_10 e = .recorded ↔ e.scope check_adb475454362_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_adb475454362_10 e = .yes ∧ e.office check_adb475454362_10.handling = .yes ∧
      e.action check_adb475454362_10.handling = .yes :=
  recorded_iff check_adb475454362_10 e
example : tests check_adb475454362_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .differentStage, .differentStage, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第六条（节选）　常务委员会主任因健康情况不能工作或者缺位时，由常务委员会根据主任会议提名，在副主任中推选一人代理主任职务，直到主任恢复健康或者省人民代表大会选出新的主任为止。
所列场合的承办核对
-/
def check_ed6cacded8fd_6 : Rule :=
  ⟨"常务委员会主任因健康情况不能工作或者缺位时", .atOccasion, "常务委员会根据主任会议提名，在副主任中推选一人代理主任职务，直到主任恢复健康或者省人民代表大会选出新的主任为止"⟩
theorem rule_ed6cacded8fd_6 (e : Evidence) :
    review check_ed6cacded8fd_6 e = .recorded ↔ e.scope check_ed6cacded8fd_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ed6cacded8fd_6 e = .yes ∧ e.office check_ed6cacded8fd_6.handling = .yes ∧
      e.action check_ed6cacded8fd_6.handling = .yes :=
  recorded_iff check_ed6cacded8fd_6 e
example : tests check_ed6cacded8fd_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十六条（节选）　任命的常务委员会副秘书长和办公厅、研究室、工作委员会的主任，决定任命的省人民政府秘书长和省人民政府组成部门厅长、主任，任命的省监察委员会副主任、委员，任命的省高级人民法院副院长、省人民检察院副检察长，由常务委员会主任或者副主任在常务委员会会议上颁发任命书。
明列事项的承办核对
-/
def check_ed6cacded8fd_26 : Rule :=
  ⟨"任命的常务委员会副秘书长和办公厅、研究室、工作委员会的主任，决定任命的省人民政府秘书长和省人民政府组成部门厅长、主任，任命的省监察委员会副主任、委员，任命的省高级人民法院副院长、省人民检察院副检察长", .matter, "常务委员会主任或者副主任在常务委员会会议上颁发任命书"⟩
theorem rule_ed6cacded8fd_26 (e : Evidence) :
    review check_ed6cacded8fd_26 e = .recorded ↔ e.scope check_ed6cacded8fd_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ed6cacded8fd_26 e = .yes ∧ e.office check_ed6cacded8fd_26.handling = .yes ∧
      e.action check_ed6cacded8fd_26.handling = .yes :=
  recorded_iff check_ed6cacded8fd_26 e
example : tests check_ed6cacded8fd_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十二条（节选）　对严重失信企业，由有关部门在政府资金支持、政府采购、招标投标、生产许可、履约担保、资质审核、融资贷款、市场准入、评优评先等方面依法依规予以限制。
明列事项的承办核对
-/
def check_3689c9359565_12 : Rule :=
  ⟨"对严重失信企业", .matter, "有关部门在政府资金支持、政府采购、招标投标、生产许可、履约担保、资质审核、融资贷款、市场准入、评优评先等方面依法依规予以限制"⟩
theorem rule_3689c9359565_12 (e : Evidence) :
    review check_3689c9359565_12 e = .recorded ↔ e.scope check_3689c9359565_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3689c9359565_12 e = .yes ∧ e.office check_3689c9359565_12.handling = .yes ∧
      e.action check_3689c9359565_12.handling = .yes :=
  recorded_iff check_3689c9359565_12 e
example : tests check_3689c9359565_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第四十六条（节选）　常务委员会会议的议事情况，形成的各类规范性文件，由常务委员会办公厅编辑《河北省人民代表大会常务委员会公报》。
明列事项的承办核对
-/
def check_f3694bfb8133_46 : Rule :=
  ⟨"常务委员会会议的议事情况，形成的各类规范性文件", .matter, "常务委员会办公厅编辑《河北省人民代表大会常务委员会公报》"⟩
theorem rule_f3694bfb8133_46 (e : Evidence) :
    review check_f3694bfb8133_46 e = .recorded ↔ e.scope check_f3694bfb8133_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f3694bfb8133_46 e = .yes ∧ e.office check_f3694bfb8133_46.handling = .yes ∧
      e.action check_f3694bfb8133_46.handling = .yes :=
  recorded_iff check_f3694bfb8133_46 e
example : tests check_f3694bfb8133_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十二条（节选）　省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的职务相应撤销，由主席团或者省人民代表大会常务委员会予以公告。
明列事项的承办核对
-/
def check_e331197abdc3_52 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的省人民代表大会代表职务被原选举单位罢免的，其省人民代表大会常务委员会组成人员、省人民代表大会专门委员会组成人员的职务相应撤销", .matter, "主席团或者省人民代表大会常务委员会予以公告"⟩
theorem rule_e331197abdc3_52 (e : Evidence) :
    review check_e331197abdc3_52 e = .recorded ↔ e.scope check_e331197abdc3_52.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e331197abdc3_52 e = .yes ∧ e.office check_e331197abdc3_52.handling = .yes ∧
      e.action check_e331197abdc3_52.handling = .yes :=
  recorded_iff check_e331197abdc3_52 e
example : tests check_e331197abdc3_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六十一条（节选）　经批准的地方性法规、自治条例和单行条例，由报请机关发布公告予以公布。
明列事项的承办核对
-/
def check_acb76ce5812d_61 : Rule :=
  ⟨"经批准的地方性法规、自治条例和单行条例", .matter, "报请机关发布公告予以公布"⟩
theorem rule_acb76ce5812d_61 (e : Evidence) :
    review check_acb76ce5812d_61 e = .recorded ↔ e.scope check_acb76ce5812d_61.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_acb76ce5812d_61 e = .yes ∧ e.office check_acb76ce5812d_61.handling = .yes ∧
      e.action check_acb76ce5812d_61.handling = .yes :=
  recorded_iff check_acb76ce5812d_61 e
example : tests check_acb76ce5812d_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十二条（节选）　常务委员会听取的国民经济和社会发展计划执行情况报告、预算执行情况报告和审计工作报告，经批准的决算、计划调整方案、五年规划调整方案、预算调整方案以及审议意见和决议，人民政府对审议意见的研究处理情况，由常务委员会向本级人民代表大会代表通报，并向社会公布。
明列事项的承办核对
-/
def check_8d5e0ad5b425_32 : Rule :=
  ⟨"常务委员会听取的国民经济和社会发展计划执行情况报告、预算执行情况报告和审计工作报告，经批准的决算、计划调整方案、五年规划调整方案、预算调整方案以及审议意见和决议，人民政府对审议意见的研究处理情况", .matter, "常务委员会向本级人民代表大会代表通报，并向社会公布"⟩
theorem rule_8d5e0ad5b425_32 (e : Evidence) :
    review check_8d5e0ad5b425_32 e = .recorded ↔ e.scope check_8d5e0ad5b425_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8d5e0ad5b425_32 e = .yes ∧ e.office check_8d5e0ad5b425_32.handling = .yes ∧
      e.action check_8d5e0ad5b425_32.handling = .yes :=
  recorded_iff check_8d5e0ad5b425_32 e
example : tests check_8d5e0ad5b425_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第六十二条（节选）　人民政府、人民法院和人民检察院提出撤职案的，由其负责人在常务委员会会议上作关于撤职案的说明。
明示前提的承办核对
-/
def check_8d5e0ad5b425_62 : Rule :=
  ⟨"人民政府、人民法院和人民检察院提出撤职案的", .ifCase, "其负责人在常务委员会会议上作关于撤职案的说明"⟩
theorem rule_8d5e0ad5b425_62 (e : Evidence) :
    review check_8d5e0ad5b425_62 e = .recorded ↔ e.scope check_8d5e0ad5b425_62.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8d5e0ad5b425_62 e = .yes ∧ e.office check_8d5e0ad5b425_62.handling = .yes ∧
      e.action check_8d5e0ad5b425_62.handling = .yes :=
  recorded_iff check_8d5e0ad5b425_62 e
example : tests check_8d5e0ad5b425_62 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四十五条（节选）　本条例具体应用中的问题，由省新闻出版行政管理部门、广播电视行政管理部门负责解释。
明列事项的承办核对
-/
def check_8a75f6250797_45 : Rule :=
  ⟨"本条例具体应用中的问题", .matter, "省新闻出版行政管理部门、广播电视行政管理部门负责解释"⟩
theorem rule_8a75f6250797_45 (e : Evidence) :
    review check_8a75f6250797_45 e = .recorded ↔ e.scope check_8a75f6250797_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8a75f6250797_45 e = .yes ∧ e.office check_8a75f6250797_45.handling = .yes ∧
      e.action check_8a75f6250797_45.handling = .yes :=
  recorded_iff check_8a75f6250797_45 e
example : tests check_8a75f6250797_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第四十七条（节选）　旅游者有严重不文明旅游行为，造成恶劣社会影响或有损国家形象的，由旅游主管部门列入游客不文明行为记录并向社会公布。
明示前提的承办核对
-/
def check_a2d6edecef1c_47 : Rule :=
  ⟨"旅游者有严重不文明旅游行为，造成恶劣社会影响或有损国家形象的", .ifCase, "旅游主管部门列入游客不文明行为记录并向社会公布"⟩
theorem rule_a2d6edecef1c_47 (e : Evidence) :
    review check_a2d6edecef1c_47 e = .recorded ↔ e.scope check_a2d6edecef1c_47.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a2d6edecef1c_47 e = .yes ∧ e.office check_a2d6edecef1c_47.handling = .yes ∧
      e.action check_a2d6edecef1c_47.handling = .yes :=
  recorded_iff check_a2d6edecef1c_47 e
example : tests check_a2d6edecef1c_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第四十四条（节选）　村民委员会任期届满后拖延换届选举超过三个月的，由乡级村民委员会换届选举领导机构依照本办法推选产生村民选举委员会，举行换届选举。
明示前提的承办核对
-/
def check_861609c9625e_44 : Rule :=
  ⟨"村民委员会任期届满后拖延换届选举超过三个月的", .ifCase, "乡级村民委员会换届选举领导机构依照本办法推选产生村民选举委员会，举行换届选举"⟩
theorem rule_861609c9625e_44 (e : Evidence) :
    review check_861609c9625e_44 e = .recorded ↔ e.scope check_861609c9625e_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_861609c9625e_44 e = .yes ∧ e.office check_861609c9625e_44.handling = .yes ∧
      e.action check_861609c9625e_44.handling = .yes :=
  recorded_iff check_861609c9625e_44 e
example : tests check_861609c9625e_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第八条（节选）　认真执行本条例，忠于职守，做出显著成绩的单位和个人，由乡级以上人民政府给予表彰或者奖励。
明列事项的承办核对
-/
def check_59bcded3f42a_8 : Rule :=
  ⟨"认真执行本条例，忠于职守，做出显著成绩的单位和个人", .matter, "乡级以上人民政府给予表彰或者奖励"⟩
theorem rule_59bcded3f42a_8 (e : Evidence) :
    review check_59bcded3f42a_8 e = .recorded ↔ e.scope check_59bcded3f42a_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_59bcded3f42a_8 e = .yes ∧ e.office check_59bcded3f42a_8.handling = .yes ∧
      e.action check_59bcded3f42a_8.handling = .yes :=
  recorded_iff check_59bcded3f42a_8 e
example : tests check_59bcded3f42a_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第八条（节选）　较大工程的配套建设和更新改造资金，由计划部门列入年度基建计划。
明列事项的承办核对
-/
def check_7c2b09fcee1e_8 : Rule :=
  ⟨"较大工程的配套建设和更新改造资金", .matter, "计划部门列入年度基建计划"⟩
theorem rule_7c2b09fcee1e_8 (e : Evidence) :
    review check_7c2b09fcee1e_8 e = .recorded ↔ e.scope check_7c2b09fcee1e_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7c2b09fcee1e_8 e = .yes ∧ e.office check_7c2b09fcee1e_8.handling = .yes ∧
      e.action check_7c2b09fcee1e_8.handling = .yes :=
  recorded_iff check_7c2b09fcee1e_8 e
example : tests check_7c2b09fcee1e_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第二十二条（节选）　全省和区域性的水资源调查评价论证及水文分析计算工作在省人民政府水行政主管部门或者设区的市人民政府水行政主管部门的组织下，由省水文机构或者派驻到设区的市的水文机构实施或者水文机构会同有关单位实施。
明列事项的承办核对
-/
def check_27b0267123e0_22 : Rule :=
  ⟨"全省和区域性的水资源调查评价论证及水文分析计算工作在省人民政府水行政主管部门或者设区的市人民政府水行政主管部门的组织下", .matter, "省水文机构或者派驻到设区的市的水文机构实施或者水文机构会同有关单位实施"⟩
theorem rule_27b0267123e0_22 (e : Evidence) :
    review check_27b0267123e0_22 e = .recorded ↔ e.scope check_27b0267123e0_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_27b0267123e0_22 e = .yes ∧ e.office check_27b0267123e0_22.handling = .yes ∧
      e.action check_27b0267123e0_22.handling = .yes :=
  recorded_iff check_27b0267123e0_22 e
example : tests check_27b0267123e0_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十一条（节选）　经营者提供的机动车、计算机、电视机、电冰箱、空调器、洗衣机、家具等耐用商品或者装饰装修等服务，消费者自接受商品或者服务之日起六个月内，因瑕疵、缺陷发生争议的，由经营者承担有关瑕疵、缺陷的举证责任。
明示前提的承办核对
-/
def check_e832468b6ebf_61 : Rule :=
  ⟨"经营者提供的机动车、计算机、电视机、电冰箱、空调器、洗衣机、家具等耐用商品或者装饰装修等服务，消费者自接受商品或者服务之日起六个月内，因瑕疵、缺陷发生争议的", .ifCase, "经营者承担有关瑕疵、缺陷的举证责任"⟩
theorem rule_e832468b6ebf_61 (e : Evidence) :
    review check_e832468b6ebf_61 e = .recorded ↔ e.scope check_e832468b6ebf_61.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e832468b6ebf_61 e = .yes ∧ e.office check_e832468b6ebf_61.handling = .yes ∧
      e.action check_e832468b6ebf_61.handling = .yes :=
  recorded_iff check_e832468b6ebf_61 e
example : tests check_e832468b6ebf_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第六条（节选）　跨行政区域的，由上一级人民政府渔业行政主管部门及其所属的渔政监督管理机构监督管理。
明示前提的承办核对
-/
def check_02a90266dee8_6 : Rule :=
  ⟨"跨行政区域的", .ifCase, "上一级人民政府渔业行政主管部门及其所属的渔政监督管理机构监督管理"⟩
theorem rule_02a90266dee8_6 (e : Evidence) :
    review check_02a90266dee8_6 e = .recorded ↔ e.scope check_02a90266dee8_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_02a90266dee8_6 e = .yes ∧ e.office check_02a90266dee8_6.handling = .yes ∧
      e.action check_02a90266dee8_6.handling = .yes :=
  recorded_iff check_02a90266dee8_6 e
example : tests check_02a90266dee8_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第二十五条（节选）　具体发放范围和标准，由设区的市、县（市、区）人民政府根据本地经济社会发展水平确定。
明列事项的承办核对
-/
def check_278e2a2c3dd0_25 : Rule :=
  ⟨"具体发放范围和标准", .matter, "设区的市、县（市、区）人民政府根据本地经济社会发展水平确定"⟩
theorem rule_278e2a2c3dd0_25 (e : Evidence) :
    review check_278e2a2c3dd0_25 e = .recorded ↔ e.scope check_278e2a2c3dd0_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_278e2a2c3dd0_25 e = .yes ∧ e.office check_278e2a2c3dd0_25.handling = .yes ∧
      e.action check_278e2a2c3dd0_25.handling = .yes :=
  recorded_iff check_278e2a2c3dd0_25 e
example : tests check_278e2a2c3dd0_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
