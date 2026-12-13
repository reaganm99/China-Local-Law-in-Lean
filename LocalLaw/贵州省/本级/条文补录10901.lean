import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第八条（节选）　县级以上人民政府人力资源社会保障行政部门按照人力资源社会保障信息化建设的统一规划、标准和规范，建立完善人力资源市场信息网络及相关设施，完善人力资源供求信息统计和发布制度。
明示办理依据和办理记录
-/
def check_2b19ec6605ac_8 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", .standard, "按照人力资源社会保障信息化建设的统一规划、标准和规范", "建立完善人力资源市场信息网络及相关设施，完善人力资源供求信息统计和发布制度"⟩
theorem rule_2b19ec6605ac_8 (e : Evidence) :
    review check_2b19ec6605ac_8 e = .recorded ↔ e.scope check_2b19ec6605ac_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2b19ec6605ac_8 e = .yes ∧ e.record check_2b19ec6605ac_8.action = .yes ∧
      e.follows check_2b19ec6605ac_8.basis check_2b19ec6605ac_8.action = .yes :=
  recorded_iff check_2b19ec6605ac_8 e
example : tests check_2b19ec6605ac_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十八条（节选）　供销合作社按照市场准入、政府授权或者委托的要求，依法确定经营服务范围。
明示办理依据和办理记录
-/
def check_8cb4a4378733_18 : Rule :=
  ⟨"供销合作社", .standard, "按照市场准入、政府授权或者委托的要求", "依法确定经营服务范围"⟩
theorem rule_8cb4a4378733_18 (e : Evidence) :
    review check_8cb4a4378733_18 e = .recorded ↔ e.scope check_8cb4a4378733_18.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8cb4a4378733_18 e = .yes ∧ e.record check_8cb4a4378733_18.action = .yes ∧
      e.follows check_8cb4a4378733_18.basis check_8cb4a4378733_18.action = .yes :=
  recorded_iff check_8cb4a4378733_18 e
example : tests check_8cb4a4378733_18 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第二十二条（节选）　县以上供销合作社联合社按照政府授权，对重要农业生产资料、农副产品及其他商品的经营、储备进行组织、指导、协调和管理。
授权范围和办理记录
-/
def check_8cb4a4378733_22 : Rule :=
  ⟨"县以上供销合作社联合社", .authorization, "按照政府授权", "对重要农业生产资料、农副产品及其他商品的经营、储备进行组织、指导、协调和管理"⟩
theorem rule_8cb4a4378733_22 (e : Evidence) :
    review check_8cb4a4378733_22 e = .recorded ↔ e.scope check_8cb4a4378733_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8cb4a4378733_22 e = .yes ∧ e.record check_8cb4a4378733_22.action = .yes ∧
      e.follows check_8cb4a4378733_22.basis check_8cb4a4378733_22.action = .yes :=
  recorded_iff check_8cb4a4378733_22 e
example : tests check_8cb4a4378733_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十四条（节选）　省人民政府交通运输主管部门根据职责负责公路建设项目计价体系管理、造价咨询机构和造价人员在公路行业的从业管理。
授权范围和办理记录
-/
def check_fe13ece2359a_14 : Rule :=
  ⟨"省人民政府交通运输主管部门", .authorization, "根据职责", "负责公路建设项目计价体系管理、造价咨询机构和造价人员在公路行业的从业管理"⟩
theorem rule_fe13ece2359a_14 (e : Evidence) :
    review check_fe13ece2359a_14 e = .recorded ↔ e.scope check_fe13ece2359a_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fe13ece2359a_14 e = .yes ∧ e.record check_fe13ece2359a_14.action = .yes ∧
      e.follows check_fe13ece2359a_14.basis check_fe13ece2359a_14.action = .yes :=
  recorded_iff check_fe13ece2359a_14 e
example : tests check_fe13ece2359a_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十二条（节选）　村民委员会在县级人民政府交通运输主管部门及所属公路管理机构和乡镇人民政府的指导下，按照民主决策、一事一议等原则，组织本村村民做好村道的建设、养护和管理工作。
明示办理依据和办理记录
-/
def check_fe13ece2359a_42 : Rule :=
  ⟨"村民委员会在县级人民政府交通运输主管部门及所属公路管理机构和乡镇人民政府的指导下，", .standard, "按照民主决策、一事一议等原则", "组织本村村民做好村道的建设、养护和管理工作"⟩
theorem rule_fe13ece2359a_42 (e : Evidence) :
    review check_fe13ece2359a_42 e = .recorded ↔ e.scope check_fe13ece2359a_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_fe13ece2359a_42 e = .yes ∧ e.record check_fe13ece2359a_42.action = .yes ∧
      e.follows check_fe13ece2359a_42.basis check_fe13ece2359a_42.action = .yes :=
  recorded_iff check_fe13ece2359a_42 e
example : tests check_fe13ece2359a_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二十条（节选）　常务委员会根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《贵州省预算审查监督条例》，确定对决算草案和预算执行情况报告的重点审查内容。
明示办理依据和办理记录
-/
def check_dd21c7ed0347_20 : Rule :=
  ⟨"常务委员会", .standard, "根据《中华人民共和国预算法》、全国人民代表大会常务委员会的有关决定和《贵州省预算审查监督条例》", "确定对决算草案和预算执行情况报告的重点审查内容"⟩
theorem rule_dd21c7ed0347_20 (e : Evidence) :
    review check_dd21c7ed0347_20 e = .recorded ↔ e.scope check_dd21c7ed0347_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dd21c7ed0347_20 e = .yes ∧ e.record check_dd21c7ed0347_20.action = .yes ∧
      e.follows check_dd21c7ed0347_20.basis check_dd21c7ed0347_20.action = .yes :=
  recorded_iff check_dd21c7ed0347_20 e
example : tests check_dd21c7ed0347_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第五十四条（节选）　规范性文件的备案审查，依照《中华人民共和国各级人民代表大会常务委员会监督法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和有关法律、法规的规定执行。
明示办理依据和办理记录
-/
def check_dd21c7ed0347_54 : Rule :=
  ⟨"规范性文件的备案审查，", .standard, "依照《中华人民共和国各级人民代表大会常务委员会监督法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和有关法律、法规的规定", "执行"⟩
theorem rule_dd21c7ed0347_54 (e : Evidence) :
    review check_dd21c7ed0347_54 e = .recorded ↔ e.scope check_dd21c7ed0347_54.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dd21c7ed0347_54 e = .yes ∧ e.record check_dd21c7ed0347_54.action = .yes ∧
      e.follows check_dd21c7ed0347_54.basis check_dd21c7ed0347_54.action = .yes :=
  recorded_iff check_dd21c7ed0347_54 e
example : tests check_dd21c7ed0347_54 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四条（节选）　县级以上人民代表大会各专门委员会、常委会其他工作机构按照职责分工负责对有关规范性文件开展审查工作。
授权范围和办理记录
-/
def check_934a29169caa_4 : Rule :=
  ⟨"县级以上人民代表大会各专门委员会、常委会其他工作机构", .authorization, "按照职责分工", "负责对有关规范性文件开展审查工作"⟩
theorem rule_934a29169caa_4 (e : Evidence) :
    review check_934a29169caa_4 e = .recorded ↔ e.scope check_934a29169caa_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_934a29169caa_4 e = .yes ∧ e.record check_934a29169caa_4.action = .yes ∧
      e.follows check_934a29169caa_4.basis check_934a29169caa_4.action = .yes :=
  recorded_iff check_934a29169caa_4 e
example : tests check_934a29169caa_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十八条（节选）　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
所据情况和办理记录
-/
def check_3f94a88eb82f_48 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行修改，提出法规解释草案表决稿"⟩
theorem rule_3f94a88eb82f_48 (e : Evidence) :
    review check_3f94a88eb82f_48 e = .recorded ↔ e.scope check_3f94a88eb82f_48.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3f94a88eb82f_48 e = .yes ∧ e.record check_3f94a88eb82f_48.action = .yes ∧
      e.follows check_3f94a88eb82f_48.basis check_3f94a88eb82f_48.action = .yes :=
  recorded_iff check_3f94a88eb82f_48 e
example : tests check_3f94a88eb82f_48 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十三条（节选）　省人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见。
所据情况和办理记录
-/
def check_3f94a88eb82f_63 : Rule :=
  ⟨"省人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对法规草案和立法工作的意见"⟩
theorem rule_3f94a88eb82f_63 (e : Evidence) :
    review check_3f94a88eb82f_63 e = .recorded ↔ e.scope check_3f94a88eb82f_63.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3f94a88eb82f_63 e = .yes ∧ e.record check_3f94a88eb82f_63.action = .yes ∧
      e.follows check_3f94a88eb82f_63.basis check_3f94a88eb82f_63.action = .yes :=
  recorded_iff check_3f94a88eb82f_63 e
example : tests check_3f94a88eb82f_63 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第六十五条（节选）　对地方性法规、自治条例、单行条例、规章和其他规范性文件，制定机关根据维护法制统一的原则和改革发展的需要进行清理。
所据情况和办理记录
-/
def check_3f94a88eb82f_65 : Rule :=
  ⟨"对地方性法规、自治条例、单行条例、规章和其他规范性文件，制定机关", .circumstance, "根据维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_3f94a88eb82f_65 (e : Evidence) :
    review check_3f94a88eb82f_65 e = .recorded ↔ e.scope check_3f94a88eb82f_65.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3f94a88eb82f_65 e = .yes ∧ e.record check_3f94a88eb82f_65.action = .yes ∧
      e.follows check_3f94a88eb82f_65.basis check_3f94a88eb82f_65.action = .yes :=
  recorded_iff check_3f94a88eb82f_65 e
example : tests check_3f94a88eb82f_65 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十三条（节选）　大数据安全责任，按照谁所有谁负责、谁持有谁负责、谁管理谁负责、谁使用谁负责以及谁采集谁负责的原则确定。
明示办理依据和办理记录
-/
def check_a29264758ec6_13 : Rule :=
  ⟨"大数据安全责任，", .standard, "按照谁所有谁负责、谁持有谁负责、谁管理谁负责、谁使用谁负责以及谁采集谁负责的原则", "确定"⟩
theorem rule_a29264758ec6_13 (e : Evidence) :
    review check_a29264758ec6_13 e = .recorded ↔ e.scope check_a29264758ec6_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a29264758ec6_13 e = .yes ∧ e.record check_a29264758ec6_13.action = .yes ∧
      e.follows check_a29264758ec6_13.basis check_a29264758ec6_13.action = .yes :=
  recorded_iff check_a29264758ec6_13 e
example : tests check_a29264758ec6_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第十四条（节选）　省人民政府生态环境主管部门根据本省大气环境质量状况和主要大气污染物总量控制的要求，实施燃煤火电、水泥、钢铁、化工等重点行业大气污染物特别排放限值。
明示办理依据和办理记录
-/
def check_af8aece8f9ad_14 : Rule :=
  ⟨"省人民政府生态环境主管部门", .standard, "根据本省大气环境质量状况和主要大气污染物总量控制的要求", "实施燃煤火电、水泥、钢铁、化工等重点行业大气污染物特别排放限值"⟩
theorem rule_af8aece8f9ad_14 (e : Evidence) :
    review check_af8aece8f9ad_14 e = .recorded ↔ e.scope check_af8aece8f9ad_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af8aece8f9ad_14 e = .yes ∧ e.record check_af8aece8f9ad_14.action = .yes ∧
      e.follows check_af8aece8f9ad_14.basis check_af8aece8f9ad_14.action = .yes :=
  recorded_iff check_af8aece8f9ad_14 e
example : tests check_af8aece8f9ad_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第九条（节选）　依照国务院《广播电视设施保护条例》，加强广播电视设施的安全保护，保证广播电视工作正常运行。
明示办理依据和办理记录
-/
def check_375899f30040_9 : Rule :=
  ⟨"", .standard, "依照国务院《广播电视设施保护条例》", "加强广播电视设施的安全保护，保证广播电视工作正常运行"⟩
theorem rule_375899f30040_9 (e : Evidence) :
    review check_375899f30040_9 e = .recorded ↔ e.scope check_375899f30040_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_375899f30040_9 e = .yes ∧ e.record check_375899f30040_9.action = .yes ∧
      e.follows check_375899f30040_9.basis check_375899f30040_9.action = .yes :=
  recorded_iff check_375899f30040_9 e
example : tests check_375899f30040_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十二条（节选）　政务服务机构按照国家标准和技术规范制作的电子证照与纸质证照具有同等法律效力,使用符合国家规定的电子印章与实物印章具有同等法律效力。
明示办理依据和办理记录
-/
def check_8c04426c8c57_22 : Rule :=
  ⟨"政务服务机构", .standard, "按照国家标准和技术规范", "制作的电子证照与纸质证照具有同等法律效力,使用符合国家规定的电子印章与实物印章具有同等法律效力"⟩
theorem rule_8c04426c8c57_22 (e : Evidence) :
    review check_8c04426c8c57_22 e = .recorded ↔ e.scope check_8c04426c8c57_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8c04426c8c57_22 e = .yes ∧ e.record check_8c04426c8c57_22.action = .yes ∧
      e.follows check_8c04426c8c57_22.basis check_8c04426c8c57_22.action = .yes :=
  recorded_iff check_8c04426c8c57_22 e
example : tests check_8c04426c8c57_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十七条（节选）　数据授权运营按照谁授权谁负责、谁运营谁负责、谁使用谁负责的原则确定安全责任。
明示办理依据和办理记录
-/
def check_10153274ecca_37 : Rule :=
  ⟨"数据授权运营", .standard, "按照谁授权谁负责、谁运营谁负责、谁使用谁负责的原则", "确定安全责任"⟩
theorem rule_10153274ecca_37 (e : Evidence) :
    review check_10153274ecca_37 e = .recorded ↔ e.scope check_10153274ecca_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_10153274ecca_37 e = .yes ∧ e.record check_10153274ecca_37.action = .yes ∧
      e.follows check_10153274ecca_37.basis check_10153274ecca_37.action = .yes :=
  recorded_iff check_10153274ecca_37 e
example : tests check_10153274ecca_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第四条（节选）　县级以上人民政府有关部门依照职责分工负责气象相关工作。
授权范围和办理记录
-/
def check_f284913e1242_4 : Rule :=
  ⟨"县级以上人民政府有关部门", .authorization, "依照职责分工", "负责气象相关工作"⟩
theorem rule_f284913e1242_4 (e : Evidence) :
    review check_f284913e1242_4 e = .recorded ↔ e.scope check_f284913e1242_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f284913e1242_4 e = .yes ∧ e.record check_f284913e1242_4.action = .yes ∧
      e.follows check_f284913e1242_4.basis check_f284913e1242_4.action = .yes :=
  recorded_iff check_f284913e1242_4 e
example : tests check_f284913e1242_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第八条（节选）　爱卫会由同级人民政府的有关部门组成，实行委员部门分工负责制，委员部门按照职责分工，负责本部门承担的爱国卫生工作。
授权范围和办理记录
-/
def check_75633743746a_8 : Rule :=
  ⟨"爱卫会由同级人民政府的有关部门组成，实行委员部门分工负责制，委员部门", .authorization, "按照职责分工", "负责本部门承担的爱国卫生工作"⟩
theorem rule_75633743746a_8 (e : Evidence) :
    review check_75633743746a_8 e = .recorded ↔ e.scope check_75633743746a_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_75633743746a_8 e = .yes ∧ e.record check_75633743746a_8.action = .yes ∧
      e.follows check_75633743746a_8.basis check_75633743746a_8.action = .yes :=
  recorded_iff check_75633743746a_8 e
example : tests check_75633743746a_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十八条（节选）　市州人民政府根据发展需要和实际情况编制优势矿种矿业权集聚区整体开发方案，鼓励、支持同一矿体集中整体开发。
所据情况和办理记录
-/
def check_7d8b127ab40a_28 : Rule :=
  ⟨"市州人民政府", .circumstance, "根据发展需要和实际情况", "编制优势矿种矿业权集聚区整体开发方案，鼓励、支持同一矿体集中整体开发"⟩
theorem rule_7d8b127ab40a_28 (e : Evidence) :
    review check_7d8b127ab40a_28 e = .recorded ↔ e.scope check_7d8b127ab40a_28.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7d8b127ab40a_28 e = .yes ∧ e.record check_7d8b127ab40a_28.action = .yes ∧
      e.follows check_7d8b127ab40a_28.basis check_7d8b127ab40a_28.action = .yes :=
  recorded_iff check_7d8b127ab40a_28 e
example : tests check_7d8b127ab40a_28 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十条（节选）　城乡绿化指标由省人民政府根据国家有关规定和本条例另行制定。
明示办理依据和办理记录
-/
def check_e9f8a6ff89a5_10 : Rule :=
  ⟨"城乡绿化指标由省人民政府", .standard, "根据国家有关规定和本条例", "另行制定"⟩
theorem rule_e9f8a6ff89a5_10 (e : Evidence) :
    review check_e9f8a6ff89a5_10 e = .recorded ↔ e.scope check_e9f8a6ff89a5_10.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e9f8a6ff89a5_10 e = .yes ∧ e.record check_e9f8a6ff89a5_10.action = .yes ∧
      e.follows check_e9f8a6ff89a5_10.basis check_e9f8a6ff89a5_10.action = .yes :=
  recorded_iff check_e9f8a6ff89a5_10 e
example : tests check_e9f8a6ff89a5_10 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第九条（节选）　县级以上人民政府根据经济社会发展需要、水资源状况和上级节水规划，组织编制本行政区域的节水规划。
明示办理依据和办理记录
-/
def check_ee156d4894e9_9 : Rule :=
  ⟨"县级以上人民政府", .standard, "根据经济社会发展需要、水资源状况和上级节水规划", "组织编制本行政区域的节水规划"⟩
theorem rule_ee156d4894e9_9 (e : Evidence) :
    review check_ee156d4894e9_9 e = .recorded ↔ e.scope check_ee156d4894e9_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ee156d4894e9_9 e = .yes ∧ e.record check_ee156d4894e9_9.action = .yes ∧
      e.follows check_ee156d4894e9_9.basis check_ee156d4894e9_9.action = .yes :=
  recorded_iff check_ee156d4894e9_9 e
example : tests check_ee156d4894e9_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第二十条（节选）　管控保护区的保护依据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》实施。
明示办理依据和办理记录
-/
def check_19b0f537fac5_20 : Rule :=
  ⟨"管控保护区的保护", .standard, "依据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》", "实施"⟩
theorem rule_19b0f537fac5_20 (e : Evidence) :
    review check_19b0f537fac5_20 e = .recorded ↔ e.scope check_19b0f537fac5_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_19b0f537fac5_20 e = .yes ∧ e.record check_19b0f537fac5_20.action = .yes ∧
      e.follows check_19b0f537fac5_20.basis check_19b0f537fac5_20.action = .yes :=
  recorded_iff check_19b0f537fac5_20 e
example : tests check_19b0f537fac5_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二十一条（节选）　县级以上人民政府文化主管部门根据专家评审委员会的意见和公示结果，拟定本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门备案。
所据情况和办理记录
-/
def check_7fb59c48724e_21 : Rule :=
  ⟨"县级以上人民政府文化主管部门", .circumstance, "根据专家评审委员会的意见和公示结果", "拟定本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布，并报上一级人民政府文化主管部门备案"⟩
theorem rule_7fb59c48724e_21 (e : Evidence) :
    review check_7fb59c48724e_21 e = .recorded ↔ e.scope check_7fb59c48724e_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7fb59c48724e_21 e = .yes ∧ e.record check_7fb59c48724e_21.action = .yes ∧
      e.follows check_7fb59c48724e_21.basis check_7fb59c48724e_21.action = .yes :=
  recorded_iff check_7fb59c48724e_21 e
example : tests check_7fb59c48724e_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《贵州省黔中水利枢纽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad81f595e5c
原文节选
第二十条（节选）　黔中水利枢纽工程调水水质按照国家《地表水环境质量标准》执行。
明示办理依据和办理记录
-/
def check_707974229dac_20 : Rule :=
  ⟨"黔中水利枢纽工程调水水质", .standard, "按照国家《地表水环境质量标准》", "执行"⟩
theorem rule_707974229dac_20 (e : Evidence) :
    review check_707974229dac_20 e = .recorded ↔ e.scope check_707974229dac_20.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_707974229dac_20 e = .yes ∧ e.record check_707974229dac_20.action = .yes ∧
      e.follows check_707974229dac_20.basis check_707974229dac_20.action = .yes :=
  recorded_iff check_707974229dac_20 e
example : tests check_707974229dac_20 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
