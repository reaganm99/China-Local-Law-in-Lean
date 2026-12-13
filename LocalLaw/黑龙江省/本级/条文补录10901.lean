import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三条（节选）　专门委员会依据有关法律、法规赋予的职责开展工作。
授权范围和办理记录
-/
def check_0637f9d1bc83_3 : Rule :=
  ⟨"专门委员会", .authorization, "依据有关法律、法规赋予的职责", "开展工作"⟩
theorem rule_0637f9d1bc83_3 (e : Evidence) :
    review check_0637f9d1bc83_3 e = .recorded ↔ e.scope check_0637f9d1bc83_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0637f9d1bc83_3 e = .yes ∧ e.record check_0637f9d1bc83_3.action = .yes ∧
      e.follows check_0637f9d1bc83_3.basis check_0637f9d1bc83_3.action = .yes :=
  recorded_iff check_0637f9d1bc83_3 e
example : tests check_0637f9d1bc83_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第十二条（节选）　省、设区的市和自治县人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众、有关方面对地方性法规、自治条例和单行条例草案以及立法工作的意见。
所据情况和办理记录
-/
def check_56ec4f7d4708_12 : Rule :=
  ⟨"省、设区的市和自治县人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众、有关方面对地方性法规、自治条例和单行条例草案以及立法工作的意见"⟩
theorem rule_56ec4f7d4708_12 (e : Evidence) :
    review check_56ec4f7d4708_12 e = .recorded ↔ e.scope check_56ec4f7d4708_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_56ec4f7d4708_12 e = .yes ∧ e.record check_56ec4f7d4708_12.action = .yes ∧
      e.follows check_56ec4f7d4708_12.basis check_56ec4f7d4708_12.action = .yes :=
  recorded_iff check_56ec4f7d4708_12 e
example : tests check_56ec4f7d4708_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九十三条（节选）　常务委员会会议审议地方性法规解释案时，省人民代表大会法制委员会根据常务委员会组成人员的意见进行审议和修改，提出地方性法规解释草案表决稿。
所据情况和办理记录
-/
def check_56ec4f7d4708_93 : Rule :=
  ⟨"常务委员会会议审议地方性法规解释案时，省人民代表大会法制委员会", .circumstance, "根据常务委员会组成人员的意见", "进行审议和修改，提出地方性法规解释草案表决稿"⟩
theorem rule_56ec4f7d4708_93 (e : Evidence) :
    review check_56ec4f7d4708_93 e = .recorded ↔ e.scope check_56ec4f7d4708_93.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_56ec4f7d4708_93 e = .yes ∧ e.record check_56ec4f7d4708_93.action = .yes ∧
      e.follows check_56ec4f7d4708_93.basis check_56ec4f7d4708_93.action = .yes :=
  recorded_iff check_56ec4f7d4708_93 e
example : tests check_56ec4f7d4708_93 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百零三条（节选）　对地方性法规、自治条例和单行条例、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_56ec4f7d4708_103 : Rule :=
  ⟨"对地方性法规、自治条例和单行条例、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_56ec4f7d4708_103 (e : Evidence) :
    review check_56ec4f7d4708_103 e = .recorded ↔ e.scope check_56ec4f7d4708_103.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_56ec4f7d4708_103 e = .yes ∧ e.record check_56ec4f7d4708_103.action = .yes ∧
      e.follows check_56ec4f7d4708_103.basis check_56ec4f7d4708_103.action = .yes :=
  recorded_iff check_56ec4f7d4708_103 e
example : tests check_56ec4f7d4708_103 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十条（节选）　常务委员会举行会议的时候，召开全体会议、分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_7e6495edd671_10 : Rule :=
  ⟨"常务委员会举行会议的时候，召开全体会议、分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_7e6495edd671_10 (e : Evidence) :
    review check_7e6495edd671_10 e = .recorded ↔ e.scope check_7e6495edd671_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e6495edd671_10 e = .yes ∧ e.record check_7e6495edd671_10.action = .yes ∧
      e.follows check_7e6495edd671_10.basis check_7e6495edd671_10.action = .yes :=
  recorded_iff check_7e6495edd671_10 e
example : tests check_7e6495edd671_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第十九条（节选）　常务委员会举行会议的时候，根据需要召开新闻发布会。
所据情况和办理记录
-/
def check_7e6495edd671_19 : Rule :=
  ⟨"常务委员会举行会议的时候，", .circumstance, "根据需要", "召开新闻发布会"⟩
theorem rule_7e6495edd671_19 (e : Evidence) :
    review check_7e6495edd671_19 e = .recorded ↔ e.scope check_7e6495edd671_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7e6495edd671_19 e = .yes ∧ e.record check_7e6495edd671_19.action = .yes ∧
      e.follows check_7e6495edd671_19.basis check_7e6495edd671_19.action = .yes :=
  recorded_iff check_7e6495edd671_19 e
example : tests check_7e6495edd671_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第十二条（节选）　业主在物业管理中的权利、义务，依照法律、法规规定以及管理规约、物业服务合同约定确定。
明示办理依据和办理记录
-/
def check_e2ed5c52b1e0_12 : Rule :=
  ⟨"业主在物业管理中的权利、义务，", .standard, "依照法律、法规规定以及管理规约、物业服务合同约定", "确定"⟩
theorem rule_e2ed5c52b1e0_12 (e : Evidence) :
    review check_e2ed5c52b1e0_12 e = .recorded ↔ e.scope check_e2ed5c52b1e0_12.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e2ed5c52b1e0_12 e = .yes ∧ e.record check_e2ed5c52b1e0_12.action = .yes ∧
      e.follows check_e2ed5c52b1e0_12.basis check_e2ed5c52b1e0_12.action = .yes :=
  recorded_iff check_e2ed5c52b1e0_12 e
example : tests check_e2ed5c52b1e0_12 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第五条（节选）　新区管委会负责松北区及呼兰利民经济技术开发区域（以下统称新区江北一体发展区）经济发展、开发建设的统一规划、统筹协调和组织实施工作，具体职责和平房片区的管理按照《黑龙江省人民代表大会常务委员会关于哈尔滨新区行政管理有关事项的决定》执行。
明示办理依据和办理记录
-/
def check_f25e31399f35_5 : Rule :=
  ⟨"新区管委会负责松北区及呼兰利民经济技术开发区域（以下统称新区江北一体发展区）经济发展、开发建设的统一规划、统筹协调和组织实施工作，具体职责和平房片区的管理", .standard, "按照《黑龙江省人民代表大会常务委员会关于哈尔滨新区行政管理有关事项的决定》", "执行"⟩
theorem rule_f25e31399f35_5 (e : Evidence) :
    review check_f25e31399f35_5 e = .recorded ↔ e.scope check_f25e31399f35_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f25e31399f35_5 e = .yes ∧ e.record check_f25e31399f35_5.action = .yes ∧
      e.follows check_f25e31399f35_5.basis check_f25e31399f35_5.action = .yes :=
  recorded_iff check_f25e31399f35_5 e
example : tests check_f25e31399f35_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三十四条（节选）　县级以上的地方各级人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_84ad85b43a94_34 : Rule :=
  ⟨"县级以上的地方各级人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_84ad85b43a94_34 (e : Evidence) :
    review check_84ad85b43a94_34 e = .recorded ↔ e.scope check_84ad85b43a94_34.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84ad85b43a94_34 e = .yes ∧ e.record check_84ad85b43a94_34.action = .yes ∧
      e.follows check_84ad85b43a94_34.basis check_84ad85b43a94_34.action = .yes :=
  recorded_iff check_84ad85b43a94_34 e
example : tests check_84ad85b43a94_34 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四十条（节选）　代表依法执行代表职务，根据需要给予往返的旅费和必要的物质上的便利或者补贴。
所据情况和办理记录
-/
def check_84ad85b43a94_40 : Rule :=
  ⟨"代表依法执行代表职务，", .circumstance, "根据需要", "给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_84ad85b43a94_40 (e : Evidence) :
    review check_84ad85b43a94_40 e = .recorded ↔ e.scope check_84ad85b43a94_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84ad85b43a94_40 e = .yes ∧ e.record check_84ad85b43a94_40.action = .yes ∧
      e.follows check_84ad85b43a94_40.basis check_84ad85b43a94_40.action = .yes :=
  recorded_iff check_84ad85b43a94_40 e
example : tests check_84ad85b43a94_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第四条（节选）　其他有关行政主管部门和单位按照各自分工，落实相关职责。
授权范围和办理记录
-/
def check_b7c3712e1ee0_4 : Rule :=
  ⟨"其他有关行政主管部门和单位", .authorization, "按照各自分工", "落实相关职责"⟩
theorem rule_b7c3712e1ee0_4 (e : Evidence) :
    review check_b7c3712e1ee0_4 e = .recorded ↔ e.scope check_b7c3712e1ee0_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b7c3712e1ee0_4 e = .yes ∧ e.record check_b7c3712e1ee0_4.action = .yes ∧
      e.follows check_b7c3712e1ee0_4.basis check_b7c3712e1ee0_4.action = .yes :=
  recorded_iff check_b7c3712e1ee0_4 e
example : tests check_b7c3712e1ee0_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二十五条（节选）　常务委员会根据《中华人民共和国预算法》和全国人民代表大会常务委员会的有关决定，确定对决算草案和预算执行情况报告的重点审查内容。
明示办理依据和办理记录
-/
def check_4c1bc09cc0a7_25 : Rule :=
  ⟨"常务委员会", .standard, "根据《中华人民共和国预算法》和全国人民代表大会常务委员会的有关决定", "确定对决算草案和预算执行情况报告的重点审查内容"⟩
theorem rule_4c1bc09cc0a7_25 (e : Evidence) :
    review check_4c1bc09cc0a7_25 e = .recorded ↔ e.scope check_4c1bc09cc0a7_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c1bc09cc0a7_25 e = .yes ∧ e.record check_4c1bc09cc0a7_25.action = .yes ∧
      e.follows check_4c1bc09cc0a7_25.basis check_4c1bc09cc0a7_25.action = .yes :=
  recorded_iff check_4c1bc09cc0a7_25 e
example : tests check_4c1bc09cc0a7_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第七十四条（节选）　大兴安岭地区人大工委按照《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》行使职责。
明示办理依据和办理记录
-/
def check_4c1bc09cc0a7_74 : Rule :=
  ⟨"大兴安岭地区人大工委", .standard, "按照《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》", "行使职责"⟩
theorem rule_4c1bc09cc0a7_74 (e : Evidence) :
    review check_4c1bc09cc0a7_74 e = .recorded ↔ e.scope check_4c1bc09cc0a7_74.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4c1bc09cc0a7_74 e = .yes ∧ e.record check_4c1bc09cc0a7_74.action = .yes ∧
      e.follows check_4c1bc09cc0a7_74.basis check_4c1bc09cc0a7_74.action = .yes :=
  recorded_iff check_4c1bc09cc0a7_74 e
example : tests check_4c1bc09cc0a7_74 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第四条（节选）　其他有关部门依照法定职责做好相关工作。
授权范围和办理记录
-/
def check_9c206fe880b5_4 : Rule :=
  ⟨"其他有关部门", .authorization, "依照法定职责", "做好相关工作"⟩
theorem rule_9c206fe880b5_4 (e : Evidence) :
    review check_9c206fe880b5_4 e = .recorded ↔ e.scope check_9c206fe880b5_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9c206fe880b5_4 e = .yes ∧ e.record check_9c206fe880b5_4.action = .yes ∧
      e.follows check_9c206fe880b5_4.basis check_9c206fe880b5_4.action = .yes :=
  recorded_iff check_9c206fe880b5_4 e
example : tests check_9c206fe880b5_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第五条（节选）　有关单位在所在地县级以上人民政府领导下，按照各自的职责，负责有关防洪工作。
授权范围和办理记录
-/
def check_d2e42380659c_5 : Rule :=
  ⟨"有关单位在所在地县级以上人民政府领导下，", .authorization, "按照各自的职责", "负责有关防洪工作"⟩
theorem rule_d2e42380659c_5 (e : Evidence) :
    review check_d2e42380659c_5 e = .recorded ↔ e.scope check_d2e42380659c_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d2e42380659c_5 e = .yes ∧ e.record check_d2e42380659c_5.action = .yes ∧
      e.follows check_d2e42380659c_5.basis check_d2e42380659c_5.action = .yes :=
  recorded_iff check_d2e42380659c_5 e
example : tests check_d2e42380659c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十一条（节选）　各有关部门在同级人民政府的领导下，按照防洪责任制分工，负责有关的防汛抗洪工作。
授权范围和办理记录
-/
def check_d2e42380659c_21 : Rule :=
  ⟨"各有关部门在同级人民政府的领导下，", .authorization, "按照防洪责任制分工", "负责有关的防汛抗洪工作"⟩
theorem rule_d2e42380659c_21 (e : Evidence) :
    review check_d2e42380659c_21 e = .recorded ↔ e.scope check_d2e42380659c_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_d2e42380659c_21 e = .yes ∧ e.record check_d2e42380659c_21.action = .yes ∧
      e.follows check_d2e42380659c_21.basis check_d2e42380659c_21.action = .yes :=
  recorded_iff check_d2e42380659c_21 e
example : tests check_d2e42380659c_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第二十六条（节选）　县级以上人民政府机关事务主管部门按照职责负责或者会同有关部门负责本级机关办公、会议、活动、物业、食堂餐饮和周转住房等服务管理工作。
授权范围和办理记录
-/
def check_cfbe950072cf_26 : Rule :=
  ⟨"县级以上人民政府机关事务主管部门", .authorization, "按照职责", "负责或者会同有关部门负责本级机关办公、会议、活动、物业、食堂餐饮和周转住房等服务管理工作"⟩
theorem rule_cfbe950072cf_26 (e : Evidence) :
    review check_cfbe950072cf_26 e = .recorded ↔ e.scope check_cfbe950072cf_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_cfbe950072cf_26 e = .yes ∧ e.record check_cfbe950072cf_26.action = .yes ∧
      e.follows check_cfbe950072cf_26.basis check_cfbe950072cf_26.action = .yes :=
  recorded_iff check_cfbe950072cf_26 e
example : tests check_cfbe950072cf_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第八条（节选）　各级林长根据相应的职责权限负责贯彻落实国家生态文明建设方针政策和林草资源保护发展法律法规，组织领导责任区域林草资源保护发展工作，组织制定林草资源保护发展规划计划，协调解决责任区域的重点难点问题。
授权范围和办理记录
-/
def check_08e2b34a6958_8 : Rule :=
  ⟨"各级林长", .authorization, "根据相应的职责权限", "负责贯彻落实国家生态文明建设方针政策和林草资源保护发展法律法规，组织领导责任区域林草资源保护发展工作，组织制定林草资源保护发展规划计划，协调解决责任区域的重点难点问题"⟩
theorem rule_08e2b34a6958_8 (e : Evidence) :
    review check_08e2b34a6958_8 e = .recorded ↔ e.scope check_08e2b34a6958_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_08e2b34a6958_8 e = .yes ∧ e.record check_08e2b34a6958_8.action = .yes ∧
      e.follows check_08e2b34a6958_8.basis check_08e2b34a6958_8.action = .yes :=
  recorded_iff check_08e2b34a6958_8 e
example : tests check_08e2b34a6958_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十条（节选）　企业、事业单位根据需要建立调解组织，负责调解本单位的劳动、人事等纠纷。
所据情况和办理记录
-/
def check_982cf178c284_20 : Rule :=
  ⟨"企业、事业单位", .circumstance, "根据需要", "建立调解组织，负责调解本单位的劳动、人事等纠纷"⟩
theorem rule_982cf178c284_20 (e : Evidence) :
    review check_982cf178c284_20 e = .recorded ↔ e.scope check_982cf178c284_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_982cf178c284_20 e = .yes ∧ e.record check_982cf178c284_20.action = .yes ∧
      e.follows check_982cf178c284_20.basis check_982cf178c284_20.action = .yes :=
  recorded_iff check_982cf178c284_20 e
example : tests check_982cf178c284_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第五十条（节选）　监察、法制、机构编制、行政许可平台管理等机关、机构（以下统称具有行政许可监督职责的机关）依据各自的职责对行政许可工作进行监督。
授权范围和办理记录
-/
def check_5c0b07f7e66c_50 : Rule :=
  ⟨"监察、法制、机构编制、行政许可平台管理等机关、机构（以下统称具有行政许可监督职责的机关）", .authorization, "依据各自的职责", "对行政许可工作进行监督"⟩
theorem rule_5c0b07f7e66c_50 (e : Evidence) :
    review check_5c0b07f7e66c_50 e = .recorded ↔ e.scope check_5c0b07f7e66c_50.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5c0b07f7e66c_50 e = .yes ∧ e.record check_5c0b07f7e66c_50.action = .yes ∧
      e.follows check_5c0b07f7e66c_50.basis check_5c0b07f7e66c_50.action = .yes :=
  recorded_iff check_5c0b07f7e66c_50 e
example : tests check_5c0b07f7e66c_50 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第六十条（节选）　县级以上人民政府自然资源、农业农村、水行政等有关部门按照职责，依法对黑土地保护和质量建设情况联合开展监督检查。
授权范围和办理记录
-/
def check_66727f392d76_60 : Rule :=
  ⟨"县级以上人民政府自然资源、农业农村、水行政等有关部门", .authorization, "按照职责", "依法对黑土地保护和质量建设情况联合开展监督检查"⟩
theorem rule_66727f392d76_60 (e : Evidence) :
    review check_66727f392d76_60 e = .recorded ↔ e.scope check_66727f392d76_60.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_66727f392d76_60 e = .yes ∧ e.record check_66727f392d76_60.action = .yes ∧
      e.follows check_66727f392d76_60.basis check_66727f392d76_60.action = .yes :=
  recorded_iff check_66727f392d76_60 e
example : tests check_66727f392d76_60 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
