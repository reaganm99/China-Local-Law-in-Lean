import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十八条（节选）　地方性法规、自治条例和单行条例解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行统一审议，提出解释草案表决稿。
所据情况和办理记录
-/
def check_da16ed88b4cb_68 : Rule :=
  ⟨"地方性法规、自治条例和单行条例解释草案经常务委员会会议审议，由法制委员会", .circumstance, "根据常务委员会组成人员的审议意见", "进行统一审议，提出解释草案表决稿"⟩
theorem rule_da16ed88b4cb_68 (e : Evidence) :
    review check_da16ed88b4cb_68 e = .recorded ↔ e.scope check_da16ed88b4cb_68.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_da16ed88b4cb_68 e = .yes ∧ e.record check_da16ed88b4cb_68.action = .yes ∧
      e.follows check_da16ed88b4cb_68.basis check_da16ed88b4cb_68.action = .yes :=
  recorded_iff check_da16ed88b4cb_68 e
example : tests check_da16ed88b4cb_68 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十三条（节选）　自治区人民代表大会常务委员会根据实际需要设立基层立法联系点，深入听取基层群众和有关方面对地方性法规、自治条例和单行条例草案、立法工作的意见。
所据情况和办理记录
-/
def check_da16ed88b4cb_83 : Rule :=
  ⟨"自治区人民代表大会常务委员会", .circumstance, "根据实际需要", "设立基层立法联系点，深入听取基层群众和有关方面对地方性法规、自治条例和单行条例草案、立法工作的意见"⟩
theorem rule_da16ed88b4cb_83 (e : Evidence) :
    review check_da16ed88b4cb_83 e = .recorded ↔ e.scope check_da16ed88b4cb_83.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_da16ed88b4cb_83 e = .yes ∧ e.record check_da16ed88b4cb_83.action = .yes ∧
      e.follows check_da16ed88b4cb_83.basis check_da16ed88b4cb_83.action = .yes :=
  recorded_iff check_da16ed88b4cb_83 e
example : tests check_da16ed88b4cb_83 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十一条（节选）　根据自治区人民政府的建议，决定自治区国民经济和社会发展规划、年度计划，预算的部分变更。
所据情况和办理记录
-/
def check_3f6593e7d9cb_11 : Rule :=
  ⟨"", .circumstance, "根据自治区人民政府的建议", "决定自治区国民经济和社会发展规划、年度计划，预算的部分变更"⟩
theorem rule_3f6593e7d9cb_11 (e : Evidence) :
    review check_3f6593e7d9cb_11 e = .recorded ↔ e.scope check_3f6593e7d9cb_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3f6593e7d9cb_11 e = .yes ∧ e.record check_3f6593e7d9cb_11.action = .yes ∧
      e.follows check_3f6593e7d9cb_11.basis check_3f6593e7d9cb_11.action = .yes :=
  recorded_iff check_3f6593e7d9cb_11 e
example : tests check_3f6593e7d9cb_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第五条（节选）　盟工作委员会根据工作需要设立相关机构，配备与工作职责相适应的人员。
所据情况和办理记录
-/
def check_74bbc57e69f8_5 : Rule :=
  ⟨"盟工作委员会", .circumstance, "根据工作需要", "设立相关机构，配备与工作职责相适应的人员"⟩
theorem rule_74bbc57e69f8_5 (e : Evidence) :
    review check_74bbc57e69f8_5 e = .recorded ↔ e.scope check_74bbc57e69f8_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_74bbc57e69f8_5 e = .yes ∧ e.record check_74bbc57e69f8_5.action = .yes ∧
      e.follows check_74bbc57e69f8_5.basis check_74bbc57e69f8_5.action = .yes :=
  recorded_iff check_74bbc57e69f8_5 e
example : tests check_74bbc57e69f8_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第九条（节选）　履行出资人职责的机构根据本级人民政府的授权，代表本级人民政府对国家出资企业履行出资人职责。
授权范围和办理记录
-/
def check_f2e590ff8ada_9 : Rule :=
  ⟨"履行出资人职责的机构", .authorization, "根据本级人民政府的授权", "代表本级人民政府对国家出资企业履行出资人职责"⟩
theorem rule_f2e590ff8ada_9 (e : Evidence) :
    review check_f2e590ff8ada_9 e = .recorded ↔ e.scope check_f2e590ff8ada_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f2e590ff8ada_9 e = .yes ∧ e.record check_f2e590ff8ada_9.action = .yes ∧
      e.follows check_f2e590ff8ada_9.basis check_f2e590ff8ada_9.action = .yes :=
  recorded_iff check_f2e590ff8ada_9 e
example : tests check_f2e590ff8ada_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第五条（节选）　旗县级以上人民政府水行政、农牧行政主管部门按照职责分工负责本行政区域内农业节水灌溉的监督管理。
授权范围和办理记录
-/
def check_39abc3102604_5 : Rule :=
  ⟨"旗县级以上人民政府水行政、农牧行政主管部门", .authorization, "按照职责分工", "负责本行政区域内农业节水灌溉的监督管理"⟩
theorem rule_39abc3102604_5 (e : Evidence) :
    review check_39abc3102604_5 e = .recorded ↔ e.scope check_39abc3102604_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_39abc3102604_5 e = .yes ∧ e.record check_39abc3102604_5.action = .yes ∧
      e.follows check_39abc3102604_5.basis check_39abc3102604_5.action = .yes :=
  recorded_iff check_39abc3102604_5 e
example : tests check_39abc3102604_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第三十一条（节选）　各级路长根据职责，负责组织领导相应的农村牧区公路管理养护工作。
授权范围和办理记录
-/
def check_96b796410faf_31 : Rule :=
  ⟨"各级路长", .authorization, "根据职责", "负责组织领导相应的农村牧区公路管理养护工作"⟩
theorem rule_96b796410faf_31 (e : Evidence) :
    review check_96b796410faf_31 e = .recorded ↔ e.scope check_96b796410faf_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_96b796410faf_31 e = .yes ∧ e.record check_96b796410faf_31.action = .yes ∧
      e.follows check_96b796410faf_31.basis check_96b796410faf_31.action = .yes :=
  recorded_iff check_96b796410faf_31 e
example : tests check_96b796410faf_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二十九条（节选）　对职业介绍机构、职业技能培训机构和职业技能考核鉴定机构进行劳动保障监察，依照本条例执行。
明示办理依据和办理记录
-/
def check_84d842b52e57_29 : Rule :=
  ⟨"对职业介绍机构、职业技能培训机构和职业技能考核鉴定机构进行劳动保障监察，", .standard, "依照本条例", "执行"⟩
theorem rule_84d842b52e57_29 (e : Evidence) :
    review check_84d842b52e57_29 e = .recorded ↔ e.scope check_84d842b52e57_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_84d842b52e57_29 e = .yes ∧ e.record check_84d842b52e57_29.action = .yes ∧
      e.follows check_84d842b52e57_29.basis check_84d842b52e57_29.action = .yes :=
  recorded_iff check_84d842b52e57_29 e
example : tests check_84d842b52e57_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第六条（节选）　旗县级以上人民代表大会专门委员会、人民代表大会常务委员会其他工作机构（以下简称相关机构）依据各自职责，负责对有关规范性文件开展同步审查等工作，并加强沟通协作。
授权范围和办理记录
-/
def check_db7642a8880c_6 : Rule :=
  ⟨"旗县级以上人民代表大会专门委员会、人民代表大会常务委员会其他工作机构（以下简称相关机构）", .authorization, "依据各自职责", "负责对有关规范性文件开展同步审查等工作，并加强沟通协作"⟩
theorem rule_db7642a8880c_6 (e : Evidence) :
    review check_db7642a8880c_6 e = .recorded ↔ e.scope check_db7642a8880c_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_db7642a8880c_6 e = .yes ∧ e.record check_db7642a8880c_6.action = .yes ∧
      e.follows check_db7642a8880c_6.basis check_db7642a8880c_6.action = .yes :=
  recorded_iff check_db7642a8880c_6 e
example : tests check_db7642a8880c_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三十六条（节选）　房屋征收部门与被征收人依照本条例的规定，就补偿方式、补偿金额和支付期限、用于产权调换房屋的地点和面积、搬迁费、临时安置补助费或者周转用房、停产停业损失、搬迁期限、过渡方式和过渡期限等事项，订立补偿协议。
明示办理依据和办理记录
-/
def check_ffa789dfe62e_36 : Rule :=
  ⟨"房屋征收部门与被征收人", .standard, "依照本条例的规定", "就补偿方式、补偿金额和支付期限、用于产权调换房屋的地点和面积、搬迁费、临时安置补助费或者周转用房、停产停业损失、搬迁期限、过渡方式和过渡期限等事项，订立补偿协议"⟩
theorem rule_ffa789dfe62e_36 (e : Evidence) :
    review check_ffa789dfe62e_36 e = .recorded ↔ e.scope check_ffa789dfe62e_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ffa789dfe62e_36 e = .yes ∧ e.record check_ffa789dfe62e_36.action = .yes ∧
      e.follows check_ffa789dfe62e_36.basis check_ffa789dfe62e_36.action = .yes :=
  recorded_iff check_ffa789dfe62e_36 e
example : tests check_ffa789dfe62e_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十七条（节选）　单位缴费计入个人账户的比例按照国家规定执行。
明示办理依据和办理记录
-/
def check_0900a18a86fb_27 : Rule :=
  ⟨"单位缴费计入个人账户的比例", .standard, "按照国家规定", "执行"⟩
theorem rule_0900a18a86fb_27 (e : Evidence) :
    review check_0900a18a86fb_27 e = .recorded ↔ e.scope check_0900a18a86fb_27.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0900a18a86fb_27 e = .yes ∧ e.record check_0900a18a86fb_27.action = .yes ∧
      e.follows check_0900a18a86fb_27.basis check_0900a18a86fb_27.action = .yes :=
  recorded_iff check_0900a18a86fb_27 e
example : tests check_0900a18a86fb_27 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第二十九条（节选）　学校根据工作实际设立体育教练员专业技术岗位，建立健全评价标准和绩效考核机制。
所据情况和办理记录
-/
def check_35eaa63dfc74_29 : Rule :=
  ⟨"学校", .circumstance, "根据工作实际", "设立体育教练员专业技术岗位，建立健全评价标准和绩效考核机制"⟩
theorem rule_35eaa63dfc74_29 (e : Evidence) :
    review check_35eaa63dfc74_29 e = .recorded ↔ e.scope check_35eaa63dfc74_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_35eaa63dfc74_29 e = .yes ∧ e.record check_35eaa63dfc74_29.action = .yes ∧
      e.follows check_35eaa63dfc74_29.basis check_35eaa63dfc74_29.action = .yes :=
  recorded_iff check_35eaa63dfc74_29 e
example : tests check_35eaa63dfc74_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十条（节选）　旗县级以上的各级人民代表大会代表根据本级人民代表大会常务委员会的安排，对本级或者下级国家机关和有关单位的工作进行视察。
明示办理依据和办理记录
-/
def check_527de15b9cc5_30 : Rule :=
  ⟨"旗县级以上的各级人民代表大会代表", .standard, "根据本级人民代表大会常务委员会的安排", "对本级或者下级国家机关和有关单位的工作进行视察"⟩
theorem rule_527de15b9cc5_30 (e : Evidence) :
    review check_527de15b9cc5_30 e = .recorded ↔ e.scope check_527de15b9cc5_30.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_527de15b9cc5_30 e = .yes ∧ e.record check_527de15b9cc5_30.action = .yes ∧
      e.follows check_527de15b9cc5_30.basis check_527de15b9cc5_30.action = .yes :=
  recorded_iff check_527de15b9cc5_30 e
example : tests check_527de15b9cc5_30 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三十七条（节选）　旗县级以上的各级人民代表大会代表根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
明示办理依据和办理记录
-/
def check_527de15b9cc5_37 : Rule :=
  ⟨"旗县级以上的各级人民代表大会代表", .standard, "根据本级人民代表大会或者本级人民代表大会常务委员会的决定", "参加关于特定问题的调查委员会"⟩
theorem rule_527de15b9cc5_37 (e : Evidence) :
    review check_527de15b9cc5_37 e = .recorded ↔ e.scope check_527de15b9cc5_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_527de15b9cc5_37 e = .yes ∧ e.record check_527de15b9cc5_37.action = .yes ∧
      e.follows check_527de15b9cc5_37.basis check_527de15b9cc5_37.action = .yes :=
  recorded_iff check_527de15b9cc5_37 e
example : tests check_527de15b9cc5_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第四十三条（节选）　代表依法执行代表职务，国家根据需要给予往返的旅费和必要的物质上的便利或者补贴。
所据情况和办理记录
-/
def check_527de15b9cc5_43 : Rule :=
  ⟨"代表依法执行代表职务，国家", .circumstance, "根据需要", "给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_527de15b9cc5_43 (e : Evidence) :
    review check_527de15b9cc5_43 e = .recorded ↔ e.scope check_527de15b9cc5_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_527de15b9cc5_43 e = .yes ∧ e.record check_527de15b9cc5_43.action = .yes ∧
      e.follows check_527de15b9cc5_43.basis check_527de15b9cc5_43.action = .yes :=
  recorded_iff check_527de15b9cc5_43 e
example : tests check_527de15b9cc5_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第三十三条（节选）　规定期限内未办理补偿登记的，相关信息按照土地现状调查公示结果确定。
所据情况和办理记录
-/
def check_6e04ed47fe64_33 : Rule :=
  ⟨"规定期限内未办理补偿登记的，相关信息", .circumstance, "按照土地现状调查公示结果", "确定"⟩
theorem rule_6e04ed47fe64_33 (e : Evidence) :
    review check_6e04ed47fe64_33 e = .recorded ↔ e.scope check_6e04ed47fe64_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6e04ed47fe64_33 e = .yes ∧ e.record check_6e04ed47fe64_33.action = .yes ∧
      e.follows check_6e04ed47fe64_33.basis check_6e04ed47fe64_33.action = .yes :=
  recorded_iff check_6e04ed47fe64_33 e
example : tests check_6e04ed47fe64_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四十条（节选）　确认当选无效的，按照本办法规定的选举程序另行选举。
明示办理依据和办理记录
-/
def check_701d4899eb57_40 : Rule :=
  ⟨"确认当选无效的，", .standard, "按照本办法规定的选举程序", "另行选举"⟩
theorem rule_701d4899eb57_40 (e : Evidence) :
    review check_701d4899eb57_40 e = .recorded ↔ e.scope check_701d4899eb57_40.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_701d4899eb57_40 e = .yes ∧ e.record check_701d4899eb57_40.action = .yes ∧
      e.follows check_701d4899eb57_40.basis check_701d4899eb57_40.action = .yes :=
  recorded_iff check_701d4899eb57_40 e
example : tests check_701d4899eb57_40 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第七条（节选）　各级残疾人联合会依照法律、法规、章程或者接受政府委托，开展残疾人工作，动员社会力量，发展残疾人事业。
授权范围和办理记录
-/
def check_19b0aed66228_7 : Rule :=
  ⟨"各级残疾人联合会", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，动员社会力量，发展残疾人事业"⟩
theorem rule_19b0aed66228_7 (e : Evidence) :
    review check_19b0aed66228_7 e = .recorded ↔ e.scope check_19b0aed66228_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_19b0aed66228_7 e = .yes ∧ e.record check_19b0aed66228_7.action = .yes ∧
      e.follows check_19b0aed66228_7.basis check_19b0aed66228_7.action = .yes :=
  recorded_iff check_19b0aed66228_7 e
example : tests check_19b0aed66228_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第三十六条（节选）　各级人民政府根据实际需要，对少数民族聚居地区的劳动者开展职业技能和国家通用语言文字能力提升培训，提高就业能力，促进其就业。
所据情况和办理记录
-/
def check_2f69495977ac_36 : Rule :=
  ⟨"各级人民政府", .circumstance, "根据实际需要", "对少数民族聚居地区的劳动者开展职业技能和国家通用语言文字能力提升培训，提高就业能力，促进其就业"⟩
theorem rule_2f69495977ac_36 (e : Evidence) :
    review check_2f69495977ac_36 e = .recorded ↔ e.scope check_2f69495977ac_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2f69495977ac_36 e = .yes ∧ e.record check_2f69495977ac_36.action = .yes ∧
      e.follows check_2f69495977ac_36.basis check_2f69495977ac_36.action = .yes :=
  recorded_iff check_2f69495977ac_36 e
example : tests check_2f69495977ac_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第九条（节选）　盟行政公署、设区的市人民政府和旗县级人民政府根据自治区数字经济发展规划的要求和实际需要，编制本行政区域数字经济发展规划。
所据情况和办理记录
-/
def check_dcd531c30732_9 : Rule :=
  ⟨"盟行政公署、设区的市人民政府和旗县级人民政府", .circumstance, "根据自治区数字经济发展规划的要求和实际需要", "编制本行政区域数字经济发展规划"⟩
theorem rule_dcd531c30732_9 (e : Evidence) :
    review check_dcd531c30732_9 e = .recorded ↔ e.scope check_dcd531c30732_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dcd531c30732_9 e = .yes ∧ e.record check_dcd531c30732_9.action = .yes ∧
      e.follows check_dcd531c30732_9.basis check_dcd531c30732_9.action = .yes :=
  recorded_iff check_dcd531c30732_9 e
example : tests check_dcd531c30732_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十三条（节选）　常务委员会根据本级人民政府的建议，审查和批准本行政区域内的国民经济和社会发展规划纲要、计划和本级预算的调整方案。
所据情况和办理记录
-/
def check_af4a7468d5b3_13 : Rule :=
  ⟨"常务委员会", .circumstance, "根据本级人民政府的建议", "审查和批准本行政区域内的国民经济和社会发展规划纲要、计划和本级预算的调整方案"⟩
theorem rule_af4a7468d5b3_13 (e : Evidence) :
    review check_af4a7468d5b3_13 e = .recorded ↔ e.scope check_af4a7468d5b3_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af4a7468d5b3_13 e = .yes ∧ e.record check_af4a7468d5b3_13.action = .yes ∧
      e.follows check_af4a7468d5b3_13.basis check_af4a7468d5b3_13.action = .yes :=
  recorded_iff check_af4a7468d5b3_13 e
example : tests check_af4a7468d5b3_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十四条（节选）　常务委员会根据本级人民检察院检察长提请的在重大问题上不同意检察委员会多数人的决定，作出决定。
明示办理依据和办理记录
-/
def check_af4a7468d5b3_14 : Rule :=
  ⟨"常务委员会", .standard, "根据本级人民检察院检察长提请的在重大问题上不同意检察委员会多数人的决定", "作出决定"⟩
theorem rule_af4a7468d5b3_14 (e : Evidence) :
    review check_af4a7468d5b3_14 e = .recorded ↔ e.scope check_af4a7468d5b3_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af4a7468d5b3_14 e = .yes ∧ e.record check_af4a7468d5b3_14.action = .yes ∧
      e.follows check_af4a7468d5b3_14.basis check_af4a7468d5b3_14.action = .yes :=
  recorded_iff check_af4a7468d5b3_14 e
example : tests check_af4a7468d5b3_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十九条（节选）　常务委员会要本着方便代表活动和联系选民的原则，按照代表的居住和职业情况，组织代表小组，建立活动制度，开展经常性活动。
所据情况和办理记录
-/
def check_af4a7468d5b3_49 : Rule :=
  ⟨"常务委员会要本着方便代表活动和联系选民的原则，", .circumstance, "按照代表的居住和职业情况", "组织代表小组，建立活动制度，开展经常性活动"⟩
theorem rule_af4a7468d5b3_49 (e : Evidence) :
    review check_af4a7468d5b3_49 e = .recorded ↔ e.scope check_af4a7468d5b3_49.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_af4a7468d5b3_49 e = .yes ∧ e.record check_af4a7468d5b3_49.action = .yes ∧
      e.follows check_af4a7468d5b3_49.basis check_af4a7468d5b3_49.action = .yes :=
  recorded_iff check_af4a7468d5b3_49 e
example : tests check_af4a7468d5b3_49 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第二十六条（节选）　嘎查村民委员会、居民委员会根据实际需要设立村级河湖长。
所据情况和办理记录
-/
def check_9e9a8bd937d9_26 : Rule :=
  ⟨"嘎查村民委员会、居民委员会", .circumstance, "根据实际需要", "设立村级河湖长"⟩
theorem rule_9e9a8bd937d9_26 (e : Evidence) :
    review check_9e9a8bd937d9_26 e = .recorded ↔ e.scope check_9e9a8bd937d9_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9e9a8bd937d9_26 e = .yes ∧ e.record check_9e9a8bd937d9_26.action = .yes ∧
      e.follows check_9e9a8bd937d9_26.basis check_9e9a8bd937d9_26.action = .yes :=
  recorded_iff check_9e9a8bd937d9_26 e
example : tests check_9e9a8bd937d9_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第四条（节选）　旗县级以上人民政府其他有关部门按照职责分工，负责本部门有关的测绘工作。
授权范围和办理记录
-/
def check_4b2772e0d3f8_4 : Rule :=
  ⟨"旗县级以上人民政府其他有关部门", .authorization, "按照职责分工", "负责本部门有关的测绘工作"⟩
theorem rule_4b2772e0d3f8_4 (e : Evidence) :
    review check_4b2772e0d3f8_4 e = .recorded ↔ e.scope check_4b2772e0d3f8_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4b2772e0d3f8_4 e = .yes ∧ e.record check_4b2772e0d3f8_4.action = .yes ∧
      e.follows check_4b2772e0d3f8_4.basis check_4b2772e0d3f8_4.action = .yes :=
  recorded_iff check_4b2772e0d3f8_4 e
example : tests check_4b2772e0d3f8_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第十一条（节选）　自治区人民政府自然资源主管部门根据国务院自然资源主管部门的授权组织战略性矿产资源和跨自治区的矿产资源矿业权出让。
授权范围和办理记录
-/
def check_4b2c6d067d90_11 : Rule :=
  ⟨"自治区人民政府自然资源主管部门", .authorization, "根据国务院自然资源主管部门的授权", "组织战略性矿产资源和跨自治区的矿产资源矿业权出让"⟩
theorem rule_4b2c6d067d90_11 (e : Evidence) :
    review check_4b2c6d067d90_11 e = .recorded ↔ e.scope check_4b2c6d067d90_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4b2c6d067d90_11 e = .yes ∧ e.record check_4b2c6d067d90_11.action = .yes ∧
      e.follows check_4b2c6d067d90_11.basis check_4b2c6d067d90_11.action = .yes :=
  recorded_iff check_4b2c6d067d90_11 e
example : tests check_4b2c6d067d90_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
