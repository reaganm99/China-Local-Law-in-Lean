import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第七十二条（节选）　国务院批准的自贸试验区扩展区域，按照本条例执行。
明示办理依据和办理记录
-/
def check_3add263d9e0c_72 : Rule :=
  ⟨"国务院批准的自贸试验区扩展区域，", .standard, "按照本条例", "执行"⟩
theorem rule_3add263d9e0c_72 (e : Evidence) :
    review check_3add263d9e0c_72 e = .recorded ↔ e.scope check_3add263d9e0c_72.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3add263d9e0c_72 e = .yes ∧ e.record check_3add263d9e0c_72.action = .yes ∧
      e.follows check_3add263d9e0c_72.basis check_3add263d9e0c_72.action = .yes :=
  recorded_iff check_3add263d9e0c_72 e
example : tests check_3add263d9e0c_72 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第二十九条（节选）　乡镇人民代表大会根据工作需要设立办公室，配备专职工作人员，在主席团领导下开展工作。
所据情况和办理记录
-/
def check_b2708d2804de_29 : Rule :=
  ⟨"乡镇人民代表大会", .circumstance, "根据工作需要", "设立办公室，配备专职工作人员，在主席团领导下开展工作"⟩
theorem rule_b2708d2804de_29 (e : Evidence) :
    review check_b2708d2804de_29 e = .recorded ↔ e.scope check_b2708d2804de_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b2708d2804de_29 e = .yes ∧ e.record check_b2708d2804de_29.action = .yes ∧
      e.follows check_b2708d2804de_29.basis check_b2708d2804de_29.action = .yes :=
  recorded_iff check_b2708d2804de_29 e
example : tests check_b2708d2804de_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省云台山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
原文节选
第三条（节选）　保护区的具体界线由连云港市人民政府（以下简称市人民政府）根据风景区总体规划划定并公布。
明示办理依据和办理记录
-/
def check_e5b45b057b67_3 : Rule :=
  ⟨"保护区的具体界线由连云港市人民政府（以下简称市人民政府）", .standard, "根据风景区总体规划", "划定并公布"⟩
theorem rule_e5b45b057b67_3 (e : Evidence) :
    review check_e5b45b057b67_3 e = .recorded ↔ e.scope check_e5b45b057b67_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e5b45b057b67_3 e = .yes ∧ e.record check_e5b45b057b67_3.action = .yes ∧
      e.follows check_e5b45b057b67_3.basis check_e5b45b057b67_3.action = .yes :=
  recorded_iff check_e5b45b057b67_3 e
example : tests check_e5b45b057b67_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第十四条（节选）　常务委员会举行会议时，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_4ed353778875_14 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_4ed353778875_14 (e : Evidence) :
    review check_4ed353778875_14 e = .recorded ↔ e.scope check_4ed353778875_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4ed353778875_14 e = .yes ∧ e.record check_4ed353778875_14.action = .yes ∧
      e.follows check_4ed353778875_14.basis check_4ed353778875_14.action = .yes :=
  recorded_iff check_4ed353778875_14 e
example : tests check_4ed353778875_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四条（节选）　省人民代表大会行使职权，坚持严格依法办事，依照法定权限，遵循法定程序。
授权范围和办理记录
-/
def check_294b2a91c307_4 : Rule :=
  ⟨"省人民代表大会行使职权，坚持严格依法办事，", .authorization, "依照法定权限", "遵循法定程序"⟩
theorem rule_294b2a91c307_4 (e : Evidence) :
    review check_294b2a91c307_4 e = .recorded ↔ e.scope check_294b2a91c307_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_294b2a91c307_4 e = .yes ∧ e.record check_294b2a91c307_4.action = .yes ∧
      e.follows check_294b2a91c307_4.basis check_294b2a91c307_4.action = .yes :=
  recorded_iff check_294b2a91c307_4 e
example : tests check_294b2a91c307_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第七条（节选）　本省与上海市、浙江省、安徽省按照国家规定推进电子证照、电子印章、电子签名等跨省域、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围。
明示办理依据和办理记录
-/
def check_1339a8b75b42_7 : Rule :=
  ⟨"本省与上海市、浙江省、安徽省", .standard, "按照国家规定", "推进电子证照、电子印章、电子签名等跨省域、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围"⟩
theorem rule_1339a8b75b42_7 (e : Evidence) :
    review check_1339a8b75b42_7 e = .recorded ↔ e.scope check_1339a8b75b42_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1339a8b75b42_7 e = .yes ∧ e.record check_1339a8b75b42_7.action = .yes ∧
      e.follows check_1339a8b75b42_7.basis check_1339a8b75b42_7.action = .yes :=
  recorded_iff check_1339a8b75b42_7 e
example : tests check_1339a8b75b42_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第三十二条（节选）　台湾同胞投资者以其在其他国家、地区所有或者控制的企业、其他经济组织在本省投资的，依照本条例执行。
明示办理依据和办理记录
-/
def check_0ceedc21338d_32 : Rule :=
  ⟨"台湾同胞投资者以其在其他国家、地区所有或者控制的企业、其他经济组织在本省投资的，", .standard, "依照本条例", "执行"⟩
theorem rule_0ceedc21338d_32 (e : Evidence) :
    review check_0ceedc21338d_32 e = .recorded ↔ e.scope check_0ceedc21338d_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0ceedc21338d_32 e = .yes ∧ e.record check_0ceedc21338d_32.action = .yes ∧
      e.follows check_0ceedc21338d_32.basis check_0ceedc21338d_32.action = .yes :=
  recorded_iff check_0ceedc21338d_32 e
example : tests check_0ceedc21338d_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第七条（节选）　港澳投资者在本省投资设立企业或者注册登记个体工商户，依照法定条件和程序办理相关手续。
明示办理依据和办理记录
-/
def check_9387840c209b_7 : Rule :=
  ⟨"港澳投资者在本省投资设立企业或者注册登记个体工商户，", .standard, "依照法定条件和程序", "办理相关手续"⟩
theorem rule_9387840c209b_7 (e : Evidence) :
    review check_9387840c209b_7 e = .recorded ↔ e.scope check_9387840c209b_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9387840c209b_7 e = .yes ∧ e.record check_9387840c209b_7.action = .yes ∧
      e.follows check_9387840c209b_7.basis check_9387840c209b_7.action = .yes :=
  recorded_iff check_9387840c209b_7 e
example : tests check_9387840c209b_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第五十六条（节选）　开发区管理机构按照本级人民政府规定的职责做好本区域内的农村公路相关工作。
授权范围和办理记录
-/
def check_d1053381eeca_56 : Rule :=
  ⟨"开发区管理机构", .authorization, "按照本级人民政府规定的职责", "做好本区域内的农村公路相关工作"⟩
theorem rule_d1053381eeca_56 (e : Evidence) :
    review check_d1053381eeca_56 e = .recorded ↔ e.scope check_d1053381eeca_56.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d1053381eeca_56 e = .yes ∧ e.record check_d1053381eeca_56.action = .yes ∧
      e.follows check_d1053381eeca_56.basis check_d1053381eeca_56.action = .yes :=
  recorded_iff check_d1053381eeca_56 e
example : tests check_d1053381eeca_56 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第三十四条（节选）　供水规划和建设、水源保护和水质管理、设施管理和维护、经营服务和节水管理，按照《江苏省城乡供水管理条例》执行。
明示办理依据和办理记录
-/
def check_f9e081984c0b_34 : Rule :=
  ⟨"供水规划和建设、水源保护和水质管理、设施管理和维护、经营服务和节水管理，", .standard, "按照《江苏省城乡供水管理条例》", "执行"⟩
theorem rule_f9e081984c0b_34 (e : Evidence) :
    review check_f9e081984c0b_34 e = .recorded ↔ e.scope check_f9e081984c0b_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f9e081984c0b_34 e = .yes ∧ e.record check_f9e081984c0b_34.action = .yes ∧
      e.follows check_f9e081984c0b_34.basis check_f9e081984c0b_34.action = .yes :=
  recorded_iff check_f9e081984c0b_34 e
example : tests check_f9e081984c0b_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第二条（节选）　国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，依照本条例执行。
明示办理依据和办理记录
-/
def check_8878110c6bcf_2 : Rule :=
  ⟨"国家机关、事业单位、社会团体和与其建立劳动关系的劳动者，订立、履行、变更、解除或者终止劳动合同，", .standard, "依照本条例", "执行"⟩
theorem rule_8878110c6bcf_2 (e : Evidence) :
    review check_8878110c6bcf_2 e = .recorded ↔ e.scope check_8878110c6bcf_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8878110c6bcf_2 e = .yes ∧ e.record check_8878110c6bcf_2.action = .yes ∧
      e.follows check_8878110c6bcf_2.basis check_8878110c6bcf_2.action = .yes :=
  recorded_iff check_8878110c6bcf_2 e
example : tests check_8878110c6bcf_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第三十三条（节选）　计发经济补偿的月工资标准为劳动者在劳动合同解除或者终止前十二个月的月平均工资，月平均工资低于当地最低工资标准的，按照最低工资标准确定。
明示办理依据和办理记录
-/
def check_8878110c6bcf_33 : Rule :=
  ⟨"计发经济补偿的月工资标准为劳动者在劳动合同解除或者终止前十二个月的月平均工资，月平均工资低于当地最低工资标准的，", .standard, "按照最低工资标准", "确定"⟩
theorem rule_8878110c6bcf_33 (e : Evidence) :
    review check_8878110c6bcf_33 e = .recorded ↔ e.scope check_8878110c6bcf_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8878110c6bcf_33 e = .yes ∧ e.record check_8878110c6bcf_33.action = .yes ∧
      e.follows check_8878110c6bcf_33.basis check_8878110c6bcf_33.action = .yes :=
  recorded_iff check_8878110c6bcf_33 e
example : tests check_8878110c6bcf_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二十六条（节选）　按照平等互利、保护知识产权、尊重国际惯例的原则，开展各种形式的高新技术的国际合作与交流。
明示办理依据和办理记录
-/
def check_84326c0042c0_26 : Rule :=
  ⟨"", .standard, "按照平等互利、保护知识产权、尊重国际惯例的原则", "开展各种形式的高新技术的国际合作与交流"⟩
theorem rule_84326c0042c0_26 (e : Evidence) :
    review check_84326c0042c0_26 e = .recorded ↔ e.scope check_84326c0042c0_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84326c0042c0_26 e = .yes ∧ e.record check_84326c0042c0_26.action = .yes ∧
      e.follows check_84326c0042c0_26.basis check_84326c0042c0_26.action = .yes :=
  recorded_iff check_84326c0042c0_26 e
example : tests check_84326c0042c0_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第三十八条（节选）　人大常委会任命的国家机关工作人员，根据年度监督工作计划的安排，向人大常委会报告履行职责的情况。
明示办理依据和办理记录
-/
def check_b945cfbd49e3_38 : Rule :=
  ⟨"人大常委会任命的国家机关工作人员，", .standard, "根据年度监督工作计划的安排", "向人大常委会报告履行职责的情况"⟩
theorem rule_b945cfbd49e3_38 (e : Evidence) :
    review check_b945cfbd49e3_38 e = .recorded ↔ e.scope check_b945cfbd49e3_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b945cfbd49e3_38 e = .yes ∧ e.record check_b945cfbd49e3_38.action = .yes ∧
      e.follows check_b945cfbd49e3_38.basis check_b945cfbd49e3_38.action = .yes :=
  recorded_iff check_b945cfbd49e3_38 e
example : tests check_b945cfbd49e3_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第七条（节选）　各级人民代表大会专门委员会、人民代表大会常务委员会其他工作机构（以下统称相关委员会）依据各自职责，负责对同本委员会有关的规范性文件开展审查等工作。
授权范围和办理记录
-/
def check_9e5d8d8cfb92_7 : Rule :=
  ⟨"各级人民代表大会专门委员会、人民代表大会常务委员会其他工作机构（以下统称相关委员会）", .authorization, "依据各自职责", "负责对同本委员会有关的规范性文件开展审查等工作"⟩
theorem rule_9e5d8d8cfb92_7 (e : Evidence) :
    review check_9e5d8d8cfb92_7 e = .recorded ↔ e.scope check_9e5d8d8cfb92_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e5d8d8cfb92_7 e = .yes ∧ e.record check_9e5d8d8cfb92_7.action = .yes ∧
      e.follows check_9e5d8d8cfb92_7.basis check_9e5d8d8cfb92_7.action = .yes :=
  recorded_iff check_9e5d8d8cfb92_7 e
example : tests check_9e5d8d8cfb92_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第六条（节选）　高等学校等单位设立的社科联组织，依照章程开展哲学社会科学促进相关工作。
明示办理依据和办理记录
-/
def check_2d0a2d9c3018_6 : Rule :=
  ⟨"高等学校等单位设立的社科联组织，", .standard, "依照章程", "开展哲学社会科学促进相关工作"⟩
theorem rule_2d0a2d9c3018_6 (e : Evidence) :
    review check_2d0a2d9c3018_6 e = .recorded ↔ e.scope check_2d0a2d9c3018_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2d0a2d9c3018_6 e = .yes ∧ e.record check_2d0a2d9c3018_6.action = .yes ∧
      e.follows check_2d0a2d9c3018_6.basis check_2d0a2d9c3018_6.action = .yes :=
  recorded_iff check_2d0a2d9c3018_6 e
example : tests check_2d0a2d9c3018_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第三十一条（节选）　（三）按照有关规定设置生活垃圾分类收集点和收集容器，并保持生活垃圾分类收集容器正常使用和周边清洁。
明示办理依据和办理记录
-/
def check_b3896a6eb331_31 : Rule :=
  ⟨"（三）", .standard, "按照有关规定", "设置生活垃圾分类收集点和收集容器，并保持生活垃圾分类收集容器正常使用和周边清洁"⟩
theorem rule_b3896a6eb331_31 (e : Evidence) :
    review check_b3896a6eb331_31 e = .recorded ↔ e.scope check_b3896a6eb331_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b3896a6eb331_31 e = .yes ∧ e.record check_b3896a6eb331_31.action = .yes ∧
      e.follows check_b3896a6eb331_31.basis check_b3896a6eb331_31.action = .yes :=
  recorded_iff check_b3896a6eb331_31 e
example : tests check_b3896a6eb331_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十九条（节选）　对见义勇为群体的奖励和保护，依照本条例执行。
明示办理依据和办理记录
-/
def check_2e4bcff4c1f2_49 : Rule :=
  ⟨"对见义勇为群体的奖励和保护，", .standard, "依照本条例", "执行"⟩
theorem rule_2e4bcff4c1f2_49 (e : Evidence) :
    review check_2e4bcff4c1f2_49 e = .recorded ↔ e.scope check_2e4bcff4c1f2_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2e4bcff4c1f2_49 e = .yes ∧ e.record check_2e4bcff4c1f2_49.action = .yes ∧
      e.follows check_2e4bcff4c1f2_49.basis check_2e4bcff4c1f2_49.action = .yes :=
  recorded_iff check_2e4bcff4c1f2_49 e
example : tests check_2e4bcff4c1f2_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第十一条（节选）　村民委员会的选举依照《中华人民共和国村民委员会组织法》、《江苏省村民委员会选举办法》执行。
明示办理依据和办理记录
-/
def check_390bd60ff713_11 : Rule :=
  ⟨"村民委员会的选举", .standard, "依照《中华人民共和国村民委员会组织法》、《江苏省村民委员会选举办法》", "执行"⟩
theorem rule_390bd60ff713_11 (e : Evidence) :
    review check_390bd60ff713_11 e = .recorded ↔ e.scope check_390bd60ff713_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_390bd60ff713_11 e = .yes ∧ e.record check_390bd60ff713_11.action = .yes ∧
      e.follows check_390bd60ff713_11.basis check_390bd60ff713_11.action = .yes :=
  recorded_iff check_390bd60ff713_11 e
example : tests check_390bd60ff713_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第八条（节选）　人大街道工委根据工作需要设立办公室，配备专职工作人员，在人大街道工委领导下开展工作。
所据情况和办理记录
-/
def check_123c48696ff8_8 : Rule :=
  ⟨"人大街道工委", .circumstance, "根据工作需要", "设立办公室，配备专职工作人员，在人大街道工委领导下开展工作"⟩
theorem rule_123c48696ff8_8 (e : Evidence) :
    review check_123c48696ff8_8 e = .recorded ↔ e.scope check_123c48696ff8_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_123c48696ff8_8 e = .yes ∧ e.record check_123c48696ff8_8.action = .yes ∧
      e.follows check_123c48696ff8_8.basis check_123c48696ff8_8.action = .yes :=
  recorded_iff check_123c48696ff8_8 e
example : tests check_123c48696ff8_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第五条（节选）　县级以上地方人民政府其他相关部门，按照各自职责负责循环经济的监督管理工作。
授权范围和办理记录
-/
def check_e3de8dab7a2d_5 : Rule :=
  ⟨"县级以上地方人民政府其他相关部门，", .authorization, "按照各自职责", "负责循环经济的监督管理工作"⟩
theorem rule_e3de8dab7a2d_5 (e : Evidence) :
    review check_e3de8dab7a2d_5 e = .recorded ↔ e.scope check_e3de8dab7a2d_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e3de8dab7a2d_5 e = .yes ∧ e.record check_e3de8dab7a2d_5.action = .yes ∧
      e.follows check_e3de8dab7a2d_5.basis check_e3de8dab7a2d_5.action = .yes :=
  recorded_iff check_e3de8dab7a2d_5 e
example : tests check_e3de8dab7a2d_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第五十二条（节选）　政府组织志愿服务组织、志愿者到省外、境外开展志愿服务活动，符合本条例规定的奖励、优待情形的，依照本条例执行。
明示办理依据和办理记录
-/
def check_1baaeea07f40_52 : Rule :=
  ⟨"政府组织志愿服务组织、志愿者到省外、境外开展志愿服务活动，符合本条例规定的奖励、优待情形的，", .standard, "依照本条例", "执行"⟩
theorem rule_1baaeea07f40_52 (e : Evidence) :
    review check_1baaeea07f40_52 e = .recorded ↔ e.scope check_1baaeea07f40_52.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1baaeea07f40_52 e = .yes ∧ e.record check_1baaeea07f40_52.action = .yes ∧
      e.follows check_1baaeea07f40_52.basis check_1baaeea07f40_52.action = .yes :=
  recorded_iff check_1baaeea07f40_52 e
example : tests check_1baaeea07f40_52 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第十五条（节选）　高排放非道路移动机械的范围由省人民政府结合大气污染防治工作需要，根据国家有关要求确定，并向社会公布。
明示办理依据和办理记录
-/
def check_8efdf5b0b9d4_15 : Rule :=
  ⟨"高排放非道路移动机械的范围由省人民政府结合大气污染防治工作需要，", .standard, "根据国家有关要求", "确定，并向社会公布"⟩
theorem rule_8efdf5b0b9d4_15 (e : Evidence) :
    review check_8efdf5b0b9d4_15 e = .recorded ↔ e.scope check_8efdf5b0b9d4_15.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8efdf5b0b9d4_15 e = .yes ∧ e.record check_8efdf5b0b9d4_15.action = .yes ∧
      e.follows check_8efdf5b0b9d4_15.basis check_8efdf5b0b9d4_15.action = .yes :=
  recorded_iff check_8efdf5b0b9d4_15 e
example : tests check_8efdf5b0b9d4_15 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十七条（节选）　交通运输主管部门会同有关部门依据相关规划对通用机场建设进行指导和协调。
明示办理依据和办理记录
-/
def check_7995fee0d640_37 : Rule :=
  ⟨"交通运输主管部门会同有关部门", .standard, "依据相关规划", "对通用机场建设进行指导和协调"⟩
theorem rule_7995fee0d640_37 (e : Evidence) :
    review check_7995fee0d640_37 e = .recorded ↔ e.scope check_7995fee0d640_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7995fee0d640_37 e = .yes ∧ e.record check_7995fee0d640_37.action = .yes ∧
      e.follows check_7995fee0d640_37.basis check_7995fee0d640_37.action = .yes :=
  recorded_iff check_7995fee0d640_37 e
example : tests check_7995fee0d640_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第八条（节选）　地方各级气象主管机构所属的气象台站按照职责承担气候资源的探测任务。
授权范围和办理记录
-/
def check_e79c9ce463b2_8 : Rule :=
  ⟨"地方各级气象主管机构所属的气象台站", .authorization, "按照职责", "承担气候资源的探测任务"⟩
theorem rule_e79c9ce463b2_8 (e : Evidence) :
    review check_e79c9ce463b2_8 e = .recorded ↔ e.scope check_e79c9ce463b2_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e79c9ce463b2_8 e = .yes ∧ e.record check_e79c9ce463b2_8.action = .yes ∧
      e.follows check_e79c9ce463b2_8.basis check_e79c9ce463b2_8.action = .yes :=
  recorded_iff check_e79c9ce463b2_8 e
example : tests check_e79c9ce463b2_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第二十三条（节选）　生态环境主管部门会同同级水行政等有关部门，按照流域综合规划、水资源保护规划和经济社会发展要求，编制江河、湖泊的水功能区划。
明示办理依据和办理记录
-/
def check_2ec49ccdef84_23 : Rule :=
  ⟨"生态环境主管部门会同同级水行政等有关部门，", .standard, "按照流域综合规划、水资源保护规划和经济社会发展要求", "编制江河、湖泊的水功能区划"⟩
theorem rule_2ec49ccdef84_23 (e : Evidence) :
    review check_2ec49ccdef84_23 e = .recorded ↔ e.scope check_2ec49ccdef84_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2ec49ccdef84_23 e = .yes ∧ e.record check_2ec49ccdef84_23.action = .yes ∧
      e.follows check_2ec49ccdef84_23.basis check_2ec49ccdef84_23.action = .yes :=
  recorded_iff check_2ec49ccdef84_23 e
example : tests check_2ec49ccdef84_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第四条（节选）　县级以上地方人民政府其他有关部门按照本级人民政府规定的职责分工，负责本部门有关的测绘地理信息工作。
授权范围和办理记录
-/
def check_c6c452e0011e_4 : Rule :=
  ⟨"县级以上地方人民政府其他有关部门", .authorization, "按照本级人民政府规定的职责分工", "负责本部门有关的测绘地理信息工作"⟩
theorem rule_c6c452e0011e_4 (e : Evidence) :
    review check_c6c452e0011e_4 e = .recorded ↔ e.scope check_c6c452e0011e_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c6c452e0011e_4 e = .yes ∧ e.record check_c6c452e0011e_4.action = .yes ∧
      e.follows check_c6c452e0011e_4.basis check_c6c452e0011e_4.action = .yes :=
  recorded_iff check_c6c452e0011e_4 e
example : tests check_c6c452e0011e_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第四条（节选）　县级以上地方人民政府其他有关部门，按照各自职责，负责物业管理活动的有关监督管理工作。
授权范围和办理记录
-/
def check_4ba1afce5484_4 : Rule :=
  ⟨"县级以上地方人民政府其他有关部门，", .authorization, "按照各自职责", "负责物业管理活动的有关监督管理工作"⟩
theorem rule_4ba1afce5484_4 (e : Evidence) :
    review check_4ba1afce5484_4 e = .recorded ↔ e.scope check_4ba1afce5484_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4ba1afce5484_4 e = .yes ∧ e.record check_4ba1afce5484_4.action = .yes ∧
      e.follows check_4ba1afce5484_4.basis check_4ba1afce5484_4.action = .yes :=
  recorded_iff check_4ba1afce5484_4 e
example : tests check_4ba1afce5484_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第二十一条（节选）　公共信用信息工作机构在社会信用综合管理部门领导或者指导下，按照全省统一的公共信用信息系统建设规范，具体负责公共信用信息系统的建设、运行和管理等工作，开展公共信用信息归集共享、应用服务及相关管理工作。
明示办理依据和办理记录
-/
def check_1e7b9c7ee0a1_21 : Rule :=
  ⟨"公共信用信息工作机构在社会信用综合管理部门领导或者指导下，", .standard, "按照全省统一的公共信用信息系统建设规范", "具体负责公共信用信息系统的建设、运行和管理等工作，开展公共信用信息归集共享、应用服务及相关管理工作"⟩
theorem rule_1e7b9c7ee0a1_21 (e : Evidence) :
    review check_1e7b9c7ee0a1_21 e = .recorded ↔ e.scope check_1e7b9c7ee0a1_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1e7b9c7ee0a1_21 e = .yes ∧ e.record check_1e7b9c7ee0a1_21.action = .yes ∧
      e.follows check_1e7b9c7ee0a1_21.basis check_1e7b9c7ee0a1_21.action = .yes :=
  recorded_iff check_1e7b9c7ee0a1_21 e
example : tests check_1e7b9c7ee0a1_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第三条（节选）　县级以上地方红十字会和红十字会基层组织依照法律、法规和中国红十字会章程开展工作。
明示办理依据和办理记录
-/
def check_b65dfe32da79_3 : Rule :=
  ⟨"县级以上地方红十字会和红十字会基层组织", .standard, "依照法律、法规和中国红十字会章程", "开展工作"⟩
theorem rule_b65dfe32da79_3 (e : Evidence) :
    review check_b65dfe32da79_3 e = .recorded ↔ e.scope check_b65dfe32da79_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b65dfe32da79_3 e = .yes ∧ e.record check_b65dfe32da79_3.action = .yes ∧
      e.follows check_b65dfe32da79_3.basis check_b65dfe32da79_3.action = .yes :=
  recorded_iff check_b65dfe32da79_3 e
example : tests check_b65dfe32da79_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第五条（节选）　乡镇人民政府、街道办事处按照职责做好本区域内红色资源保护利用工作。
授权范围和办理记录
-/
def check_0b778cd6cc46_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .authorization, "按照职责", "做好本区域内红色资源保护利用工作"⟩
theorem rule_0b778cd6cc46_5 (e : Evidence) :
    review check_0b778cd6cc46_5 e = .recorded ↔ e.scope check_0b778cd6cc46_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0b778cd6cc46_5 e = .yes ∧ e.record check_0b778cd6cc46_5.action = .yes ∧
      e.follows check_0b778cd6cc46_5.basis check_0b778cd6cc46_5.action = .yes :=
  recorded_iff check_0b778cd6cc46_5 e
example : tests check_0b778cd6cc46_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第三十二条（节选）　县级以上地方人民政府有关部门根据各自职责和统计任务的需要，设立从事统计工作的机构或者明确承担综合统计工作职责的机构，配备相适应的统计人员，并指定统计负责人，在本级人民政府统计机构的指导下负责本部门、本行业的统计工作。
所据情况和办理记录
-/
def check_b2af5621c42d_32 : Rule :=
  ⟨"县级以上地方人民政府有关部门", .circumstance, "根据各自职责和统计任务的需要", "设立从事统计工作的机构或者明确承担综合统计工作职责的机构，配备相适应的统计人员，并指定统计负责人，在本级人民政府统计机构的指导下负责本部门、本行业的统计工作"⟩
theorem rule_b2af5621c42d_32 (e : Evidence) :
    review check_b2af5621c42d_32 e = .recorded ↔ e.scope check_b2af5621c42d_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b2af5621c42d_32 e = .yes ∧ e.record check_b2af5621c42d_32.action = .yes ∧
      e.follows check_b2af5621c42d_32.basis check_b2af5621c42d_32.action = .yes :=
  recorded_iff check_b2af5621c42d_32 e
example : tests check_b2af5621c42d_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第六条（节选）　乡镇人民政府、街道办事处协助上级人民政府有关部门或者依照授权履行职业病防治监督管理职责。
授权范围和办理记录
-/
def check_c8722aaca1a0_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处协助上级人民政府有关部门或者", .authorization, "依照授权", "履行职业病防治监督管理职责"⟩
theorem rule_c8722aaca1a0_6 (e : Evidence) :
    review check_c8722aaca1a0_6 e = .recorded ↔ e.scope check_c8722aaca1a0_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c8722aaca1a0_6 e = .yes ∧ e.record check_c8722aaca1a0_6.action = .yes ∧
      e.follows check_c8722aaca1a0_6.basis check_c8722aaca1a0_6.action = .yes :=
  recorded_iff check_c8722aaca1a0_6 e
example : tests check_c8722aaca1a0_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第十八条（节选）　有关部门根据职责依法对相关中介机构及其从业人员、行业协会进行监督。
授权范围和办理记录
-/
def check_4f7a9ca15ba2_18 : Rule :=
  ⟨"有关部门", .authorization, "根据职责", "依法对相关中介机构及其从业人员、行业协会进行监督"⟩
theorem rule_4f7a9ca15ba2_18 (e : Evidence) :
    review check_4f7a9ca15ba2_18 e = .recorded ↔ e.scope check_4f7a9ca15ba2_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4f7a9ca15ba2_18 e = .yes ∧ e.record check_4f7a9ca15ba2_18.action = .yes ∧
      e.follows check_4f7a9ca15ba2_18.basis check_4f7a9ca15ba2_18.action = .yes :=
  recorded_iff check_4f7a9ca15ba2_18 e
example : tests check_4f7a9ca15ba2_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第四条（节选）　防洪经费按照各级政府投入与受益者合理承担相结合的原则依法筹集。
明示办理依据和办理记录
-/
def check_3744af96fb70_4 : Rule :=
  ⟨"防洪经费", .standard, "按照各级政府投入与受益者合理承担相结合的原则", "依法筹集"⟩
theorem rule_3744af96fb70_4 (e : Evidence) :
    review check_3744af96fb70_4 e = .recorded ↔ e.scope check_3744af96fb70_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3744af96fb70_4 e = .yes ∧ e.record check_3744af96fb70_4.action = .yes ∧
      e.follows check_3744af96fb70_4.basis check_3744af96fb70_4.action = .yes :=
  recorded_iff check_3744af96fb70_4 e
example : tests check_3744af96fb70_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第二十三条（节选）　县级以上地方人民政府根据实际情况建立濒临消失的非物质文化遗产代表性项目名录。
所据情况和办理记录
-/
def check_3790a84de09f_23 : Rule :=
  ⟨"县级以上地方人民政府", .circumstance, "根据实际情况", "建立濒临消失的非物质文化遗产代表性项目名录"⟩
theorem rule_3790a84de09f_23 (e : Evidence) :
    review check_3790a84de09f_23 e = .recorded ↔ e.scope check_3790a84de09f_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3790a84de09f_23 e = .yes ∧ e.record check_3790a84de09f_23.action = .yes ∧
      e.follows check_3790a84de09f_23.basis check_3790a84de09f_23.action = .yes :=
  recorded_iff check_3790a84de09f_23 e
example : tests check_3790a84de09f_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
