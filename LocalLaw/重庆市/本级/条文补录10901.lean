import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十八条（节选）　依照宪法和法律赋予本级人民代表大会的各项职权，参加行使国家权力。
授权范围和办理记录
-/
def check_2469a33f4d6e_38 : Rule :=
  ⟨"", .authorization, "依照宪法和法律赋予本级人民代表大会的各项职权", "参加行使国家权力"⟩
theorem rule_2469a33f4d6e_38 (e : Evidence) :
    review check_2469a33f4d6e_38 e = .recorded ↔ e.scope check_2469a33f4d6e_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2469a33f4d6e_38 e = .yes ∧ e.record check_2469a33f4d6e_38.action = .yes ∧
      e.follows check_2469a33f4d6e_38.basis check_2469a33f4d6e_38.action = .yes :=
  recorded_iff check_2469a33f4d6e_38 e
example : tests check_2469a33f4d6e_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十九条（节选）　市人民政府有关部门、区县（自治县）人民政府、乡镇人民政府（街道办事处）和其他具有政务服务职能的单位按照规定建立政务服务中心，为市场主体提供一站式政务服务。
明示办理依据和办理记录
-/
def check_f5a18c8da102_39 : Rule :=
  ⟨"市人民政府有关部门、区县（自治县）人民政府、乡镇人民政府（街道办事处）和其他具有政务服务职能的单位", .standard, "按照规定", "建立政务服务中心，为市场主体提供一站式政务服务"⟩
theorem rule_f5a18c8da102_39 (e : Evidence) :
    review check_f5a18c8da102_39 e = .recorded ↔ e.scope check_f5a18c8da102_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f5a18c8da102_39 e = .yes ∧ e.record check_f5a18c8da102_39.action = .yes ∧
      e.follows check_f5a18c8da102_39.basis check_f5a18c8da102_39.action = .yes :=
  recorded_iff check_f5a18c8da102_39 e
example : tests check_f5a18c8da102_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第四十六条（节选）　对与劳动者建立劳动关系的国家机关、事业单位、社会团体实施劳动保障监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_4a656ddb1a62_46 : Rule :=
  ⟨"对与劳动者建立劳动关系的国家机关、事业单位、社会团体实施劳动保障监察，", .standard, "依照本条例", "执行"⟩
theorem rule_4a656ddb1a62_46 (e : Evidence) :
    review check_4a656ddb1a62_46 e = .recorded ↔ e.scope check_4a656ddb1a62_46.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4a656ddb1a62_46 e = .yes ∧ e.record check_4a656ddb1a62_46.action = .yes ∧
      e.follows check_4a656ddb1a62_46.basis check_4a656ddb1a62_46.action = .yes :=
  recorded_iff check_4a656ddb1a62_46 e
example : tests check_4a656ddb1a62_46 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第五条（节选）　市和区县（自治县）人大相关专门委员会、常委会工作机构（以下称相关专工委）依据各自职责，负责对相关规范性文件开展同步审查等工作。
授权范围和办理记录
-/
def check_db50c4654fe3_5 : Rule :=
  ⟨"市和区县（自治县）人大相关专门委员会、常委会工作机构（以下称相关专工委）", .authorization, "依据各自职责", "负责对相关规范性文件开展同步审查等工作"⟩
theorem rule_db50c4654fe3_5 (e : Evidence) :
    review check_db50c4654fe3_5 e = .recorded ↔ e.scope check_db50c4654fe3_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db50c4654fe3_5 e = .yes ∧ e.record check_db50c4654fe3_5.action = .yes ∧
      e.follows check_db50c4654fe3_5.basis check_db50c4654fe3_5.action = .yes :=
  recorded_iff check_db50c4654fe3_5 e
example : tests check_db50c4654fe3_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第十四条（节选）　区县（自治县）房屋征收部门根据区县（自治县）人民政府确定的房屋征收项目和范围确定被征收人。
明示办理依据和办理记录
-/
def check_5ece454ddfa6_14 : Rule :=
  ⟨"区县（自治县）房屋征收部门", .standard, "根据区县（自治县）人民政府确定的房屋征收项目和范围", "确定被征收人"⟩
theorem rule_5ece454ddfa6_14 (e : Evidence) :
    review check_5ece454ddfa6_14 e = .recorded ↔ e.scope check_5ece454ddfa6_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5ece454ddfa6_14 e = .yes ∧ e.record check_5ece454ddfa6_14.action = .yes ∧
      e.follows check_5ece454ddfa6_14.basis check_5ece454ddfa6_14.action = .yes :=
  recorded_iff check_5ece454ddfa6_14 e
example : tests check_5ece454ddfa6_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十二条（节选）　城市更新项目涉及土地出让的，依据经批准的项目实施方案，采取协议出让或者招标、拍卖、挂牌（含带方案招标、拍卖、挂牌）方式办理供地手续。
明示办理依据和办理记录
-/
def check_22e4e7aa1373_52 : Rule :=
  ⟨"城市更新项目涉及土地出让的，", .standard, "依据经批准的项目实施方案", "采取协议出让或者招标、拍卖、挂牌（含带方案招标、拍卖、挂牌）方式办理供地手续"⟩
theorem rule_22e4e7aa1373_52 (e : Evidence) :
    review check_22e4e7aa1373_52 e = .recorded ↔ e.scope check_22e4e7aa1373_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_22e4e7aa1373_52 e = .yes ∧ e.record check_22e4e7aa1373_52.action = .yes ∧
      e.follows check_22e4e7aa1373_52.basis check_22e4e7aa1373_52.action = .yes :=
  recorded_iff check_22e4e7aa1373_52 e
example : tests check_22e4e7aa1373_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十二条（节选）　一次审议即交付表决的法规案，由法制委员会根据市人民代表大会常务委员会组成人员、市人民代表大会有关专门委员会的审议意见和各方面的意见，对法规案进行统一审议，提出审议结果的报告和法规草案表决稿。
所据情况和办理记录
-/
def check_6e1533977beb_42 : Rule :=
  ⟨"一次审议即交付表决的法规案，由法制委员会", .circumstance, "根据市人民代表大会常务委员会组成人员、市人民代表大会有关专门委员会的审议意见和各方面的意见", "对法规案进行统一审议，提出审议结果的报告和法规草案表决稿"⟩
theorem rule_6e1533977beb_42 (e : Evidence) :
    review check_6e1533977beb_42 e = .recorded ↔ e.scope check_6e1533977beb_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e1533977beb_42 e = .yes ∧ e.record check_6e1533977beb_42.action = .yes ∧
      e.follows check_6e1533977beb_42.basis check_6e1533977beb_42.action = .yes :=
  recorded_iff check_6e1533977beb_42 e
example : tests check_6e1533977beb_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十五条（节选）　法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会根据市人民代表大会常务委员会组成人员的审议意见和其他有关方面的意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_6e1533977beb_65 : Rule :=
  ⟨"法规解释草案经市人民代表大会常务委员会会议审议，由法制委员会", .circumstance, "根据市人民代表大会常务委员会组成人员的审议意见和其他有关方面的意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_6e1533977beb_65 (e : Evidence) :
    review check_6e1533977beb_65 e = .recorded ↔ e.scope check_6e1533977beb_65.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e1533977beb_65 e = .yes ∧ e.record check_6e1533977beb_65.action = .yes ∧
      e.follows check_6e1533977beb_65.basis check_6e1533977beb_65.action = .yes :=
  recorded_iff check_6e1533977beb_65 e
example : tests check_6e1533977beb_65 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第八十条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，加强工作指导，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_6e1533977beb_80 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，加强工作指导，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_6e1533977beb_80 (e : Evidence) :
    review check_6e1533977beb_80 e = .recorded ↔ e.scope check_6e1533977beb_80.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e1533977beb_80 e = .yes ∧ e.record check_6e1533977beb_80.action = .yes ∧
      e.follows check_6e1533977beb_80.basis check_6e1533977beb_80.action = .yes :=
  recorded_iff check_6e1533977beb_80 e
example : tests check_6e1533977beb_80 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第六条（节选）　司法行政部门依照本条例对基层法律服务工作进行监督管理。
明示办理依据和办理记录
-/
def check_6ddbca4bca15_6 : Rule :=
  ⟨"司法行政部门", .standard, "依照本条例", "对基层法律服务工作进行监督管理"⟩
theorem rule_6ddbca4bca15_6 (e : Evidence) :
    review check_6ddbca4bca15_6 e = .recorded ↔ e.scope check_6ddbca4bca15_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6ddbca4bca15_6 e = .yes ∧ e.record check_6ddbca4bca15_6.action = .yes ∧
      e.follows check_6ddbca4bca15_6.basis check_6ddbca4bca15_6.action = .yes :=
  recorded_iff check_6ddbca4bca15_6 e
example : tests check_6ddbca4bca15_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十七条（节选）　市、区县（自治县）人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席、副主席根据主席团的安排，组织本级人民代表大会代表开展闭会期间的活动。
明示办理依据和办理记录
-/
def check_a75e051f3c19_27 : Rule :=
  ⟨"市、区县（自治县）人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席、副主席", .standard, "根据主席团的安排", "组织本级人民代表大会代表开展闭会期间的活动"⟩
theorem rule_a75e051f3c19_27 (e : Evidence) :
    review check_a75e051f3c19_27 e = .recorded ↔ e.scope check_a75e051f3c19_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a75e051f3c19_27 e = .yes ∧ e.record check_a75e051f3c19_27.action = .yes ∧
      e.follows check_a75e051f3c19_27.basis check_a75e051f3c19_27.action = .yes :=
  recorded_iff check_a75e051f3c19_27 e
example : tests check_a75e051f3c19_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十条（节选）　市、区县（自治县）人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_a75e051f3c19_40 : Rule :=
  ⟨"市、区县（自治县）人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_a75e051f3c19_40 (e : Evidence) :
    review check_a75e051f3c19_40 e = .recorded ↔ e.scope check_a75e051f3c19_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a75e051f3c19_40 e = .yes ∧ e.record check_a75e051f3c19_40.action = .yes ∧
      e.follows check_a75e051f3c19_40.basis check_a75e051f3c19_40.action = .yes :=
  recorded_iff check_a75e051f3c19_40 e
example : tests check_a75e051f3c19_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第七条（节选）　市、区县（自治县）人民政府农业、林业、畜牧、水利水保、水产、农机、气象等行政主管部门（以下统称农业技术推广行政部门）在同级人民政府的领导下，按照各自的职责，负责本行政区域内有关的农业技术推广管理工作。
授权范围和办理记录
-/
def check_103868b70616_7 : Rule :=
  ⟨"市、区县（自治县）人民政府农业、林业、畜牧、水利水保、水产、农机、气象等行政主管部门（以下统称农业技术推广行政部门）在同级人民政府的领导下，", .authorization, "按照各自的职责", "负责本行政区域内有关的农业技术推广管理工作"⟩
theorem rule_103868b70616_7 (e : Evidence) :
    review check_103868b70616_7 e = .recorded ↔ e.scope check_103868b70616_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_103868b70616_7 e = .yes ∧ e.record check_103868b70616_7.action = .yes ∧
      e.follows check_103868b70616_7.basis check_103868b70616_7.action = .yes :=
  recorded_iff check_103868b70616_7 e
example : tests check_103868b70616_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第三十五条（节选）　居民委员会发包农村土地的，按照本办法执行。
明示办理依据和办理记录
-/
def check_209bd84f4ce5_35 : Rule :=
  ⟨"居民委员会发包农村土地的，", .standard, "按照本办法", "执行"⟩
theorem rule_209bd84f4ce5_35 (e : Evidence) :
    review check_209bd84f4ce5_35 e = .recorded ↔ e.scope check_209bd84f4ce5_35.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_209bd84f4ce5_35 e = .yes ∧ e.record check_209bd84f4ce5_35.action = .yes ∧
      e.follows check_209bd84f4ce5_35.basis check_209bd84f4ce5_35.action = .yes :=
  recorded_iff check_209bd84f4ce5_35 e
example : tests check_209bd84f4ce5_35 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十条（节选）　人大常委会开展财政经济工作监督的具体程序和要求，依照《中华人民共和国预算法》、《中华人民共和国预算法实施条例》、《重庆市预算审查监督条例》以及市人大常委会的有关决定等法律、法规的规定执行。
明示办理依据和办理记录
-/
def check_5da8a2c44507_30 : Rule :=
  ⟨"人大常委会开展财政经济工作监督的具体程序和要求，", .standard, "依照《中华人民共和国预算法》、《中华人民共和国预算法实施条例》、《重庆市预算审查监督条例》以及市人大常委会的有关决定等法律、法规的规定", "执行"⟩
theorem rule_5da8a2c44507_30 (e : Evidence) :
    review check_5da8a2c44507_30 e = .recorded ↔ e.scope check_5da8a2c44507_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5da8a2c44507_30 e = .yes ∧ e.record check_5da8a2c44507_30.action = .yes ∧
      e.follows check_5da8a2c44507_30.basis check_5da8a2c44507_30.action = .yes :=
  recorded_iff check_5da8a2c44507_30 e
example : tests check_5da8a2c44507_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十二条（节选）　人大常委会开展规范性文件备案审查的具体程序和要求等，依照《中华人民共和国各级人民代表大会常务委员会监督法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》、《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的有关规定执行。
明示办理依据和办理记录
-/
def check_5da8a2c44507_42 : Rule :=
  ⟨"人大常委会开展规范性文件备案审查的具体程序和要求等，", .standard, "依照《中华人民共和国各级人民代表大会常务委员会监督法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》、《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》等法律、法规的有关规定", "执行"⟩
theorem rule_5da8a2c44507_42 (e : Evidence) :
    review check_5da8a2c44507_42 e = .recorded ↔ e.scope check_5da8a2c44507_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5da8a2c44507_42 e = .yes ∧ e.record check_5da8a2c44507_42.action = .yes ∧
      e.follows check_5da8a2c44507_42.basis check_5da8a2c44507_42.action = .yes :=
  recorded_iff check_5da8a2c44507_42 e
example : tests check_5da8a2c44507_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第三条（节选）　民族自治地方的自治机关依照宪法和法律行使自治权，自主安排和管理本地方的经济建设和社会事业发展。
明示办理依据和办理记录
-/
def check_637354c87c7d_3 : Rule :=
  ⟨"民族自治地方的自治机关", .standard, "依照宪法和法律", "行使自治权，自主安排和管理本地方的经济建设和社会事业发展"⟩
theorem rule_637354c87c7d_3 (e : Evidence) :
    review check_637354c87c7d_3 e = .recorded ↔ e.scope check_637354c87c7d_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_637354c87c7d_3 e = .yes ∧ e.record check_637354c87c7d_3.action = .yes ∧
      e.follows check_637354c87c7d_3.basis check_637354c87c7d_3.action = .yes :=
  recorded_iff check_637354c87c7d_3 e
example : tests check_637354c87c7d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十八条（节选）　库底清理验收按照国务院三峡建设委员会库底清理技术规范执行。
明示办理依据和办理记录
-/
def check_540e00300e52_38 : Rule :=
  ⟨"库底清理验收", .standard, "按照国务院三峡建设委员会库底清理技术规范", "执行"⟩
theorem rule_540e00300e52_38 (e : Evidence) :
    review check_540e00300e52_38 e = .recorded ↔ e.scope check_540e00300e52_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_540e00300e52_38 e = .yes ∧ e.record check_540e00300e52_38.action = .yes ∧
      e.follows check_540e00300e52_38.basis check_540e00300e52_38.action = .yes :=
  recorded_iff check_540e00300e52_38 e
example : tests check_540e00300e52_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第五条（节选）　市科技、经济信息、商务等主管部门按照职责分工，负责开发区的指导、协调、管理和服务等工作。
授权范围和办理记录
-/
def check_319d75fe0530_5 : Rule :=
  ⟨"市科技、经济信息、商务等主管部门", .authorization, "按照职责分工", "负责开发区的指导、协调、管理和服务等工作"⟩
theorem rule_319d75fe0530_5 (e : Evidence) :
    review check_319d75fe0530_5 e = .recorded ↔ e.scope check_319d75fe0530_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_319d75fe0530_5 e = .yes ∧ e.record check_319d75fe0530_5.action = .yes ∧
      e.follows check_319d75fe0530_5.basis check_319d75fe0530_5.action = .yes :=
  recorded_iff check_319d75fe0530_5 e
example : tests check_319d75fe0530_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第七条（节选）　教育督导按照行政管理权限由市、区县（自治县）分级督导、分工负责。
授权范围和办理记录
-/
def check_c2f43f6bf354_7 : Rule :=
  ⟨"教育督导", .authorization, "按照行政管理权限由市、区县（自治县）分级督导、分工", "负责"⟩
theorem rule_c2f43f6bf354_7 (e : Evidence) :
    review check_c2f43f6bf354_7 e = .recorded ↔ e.scope check_c2f43f6bf354_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c2f43f6bf354_7 e = .yes ∧ e.record check_c2f43f6bf354_7.action = .yes ∧
      e.follows check_c2f43f6bf354_7.basis check_c2f43f6bf354_7.action = .yes :=
  recorded_iff check_c2f43f6bf354_7 e
example : tests check_c2f43f6bf354_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十九条（节选）　市、区县（自治县）标准化行政主管部门、有关行政主管部门依据法定职责，对标准的制定进行指导和监督，对标准的实施进行监督检查。
授权范围和办理记录
-/
def check_3439c55e06f6_29 : Rule :=
  ⟨"市、区县（自治县）标准化行政主管部门、有关行政主管部门", .authorization, "依据法定职责", "对标准的制定进行指导和监督，对标准的实施进行监督检查"⟩
theorem rule_3439c55e06f6_29 (e : Evidence) :
    review check_3439c55e06f6_29 e = .recorded ↔ e.scope check_3439c55e06f6_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3439c55e06f6_29 e = .yes ∧ e.record check_3439c55e06f6_29.action = .yes ∧
      e.follows check_3439c55e06f6_29.basis check_3439c55e06f6_29.action = .yes :=
  recorded_iff check_3439c55e06f6_29 e
example : tests check_3439c55e06f6_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五条（节选）　其他有关部门依据各自职责，做好与民用航空相关的工作。
授权范围和办理记录
-/
def check_aeaff8dfa986_5 : Rule :=
  ⟨"其他有关部门", .authorization, "依据各自职责", "做好与民用航空相关的工作"⟩
theorem rule_aeaff8dfa986_5 (e : Evidence) :
    review check_aeaff8dfa986_5 e = .recorded ↔ e.scope check_aeaff8dfa986_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_aeaff8dfa986_5 e = .yes ∧ e.record check_aeaff8dfa986_5.action = .yes ∧
      e.follows check_aeaff8dfa986_5.basis check_aeaff8dfa986_5.action = .yes :=
  recorded_iff check_aeaff8dfa986_5 e
example : tests check_aeaff8dfa986_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第三十四条（节选）　河长制工作成绩显著的单位、个人，由市、区县（自治县）按照有关规定给予表彰、奖励。
明示办理依据和办理记录
-/
def check_f39c581669da_34 : Rule :=
  ⟨"河长制工作成绩显著的单位、个人，由市、区县（自治县）", .standard, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_f39c581669da_34 (e : Evidence) :
    review check_f39c581669da_34 e = .recorded ↔ e.scope check_f39c581669da_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f39c581669da_34 e = .yes ∧ e.record check_f39c581669da_34.action = .yes ∧
      e.follows check_f39c581669da_34.basis check_f39c581669da_34.action = .yes :=
  recorded_iff check_f39c581669da_34 e
example : tests check_f39c581669da_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十六条（节选）　市、区县（自治县）规划自然资源主管部门按照测绘地理信息发展规划和年度计划组织实施本级基础测绘工作。
明示办理依据和办理记录
-/
def check_df27ece25c7e_16 : Rule :=
  ⟨"市、区县（自治县）规划自然资源主管部门", .standard, "按照测绘地理信息发展规划和年度计划", "组织实施本级基础测绘工作"⟩
theorem rule_df27ece25c7e_16 (e : Evidence) :
    review check_df27ece25c7e_16 e = .recorded ↔ e.scope check_df27ece25c7e_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_df27ece25c7e_16 e = .yes ∧ e.record check_df27ece25c7e_16.action = .yes ∧
      e.follows check_df27ece25c7e_16.basis check_df27ece25c7e_16.action = .yes :=
  recorded_iff check_df27ece25c7e_16 e
example : tests check_df27ece25c7e_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第四十条（节选）　本市行政区域内从事符合国家标准的城镇燃气用二甲醚经营活动及其监督管理，依照本条例执行。
明示办理依据和办理记录
-/
def check_cd55c1200222_40 : Rule :=
  ⟨"本市行政区域内从事符合国家标准的城镇燃气用二甲醚经营活动及其监督管理，", .standard, "依照本条例", "执行"⟩
theorem rule_cd55c1200222_40 (e : Evidence) :
    review check_cd55c1200222_40 e = .recorded ↔ e.scope check_cd55c1200222_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cd55c1200222_40 e = .yes ∧ e.record check_cd55c1200222_40.action = .yes ∧
      e.follows check_cd55c1200222_40.basis check_cd55c1200222_40.action = .yes :=
  recorded_iff check_cd55c1200222_40 e
example : tests check_cd55c1200222_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十条（节选）　市、区县（自治县）人民代表大会常务委员会根据实际情况，采取听取和审议专项工作报告、开展执法检查、专题询问等方式，加强对本行政区域知识产权保护和促进工作的监督。
所据情况和办理记录
-/
def check_cadb0a146849_10 : Rule :=
  ⟨"市、区县（自治县）人民代表大会常务委员会", .circumstance, "根据实际情况", "采取听取和审议专项工作报告、开展执法检查、专题询问等方式，加强对本行政区域知识产权保护和促进工作的监督"⟩
theorem rule_cadb0a146849_10 (e : Evidence) :
    review check_cadb0a146849_10 e = .recorded ↔ e.scope check_cadb0a146849_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cadb0a146849_10 e = .yes ∧ e.record check_cadb0a146849_10.action = .yes ∧
      e.follows check_cadb0a146849_10.basis check_cadb0a146849_10.action = .yes :=
  recorded_iff check_cadb0a146849_10 e
example : tests check_cadb0a146849_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第三十八条（节选）　人民代表大会常务委员会根据实际情况，采取听取和审议专项工作报告、开展执法检查等方式，加强对本行政区域规范性文件管理工作的监督。
所据情况和办理记录
-/
def check_4b078fa4f571_38 : Rule :=
  ⟨"人民代表大会常务委员会", .circumstance, "根据实际情况", "采取听取和审议专项工作报告、开展执法检查等方式，加强对本行政区域规范性文件管理工作的监督"⟩
theorem rule_4b078fa4f571_38 (e : Evidence) :
    review check_4b078fa4f571_38 e = .recorded ↔ e.scope check_4b078fa4f571_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4b078fa4f571_38 e = .yes ∧ e.record check_4b078fa4f571_38.action = .yes ∧
      e.follows check_4b078fa4f571_38.basis check_4b078fa4f571_38.action = .yes :=
  recorded_iff check_4b078fa4f571_38 e
example : tests check_4b078fa4f571_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五条（节选）　用人单位与职工个人订立的劳动合同中劳动条件、劳动报酬等标准低于集体合同约定的，按照集体合同执行。
明示办理依据和办理记录
-/
def check_eb6d09f35f2d_5 : Rule :=
  ⟨"用人单位与职工个人订立的劳动合同中劳动条件、劳动报酬等标准低于集体合同约定的，", .standard, "按照集体合同", "执行"⟩
theorem rule_eb6d09f35f2d_5 (e : Evidence) :
    review check_eb6d09f35f2d_5 e = .recorded ↔ e.scope check_eb6d09f35f2d_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb6d09f35f2d_5 e = .yes ∧ e.record check_eb6d09f35f2d_5.action = .yes ∧
      e.follows check_eb6d09f35f2d_5.basis check_eb6d09f35f2d_5.action = .yes :=
  recorded_iff check_eb6d09f35f2d_5 e
example : tests check_eb6d09f35f2d_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第三十四条（节选）　专项集体合同与综合性集体合同不一致的，按照专项集体合同执行。
明示办理依据和办理记录
-/
def check_eb6d09f35f2d_34 : Rule :=
  ⟨"专项集体合同与综合性集体合同不一致的，", .standard, "按照专项集体合同", "执行"⟩
theorem rule_eb6d09f35f2d_34 (e : Evidence) :
    review check_eb6d09f35f2d_34 e = .recorded ↔ e.scope check_eb6d09f35f2d_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb6d09f35f2d_34 e = .yes ∧ e.record check_eb6d09f35f2d_34.action = .yes ∧
      e.follows check_eb6d09f35f2d_34.basis check_eb6d09f35f2d_34.action = .yes :=
  recorded_iff check_eb6d09f35f2d_34 e
example : tests check_eb6d09f35f2d_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第四十三条（节选）　街道办事处、各类开发区（工业园区、产业园区）管委会等政府的派出机关和派出机构，根据本级政府授权进行预算管理活动，接受本级人民代表大会及其常务委员会的审查监督。
授权范围和办理记录
-/
def check_cba3fcc5f6a4_43 : Rule :=
  ⟨"街道办事处、各类开发区（工业园区、产业园区）管委会等政府的派出机关和派出机构，", .authorization, "根据本级政府授权", "进行预算管理活动，接受本级人民代表大会及其常务委员会的审查监督"⟩
theorem rule_cba3fcc5f6a4_43 (e : Evidence) :
    review check_cba3fcc5f6a4_43 e = .recorded ↔ e.scope check_cba3fcc5f6a4_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cba3fcc5f6a4_43 e = .yes ∧ e.record check_cba3fcc5f6a4_43.action = .yes ∧
      e.follows check_cba3fcc5f6a4_43.basis check_cba3fcc5f6a4_43.action = .yes :=
  recorded_iff check_cba3fcc5f6a4_43 e
example : tests check_cba3fcc5f6a4_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
