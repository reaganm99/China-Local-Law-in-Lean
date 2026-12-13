import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六条（节选）　按照统筹管理、分级负责、精干高效的原则，设置省自贸试验区工作办公室和自贸试验区片区管理机构。
明示办理依据和办理记录
-/
def check_15853e7aa7af_6 : Rule :=
  ⟨"", .standard, "按照统筹管理、分级负责、精干高效的原则", "设置省自贸试验区工作办公室和自贸试验区片区管理机构"⟩
theorem rule_15853e7aa7af_6 (e : Evidence) :
    review check_15853e7aa7af_6 e = .recorded ↔ e.scope check_15853e7aa7af_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_15853e7aa7af_6 e = .yes ∧ e.record check_15853e7aa7af_6.action = .yes ∧
      e.follows check_15853e7aa7af_6.basis check_15853e7aa7af_6.action = .yes :=
  recorded_iff check_15853e7aa7af_6 e
example : tests check_15853e7aa7af_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十四条（节选）　按照一线放开、二线安全高效管住的原则，建立与国际贸易发展需求相适应的监管模式。
明示办理依据和办理记录
-/
def check_15853e7aa7af_24 : Rule :=
  ⟨"", .standard, "按照一线放开、二线安全高效管住的原则", "建立与国际贸易发展需求相适应的监管模式"⟩
theorem rule_15853e7aa7af_24 (e : Evidence) :
    review check_15853e7aa7af_24 e = .recorded ↔ e.scope check_15853e7aa7af_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_15853e7aa7af_24 e = .yes ∧ e.record check_15853e7aa7af_24.action = .yes ∧
      e.follows check_15853e7aa7af_24.basis check_15853e7aa7af_24.action = .yes :=
  recorded_iff check_15853e7aa7af_24 e
example : tests check_15853e7aa7af_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十四条（节选）　流域管理机构会同相关地级以上市人民政府水行政主管部门，根据流域水量分配方案、年度预测来水量、用水计划、水资源节约与保护以及水功能区达标等情况，制订流域年度水量调度计划，报省人民政府水行政主管部门批准。
所据情况和办理记录
-/
def check_7ddfa9096da2_14 : Rule :=
  ⟨"流域管理机构会同相关地级以上市人民政府水行政主管部门，", .circumstance, "根据流域水量分配方案、年度预测来水量、用水计划、水资源节约与保护以及水功能区达标等情况", "制订流域年度水量调度计划，报省人民政府水行政主管部门批准"⟩
theorem rule_7ddfa9096da2_14 (e : Evidence) :
    review check_7ddfa9096da2_14 e = .recorded ↔ e.scope check_7ddfa9096da2_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7ddfa9096da2_14 e = .yes ∧ e.record check_7ddfa9096da2_14.action = .yes ∧
      e.follows check_7ddfa9096da2_14.basis check_7ddfa9096da2_14.action = .yes :=
  recorded_iff check_7ddfa9096da2_14 e
example : tests check_7ddfa9096da2_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十五条（节选）　乡镇人民代表大会代表是本级地方国家权力机关组成人员，依照宪法和法律赋予本级人民代表大会的职权，参加行使国家权力。
授权范围和办理记录
-/
def check_771f7932214d_35 : Rule :=
  ⟨"乡镇人民代表大会代表是本级地方国家权力机关组成人员，", .authorization, "依照宪法和法律赋予本级人民代表大会的职权", "参加行使国家权力"⟩
theorem rule_771f7932214d_35 (e : Evidence) :
    review check_771f7932214d_35 e = .recorded ↔ e.scope check_771f7932214d_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_771f7932214d_35 e = .yes ∧ e.record check_771f7932214d_35.action = .yes ∧
      e.follows check_771f7932214d_35.basis check_771f7932214d_35.action = .yes :=
  recorded_iff check_771f7932214d_35 e
example : tests check_771f7932214d_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第九条（节选）　常务委员会举行会议期间，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_b244498400a5_9 : Rule :=
  ⟨"常务委员会举行会议期间，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_b244498400a5_9 (e : Evidence) :
    review check_b244498400a5_9 e = .recorded ↔ e.scope check_b244498400a5_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b244498400a5_9 e = .yes ∧ e.record check_b244498400a5_9.action = .yes ∧
      e.follows check_b244498400a5_9.basis check_b244498400a5_9.action = .yes :=
  recorded_iff check_b244498400a5_9 e
example : tests check_b244498400a5_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十一条（节选）　代表向省人民代表大会提出的对各方面工作的建议、批评和意见，按照《广东省各级人民代表大会代表建议、批评和意见办理规定》办理。
明示办理依据和办理记录
-/
def check_716516e12e56_31 : Rule :=
  ⟨"代表向省人民代表大会提出的对各方面工作的建议、批评和意见，", .standard, "按照《广东省各级人民代表大会代表建议、批评和意见办理规定》", "办理"⟩
theorem rule_716516e12e56_31 (e : Evidence) :
    review check_716516e12e56_31 e = .recorded ↔ e.scope check_716516e12e56_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_716516e12e56_31 e = .yes ∧ e.record check_716516e12e56_31.action = .yes ∧
      e.follows check_716516e12e56_31.basis check_716516e12e56_31.action = .yes :=
  recorded_iff check_716516e12e56_31 e
example : tests check_716516e12e56_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四十五条（节选）　企业分支机构经企业授权同意，与分支机构的职工方就有关事项进行集体协商和签订、履行集体合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_bc12a371715c_45 : Rule :=
  ⟨"企业分支机构经企业授权同意，与分支机构的职工方就有关事项进行集体协商和签订、履行集体合同，", .standard, "依照本条例", "执行"⟩
theorem rule_bc12a371715c_45 (e : Evidence) :
    review check_bc12a371715c_45 e = .recorded ↔ e.scope check_bc12a371715c_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bc12a371715c_45 e = .yes ∧ e.record check_bc12a371715c_45.action = .yes ∧
      e.follows check_bc12a371715c_45.basis check_bc12a371715c_45.action = .yes :=
  recorded_iff check_bc12a371715c_45 e
example : tests check_bc12a371715c_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二条（节选）　对职业中介机构、职业技能培训机构、职业技能考核鉴定机构、外国企业常驻代表机构和社会保险服务机构进行劳动保障监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_65bb8addd3c0_2 : Rule :=
  ⟨"对职业中介机构、职业技能培训机构、职业技能考核鉴定机构、外国企业常驻代表机构和社会保险服务机构进行劳动保障监察，", .standard, "依照本条例", "执行"⟩
theorem rule_65bb8addd3c0_2 (e : Evidence) :
    review check_65bb8addd3c0_2 e = .recorded ↔ e.scope check_65bb8addd3c0_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_65bb8addd3c0_2 e = .yes ∧ e.record check_65bb8addd3c0_2.action = .yes ∧
      e.follows check_65bb8addd3c0_2.basis check_65bb8addd3c0_2.action = .yes :=
  recorded_iff check_65bb8addd3c0_2 e
example : tests check_65bb8addd3c0_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第五十五条（节选）　对个人、法人或者其他组织骗取社会保险基金支出或者社会保险待遇的行为实施劳动保障监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_65bb8addd3c0_55 : Rule :=
  ⟨"对个人、法人或者其他组织骗取社会保险基金支出或者社会保险待遇的行为实施劳动保障监察，", .standard, "依照本条例", "执行"⟩
theorem rule_65bb8addd3c0_55 (e : Evidence) :
    review check_65bb8addd3c0_55 e = .recorded ↔ e.scope check_65bb8addd3c0_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_65bb8addd3c0_55 e = .yes ∧ e.record check_65bb8addd3c0_55.action = .yes ∧
      e.follows check_65bb8addd3c0_55.basis check_65bb8addd3c0_55.action = .yes :=
  recorded_iff check_65bb8addd3c0_55 e
example : tests check_65bb8addd3c0_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第十二条（节选）　县级以上人民代表大会常务委员会办公厅（室）、法制工作机构按照职责对报送备案的规范性文件，进行形式审查。
授权范围和办理记录
-/
def check_b392c501fc4c_12 : Rule :=
  ⟨"县级以上人民代表大会常务委员会办公厅（室）、法制工作机构", .authorization, "按照职责", "对报送备案的规范性文件，进行形式审查"⟩
theorem rule_b392c501fc4c_12 (e : Evidence) :
    review check_b392c501fc4c_12 e = .recorded ↔ e.scope check_b392c501fc4c_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b392c501fc4c_12 e = .yes ∧ e.record check_b392c501fc4c_12.action = .yes ∧
      e.follows check_b392c501fc4c_12.basis check_b392c501fc4c_12.action = .yes :=
  recorded_iff check_b392c501fc4c_12 e
example : tests check_b392c501fc4c_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十二条（节选）　省人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_a9ef6a47ad76_72 : Rule :=
  ⟨"省人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_a9ef6a47ad76_72 (e : Evidence) :
    review check_a9ef6a47ad76_72 e = .recorded ↔ e.scope check_a9ef6a47ad76_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a9ef6a47ad76_72 e = .yes ∧ e.record check_a9ef6a47ad76_72.action = .yes ∧
      e.follows check_a9ef6a47ad76_72.basis check_a9ef6a47ad76_72.action = .yes :=
  recorded_iff check_a9ef6a47ad76_72 e
example : tests check_a9ef6a47ad76_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百零九条（节选）　对地方性法规、自治条例和单行条例、地方政府规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_a9ef6a47ad76_109 : Rule :=
  ⟨"对地方性法规、自治条例和单行条例、地方政府规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_a9ef6a47ad76_109 (e : Evidence) :
    review check_a9ef6a47ad76_109 e = .recorded ↔ e.scope check_a9ef6a47ad76_109.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a9ef6a47ad76_109 e = .yes ∧ e.record check_a9ef6a47ad76_109.action = .yes ∧
      e.follows check_a9ef6a47ad76_109.basis check_a9ef6a47ad76_109.action = .yes :=
  recorded_iff check_a9ef6a47ad76_109 e
example : tests check_a9ef6a47ad76_109 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第四十二条（节选）　失业人员在本条例施行时处于领取失业保险金期间的，失业保险待遇按照本条例执行。
明示办理依据和办理记录
-/
def check_9a248f14b8e5_42 : Rule :=
  ⟨"失业人员在本条例施行时处于领取失业保险金期间的，失业保险待遇", .standard, "按照本条例", "执行"⟩
theorem rule_9a248f14b8e5_42 (e : Evidence) :
    review check_9a248f14b8e5_42 e = .recorded ↔ e.scope check_9a248f14b8e5_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9a248f14b8e5_42 e = .yes ∧ e.record check_9a248f14b8e5_42.action = .yes ∧
      e.follows check_9a248f14b8e5_42.basis check_9a248f14b8e5_42.action = .yes :=
  recorded_iff check_9a248f14b8e5_42 e
example : tests check_9a248f14b8e5_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二条（节选）　本省地方各级人民代表大会代表是本省各级国家权力机关组成人员，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
授权范围和办理记录
-/
def check_50cc24033005_2 : Rule :=
  ⟨"本省地方各级人民代表大会代表是本省各级国家权力机关组成人员，", .authorization, "依照宪法和法律赋予本级人民代表大会的各项职权", "遵循民主集中制原则，参加行使国家权力"⟩
theorem rule_50cc24033005_2 (e : Evidence) :
    review check_50cc24033005_2 e = .recorded ↔ e.scope check_50cc24033005_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_50cc24033005_2 e = .yes ∧ e.record check_50cc24033005_2.action = .yes ∧
      e.follows check_50cc24033005_2.basis check_50cc24033005_2.action = .yes :=
  recorded_iff check_50cc24033005_2 e
example : tests check_50cc24033005_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二条（节选）　国家机关和与其建立劳动关系的职工，依照本条例执行。
明示办理依据和办理记录
-/
def check_bc79c915c2e6_2 : Rule :=
  ⟨"国家机关和与其建立劳动关系的职工，", .standard, "依照本条例", "执行"⟩
theorem rule_bc79c915c2e6_2 (e : Evidence) :
    review check_bc79c915c2e6_2 e = .recorded ↔ e.scope check_bc79c915c2e6_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bc79c915c2e6_2 e = .yes ∧ e.record check_bc79c915c2e6_2.action = .yes ∧
      e.follows check_bc79c915c2e6_2.basis check_bc79c915c2e6_2.action = .yes :=
  recorded_iff check_bc79c915c2e6_2 e
example : tests check_bc79c915c2e6_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第十六条（节选）　人力资源社会保障部门、邮政管理机构、总工会按照职责分工开展职业技能培训、职业技能等级认定和职称评审、职业技能竞赛等活动，提升快递从业人员素质。
授权范围和办理记录
-/
def check_cddbaa8c4725_16 : Rule :=
  ⟨"人力资源社会保障部门、邮政管理机构、总工会", .authorization, "按照职责分工", "开展职业技能培训、职业技能等级认定和职称评审、职业技能竞赛等活动，提升快递从业人员素质"⟩
theorem rule_cddbaa8c4725_16 (e : Evidence) :
    review check_cddbaa8c4725_16 e = .recorded ↔ e.scope check_cddbaa8c4725_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cddbaa8c4725_16 e = .yes ∧ e.record check_cddbaa8c4725_16.action = .yes ∧
      e.follows check_cddbaa8c4725_16.basis check_cddbaa8c4725_16.action = .yes :=
  recorded_iff check_cddbaa8c4725_16 e
example : tests check_cddbaa8c4725_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第十一条（节选）　县级以上人民政府测绘行政主管部门会同其他有关部门根据上一级基础测绘规划和本行政区域内的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准，并报上一级测绘行政主管部门备案后组织实施。
所据情况和办理记录
-/
def check_ba3a17fc959b_11 : Rule :=
  ⟨"县级以上人民政府测绘行政主管部门会同其他有关部门", .circumstance, "根据上一级基础测绘规划和本行政区域内的实际情况", "组织编制本行政区域的基础测绘规划，报本级人民政府批准，并报上一级测绘行政主管部门备案后组织实施"⟩
theorem rule_ba3a17fc959b_11 (e : Evidence) :
    review check_ba3a17fc959b_11 e = .recorded ↔ e.scope check_ba3a17fc959b_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ba3a17fc959b_11 e = .yes ∧ e.record check_ba3a17fc959b_11.action = .yes ∧
      e.follows check_ba3a17fc959b_11.basis check_ba3a17fc959b_11.action = .yes :=
  recorded_iff check_ba3a17fc959b_11 e
example : tests check_ba3a17fc959b_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十二条（节选）　盐业生产和碘盐加工企业按照省盐业行政主管部门下达的生产计划组织生产或加工。
明示办理依据和办理记录
-/
def check_c7a0b5ac66f3_12 : Rule :=
  ⟨"盐业生产和碘盐加工企业", .standard, "按照省盐业行政主管部门下达的生产计划", "组织生产或加工"⟩
theorem rule_c7a0b5ac66f3_12 (e : Evidence) :
    review check_c7a0b5ac66f3_12 e = .recorded ↔ e.scope check_c7a0b5ac66f3_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c7a0b5ac66f3_12 e = .yes ∧ e.record check_c7a0b5ac66f3_12.action = .yes ∧
      e.follows check_c7a0b5ac66f3_12.basis check_c7a0b5ac66f3_12.action = .yes :=
  recorded_iff check_c7a0b5ac66f3_12 e
example : tests check_c7a0b5ac66f3_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十九条（节选）　省人民政府根据本条例制定实施细则。
明示办理依据和办理记录
-/
def check_dbc68c29efae_39 : Rule :=
  ⟨"省人民政府", .standard, "根据本条例", "制定实施细则"⟩
theorem rule_dbc68c29efae_39 (e : Evidence) :
    review check_dbc68c29efae_39 e = .recorded ↔ e.scope check_dbc68c29efae_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dbc68c29efae_39 e = .yes ∧ e.record check_dbc68c29efae_39.action = .yes ∧
      e.follows check_dbc68c29efae_39.basis check_dbc68c29efae_39.action = .yes :=
  recorded_iff check_dbc68c29efae_39 e
example : tests check_dbc68c29efae_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省粤菜发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533aceec97c25
原文节选
第五条（节选）　县级以上人民政府根据地方特色风味菜协作发展需要，共同建立跨行政区划的协作机制，加强在促进地方特色风味菜发展方面的合作。
所据情况和办理记录
-/
def check_d237fbc480b7_5 : Rule :=
  ⟨"县级以上人民政府", .circumstance, "根据地方特色风味菜协作发展需要", "共同建立跨行政区划的协作机制，加强在促进地方特色风味菜发展方面的合作"⟩
theorem rule_d237fbc480b7_5 (e : Evidence) :
    review check_d237fbc480b7_5 e = .recorded ↔ e.scope check_d237fbc480b7_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d237fbc480b7_5 e = .yes ∧ e.record check_d237fbc480b7_5.action = .yes ∧
      e.follows check_d237fbc480b7_5.basis check_d237fbc480b7_5.action = .yes :=
  recorded_iff check_d237fbc480b7_5 e
example : tests check_d237fbc480b7_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四十八条（节选）　依法受行政机关委托的组织及其工作人员从事行政执法活动，按照本条例执行。
明示办理依据和办理记录
-/
def check_42a641fe546f_48 : Rule :=
  ⟨"依法受行政机关委托的组织及其工作人员从事行政执法活动，", .standard, "按照本条例", "执行"⟩
theorem rule_42a641fe546f_48 (e : Evidence) :
    review check_42a641fe546f_48 e = .recorded ↔ e.scope check_42a641fe546f_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_42a641fe546f_48 e = .yes ∧ e.record check_42a641fe546f_48.action = .yes ∧
      e.follows check_42a641fe546f_48.basis check_42a641fe546f_48.action = .yes :=
  recorded_iff check_42a641fe546f_48 e
example : tests check_42a641fe546f_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第五条（节选）　县级以上人民政府机构编制管理机关在本级人民政府的领导下，按照管理权限具体负责机构设置、职责配置和编制管理工作，并对下级机构编制工作进行业务指导和监督。
授权范围和办理记录
-/
def check_1606ed57b61b_5 : Rule :=
  ⟨"县级以上人民政府机构编制管理机关在本级人民政府的领导下，", .authorization, "按照管理权限", "具体负责机构设置、职责配置和编制管理工作，并对下级机构编制工作进行业务指导和监督"⟩
theorem rule_1606ed57b61b_5 (e : Evidence) :
    review check_1606ed57b61b_5 e = .recorded ↔ e.scope check_1606ed57b61b_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1606ed57b61b_5 e = .yes ∧ e.record check_1606ed57b61b_5.action = .yes ∧
      e.follows check_1606ed57b61b_5.basis check_1606ed57b61b_5.action = .yes :=
  recorded_iff check_1606ed57b61b_5 e
example : tests check_1606ed57b61b_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第七条（节选）　县级以上人民政府发展改革、工业和信息化、教育、民族宗教、财政、税务、自然资源、住房城乡建设等有关部门，按照各自职责，负责有关的非物质文化遗产保护、保存工作。
授权范围和办理记录
-/
def check_f545c813c3d9_7 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、教育、民族宗教、财政、税务、自然资源、住房城乡建设等有关部门，", .authorization, "按照各自职责", "负责有关的非物质文化遗产保护、保存工作"⟩
theorem rule_f545c813c3d9_7 (e : Evidence) :
    review check_f545c813c3d9_7 e = .recorded ↔ e.scope check_f545c813c3d9_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f545c813c3d9_7 e = .yes ∧ e.record check_f545c813c3d9_7.action = .yes ∧
      e.follows check_f545c813c3d9_7.basis check_f545c813c3d9_7.action = .yes :=
  recorded_iff check_f545c813c3d9_7 e
example : tests check_f545c813c3d9_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第六十四条（节选）　省外学校学生在本省行政区域内实习，依照本条例进行管理。
明示办理依据和办理记录
-/
def check_ba9d2c273243_64 : Rule :=
  ⟨"省外学校学生在本省行政区域内实习，", .standard, "依照本条例", "进行管理"⟩
theorem rule_ba9d2c273243_64 (e : Evidence) :
    review check_ba9d2c273243_64 e = .recorded ↔ e.scope check_ba9d2c273243_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ba9d2c273243_64 e = .yes ∧ e.record check_ba9d2c273243_64.action = .yes ∧
      e.follows check_ba9d2c273243_64.basis check_ba9d2c273243_64.action = .yes :=
  recorded_iff check_ba9d2c273243_64 e
example : tests check_ba9d2c273243_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三十三条（节选）　开发区内的企业因不能清偿到期债务而破产的，按照《中华人民共和国企业破产法（试行）》及其他有关规定处理。
明示办理依据和办理记录
-/
def check_9c7d64412b9d_33 : Rule :=
  ⟨"开发区内的企业因不能清偿到期债务而破产的，", .standard, "按照《中华人民共和国企业破产法（试行）》及其他有关规定", "处理"⟩
theorem rule_9c7d64412b9d_33 (e : Evidence) :
    review check_9c7d64412b9d_33 e = .recorded ↔ e.scope check_9c7d64412b9d_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9c7d64412b9d_33 e = .yes ∧ e.record check_9c7d64412b9d_33.action = .yes ∧
      e.follows check_9c7d64412b9d_33.basis check_9c7d64412b9d_33.action = .yes :=
  recorded_iff check_9c7d64412b9d_33 e
example : tests check_9c7d64412b9d_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
