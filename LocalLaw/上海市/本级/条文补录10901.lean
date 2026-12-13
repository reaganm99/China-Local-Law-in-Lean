import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第二十一条（节选）　专门委员会根据工作职责和工作需要确定议题，召开专门委员会会议。
所据情况和办理记录
-/
def check_67e45eb19923_21 : Rule :=
  ⟨"专门委员会", .circumstance, "根据工作职责和工作需要", "确定议题，召开专门委员会会议"⟩
theorem rule_67e45eb19923_21 (e : Evidence) :
    review check_67e45eb19923_21 e = .recorded ↔ e.scope check_67e45eb19923_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_67e45eb19923_21 e = .yes ∧ e.record check_67e45eb19923_21.action = .yes ∧
      e.follows check_67e45eb19923_21.basis check_67e45eb19923_21.action = .yes :=
  recorded_iff check_67e45eb19923_21 e
example : tests check_67e45eb19923_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第五条（节选）　遇有特殊情况，根据常务委员会的授权，决定提前或者推迟召开市人民代表大会并予以公布。
授权范围和办理记录
-/
def check_b6d160302ee2_5 : Rule :=
  ⟨"遇有特殊情况，", .authorization, "根据常务委员会的授权", "决定提前或者推迟召开市人民代表大会并予以公布"⟩
theorem rule_b6d160302ee2_5 (e : Evidence) :
    review check_b6d160302ee2_5 e = .recorded ↔ e.scope check_b6d160302ee2_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b6d160302ee2_5 e = .yes ∧ e.record check_b6d160302ee2_5.action = .yes ∧
      e.follows check_b6d160302ee2_5.basis check_b6d160302ee2_5.action = .yes :=
  recorded_iff check_b6d160302ee2_5 e
example : tests check_b6d160302ee2_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第十三条（节选）　市人大常委会主任会议根据人事任免工作委员会审查的意见，决定将任免案提请市人大常委会会议审议。
所据情况和办理记录
-/
def check_01c31fa0278a_13 : Rule :=
  ⟨"市人大常委会主任会议", .circumstance, "根据人事任免工作委员会审查的意见", "决定将任免案提请市人大常委会会议审议"⟩
theorem rule_01c31fa0278a_13 (e : Evidence) :
    review check_01c31fa0278a_13 e = .recorded ↔ e.scope check_01c31fa0278a_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_01c31fa0278a_13 e = .yes ∧ e.record check_01c31fa0278a_13.action = .yes ∧
      e.follows check_01c31fa0278a_13.basis check_01c31fa0278a_13.action = .yes :=
  recorded_iff check_01c31fa0278a_13 e
example : tests check_01c31fa0278a_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第十三条（节选）　区人民代表大会常务委员会在街道设立区人民代表大会常务委员会街道工作委员会，有关的组织和工作制度按照《上海市区人民代表大会常务委员会街道工作委员会工作条例》执行。
明示办理依据和办理记录
-/
def check_e21a86e8a194_13 : Rule :=
  ⟨"区人民代表大会常务委员会在街道设立区人民代表大会常务委员会街道工作委员会，有关的组织和工作制度", .standard, "按照《上海市区人民代表大会常务委员会街道工作委员会工作条例》", "执行"⟩
theorem rule_e21a86e8a194_13 (e : Evidence) :
    review check_e21a86e8a194_13 e = .recorded ↔ e.scope check_e21a86e8a194_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e21a86e8a194_13 e = .yes ∧ e.record check_e21a86e8a194_13.action = .yes ∧
      e.follows check_e21a86e8a194_13.basis check_e21a86e8a194_13.action = .yes :=
  recorded_iff check_e21a86e8a194_13 e
example : tests check_e21a86e8a194_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第五条（节选）　市人民代表大会专门委员会、常委会工作委员会（以下简称有关委员会）按照各自职责，负责相关领域规范性文件的审查研究工作。
授权范围和办理记录
-/
def check_5b5b877011dc_5 : Rule :=
  ⟨"市人民代表大会专门委员会、常委会工作委员会（以下简称有关委员会）", .authorization, "按照各自职责", "负责相关领域规范性文件的审查研究工作"⟩
theorem rule_5b5b877011dc_5 (e : Evidence) :
    review check_5b5b877011dc_5 e = .recorded ↔ e.scope check_5b5b877011dc_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5b5b877011dc_5 e = .yes ∧ e.record check_5b5b877011dc_5.action = .yes ∧
      e.follows check_5b5b877011dc_5.basis check_5b5b877011dc_5.action = .yes :=
  recorded_iff check_5b5b877011dc_5 e
example : tests check_5b5b877011dc_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三十九条（节选）　代表向市人民代表大会提出的对于各方面工作的建议、批评和意见，按照《上海市人民代表大会关于代表建议、批评和意见的规定》处理。
明示办理依据和办理记录
-/
def check_7de648ef3620_39 : Rule :=
  ⟨"代表向市人民代表大会提出的对于各方面工作的建议、批评和意见，", .standard, "按照《上海市人民代表大会关于代表建议、批评和意见的规定》", "处理"⟩
theorem rule_7de648ef3620_39 (e : Evidence) :
    review check_7de648ef3620_39 e = .recorded ↔ e.scope check_7de648ef3620_39.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7de648ef3620_39 e = .yes ∧ e.record check_7de648ef3620_39.action = .yes ∧
      e.follows check_7de648ef3620_39.basis check_7de648ef3620_39.action = .yes :=
  recorded_iff check_7de648ef3620_39 e
example : tests check_7de648ef3620_39 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十一条（节选）　承租人按照有关规定，依法享受基本公共服务和便利。
明示办理依据和办理记录
-/
def check_c9246deba8e8_41 : Rule :=
  ⟨"承租人", .standard, "按照有关规定", "依法享受基本公共服务和便利"⟩
theorem rule_c9246deba8e8_41 (e : Evidence) :
    review check_c9246deba8e8_41 e = .recorded ↔ e.scope check_c9246deba8e8_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c9246deba8e8_41 e = .yes ∧ e.record check_c9246deba8e8_41.action = .yes ∧
      e.follows check_c9246deba8e8_41.basis check_c9246deba8e8_41.action = .yes :=
  recorded_iff check_c9246deba8e8_41 e
example : tests check_c9246deba8e8_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十二条（节选）　根据会员需求，开展行业电子商务应用培训和咨询服务。
所据情况和办理记录
-/
def check_22cbefb63cac_12 : Rule :=
  ⟨"", .circumstance, "根据会员需求", "开展行业电子商务应用培训和咨询服务"⟩
theorem rule_22cbefb63cac_12 (e : Evidence) :
    review check_22cbefb63cac_12 e = .recorded ↔ e.scope check_22cbefb63cac_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_22cbefb63cac_12 e = .yes ∧ e.record check_22cbefb63cac_12.action = .yes ∧
      e.follows check_22cbefb63cac_12.basis check_22cbefb63cac_12.action = .yes :=
  recorded_iff check_22cbefb63cac_12 e
example : tests check_22cbefb63cac_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第五十八条（节选）　本市按照市场化方式设立服务长三角一体化发展的投资基金，主要用于虹桥国际开放枢纽的重大基础设施建设、科技创新产业平台发展、公共服务信息系统集成等投入。
明示办理依据和办理记录
-/
def check_303415c401bf_58 : Rule :=
  ⟨"本市", .standard, "按照市场化方式", "设立服务长三角一体化发展的投资基金，主要用于虹桥国际开放枢纽的重大基础设施建设、科技创新产业平台发展、公共服务信息系统集成等投入"⟩
theorem rule_303415c401bf_58 (e : Evidence) :
    review check_303415c401bf_58 e = .recorded ↔ e.scope check_303415c401bf_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_303415c401bf_58 e = .yes ∧ e.record check_303415c401bf_58.action = .yes ∧
      e.follows check_303415c401bf_58.basis check_303415c401bf_58.action = .yes :=
  recorded_iff check_303415c401bf_58 e
example : tests check_303415c401bf_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第七条（节选）　本市与江苏省、浙江省、安徽省按照国家规定推进电子证照、电子印章、电子签名等跨省（市）、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围。
明示办理依据和办理记录
-/
def check_a03b36f81274_7 : Rule :=
  ⟨"本市与江苏省、浙江省、安徽省", .standard, "按照国家规定", "推进电子证照、电子印章、电子签名等跨省（市）、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围"⟩
theorem rule_a03b36f81274_7 (e : Evidence) :
    review check_a03b36f81274_7 e = .recorded ↔ e.scope check_a03b36f81274_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a03b36f81274_7 e = .yes ∧ e.record check_a03b36f81274_7.action = .yes ∧
      e.follows check_a03b36f81274_7.basis check_a03b36f81274_7.action = .yes :=
  recorded_iff check_a03b36f81274_7 e
example : tests check_a03b36f81274_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第七条（节选）　本市根据公共汽车和电车客运服务的公益性特点，建立职工工资增长主要与其产生的社会效益相联系的机制。
所据情况和办理记录
-/
def check_af824487afce_7 : Rule :=
  ⟨"本市", .circumstance, "根据公共汽车和电车客运服务的公益性特点", "建立职工工资增长主要与其产生的社会效益相联系的机制"⟩
theorem rule_af824487afce_7 (e : Evidence) :
    review check_af824487afce_7 e = .recorded ↔ e.scope check_af824487afce_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af824487afce_7 e = .yes ∧ e.record check_af824487afce_7.action = .yes ∧
      e.follows check_af824487afce_7.basis check_af824487afce_7.action = .yes :=
  recorded_iff check_af824487afce_7 e
example : tests check_af824487afce_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第九条（节选）　市人民代表大会及其常务委员会依照宪法、法律规定的权限制定地方性法规。
授权范围和办理记录
-/
def check_46784262d050_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .authorization, "依照宪法、法律规定的权限", "制定地方性法规"⟩
theorem rule_46784262d050_9 (e : Evidence) :
    review check_46784262d050_9 e = .recorded ↔ e.scope check_46784262d050_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_46784262d050_9 e = .yes ∧ e.record check_46784262d050_9.action = .yes ∧
      e.follows check_46784262d050_9.basis check_46784262d050_9.action = .yes :=
  recorded_iff check_46784262d050_9 e
example : tests check_46784262d050_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五十二条（节选）　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_46784262d050_52 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_46784262d050_52 (e : Evidence) :
    review check_46784262d050_52 e = .recorded ↔ e.scope check_46784262d050_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_46784262d050_52 e = .yes ∧ e.record check_46784262d050_52.action = .yes ∧
      e.follows check_46784262d050_52.basis check_46784262d050_52.action = .yes :=
  recorded_iff check_46784262d050_52 e
example : tests check_46784262d050_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十八条（节选）　市人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众、有关方面对地方性法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_46784262d050_68 : Rule :=
  ⟨"市人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众、有关方面对地方性法规草案和立法工作的意见"⟩
theorem rule_46784262d050_68 (e : Evidence) :
    review check_46784262d050_68 e = .recorded ↔ e.scope check_46784262d050_68.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_46784262d050_68 e = .yes ∧ e.record check_46784262d050_68.action = .yes ∧
      e.follows check_46784262d050_68.basis check_46784262d050_68.action = .yes :=
  recorded_iff check_46784262d050_68 e
example : tests check_46784262d050_68 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十八条（节选）　劳动合同当事人发生劳动争议，依照劳动争议处理规定处理。
明示办理依据和办理记录
-/
def check_0c5515efa38c_58 : Rule :=
  ⟨"劳动合同当事人发生劳动争议，", .standard, "依照劳动争议处理规定", "处理"⟩
theorem rule_0c5515efa38c_58 (e : Evidence) :
    review check_0c5515efa38c_58 e = .recorded ↔ e.scope check_0c5515efa38c_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c5515efa38c_58 e = .yes ∧ e.record check_0c5515efa38c_58.action = .yes ∧
      e.follows check_0c5515efa38c_58.basis check_0c5515efa38c_58.action = .yes :=
  recorded_iff check_0c5515efa38c_58 e
example : tests check_0c5515efa38c_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十三条（节选）　人大街道工委根据有关要求，负责建设和管理代表联系群众平台，建立健全工作机制。
明示办理依据和办理记录
-/
def check_6922a75821e5_13 : Rule :=
  ⟨"人大街道工委", .standard, "根据有关要求", "负责建设和管理代表联系群众平台，建立健全工作机制"⟩
theorem rule_6922a75821e5_13 (e : Evidence) :
    review check_6922a75821e5_13 e = .recorded ↔ e.scope check_6922a75821e5_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6922a75821e5_13 e = .yes ∧ e.record check_6922a75821e5_13.action = .yes ∧
      e.follows check_6922a75821e5_13.basis check_6922a75821e5_13.action = .yes :=
  recorded_iff check_6922a75821e5_13 e
example : tests check_6922a75821e5_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十一条（节选）　生育津贴支付期限按照法律法规规定的产假、生育假期限执行。
明示办理依据和办理记录
-/
def check_ce5b2d44e722_21 : Rule :=
  ⟨"生育津贴支付期限", .standard, "按照法律法规规定的产假、生育假期限", "执行"⟩
theorem rule_ce5b2d44e722_21 (e : Evidence) :
    review check_ce5b2d44e722_21 e = .recorded ↔ e.scope check_ce5b2d44e722_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ce5b2d44e722_21 e = .yes ∧ e.record check_ce5b2d44e722_21.action = .yes ∧
      e.follows check_ce5b2d44e722_21.basis check_ce5b2d44e722_21.action = .yes :=
  recorded_iff check_ce5b2d44e722_21 e
example : tests check_ce5b2d44e722_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第七条（节选）　历史风貌区和优秀历史建筑保护专家委员会（以下简称专家委员会），按照本条例的规定负责保护对象认定、调整及撤销等有关事项的评审，为市人民政府决策提供咨询意见。
明示办理依据和办理记录
-/
def check_2fb566997ab1_7 : Rule :=
  ⟨"历史风貌区和优秀历史建筑保护专家委员会（以下简称专家委员会），", .standard, "按照本条例的规定", "负责保护对象认定、调整及撤销等有关事项的评审，为市人民政府决策提供咨询意见"⟩
theorem rule_2fb566997ab1_7 (e : Evidence) :
    review check_2fb566997ab1_7 e = .recorded ↔ e.scope check_2fb566997ab1_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2fb566997ab1_7 e = .yes ∧ e.record check_2fb566997ab1_7.action = .yes ∧
      e.follows check_2fb566997ab1_7.basis check_2fb566997ab1_7.action = .yes :=
  recorded_iff check_2fb566997ab1_7 e
example : tests check_2fb566997ab1_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第十二条（节选）　本市贯彻长江经济带发展国家战略，与相关省市加强协作，根据长江流域发展规划和相关国土空间规划，调整产业结构，优化产业布局，推进长江流域绿色发展。
明示办理依据和办理记录
-/
def check_0805a830aefd_12 : Rule :=
  ⟨"本市贯彻长江经济带发展国家战略，与相关省市加强协作，", .standard, "根据长江流域发展规划和相关国土空间规划", "调整产业结构，优化产业布局，推进长江流域绿色发展"⟩
theorem rule_0805a830aefd_12 (e : Evidence) :
    review check_0805a830aefd_12 e = .recorded ↔ e.scope check_0805a830aefd_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0805a830aefd_12 e = .yes ∧ e.record check_0805a830aefd_12.action = .yes ∧
      e.follows check_0805a830aefd_12.basis check_0805a830aefd_12.action = .yes :=
  recorded_iff check_0805a830aefd_12 e
example : tests check_0805a830aefd_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十条（节选）　常务委员会根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《上海市预算审查监督条例》、市人民代表大会常务委员会的有关决定，确定对决算草案、预算执行情况报告和预算调整方案的重点审查内容。
明示办理依据和办理记录
-/
def check_c63def2813fc_30 : Rule :=
  ⟨"常务委员会", .standard, "根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《上海市预算审查监督条例》、市人民代表大会常务委员会的有关决定", "确定对决算草案、预算执行情况报告和预算调整方案的重点审查内容"⟩
theorem rule_c63def2813fc_30 (e : Evidence) :
    review check_c63def2813fc_30 e = .recorded ↔ e.scope check_c63def2813fc_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c63def2813fc_30 e = .yes ∧ e.record check_c63def2813fc_30.action = .yes ∧
      e.follows check_c63def2813fc_30.basis check_c63def2813fc_30.action = .yes :=
  recorded_iff check_c63def2813fc_30 e
example : tests check_c63def2813fc_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第六条（节选）　街道办事处、镇人民政府按照职责做好城市更新相关工作。
授权范围和办理记录
-/
def check_6b4826a0ef79_6 : Rule :=
  ⟨"街道办事处、镇人民政府", .authorization, "按照职责", "做好城市更新相关工作"⟩
theorem rule_6b4826a0ef79_6 (e : Evidence) :
    review check_6b4826a0ef79_6 e = .recorded ↔ e.scope check_6b4826a0ef79_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6b4826a0ef79_6 e = .yes ∧ e.record check_6b4826a0ef79_6.action = .yes ∧
      e.follows check_6b4826a0ef79_6.basis check_6b4826a0ef79_6.action = .yes :=
  recorded_iff check_6b4826a0ef79_6 e
example : tests check_6b4826a0ef79_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十条（节选）　市、区人民代表大会常务委员会和乡、镇人民代表大会主席团按照就地就近的原则，通过人大践行全过程人民民主基层实践站、代表联系人民群众平台等，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求。
明示办理依据和办理记录
-/
def check_862463fa6200_30 : Rule :=
  ⟨"市、区人民代表大会常务委员会和乡、镇人民代表大会主席团", .standard, "按照就地就近的原则", "通过人大践行全过程人民民主基层实践站、代表联系人民群众平台等，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求"⟩
theorem rule_862463fa6200_30 (e : Evidence) :
    review check_862463fa6200_30 e = .recorded ↔ e.scope check_862463fa6200_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_862463fa6200_30 e = .yes ∧ e.record check_862463fa6200_30.action = .yes ∧
      e.follows check_862463fa6200_30.basis check_862463fa6200_30.action = .yes :=
  recorded_iff check_862463fa6200_30 e
example : tests check_862463fa6200_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十条（节选）　市、区人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_862463fa6200_40 : Rule :=
  ⟨"市、区人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_862463fa6200_40 (e : Evidence) :
    review check_862463fa6200_40 e = .recorded ↔ e.scope check_862463fa6200_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_862463fa6200_40 e = .yes ∧ e.record check_862463fa6200_40.action = .yes ∧
      e.follows check_862463fa6200_40.basis check_862463fa6200_40.action = .yes :=
  recorded_iff check_862463fa6200_40 e
example : tests check_862463fa6200_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第四十五条（节选）　代表活动经费由市、区人民代表大会常务委员会或者乡、镇人民代表大会主席团根据代表活动的实际需要制定计划，列入本级财政预算予以保障，专款专用。
所据情况和办理记录
-/
def check_862463fa6200_45 : Rule :=
  ⟨"代表活动经费由市、区人民代表大会常务委员会或者乡、镇人民代表大会主席团", .circumstance, "根据代表活动的实际需要", "制定计划，列入本级财政预算予以保障，专款专用"⟩
theorem rule_862463fa6200_45 (e : Evidence) :
    review check_862463fa6200_45 e = .recorded ↔ e.scope check_862463fa6200_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_862463fa6200_45 e = .yes ∧ e.record check_862463fa6200_45.action = .yes ∧
      e.follows check_862463fa6200_45.basis check_862463fa6200_45.action = .yes :=
  recorded_iff check_862463fa6200_45 e
example : tests check_862463fa6200_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第四条（节选）　市和区、县的农业、林业、蔬菜、畜牧、渔业、农机、水利、农垦、粮食等行政部门（以下统称农业技术推广行政部门）按照各自的职责，负责有关农业技术推广的实施和管理工作。
授权范围和办理记录
-/
def check_ddc7d9b8d56c_4 : Rule :=
  ⟨"市和区、县的农业、林业、蔬菜、畜牧、渔业、农机、水利、农垦、粮食等行政部门（以下统称农业技术推广行政部门）", .authorization, "按照各自的职责", "负责有关农业技术推广的实施和管理工作"⟩
theorem rule_ddc7d9b8d56c_4 (e : Evidence) :
    review check_ddc7d9b8d56c_4 e = .recorded ↔ e.scope check_ddc7d9b8d56c_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ddc7d9b8d56c_4 e = .yes ∧ e.record check_ddc7d9b8d56c_4.action = .yes ∧
      e.follows check_ddc7d9b8d56c_4.basis check_ddc7d9b8d56c_4.action = .yes :=
  recorded_iff check_ddc7d9b8d56c_4 e
example : tests check_ddc7d9b8d56c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第八条（节选）　村民委员会由主任、副主任和委员共三至七人组成，按照《上海市村民委员会选举办法》选举产生。
明示办理依据和办理记录
-/
def check_0fb7a48fcc14_8 : Rule :=
  ⟨"村民委员会由主任、副主任和委员共三至七人组成，", .standard, "按照《上海市村民委员会选举办法》", "选举产生"⟩
theorem rule_0fb7a48fcc14_8 (e : Evidence) :
    review check_0fb7a48fcc14_8 e = .recorded ↔ e.scope check_0fb7a48fcc14_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0fb7a48fcc14_8 e = .yes ∧ e.record check_0fb7a48fcc14_8.action = .yes ∧
      e.follows check_0fb7a48fcc14_8.basis check_0fb7a48fcc14_8.action = .yes :=
  recorded_iff check_0fb7a48fcc14_8 e
example : tests check_0fb7a48fcc14_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第四条（节选）　各级残疾人联合会依照法律、法规、章程或者接受政府委托，开展残疾人工作，动员社会力量，发展残疾人事业。
授权范围和办理记录
-/
def check_017a46b6a220_4 : Rule :=
  ⟨"各级残疾人联合会", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，动员社会力量，发展残疾人事业"⟩
theorem rule_017a46b6a220_4 (e : Evidence) :
    review check_017a46b6a220_4 e = .recorded ↔ e.scope check_017a46b6a220_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_017a46b6a220_4 e = .yes ∧ e.record check_017a46b6a220_4.action = .yes ∧
      e.follows check_017a46b6a220_4.basis check_017a46b6a220_4.action = .yes :=
  recorded_iff check_017a46b6a220_4 e
example : tests check_017a46b6a220_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第十七条（节选）　特殊教育学校、普通学校或者其他教育机构附设的特教班、残疾人福利企业和社会福利机构等根据需要，设置康复场所，指导和帮助残疾人进行功能、自理能力、劳动技能的训练，为残疾人提供康复服务。
所据情况和办理记录
-/
def check_017a46b6a220_17 : Rule :=
  ⟨"特殊教育学校、普通学校或者其他教育机构附设的特教班、残疾人福利企业和社会福利机构等", .circumstance, "根据需要", "设置康复场所，指导和帮助残疾人进行功能、自理能力、劳动技能的训练，为残疾人提供康复服务"⟩
theorem rule_017a46b6a220_17 (e : Evidence) :
    review check_017a46b6a220_17 e = .recorded ↔ e.scope check_017a46b6a220_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_017a46b6a220_17 e = .yes ∧ e.record check_017a46b6a220_17.action = .yes ∧
      e.follows check_017a46b6a220_17.basis check_017a46b6a220_17.action = .yes :=
  recorded_iff check_017a46b6a220_17 e
example : tests check_017a46b6a220_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第八条（节选）　本市加强市容环境卫生标准化体系建设，按照科学规范、系统完备、结构优化、层次合理、协调配套的要求，编制覆盖市容环境卫生全领域的标准、技术规范、导则、定额等，形成适应精细化管理要求、满足高品质生活需求、彰显上海城乡特色的高水平市容环境卫生标准化体系。
明示办理依据和办理记录
-/
def check_99d08ad3a950_8 : Rule :=
  ⟨"本市加强市容环境卫生标准化体系建设，", .standard, "按照科学规范、系统完备、结构优化、层次合理、协调配套的要求", "编制覆盖市容环境卫生全领域的标准、技术规范、导则、定额等，形成适应精细化管理要求、满足高品质生活需求、彰显上海城乡特色的高水平市容环境卫生标准化体系"⟩
theorem rule_99d08ad3a950_8 (e : Evidence) :
    review check_99d08ad3a950_8 e = .recorded ↔ e.scope check_99d08ad3a950_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_99d08ad3a950_8 e = .yes ∧ e.record check_99d08ad3a950_8.action = .yes ∧
      e.follows check_99d08ad3a950_8.basis check_99d08ad3a950_8.action = .yes :=
  recorded_iff check_99d08ad3a950_8 e
example : tests check_99d08ad3a950_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第十五条（节选）　本市按照产生者付费的原则，建立固体废物处置收费机制，激励资源节约集约利用、固体废物源头减量和循环利用。
明示办理依据和办理记录
-/
def check_041a6a6c507b_15 : Rule :=
  ⟨"本市", .standard, "按照产生者付费的原则", "建立固体废物处置收费机制，激励资源节约集约利用、固体废物源头减量和循环利用"⟩
theorem rule_041a6a6c507b_15 (e : Evidence) :
    review check_041a6a6c507b_15 e = .recorded ↔ e.scope check_041a6a6c507b_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_041a6a6c507b_15 e = .yes ∧ e.record check_041a6a6c507b_15.action = .yes ∧
      e.follows check_041a6a6c507b_15.basis check_041a6a6c507b_15.action = .yes :=
  recorded_iff check_041a6a6c507b_15 e
example : tests check_041a6a6c507b_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三十二条（节选）　市、区标准化行政主管部门、有关行政管理部门依据法定职责，对标准的制定情况进行指导和监督，对标准的实施进行监督检查。
授权范围和办理记录
-/
def check_d4b3f4024383_32 : Rule :=
  ⟨"市、区标准化行政主管部门、有关行政管理部门", .authorization, "依据法定职责", "对标准的制定情况进行指导和监督，对标准的实施进行监督检查"⟩
theorem rule_d4b3f4024383_32 (e : Evidence) :
    review check_d4b3f4024383_32 e = .recorded ↔ e.scope check_d4b3f4024383_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d4b3f4024383_32 e = .yes ∧ e.record check_d4b3f4024383_32.action = .yes ∧
      e.follows check_d4b3f4024383_32.basis check_d4b3f4024383_32.action = .yes :=
  recorded_iff check_d4b3f4024383_32 e
example : tests check_d4b3f4024383_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十九条（节选）　区、乡根据需要设立渔政监督管理机构。
所据情况和办理记录
-/
def check_9902f1bb7bab_19 : Rule :=
  ⟨"区、乡", .circumstance, "根据需要", "设立渔政监督管理机构"⟩
theorem rule_9902f1bb7bab_19 (e : Evidence) :
    review check_9902f1bb7bab_19 e = .recorded ↔ e.scope check_9902f1bb7bab_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9902f1bb7bab_19 e = .yes ∧ e.record check_9902f1bb7bab_19.action = .yes ∧
      e.follows check_9902f1bb7bab_19.basis check_9902f1bb7bab_19.action = .yes :=
  recorded_iff check_9902f1bb7bab_19 e
example : tests check_9902f1bb7bab_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第十七条（节选）　开发区内新兴技术企业的生产、经营性基本建设项目，按照统一规划安排建设。
明示办理依据和办理记录
-/
def check_572b20767c6d_17 : Rule :=
  ⟨"开发区内新兴技术企业的生产、经营性基本建设项目，", .standard, "按照统一规划", "安排建设"⟩
theorem rule_572b20767c6d_17 (e : Evidence) :
    review check_572b20767c6d_17 e = .recorded ↔ e.scope check_572b20767c6d_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_572b20767c6d_17 e = .yes ∧ e.record check_572b20767c6d_17.action = .yes ∧
      e.follows check_572b20767c6d_17.basis check_572b20767c6d_17.action = .yes :=
  recorded_iff check_572b20767c6d_17 e
example : tests check_572b20767c6d_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二十五条（节选）　对宅基地住房符合危旧房改造条件的农村最低生活保障家庭、分散供养的特困人员，按照规定标准，给予相应的改造资金补助。
明示办理依据和办理记录
-/
def check_f63336d1b683_25 : Rule :=
  ⟨"对宅基地住房符合危旧房改造条件的农村最低生活保障家庭、分散供养的特困人员，", .standard, "按照规定标准", "给予相应的改造资金补助"⟩
theorem rule_f63336d1b683_25 (e : Evidence) :
    review check_f63336d1b683_25 e = .recorded ↔ e.scope check_f63336d1b683_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f63336d1b683_25 e = .yes ∧ e.record check_f63336d1b683_25.action = .yes ∧
      e.follows check_f63336d1b683_25.basis check_f63336d1b683_25.action = .yes :=
  recorded_iff check_f63336d1b683_25 e
example : tests check_f63336d1b683_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十二条（节选）　市、区红十字会根据工作需要明确承担监事会日常工作的人员。
所据情况和办理记录
-/
def check_ed8919f13dc8_12 : Rule :=
  ⟨"市、区红十字会", .circumstance, "根据工作需要", "明确承担监事会日常工作的人员"⟩
theorem rule_ed8919f13dc8_12 (e : Evidence) :
    review check_ed8919f13dc8_12 e = .recorded ↔ e.scope check_ed8919f13dc8_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ed8919f13dc8_12 e = .yes ∧ e.record check_ed8919f13dc8_12.action = .yes ∧
      e.follows check_ed8919f13dc8_12.basis check_ed8919f13dc8_12.action = .yes :=
  recorded_iff check_ed8919f13dc8_12 e
example : tests check_ed8919f13dc8_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第八条（节选）　开发区公司按照市人民政府批准的发展规划，负责本开发区内的基础设施建设、土地房产经营，协助投资者兴办企业，并帮助联系水、电、气、通信等公用设施的供应工作。
明示办理依据和办理记录
-/
def check_7e9c7fa3b794_8 : Rule :=
  ⟨"开发区公司", .standard, "按照市人民政府批准的发展规划", "负责本开发区内的基础设施建设、土地房产经营，协助投资者兴办企业，并帮助联系水、电、气、通信等公用设施的供应工作"⟩
theorem rule_7e9c7fa3b794_8 (e : Evidence) :
    review check_7e9c7fa3b794_8 e = .recorded ↔ e.scope check_7e9c7fa3b794_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e9c7fa3b794_8 e = .yes ∧ e.record check_7e9c7fa3b794_8.action = .yes ∧
      e.follows check_7e9c7fa3b794_8.basis check_7e9c7fa3b794_8.action = .yes :=
  recorded_iff check_7e9c7fa3b794_8 e
example : tests check_7e9c7fa3b794_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第五条（节选）　区住房城乡建设管理部门按照职责分工，负责本行政区域内绿色建筑活动的相关监督管理工作。
授权范围和办理记录
-/
def check_83b95ecc25f1_5 : Rule :=
  ⟨"区住房城乡建设管理部门", .authorization, "按照职责分工", "负责本行政区域内绿色建筑活动的相关监督管理工作"⟩
theorem rule_83b95ecc25f1_5 (e : Evidence) :
    review check_83b95ecc25f1_5 e = .recorded ↔ e.scope check_83b95ecc25f1_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_83b95ecc25f1_5 e = .yes ∧ e.record check_83b95ecc25f1_5.action = .yes ∧
      e.follows check_83b95ecc25f1_5.basis check_83b95ecc25f1_5.action = .yes :=
  recorded_iff check_83b95ecc25f1_5 e
example : tests check_83b95ecc25f1_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第四条（节选）　国家海事管理等机构按照法律、行政法规的规定，承担航道管理相关职责。
明示办理依据和办理记录
-/
def check_3b2b686147cd_4 : Rule :=
  ⟨"国家海事管理等机构", .standard, "按照法律、行政法规的规定", "承担航道管理相关职责"⟩
theorem rule_3b2b686147cd_4 (e : Evidence) :
    review check_3b2b686147cd_4 e = .recorded ↔ e.scope check_3b2b686147cd_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3b2b686147cd_4 e = .yes ∧ e.record check_3b2b686147cd_4.action = .yes ∧
      e.follows check_3b2b686147cd_4.basis check_3b2b686147cd_4.action = .yes :=
  recorded_iff check_3b2b686147cd_4 e
example : tests check_3b2b686147cd_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第三条（节选）　街道办事处在中国共产党街道工作委员会的领导下，按照职能清晰、权责一致、运转协调、保障有力、依法高效的原则履行职能。
明示办理依据和办理记录
-/
def check_bc3d8a37042e_3 : Rule :=
  ⟨"街道办事处在中国共产党街道工作委员会的领导下，", .standard, "按照职能清晰、权责一致、运转协调、保障有力、依法高效的原则", "履行职能"⟩
theorem rule_bc3d8a37042e_3 (e : Evidence) :
    review check_bc3d8a37042e_3 e = .recorded ↔ e.scope check_bc3d8a37042e_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_bc3d8a37042e_3 e = .yes ∧ e.record check_bc3d8a37042e_3.action = .yes ∧
      e.follows check_bc3d8a37042e_3.basis check_bc3d8a37042e_3.action = .yes :=
  recorded_iff check_bc3d8a37042e_3 e
example : tests check_bc3d8a37042e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第四十一条（节选）　企业分支机构经企业法定代表人同意，与本分支机构的职工就劳动关系有关事项进行集体协商和签订、履行集体合同的，依照本条例执行。
明示办理依据和办理记录
-/
def check_1a6e6038a7bd_41 : Rule :=
  ⟨"企业分支机构经企业法定代表人同意，与本分支机构的职工就劳动关系有关事项进行集体协商和签订、履行集体合同的，", .standard, "依照本条例", "执行"⟩
theorem rule_1a6e6038a7bd_41 (e : Evidence) :
    review check_1a6e6038a7bd_41 e = .recorded ↔ e.scope check_1a6e6038a7bd_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1a6e6038a7bd_41 e = .yes ∧ e.record check_1a6e6038a7bd_41.action = .yes ∧
      e.follows check_1a6e6038a7bd_41.basis check_1a6e6038a7bd_41.action = .yes :=
  recorded_iff check_1a6e6038a7bd_41 e
example : tests check_1a6e6038a7bd_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第七条（节选）　本市非物质文化遗产保护协会及其他相关社会组织按照各自章程，开展非物质文化遗产保护以及相关的学术交流、咨询服务、权益维护等工作。
明示办理依据和办理记录
-/
def check_866ab8169fa6_7 : Rule :=
  ⟨"本市非物质文化遗产保护协会及其他相关社会组织", .standard, "按照各自章程", "开展非物质文化遗产保护以及相关的学术交流、咨询服务、权益维护等工作"⟩
theorem rule_866ab8169fa6_7 (e : Evidence) :
    review check_866ab8169fa6_7 e = .recorded ↔ e.scope check_866ab8169fa6_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_866ab8169fa6_7 e = .yes ∧ e.record check_866ab8169fa6_7.action = .yes ∧
      e.follows check_866ab8169fa6_7.basis check_866ab8169fa6_7.action = .yes :=
  recorded_iff check_866ab8169fa6_7 e
example : tests check_866ab8169fa6_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十六条（节选）　对清单之外的跨境服务贸易，按照内外一致的原则管理。
明示办理依据和办理记录
-/
def check_cfdad18b2283_16 : Rule :=
  ⟨"对清单之外的跨境服务贸易，", .standard, "按照内外一致的原则", "管理"⟩
theorem rule_cfdad18b2283_16 (e : Evidence) :
    review check_cfdad18b2283_16 e = .recorded ↔ e.scope check_cfdad18b2283_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cfdad18b2283_16 e = .yes ∧ e.record check_cfdad18b2283_16.action = .yes ∧
      e.follows check_cfdad18b2283_16.basis check_cfdad18b2283_16.action = .yes :=
  recorded_iff check_cfdad18b2283_16 e
example : tests check_cfdad18b2283_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
