import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二条（节选）　乡、民族乡、镇（以下简称乡镇）人民代表大会是基层地方国家权力机关，依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和本条例行使职权。
明示办理依据和办理记录
-/
def check_7056a9596333_2 : Rule :=
  ⟨"乡、民族乡、镇（以下简称乡镇）人民代表大会是基层地方国家权力机关，", .standard, "依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和本条例", "行使职权"⟩
theorem rule_7056a9596333_2 (e : Evidence) :
    review check_7056a9596333_2 e = .recorded ↔ e.scope check_7056a9596333_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7056a9596333_2 e = .yes ∧ e.record check_7056a9596333_2.action = .yes ∧
      e.follows check_7056a9596333_2.basis check_7056a9596333_2.action = .yes :=
  recorded_iff check_7056a9596333_2 e
example : tests check_7056a9596333_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二条（节选）　对农民、村级集体经济组织的补贴补偿和对村级财政性补助资金的发放、使用，依照本条例实施监督管理。
明示办理依据和办理记录
-/
def check_56059db365a8_2 : Rule :=
  ⟨"对农民、村级集体经济组织的补贴补偿和对村级财政性补助资金的发放、使用，", .standard, "依照本条例", "实施监督管理"⟩
theorem rule_56059db365a8_2 (e : Evidence) :
    review check_56059db365a8_2 e = .recorded ↔ e.scope check_56059db365a8_2.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_56059db365a8_2 e = .yes ∧ e.record check_56059db365a8_2.action = .yes ∧
      e.follows check_56059db365a8_2.basis check_56059db365a8_2.action = .yes :=
  recorded_iff check_56059db365a8_2 e
example : tests check_56059db365a8_2 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第四条（节选）　县级以上人民政府林业、城市绿化行政主管部门依照人民政府规定的职责，负责本行政区域内古树名木的保护管理工作。
授权范围和办理记录
-/
def check_eebe8a9883e1_4 : Rule :=
  ⟨"县级以上人民政府林业、城市绿化行政主管部门", .authorization, "依照人民政府规定的职责", "负责本行政区域内古树名木的保护管理工作"⟩
theorem rule_eebe8a9883e1_4 (e : Evidence) :
    review check_eebe8a9883e1_4 e = .recorded ↔ e.scope check_eebe8a9883e1_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eebe8a9883e1_4 e = .yes ∧ e.record check_eebe8a9883e1_4.action = .yes ∧
      e.follows check_eebe8a9883e1_4.basis check_eebe8a9883e1_4.action = .yes :=
  recorded_iff check_eebe8a9883e1_4 e
example : tests check_eebe8a9883e1_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第九条（节选）　宗教团体按照本团体的章程开展活动，对本团体的会员进行自律管理，对宗教教职人员和信教公民进行爱国主义和法制教育，维护宗教活动场所、宗教教职人员和信教公民的合法权益。
明示办理依据和办理记录
-/
def check_6d7e5fd787dc_9 : Rule :=
  ⟨"宗教团体", .standard, "按照本团体的章程", "开展活动，对本团体的会员进行自律管理，对宗教教职人员和信教公民进行爱国主义和法制教育，维护宗教活动场所、宗教教职人员和信教公民的合法权益"⟩
theorem rule_6d7e5fd787dc_9 (e : Evidence) :
    review check_6d7e5fd787dc_9 e = .recorded ↔ e.scope check_6d7e5fd787dc_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6d7e5fd787dc_9 e = .yes ∧ e.record check_6d7e5fd787dc_9.action = .yes ∧
      e.follows check_6d7e5fd787dc_9.basis check_6d7e5fd787dc_9.action = .yes :=
  recorded_iff check_6d7e5fd787dc_9 e
example : tests check_6d7e5fd787dc_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第四条（节选）　县级以上人民政府农业、林业、水利、畜牧、渔业、农机等行政部门（以下统称农业技术推广行政部门）在同级人民政府领导下，按照各自的职责，负责本行政区域内有关的农业技术推广工作。
授权范围和办理记录
-/
def check_87477599c5d5_4 : Rule :=
  ⟨"县级以上人民政府农业、林业、水利、畜牧、渔业、农机等行政部门（以下统称农业技术推广行政部门）在同级人民政府领导下，", .authorization, "按照各自的职责", "负责本行政区域内有关的农业技术推广工作"⟩
theorem rule_87477599c5d5_4 (e : Evidence) :
    review check_87477599c5d5_4 e = .recorded ↔ e.scope check_87477599c5d5_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_87477599c5d5_4 e = .yes ∧ e.record check_87477599c5d5_4.action = .yes ∧
      e.follows check_87477599c5d5_4.basis check_87477599c5d5_4.action = .yes :=
  recorded_iff check_87477599c5d5_4 e
example : tests check_87477599c5d5_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五条（节选）　县级以上人民政府其他有关部门在本级人民政府的领导下，按照各自的职责，负责有关的防洪工作。
授权范围和办理记录
-/
def check_b5d1a5ca8b9e_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门在本级人民政府的领导下，", .authorization, "按照各自的职责", "负责有关的防洪工作"⟩
theorem rule_b5d1a5ca8b9e_5 (e : Evidence) :
    review check_b5d1a5ca8b9e_5 e = .recorded ↔ e.scope check_b5d1a5ca8b9e_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b5d1a5ca8b9e_5 e = .yes ∧ e.record check_b5d1a5ca8b9e_5.action = .yes ∧
      e.follows check_b5d1a5ca8b9e_5.basis check_b5d1a5ca8b9e_5.action = .yes :=
  recorded_iff check_b5d1a5ca8b9e_5 e
example : tests check_b5d1a5ca8b9e_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第五条（节选）　庐山风景名胜区管理局为九江市人民政府管理风景区的派出机构（以下简称风景区管理机构），实行与庐山市人民政府市局合一管理体制，依照本条例的规定负责风景区的保护、利用和统一管理。
明示办理依据和办理记录
-/
def check_7ccb75805a56_5 : Rule :=
  ⟨"庐山风景名胜区管理局为九江市人民政府管理风景区的派出机构（以下简称风景区管理机构），实行与庐山市人民政府市局合一管理体制，", .standard, "依照本条例的规定", "负责风景区的保护、利用和统一管理"⟩
theorem rule_7ccb75805a56_5 (e : Evidence) :
    review check_7ccb75805a56_5 e = .recorded ↔ e.scope check_7ccb75805a56_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7ccb75805a56_5 e = .yes ∧ e.record check_7ccb75805a56_5.action = .yes ∧
      e.follows check_7ccb75805a56_5.basis check_7ccb75805a56_5.action = .yes :=
  recorded_iff check_7ccb75805a56_5 e
example : tests check_7ccb75805a56_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十三条（节选）　省住房城乡建设、交通运输、工业和信息化、文化和旅游、市场监督管理、残疾人联合会等有关单位根据实际需要，开展无障碍环境建设相关标准制定，并依法推动无障碍环境建设相关标准的实施。
所据情况和办理记录
-/
def check_5a223fca4f85_33 : Rule :=
  ⟨"省住房城乡建设、交通运输、工业和信息化、文化和旅游、市场监督管理、残疾人联合会等有关单位", .circumstance, "根据实际需要", "开展无障碍环境建设相关标准制定，并依法推动无障碍环境建设相关标准的实施"⟩
theorem rule_5a223fca4f85_33 (e : Evidence) :
    review check_5a223fca4f85_33 e = .recorded ↔ e.scope check_5a223fca4f85_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5a223fca4f85_33 e = .yes ∧ e.record check_5a223fca4f85_33.action = .yes ∧
      e.follows check_5a223fca4f85_33.basis check_5a223fca4f85_33.action = .yes :=
  recorded_iff check_5a223fca4f85_33 e
example : tests check_5a223fca4f85_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第九条（节选）　设立国家级森林公园，按照国家规定的条件和程序执行。
明示办理依据和办理记录
-/
def check_afc61c98027f_9 : Rule :=
  ⟨"设立国家级森林公园，", .standard, "按照国家规定的条件和程序", "执行"⟩
theorem rule_afc61c98027f_9 (e : Evidence) :
    review check_afc61c98027f_9 e = .recorded ↔ e.scope check_afc61c98027f_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_afc61c98027f_9 e = .yes ∧ e.record check_afc61c98027f_9.action = .yes ∧
      e.follows check_afc61c98027f_9.basis check_afc61c98027f_9.action = .yes :=
  recorded_iff check_afc61c98027f_9 e
example : tests check_afc61c98027f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第二十四条（节选）　核心保护区和一般控制区的范围，按照武夷山国家公园总体规划确定。
明示办理依据和办理记录
-/
def check_48e7f3ed55fa_24 : Rule :=
  ⟨"核心保护区和一般控制区的范围，", .standard, "按照武夷山国家公园总体规划", "确定"⟩
theorem rule_48e7f3ed55fa_24 (e : Evidence) :
    review check_48e7f3ed55fa_24 e = .recorded ↔ e.scope check_48e7f3ed55fa_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_48e7f3ed55fa_24 e = .yes ∧ e.record check_48e7f3ed55fa_24.action = .yes ∧
      e.follows check_48e7f3ed55fa_24.basis check_48e7f3ed55fa_24.action = .yes :=
  recorded_iff check_48e7f3ed55fa_24 e
example : tests check_48e7f3ed55fa_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五条（节选）　残疾人联合会依照法律、法规、章程或者接受政府委托，开展残疾人工作，参与与残疾人事业有关的社会管理和公共服务，动员社会力量，发展残疾人事业。
授权范围和办理记录
-/
def check_2d81521eaaf1_5 : Rule :=
  ⟨"残疾人联合会", .authorization, "依照法律、法规、章程或者接受政府委托", "开展残疾人工作，参与与残疾人事业有关的社会管理和公共服务，动员社会力量，发展残疾人事业"⟩
theorem rule_2d81521eaaf1_5 (e : Evidence) :
    review check_2d81521eaaf1_5 e = .recorded ↔ e.scope check_2d81521eaaf1_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2d81521eaaf1_5 e = .yes ∧ e.record check_2d81521eaaf1_5.action = .yes ∧
      e.follows check_2d81521eaaf1_5.basis check_2d81521eaaf1_5.action = .yes :=
  recorded_iff check_2d81521eaaf1_5 e
example : tests check_2d81521eaaf1_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第四条（节选）　县级以上人民政府根据实际情况设立的河道管理机构隶属同级河道主管机关领导。
所据情况和办理记录
-/
def check_228549236539_4 : Rule :=
  ⟨"县级以上人民政府", .circumstance, "根据实际情况", "设立的河道管理机构隶属同级河道主管机关领导"⟩
theorem rule_228549236539_4 (e : Evidence) :
    review check_228549236539_4 e = .recorded ↔ e.scope check_228549236539_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_228549236539_4 e = .yes ∧ e.record check_228549236539_4.action = .yes ∧
      e.follows check_228549236539_4.basis check_228549236539_4.action = .yes :=
  recorded_iff check_228549236539_4 e
example : tests check_228549236539_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第十七条（节选）　（五）建立特种设备安全管理、维护保养和自行检查制度，按照国家安全技术规范要求进行自行检查和维护保养并作出记录。
明示办理依据和办理记录
-/
def check_b111b306bc3f_17 : Rule :=
  ⟨"（五）建立特种设备安全管理、维护保养和自行检查制度，", .standard, "按照国家安全技术规范要求", "进行自行检查和维护保养并作出记录"⟩
theorem rule_b111b306bc3f_17 (e : Evidence) :
    review check_b111b306bc3f_17 e = .recorded ↔ e.scope check_b111b306bc3f_17.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b111b306bc3f_17 e = .yes ∧ e.record check_b111b306bc3f_17.action = .yes ∧
      e.follows check_b111b306bc3f_17.basis check_b111b306bc3f_17.action = .yes :=
  recorded_iff check_b111b306bc3f_17 e
example : tests check_b111b306bc3f_17 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第四条（节选）　其他国家机关、企业事业单位以及其他组织根据需要设置统计机构或者在有关机构中配备统计人员，并指定统计负责人，组织指导和综合协调本单位各职能机构和下属单位的统计工作。
所据情况和办理记录
-/
def check_a56f8a6a5c0d_4 : Rule :=
  ⟨"其他国家机关、企业事业单位以及其他组织", .circumstance, "根据需要", "设置统计机构或者在有关机构中配备统计人员，并指定统计负责人，组织指导和综合协调本单位各职能机构和下属单位的统计工作"⟩
theorem rule_a56f8a6a5c0d_4 (e : Evidence) :
    review check_a56f8a6a5c0d_4 e = .recorded ↔ e.scope check_a56f8a6a5c0d_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a56f8a6a5c0d_4 e = .yes ∧ e.record check_a56f8a6a5c0d_4.action = .yes ∧
      e.follows check_a56f8a6a5c0d_4.basis check_a56f8a6a5c0d_4.action = .yes :=
  recorded_iff check_a56f8a6a5c0d_4 e
example : tests check_a56f8a6a5c0d_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第六条（节选）　企业中的中国共产党基层组织依照中国共产党章程开展活动。
明示办理依据和办理记录
-/
def check_05dc7d1961b0_6 : Rule :=
  ⟨"企业中的中国共产党基层组织", .standard, "依照中国共产党章程", "开展活动"⟩
theorem rule_05dc7d1961b0_6 (e : Evidence) :
    review check_05dc7d1961b0_6 e = .recorded ↔ e.scope check_05dc7d1961b0_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_05dc7d1961b0_6 e = .yes ∧ e.record check_05dc7d1961b0_6.action = .yes ∧
      e.follows check_05dc7d1961b0_6.basis check_05dc7d1961b0_6.action = .yes :=
  recorded_iff check_05dc7d1961b0_6 e
example : tests check_05dc7d1961b0_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五十七条（节选）　经批准设立的开发区、新区、风景区管理委员会按照省人民政府的有关规定设立食品安全委员会，明确承担日常工作的机构，履行相关工作职责。
明示办理依据和办理记录
-/
def check_b335a1bc4d0c_57 : Rule :=
  ⟨"经批准设立的开发区、新区、风景区管理委员会", .standard, "按照省人民政府的有关规定", "设立食品安全委员会，明确承担日常工作的机构，履行相关工作职责"⟩
theorem rule_b335a1bc4d0c_57 (e : Evidence) :
    review check_b335a1bc4d0c_57 e = .recorded ↔ e.scope check_b335a1bc4d0c_57.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b335a1bc4d0c_57 e = .yes ∧ e.record check_b335a1bc4d0c_57.action = .yes ∧
      e.follows check_b335a1bc4d0c_57.basis check_b335a1bc4d0c_57.action = .yes :=
  recorded_iff check_b335a1bc4d0c_57 e
example : tests check_b335a1bc4d0c_57 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
