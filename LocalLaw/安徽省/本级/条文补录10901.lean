import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第六十四条（节选）　国务院批准的自贸试验区扩展区域，依照本条例执行。
明示办理依据和办理记录
-/
def check_9698b9dfea35_64 : Rule :=
  ⟨"国务院批准的自贸试验区扩展区域，", .standard, "依照本条例", "执行"⟩
theorem rule_9698b9dfea35_64 (e : Evidence) :
    review check_9698b9dfea35_64 e = .recorded ↔ e.scope check_9698b9dfea35_64.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9698b9dfea35_64 e = .yes ∧ e.record check_9698b9dfea35_64.action = .yes ∧
      e.follows check_9698b9dfea35_64.basis check_9698b9dfea35_64.action = .yes :=
  recorded_iff check_9698b9dfea35_64 e
example : tests check_9698b9dfea35_64 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十二条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_f6f074ff7291_62 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿"⟩
theorem rule_f6f074ff7291_62 (e : Evidence) :
    review check_f6f074ff7291_62 e = .recorded ↔ e.scope check_f6f074ff7291_62.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f6f074ff7291_62 e = .yes ∧ e.record check_f6f074ff7291_62.action = .yes ∧
      e.follows check_f6f074ff7291_62.basis check_f6f074ff7291_62.action = .yes :=
  recorded_iff check_f6f074ff7291_62 e
example : tests check_f6f074ff7291_62 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第十八条（节选）　本规定第七条第一款、第十三条、第十五条、第十六条、第十七条规定的有关机关向任免工作机构反馈、通报的相关内容，任免工作机构根据情况向主任会议报告。
所据情况和办理记录
-/
def check_696ac2433f5d_18 : Rule :=
  ⟨"本规定第七条第一款、第十三条、第十五条、第十六条、第十七条规定的有关机关向任免工作机构反馈、通报的相关内容，任免工作机构", .circumstance, "根据情况", "向主任会议报告"⟩
theorem rule_696ac2433f5d_18 (e : Evidence) :
    review check_696ac2433f5d_18 e = .recorded ↔ e.scope check_696ac2433f5d_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_696ac2433f5d_18 e = .yes ∧ e.record check_696ac2433f5d_18.action = .yes ∧
      e.follows check_696ac2433f5d_18.basis check_696ac2433f5d_18.action = .yes :=
  recorded_iff check_696ac2433f5d_18 e
example : tests check_696ac2433f5d_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十一条（节选）　地方性法规案的提出和审议，依照《安徽省人民代表大会及其常务委员会立法条例》执行。
明示办理依据和办理记录
-/
def check_718df954bca4_41 : Rule :=
  ⟨"地方性法规案的提出和审议，", .standard, "依照《安徽省人民代表大会及其常务委员会立法条例》", "执行"⟩
theorem rule_718df954bca4_41 (e : Evidence) :
    review check_718df954bca4_41 e = .recorded ↔ e.scope check_718df954bca4_41.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_718df954bca4_41 e = .yes ∧ e.record check_718df954bca4_41.action = .yes ∧
      e.follows check_718df954bca4_41.basis check_718df954bca4_41.action = .yes :=
  recorded_iff check_718df954bca4_41 e
example : tests check_718df954bca4_41 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十二条（节选）　代表向省人民代表大会提出的对各方面工作的建议、批评和意见的办理，依照《安徽省办理人民代表大会代表建议、批评和意见的规定》执行。
明示办理依据和办理记录
-/
def check_718df954bca4_42 : Rule :=
  ⟨"代表向省人民代表大会提出的对各方面工作的建议、批评和意见的办理，", .standard, "依照《安徽省办理人民代表大会代表建议、批评和意见的规定》", "执行"⟩
theorem rule_718df954bca4_42 (e : Evidence) :
    review check_718df954bca4_42 e = .recorded ↔ e.scope check_718df954bca4_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_718df954bca4_42 e = .yes ∧ e.record check_718df954bca4_42.action = .yes ∧
      e.follows check_718df954bca4_42.basis check_718df954bca4_42.action = .yes :=
  recorded_iff check_718df954bca4_42 e
example : tests check_718df954bca4_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第四十八条（节选）　省人民代表大会根据代表的审议意见，对省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院的工作报告作出相应的决议。
所据情况和办理记录
-/
def check_718df954bca4_48 : Rule :=
  ⟨"省人民代表大会", .circumstance, "根据代表的审议意见", "对省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院的工作报告作出相应的决议"⟩
theorem rule_718df954bca4_48 (e : Evidence) :
    review check_718df954bca4_48 e = .recorded ↔ e.scope check_718df954bca4_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_718df954bca4_48 e = .yes ∧ e.record check_718df954bca4_48.action = .yes ∧
      e.follows check_718df954bca4_48.basis check_718df954bca4_48.action = .yes :=
  recorded_iff check_718df954bca4_48 e
example : tests check_718df954bca4_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第六十条（节选）　宪法宣誓的组织，依照《安徽省实施宪法宣誓制度办法》执行。
明示办理依据和办理记录
-/
def check_718df954bca4_60 : Rule :=
  ⟨"宪法宣誓的组织，", .standard, "依照《安徽省实施宪法宣誓制度办法》", "执行"⟩
theorem rule_718df954bca4_60 (e : Evidence) :
    review check_718df954bca4_60 e = .recorded ↔ e.scope check_718df954bca4_60.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_718df954bca4_60 e = .yes ∧ e.record check_718df954bca4_60.action = .yes ∧
      e.follows check_718df954bca4_60.basis check_718df954bca4_60.action = .yes :=
  recorded_iff check_718df954bca4_60 e
example : tests check_718df954bca4_60 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第三十二条（节选）　依据战略性新兴产业集聚发展需求，加强高等院校学科专业建设，建立校企联合培养机制和高校学科专业动态调整机制，加快培养紧缺人才。
所据情况和办理记录
-/
def check_7e7f5cd456b2_32 : Rule :=
  ⟨"", .circumstance, "依据战略性新兴产业集聚发展需求", "加强高等院校学科专业建设，建立校企联合培养机制和高校学科专业动态调整机制，加快培养紧缺人才"⟩
theorem rule_7e7f5cd456b2_32 (e : Evidence) :
    review check_7e7f5cd456b2_32 e = .recorded ↔ e.scope check_7e7f5cd456b2_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e7f5cd456b2_32 e = .yes ∧ e.record check_7e7f5cd456b2_32.action = .yes ∧
      e.follows check_7e7f5cd456b2_32.basis check_7e7f5cd456b2_32.action = .yes :=
  recorded_iff check_7e7f5cd456b2_32 e
example : tests check_7e7f5cd456b2_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第七条（节选）　与上海市、江苏省、浙江省按照国家规定推进电子证照、电子印章、电子签名等跨省域、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围。
明示办理依据和办理记录
-/
def check_d681ea955b8e_7 : Rule :=
  ⟨"与上海市、江苏省、浙江省", .standard, "按照国家规定", "推进电子证照、电子印章、电子签名等跨省域、跨部门、跨层级互通互认，并扩大其在政务服务领域应用范围"⟩
theorem rule_d681ea955b8e_7 (e : Evidence) :
    review check_d681ea955b8e_7 e = .recorded ↔ e.scope check_d681ea955b8e_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d681ea955b8e_7 e = .yes ∧ e.record check_d681ea955b8e_7.action = .yes ∧
      e.follows check_d681ea955b8e_7.basis check_d681ea955b8e_7.action = .yes :=
  recorded_iff check_d681ea955b8e_7 e
example : tests check_d681ea955b8e_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第三十三条（节选）　台湾同胞投资者以其在其他国家、地区以及大陆其他区域的企业或者其他经济组织在本省投资的，依照本条例执行。
明示办理依据和办理记录
-/
def check_e4eaec802e44_33 : Rule :=
  ⟨"台湾同胞投资者以其在其他国家、地区以及大陆其他区域的企业或者其他经济组织在本省投资的，", .standard, "依照本条例", "执行"⟩
theorem rule_e4eaec802e44_33 (e : Evidence) :
    review check_e4eaec802e44_33 e = .recorded ↔ e.scope check_e4eaec802e44_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e4eaec802e44_33 e = .yes ∧ e.record check_e4eaec802e44_33.action = .yes ∧
      e.follows check_e4eaec802e44_33.basis check_e4eaec802e44_33.action = .yes :=
  recorded_iff check_e4eaec802e44_33 e
example : tests check_e4eaec802e44_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第五条（节选）　本省依法设立的公证协会依照《中华人民共和国公证法》和协会章程开展活动，对公证机构和公证员的执业活动进行监督。
明示办理依据和办理记录
-/
def check_76c26e2caae5_5 : Rule :=
  ⟨"本省依法设立的公证协会", .standard, "依照《中华人民共和国公证法》和协会章程", "开展活动，对公证机构和公证员的执业活动进行监督"⟩
theorem rule_76c26e2caae5_5 (e : Evidence) :
    review check_76c26e2caae5_5 e = .recorded ↔ e.scope check_76c26e2caae5_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_76c26e2caae5_5 e = .yes ∧ e.record check_76c26e2caae5_5.action = .yes ∧
      e.follows check_76c26e2caae5_5.basis check_76c26e2caae5_5.action = .yes :=
  recorded_iff check_76c26e2caae5_5 e
example : tests check_76c26e2caae5_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第五条（节选）　乡镇人民政府、街道办事处根据法律法规规定和县级人民政府确定的职责，做好乡道、村道的安全保护工作。
授权范围和办理记录
-/
def check_1546c9175fe3_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .authorization, "根据法律法规规定和县级人民政府确定的职责", "做好乡道、村道的安全保护工作"⟩
theorem rule_1546c9175fe3_5 (e : Evidence) :
    review check_1546c9175fe3_5 e = .recorded ↔ e.scope check_1546c9175fe3_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1546c9175fe3_5 e = .yes ∧ e.record check_1546c9175fe3_5.action = .yes ∧
      e.follows check_1546c9175fe3_5.basis check_1546c9175fe3_5.action = .yes :=
  recorded_iff check_1546c9175fe3_5 e
example : tests check_1546c9175fe3_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第十七条（节选）　从事居家养老服务的机构根据老年人的需求，提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行、助医等上门服务。
所据情况和办理记录
-/
def check_11ce53b2c413_17 : Rule :=
  ⟨"从事居家养老服务的机构", .circumstance, "根据老年人的需求", "提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行、助医等上门服务"⟩
theorem rule_11ce53b2c413_17 (e : Evidence) :
    review check_11ce53b2c413_17 e = .recorded ↔ e.scope check_11ce53b2c413_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11ce53b2c413_17 e = .yes ∧ e.record check_11ce53b2c413_17.action = .yes ∧
      e.follows check_11ce53b2c413_17.basis check_11ce53b2c413_17.action = .yes :=
  recorded_iff check_11ce53b2c413_17 e
example : tests check_11ce53b2c413_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第十七条（节选）　省人民政府农业机械行政主管部门会同本级财政、发展改革部门,根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整。
明示办理依据和办理记录
-/
def check_ad99656251ee_17 : Rule :=
  ⟨"省人民政府农业机械行政主管部门会同本级财政、发展改革部门,", .standard, "根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则", "确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整"⟩
theorem rule_ad99656251ee_17 (e : Evidence) :
    review check_ad99656251ee_17 e = .recorded ↔ e.scope check_ad99656251ee_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ad99656251ee_17 e = .yes ∧ e.record check_ad99656251ee_17.action = .yes ∧
      e.follows check_ad99656251ee_17.basis check_ad99656251ee_17.action = .yes :=
  recorded_iff check_ad99656251ee_17 e
example : tests check_ad99656251ee_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二十三条（节选）　常务委员会听取和审议专项工作报告、开展满意度测评，依照《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》执行。
明示办理依据和办理记录
-/
def check_4c700194e7f5_23 : Rule :=
  ⟨"常务委员会听取和审议专项工作报告、开展满意度测评，", .standard, "依照《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》", "执行"⟩
theorem rule_4c700194e7f5_23 (e : Evidence) :
    review check_4c700194e7f5_23 e = .recorded ↔ e.scope check_4c700194e7f5_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c700194e7f5_23 e = .yes ∧ e.record check_4c700194e7f5_23.action = .yes ∧
      e.follows check_4c700194e7f5_23.basis check_4c700194e7f5_23.action = .yes :=
  recorded_iff check_4c700194e7f5_23 e
example : tests check_4c700194e7f5_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第二十五条（节选）　常务委员会按照年度监督工作计划开展财政经济工作监督。
明示办理依据和办理记录
-/
def check_4c700194e7f5_25 : Rule :=
  ⟨"常务委员会", .standard, "按照年度监督工作计划", "开展财政经济工作监督"⟩
theorem rule_4c700194e7f5_25 (e : Evidence) :
    review check_4c700194e7f5_25 e = .recorded ↔ e.scope check_4c700194e7f5_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c700194e7f5_25 e = .yes ∧ e.record check_4c700194e7f5_25.action = .yes ∧
      e.follows check_4c700194e7f5_25.basis check_4c700194e7f5_25.action = .yes :=
  recorded_iff check_4c700194e7f5_25 e
example : tests check_4c700194e7f5_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十三条（节选）　常务委员会开展规范性文件备案、审查的具体程序，依照《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》执行。
明示办理依据和办理记录
-/
def check_4c700194e7f5_33 : Rule :=
  ⟨"常务委员会开展规范性文件备案、审查的具体程序，", .standard, "依照《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》", "执行"⟩
theorem rule_4c700194e7f5_33 (e : Evidence) :
    review check_4c700194e7f5_33 e = .recorded ↔ e.scope check_4c700194e7f5_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c700194e7f5_33 e = .yes ∧ e.record check_4c700194e7f5_33.action = .yes ∧
      e.follows check_4c700194e7f5_33.basis check_4c700194e7f5_33.action = .yes :=
  recorded_iff check_4c700194e7f5_33 e
example : tests check_4c700194e7f5_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十六条（节选）　常务委员会开展执法检查、听取审议执法检查报告及审议意见的处理，依照《安徽省各级人民代表大会常务委员会执法检查工作条例》执行。
明示办理依据和办理记录
-/
def check_4c700194e7f5_36 : Rule :=
  ⟨"常务委员会开展执法检查、听取审议执法检查报告及审议意见的处理，", .standard, "依照《安徽省各级人民代表大会常务委员会执法检查工作条例》", "执行"⟩
theorem rule_4c700194e7f5_36 (e : Evidence) :
    review check_4c700194e7f5_36 e = .recorded ↔ e.scope check_4c700194e7f5_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c700194e7f5_36 e = .yes ∧ e.record check_4c700194e7f5_36.action = .yes ∧
      e.follows check_4c700194e7f5_36.basis check_4c700194e7f5_36.action = .yes :=
  recorded_iff check_4c700194e7f5_36 e
example : tests check_4c700194e7f5_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十条（节选）　常务委员会开展专题询问，依照《安徽省人民代表大会常务委员会专题询问办法》执行。
明示办理依据和办理记录
-/
def check_4c700194e7f5_40 : Rule :=
  ⟨"常务委员会开展专题询问，", .standard, "依照《安徽省人民代表大会常务委员会专题询问办法》", "执行"⟩
theorem rule_4c700194e7f5_40 (e : Evidence) :
    review check_4c700194e7f5_40 e = .recorded ↔ e.scope check_4c700194e7f5_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c700194e7f5_40 e = .yes ∧ e.record check_4c700194e7f5_40.action = .yes ∧
      e.follows check_4c700194e7f5_40.basis check_4c700194e7f5_40.action = .yes :=
  recorded_iff check_4c700194e7f5_40 e
example : tests check_4c700194e7f5_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第五十八条（节选）　对司法机关工作的监督，依照《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》执行。
明示办理依据和办理记录
-/
def check_4c700194e7f5_58 : Rule :=
  ⟨"对司法机关工作的监督，", .standard, "依照《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》", "执行"⟩
theorem rule_4c700194e7f5_58 (e : Evidence) :
    review check_4c700194e7f5_58 e = .recorded ↔ e.scope check_4c700194e7f5_58.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c700194e7f5_58 e = .yes ∧ e.record check_4c700194e7f5_58.action = .yes ∧
      e.follows check_4c700194e7f5_58.basis check_4c700194e7f5_58.action = .yes :=
  recorded_iff check_4c700194e7f5_58 e
example : tests check_4c700194e7f5_58 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二条（节选）　职工按房改政策和国家优惠政策购买的公有住房、经济适用住房、安居房和解困房的上市交易，按照省政府《安徽省职工所购公有住房上市交易管理暂行办法》执行。
明示办理依据和办理记录
-/
def check_3134aba95732_2 : Rule :=
  ⟨"职工按房改政策和国家优惠政策购买的公有住房、经济适用住房、安居房和解困房的上市交易，", .standard, "按照省政府《安徽省职工所购公有住房上市交易管理暂行办法》", "执行"⟩
theorem rule_3134aba95732_2 (e : Evidence) :
    review check_3134aba95732_2 e = .recorded ↔ e.scope check_3134aba95732_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3134aba95732_2 e = .yes ∧ e.record check_3134aba95732_2.action = .yes ∧
      e.follows check_3134aba95732_2.basis check_3134aba95732_2.action = .yes :=
  recorded_iff check_3134aba95732_2 e
example : tests check_3134aba95732_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第四十条（节选）　数据安全责任，按照谁所有谁负责、谁持有谁负责、谁管理谁负责、谁使用谁负责、谁采集谁负责的原则确定。
明示办理依据和办理记录
-/
def check_c9e07fee6bf6_40 : Rule :=
  ⟨"数据安全责任，", .standard, "按照谁所有谁负责、谁持有谁负责、谁管理谁负责、谁使用谁负责、谁采集谁负责的原则", "确定"⟩
theorem rule_c9e07fee6bf6_40 (e : Evidence) :
    review check_c9e07fee6bf6_40 e = .recorded ↔ e.scope check_c9e07fee6bf6_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c9e07fee6bf6_40 e = .yes ∧ e.record check_c9e07fee6bf6_40.action = .yes ∧
      e.follows check_c9e07fee6bf6_40.basis check_c9e07fee6bf6_40.action = .yes :=
  recorded_iff check_c9e07fee6bf6_40 e
example : tests check_c9e07fee6bf6_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十二条（节选）　县级以上的地方各级人民代表大会代表，根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_18ed021294cb_22 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表，", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_18ed021294cb_22 (e : Evidence) :
    review check_18ed021294cb_22 e = .recorded ↔ e.scope check_18ed021294cb_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_18ed021294cb_22 e = .yes ∧ e.record check_18ed021294cb_22.action = .yes ∧
      e.follows check_18ed021294cb_22.basis check_18ed021294cb_22.action = .yes :=
  recorded_iff check_18ed021294cb_22 e
example : tests check_18ed021294cb_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十二条（节选）　农民专业合作社成员以非货币财产出资的，按照章程约定的方式进行评估作价。
明示办理依据和办理记录
-/
def check_df2309c455d7_12 : Rule :=
  ⟨"农民专业合作社成员以非货币财产出资的，", .standard, "按照章程约定的方式", "进行评估作价"⟩
theorem rule_df2309c455d7_12 (e : Evidence) :
    review check_df2309c455d7_12 e = .recorded ↔ e.scope check_df2309c455d7_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_df2309c455d7_12 e = .yes ∧ e.record check_df2309c455d7_12.action = .yes ∧
      e.follows check_df2309c455d7_12.basis check_df2309c455d7_12.action = .yes :=
  recorded_iff check_df2309c455d7_12 e
example : tests check_df2309c455d7_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第四十条（节选）　农民专业合作社整车运输鲜活农产品的，依照国家及省有关政策，享受车辆通行费减免。
明示办理依据和办理记录
-/
def check_df2309c455d7_40 : Rule :=
  ⟨"农民专业合作社整车运输鲜活农产品的，", .standard, "依照国家及省有关政策", "享受车辆通行费减免"⟩
theorem rule_df2309c455d7_40 (e : Evidence) :
    review check_df2309c455d7_40 e = .recorded ↔ e.scope check_df2309c455d7_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_df2309c455d7_40 e = .yes ∧ e.record check_df2309c455d7_40.action = .yes ∧
      e.follows check_df2309c455d7_40.basis check_df2309c455d7_40.action = .yes :=
  recorded_iff check_df2309c455d7_40 e
example : tests check_df2309c455d7_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十一条（节选）　征收集体未利用地的土地补偿费和安置补助费，按照征收集体农用地的标准进行补偿安置。
明示办理依据和办理记录
-/
def check_9f8569187095_31 : Rule :=
  ⟨"征收集体未利用地的土地补偿费和安置补助费，", .standard, "按照征收集体农用地的标准", "进行补偿安置"⟩
theorem rule_9f8569187095_31 (e : Evidence) :
    review check_9f8569187095_31 e = .recorded ↔ e.scope check_9f8569187095_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9f8569187095_31 e = .yes ∧ e.record check_9f8569187095_31.action = .yes ∧
      e.follows check_9f8569187095_31.basis check_9f8569187095_31.action = .yes :=
  recorded_iff check_9f8569187095_31 e
example : tests check_9f8569187095_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十八条（节选）　归侨、侨眷报考成人院校以及成人类专科升本科的，按照当年国家教育行政主管部门确定的加分政策执行。
明示办理依据和办理记录
-/
def check_e5efa481b26e_18 : Rule :=
  ⟨"归侨、侨眷报考成人院校以及成人类专科升本科的，", .standard, "按照当年国家教育行政主管部门确定的加分政策", "执行"⟩
theorem rule_e5efa481b26e_18 (e : Evidence) :
    review check_e5efa481b26e_18 e = .recorded ↔ e.scope check_e5efa481b26e_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e5efa481b26e_18 e = .yes ∧ e.record check_e5efa481b26e_18.action = .yes ∧
      e.follows check_e5efa481b26e_18.basis check_e5efa481b26e_18.action = .yes :=
  recorded_iff check_e5efa481b26e_18 e
example : tests check_e5efa481b26e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第十九条（节选）　省人民政府水行政主管部门会同同级国土资源部门，根据地下水分布状况及开采情况，划定地下水超采地区。
所据情况和办理记录
-/
def check_d947b7882b46_19 : Rule :=
  ⟨"省人民政府水行政主管部门会同同级国土资源部门，", .circumstance, "根据地下水分布状况及开采情况", "划定地下水超采地区"⟩
theorem rule_d947b7882b46_19 (e : Evidence) :
    review check_d947b7882b46_19 e = .recorded ↔ e.scope check_d947b7882b46_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d947b7882b46_19 e = .yes ∧ e.record check_d947b7882b46_19.action = .yes ∧
      e.follows check_d947b7882b46_19.basis check_d947b7882b46_19.action = .yes :=
  recorded_iff check_d947b7882b46_19 e
example : tests check_d947b7882b46_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十五条（节选）　电力数据的采集、持有、复制、流通等，按照谁所有谁负责、谁持有谁负责、谁管理谁负责、谁使用谁负责、谁采集谁负责的原则确定数据安全责任，防止数据泄露、篡改、丢失。
明示办理依据和办理记录
-/
def check_b06286f3bb1d_55 : Rule :=
  ⟨"电力数据的采集、持有、复制、流通等，", .standard, "按照谁所有谁负责、谁持有谁负责、谁管理谁负责、谁使用谁负责、谁采集谁负责的原则", "确定数据安全责任，防止数据泄露、篡改、丢失"⟩
theorem rule_b06286f3bb1d_55 (e : Evidence) :
    review check_b06286f3bb1d_55 e = .recorded ↔ e.scope check_b06286f3bb1d_55.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b06286f3bb1d_55 e = .yes ∧ e.record check_b06286f3bb1d_55.action = .yes ∧
      e.follows check_b06286f3bb1d_55.basis check_b06286f3bb1d_55.action = .yes :=
  recorded_iff check_b06286f3bb1d_55 e
example : tests check_b06286f3bb1d_55 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第五条（节选）　县级以上人民政府建设部门和其他有关部门在本级人民政府的领导下，按照各自的职责，负责有关的防洪工作。
授权范围和办理记录
-/
def check_e15fc4cfeab0_5 : Rule :=
  ⟨"县级以上人民政府建设部门和其他有关部门在本级人民政府的领导下，", .authorization, "按照各自的职责", "负责有关的防洪工作"⟩
theorem rule_e15fc4cfeab0_5 (e : Evidence) :
    review check_e15fc4cfeab0_5 e = .recorded ↔ e.scope check_e15fc4cfeab0_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e15fc4cfeab0_5 e = .yes ∧ e.record check_e15fc4cfeab0_5.action = .yes ∧
      e.follows check_e15fc4cfeab0_5.basis check_e15fc4cfeab0_5.action = .yes :=
  recorded_iff check_e15fc4cfeab0_5 e
example : tests check_e15fc4cfeab0_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第四十四条（节选）　工程监理单位受建设单位委托，依照法律、行政法规及有关的技术标准、设计文件和建筑工程承包合同，对承包单位在施工质量、建设工期和建设资金使用等方面，代表建设单位实施监督。
明示办理依据和办理记录
-/
def check_7e4076edc1b0_44 : Rule :=
  ⟨"工程监理单位受建设单位委托，", .standard, "依照法律、行政法规及有关的技术标准、设计文件和建筑工程承包合同", "对承包单位在施工质量、建设工期和建设资金使用等方面，代表建设单位实施监督"⟩
theorem rule_7e4076edc1b0_44 (e : Evidence) :
    review check_7e4076edc1b0_44 e = .recorded ↔ e.scope check_7e4076edc1b0_44.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e4076edc1b0_44 e = .yes ∧ e.record check_7e4076edc1b0_44.action = .yes ∧
      e.follows check_7e4076edc1b0_44.basis check_7e4076edc1b0_44.action = .yes :=
  recorded_iff check_7e4076edc1b0_44 e
example : tests check_7e4076edc1b0_44 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第二十八条（节选）　建设工程造价行业协会依照法律、法规和章程实行自律管理，规范管理会员执业行为，调解建设工程造价纠纷。
明示办理依据和办理记录
-/
def check_49976b2cb930_28 : Rule :=
  ⟨"建设工程造价行业协会", .standard, "依照法律、法规和章程", "实行自律管理，规范管理会员执业行为，调解建设工程造价纠纷"⟩
theorem rule_49976b2cb930_28 (e : Evidence) :
    review check_49976b2cb930_28 e = .recorded ↔ e.scope check_49976b2cb930_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_49976b2cb930_28 e = .yes ∧ e.record check_49976b2cb930_28.action = .yes ∧
      e.follows check_49976b2cb930_28.basis check_49976b2cb930_28.action = .yes :=
  recorded_iff check_49976b2cb930_28 e
example : tests check_49976b2cb930_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第十七条（节选）　县级以上人民政府机关事务管理部门按照职责统一组织实施的机关用地规划利用、办公用房配置及维修、公务用车配备及更新、公务接待、集中办公区物业服务、公共机构节能等机关运行保障事项，所需经费纳入部门预算。
授权范围和办理记录
-/
def check_2aa9dca3357f_17 : Rule :=
  ⟨"县级以上人民政府机关事务管理部门", .authorization, "按照职责", "统一组织实施的机关用地规划利用、办公用房配置及维修、公务用车配备及更新、公务接待、集中办公区物业服务、公共机构节能等机关运行保障事项，所需经费纳入部门预算"⟩
theorem rule_2aa9dca3357f_17 (e : Evidence) :
    review check_2aa9dca3357f_17 e = .recorded ↔ e.scope check_2aa9dca3357f_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2aa9dca3357f_17 e = .yes ∧ e.record check_2aa9dca3357f_17.action = .yes ∧
      e.follows check_2aa9dca3357f_17.basis check_2aa9dca3357f_17.action = .yes :=
  recorded_iff check_2aa9dca3357f_17 e
example : tests check_2aa9dca3357f_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第六条（节选）　省级林长按照分工，协调解决影响重要区域林业资源安全的重大问题，督促落实区域林业资源保护发展责任。
授权范围和办理记录
-/
def check_9cdf638a6ef6_6 : Rule :=
  ⟨"省级林长", .authorization, "按照分工", "协调解决影响重要区域林业资源安全的重大问题，督促落实区域林业资源保护发展责任"⟩
theorem rule_9cdf638a6ef6_6 (e : Evidence) :
    review check_9cdf638a6ef6_6 e = .recorded ↔ e.scope check_9cdf638a6ef6_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9cdf638a6ef6_6 e = .yes ∧ e.record check_9cdf638a6ef6_6.action = .yes ∧
      e.follows check_9cdf638a6ef6_6.basis check_9cdf638a6ef6_6.action = .yes :=
  recorded_iff check_9cdf638a6ef6_6 e
example : tests check_9cdf638a6ef6_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第十一条（节选）　申请设立国家级森林公园，按照国务院林业行政主管部门规定的条件和程序执行。
明示办理依据和办理记录
-/
def check_e7ee7db05ead_11 : Rule :=
  ⟨"申请设立国家级森林公园，", .standard, "按照国务院林业行政主管部门规定的条件和程序", "执行"⟩
theorem rule_e7ee7db05ead_11 (e : Evidence) :
    review check_e7ee7db05ead_11 e = .recorded ↔ e.scope check_e7ee7db05ead_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e7ee7db05ead_11 e = .yes ∧ e.record check_e7ee7db05ead_11.action = .yes ∧
      e.follows check_e7ee7db05ead_11.basis check_e7ee7db05ead_11.action = .yes :=
  recorded_iff check_e7ee7db05ead_11 e
example : tests check_e7ee7db05ead_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第六条（节选）　残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，依照法律、法规、章程或者接受政府委托，开展残疾人工作，动员社会力量，发展残疾人事业。
授权范围和办理记录
-/
def check_37b92f9c4313_6 : Rule :=
  ⟨"残疾人联合会代表残疾人的共同利益，维护残疾人的合法权益，", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，动员社会力量，发展残疾人事业"⟩
theorem rule_37b92f9c4313_6 (e : Evidence) :
    review check_37b92f9c4313_6 e = .recorded ↔ e.scope check_37b92f9c4313_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37b92f9c4313_6 e = .yes ∧ e.record check_37b92f9c4313_6.action = .yes ∧
      e.follows check_37b92f9c4313_6.basis check_37b92f9c4313_6.action = .yes :=
  recorded_iff check_37b92f9c4313_6 e
example : tests check_37b92f9c4313_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十三条（节选）　（二）按照规定设置、清洁和维护生活垃圾分类收集容器，保持容器完好、整洁。
明示办理依据和办理记录
-/
def check_10eb88f5813f_23 : Rule :=
  ⟨"（二）", .standard, "按照规定", "设置、清洁和维护生活垃圾分类收集容器，保持容器完好、整洁"⟩
theorem rule_10eb88f5813f_23 (e : Evidence) :
    review check_10eb88f5813f_23 e = .recorded ↔ e.scope check_10eb88f5813f_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_10eb88f5813f_23 e = .yes ∧ e.record check_10eb88f5813f_23.action = .yes ∧
      e.follows check_10eb88f5813f_23.basis check_10eb88f5813f_23.action = .yes :=
  recorded_iff check_10eb88f5813f_23 e
example : tests check_10eb88f5813f_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第五条（节选）　用人单位规章制度与集体合同相抵触的，按照集体合同执行。
明示办理依据和办理记录
-/
def check_cd8f31594cfb_5 : Rule :=
  ⟨"用人单位规章制度与集体合同相抵触的，", .standard, "按照集体合同", "执行"⟩
theorem rule_cd8f31594cfb_5 (e : Evidence) :
    review check_cd8f31594cfb_5 e = .recorded ↔ e.scope check_cd8f31594cfb_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cd8f31594cfb_5 e = .yes ∧ e.record check_cd8f31594cfb_5.action = .yes ∧
      e.follows check_cd8f31594cfb_5.basis check_cd8f31594cfb_5.action = .yes :=
  recorded_iff check_cd8f31594cfb_5 e
example : tests check_cd8f31594cfb_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第六条（节选）　常务委员会预算工作机构依照本级人民代表大会常务委员会的决定，协助本级人民代表大会财政经济委员会或者预算委员会承担审查预算草案、预算调整方案、决算草案，监督预算执行等方面的具体工作。
明示办理依据和办理记录
-/
def check_b59635758246_6 : Rule :=
  ⟨"常务委员会预算工作机构", .standard, "依照本级人民代表大会常务委员会的决定", "协助本级人民代表大会财政经济委员会或者预算委员会承担审查预算草案、预算调整方案、决算草案，监督预算执行等方面的具体工作"⟩
theorem rule_b59635758246_6 (e : Evidence) :
    review check_b59635758246_6 e = .recorded ↔ e.scope check_b59635758246_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b59635758246_6 e = .yes ∧ e.record check_b59635758246_6.action = .yes ∧
      e.follows check_b59635758246_6.basis check_b59635758246_6.action = .yes :=
  recorded_iff check_b59635758246_6 e
example : tests check_b59635758246_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
