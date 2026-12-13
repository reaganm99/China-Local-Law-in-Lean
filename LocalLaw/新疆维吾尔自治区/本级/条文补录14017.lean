import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十九条（节选）　开发区建设用地按照土地利用总体规划和年度用地计划执行。
明示办理依据和办理记录
-/
def check_71aceb39468a_19 : Rule :=
  ⟨"开发区建设用地", .standard, "按照土地利用总体规划和年度用地计划", "执行"⟩
theorem rule_71aceb39468a_19 (e : Evidence) :
    review check_71aceb39468a_19 e = .recorded ↔ e.scope check_71aceb39468a_19.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_71aceb39468a_19 e = .yes ∧ e.record check_71aceb39468a_19.action = .yes ∧
      e.follows check_71aceb39468a_19.basis check_71aceb39468a_19.action = .yes :=
  recorded_iff check_71aceb39468a_19 e
example : tests check_71aceb39468a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第四条（节选）　乡（镇）农村经营管理机构根据本级人民政府和上级主管部门的授权，对本行政区域内农村集体经济组织资产的管理，进行指导、监督并提供服务。
授权范围和办理记录
-/
def check_381786643e01_4 : Rule :=
  ⟨"乡（镇）农村经营管理机构", .authorization, "根据本级人民政府和上级主管部门的授权", "对本行政区域内农村集体经济组织资产的管理，进行指导、监督并提供服务"⟩
theorem rule_381786643e01_4 (e : Evidence) :
    review check_381786643e01_4 e = .recorded ↔ e.scope check_381786643e01_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_381786643e01_4 e = .yes ∧ e.record check_381786643e01_4.action = .yes ∧
      e.follows check_381786643e01_4.basis check_381786643e01_4.action = .yes :=
  recorded_iff check_381786643e01_4 e
example : tests check_381786643e01_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第五条（节选）　县级以上人民政府水行政主管部门按照职责负责本行政区域内农田水利管理和监督工作，对干渠、支渠、斗渠、排水工程及其渠系建筑物等农田水利工程履行建设、运行及监督管理职责。
授权范围和办理记录
-/
def check_9c89897a85b7_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", .authorization, "按照职责", "负责本行政区域内农田水利管理和监督工作，对干渠、支渠、斗渠、排水工程及其渠系建筑物等农田水利工程履行建设、运行及监督管理职责"⟩
theorem rule_9c89897a85b7_5 (e : Evidence) :
    review check_9c89897a85b7_5 e = .recorded ↔ e.scope check_9c89897a85b7_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9c89897a85b7_5 e = .yes ∧ e.record check_9c89897a85b7_5.action = .yes ∧
      e.follows check_9c89897a85b7_5.basis check_9c89897a85b7_5.action = .yes :=
  recorded_iff check_9c89897a85b7_5 e
example : tests check_9c89897a85b7_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门按照实施方案确定的职责和任务，组织发展规划的实施，并及时协调解决发展规划实施中遇到的重大问题。
明示办理依据和办理记录
-/
def check_5d7268523e8a_32 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .standard, "按照实施方案确定的职责和任务", "组织发展规划的实施，并及时协调解决发展规划实施中遇到的重大问题"⟩
theorem rule_5d7268523e8a_32 (e : Evidence) :
    review check_5d7268523e8a_32 e = .recorded ↔ e.scope check_5d7268523e8a_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5d7268523e8a_32 e = .yes ∧ e.record check_5d7268523e8a_32.action = .yes ∧
      e.follows check_5d7268523e8a_32.basis check_5d7268523e8a_32.action = .yes :=
  recorded_iff check_5d7268523e8a_32 e
example : tests check_5d7268523e8a_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第三条（节选）　交河故城遗址保护范围和建设控制地带的划定，依照自治区人民政府公布的《吐鲁番地区文物保护与旅游发展总体规划》确定的范围执行。
明示办理依据和办理记录
-/
def check_06d78f834f30_3 : Rule :=
  ⟨"交河故城遗址保护范围和建设控制地带的划定，", .standard, "依照自治区人民政府公布的《吐鲁番地区文物保护与旅游发展总体规划》确定的范围", "执行"⟩
theorem rule_06d78f834f30_3 (e : Evidence) :
    review check_06d78f834f30_3 e = .recorded ↔ e.scope check_06d78f834f30_3.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_06d78f834f30_3 e = .yes ∧ e.record check_06d78f834f30_3.action = .yes ∧
      e.follows check_06d78f834f30_3.basis check_06d78f834f30_3.action = .yes :=
  recorded_iff check_06d78f834f30_3 e
example : tests check_06d78f834f30_3 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第八条（节选）　生产建设兵团（以下简称兵团）在自治区人民政府统一领导下，依照大气污染防治法律法规和本条例规定，负责其管辖区域内的大气污染防治工作。
明示办理依据和办理记录
-/
def check_651d17aa03ad_8 : Rule :=
  ⟨"生产建设兵团（以下简称兵团）在自治区人民政府统一领导下，", .standard, "依照大气污染防治法律法规和本条例规定", "负责其管辖区域内的大气污染防治工作"⟩
theorem rule_651d17aa03ad_8 (e : Evidence) :
    review check_651d17aa03ad_8 e = .recorded ↔ e.scope check_651d17aa03ad_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_651d17aa03ad_8 e = .yes ∧ e.record check_651d17aa03ad_8.action = .yes ∧
      e.follows check_651d17aa03ad_8.basis check_651d17aa03ad_8.action = .yes :=
  recorded_iff check_651d17aa03ad_8 e
example : tests check_651d17aa03ad_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第七条（节选）　鼓励单位和个人根据奶业发展规划，依法从事奶业相关活动。
明示办理依据和办理记录
-/
def check_501be4bbe817_7 : Rule :=
  ⟨"鼓励单位和个人", .standard, "根据奶业发展规划", "依法从事奶业相关活动"⟩
theorem rule_501be4bbe817_7 (e : Evidence) :
    review check_501be4bbe817_7 e = .recorded ↔ e.scope check_501be4bbe817_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_501be4bbe817_7 e = .yes ∧ e.record check_501be4bbe817_7.action = .yes ∧
      e.follows check_501be4bbe817_7.basis check_501be4bbe817_7.action = .yes :=
  recorded_iff check_501be4bbe817_7 e
example : tests check_501be4bbe817_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第十四条（节选）　根据当地农业产业结构调整和农村经济发展情况，通过积极举办农业职业学校等有效形式，广泛培训农村基层干部和农业劳动者，提高其科技文化素质。
所据情况和办理记录
-/
def check_66632dc0095a_14 : Rule :=
  ⟨"", .circumstance, "根据当地农业产业结构调整和农村经济发展情况", "通过积极举办农业职业学校等有效形式，广泛培训农村基层干部和农业劳动者，提高其科技文化素质"⟩
theorem rule_66632dc0095a_14 (e : Evidence) :
    review check_66632dc0095a_14 e = .recorded ↔ e.scope check_66632dc0095a_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_66632dc0095a_14 e = .yes ∧ e.record check_66632dc0095a_14.action = .yes ∧
      e.follows check_66632dc0095a_14.basis check_66632dc0095a_14.action = .yes :=
  recorded_iff check_66632dc0095a_14 e
example : tests check_66632dc0095a_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十一条（节选）　县级以上国家安全领导机构根据工作需要建立健全跨部门会商工作机制和研判机制，对国家安全的重大事项进行会商，对涉及国家安全的重大事件发展趋势进行分析研判。
所据情况和办理记录
-/
def check_3eae60db6476_31 : Rule :=
  ⟨"县级以上国家安全领导机构", .circumstance, "根据工作需要", "建立健全跨部门会商工作机制和研判机制，对国家安全的重大事项进行会商，对涉及国家安全的重大事件发展趋势进行分析研判"⟩
theorem rule_3eae60db6476_31 (e : Evidence) :
    review check_3eae60db6476_31 e = .recorded ↔ e.scope check_3eae60db6476_31.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3eae60db6476_31 e = .yes ∧ e.record check_3eae60db6476_31.action = .yes ∧
      e.follows check_3eae60db6476_31.basis check_3eae60db6476_31.action = .yes :=
  recorded_iff check_3eae60db6476_31 e
example : tests check_3eae60db6476_31 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十五条（节选）　人防工程的建设用地使用权依照有关法律法规的规定执行。
明示办理依据和办理记录
-/
def check_07312b78c923_45 : Rule :=
  ⟨"人防工程的建设用地使用权", .standard, "依照有关法律法规的规定", "执行"⟩
theorem rule_07312b78c923_45 (e : Evidence) :
    review check_07312b78c923_45 e = .recorded ↔ e.scope check_07312b78c923_45.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_07312b78c923_45 e = .yes ∧ e.record check_07312b78c923_45.action = .yes ∧
      e.follows check_07312b78c923_45.basis check_07312b78c923_45.action = .yes :=
  recorded_iff check_07312b78c923_45 e
example : tests check_07312b78c923_45 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十九条（节选）　自治区网信部门按照国家有关规定统筹协调全区数据跨境流动安全管理工作，健全数据出境安全管理制度，会同数据主管部门、国家安全机关等开展数据出境安全评估和相关监督管理，对数据处理者数据出境活动开展指导监督。
明示办理依据和办理记录
-/
def check_2f1dadf24251_59 : Rule :=
  ⟨"自治区网信部门", .standard, "按照国家有关规定", "统筹协调全区数据跨境流动安全管理工作，健全数据出境安全管理制度，会同数据主管部门、国家安全机关等开展数据出境安全评估和相关监督管理，对数据处理者数据出境活动开展指导监督"⟩
theorem rule_2f1dadf24251_59 (e : Evidence) :
    review check_2f1dadf24251_59 e = .recorded ↔ e.scope check_2f1dadf24251_59.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2f1dadf24251_59 e = .yes ∧ e.record check_2f1dadf24251_59.action = .yes ∧
      e.follows check_2f1dadf24251_59.basis check_2f1dadf24251_59.action = .yes :=
  recorded_iff check_2f1dadf24251_59 e
example : tests check_2f1dadf24251_59 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第四条（节选）　县级以上人民政府有关主管部门依照各自的职责分工，协助河道主管机关实施河道管理工作。
授权范围和办理记录
-/
def check_4345d7e6c99b_4 : Rule :=
  ⟨"县级以上人民政府有关主管部门", .authorization, "依照各自的职责分工", "协助河道主管机关实施河道管理工作"⟩
theorem rule_4345d7e6c99b_4 (e : Evidence) :
    review check_4345d7e6c99b_4 e = .recorded ↔ e.scope check_4345d7e6c99b_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4345d7e6c99b_4 e = .yes ∧ e.record check_4345d7e6c99b_4.action = .yes ∧
      e.follows check_4345d7e6c99b_4.basis check_4345d7e6c99b_4.action = .yes :=
  recorded_iff check_4345d7e6c99b_4 e
example : tests check_4345d7e6c99b_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十六条（节选）　河道的具体管理范围和护堤地的宽度及其立标定界等工作，由各级河道主管机关根据有关规定结合当地实际情况拟定，报有管辖权的人民政府批准。
所据情况和办理记录
-/
def check_4345d7e6c99b_16 : Rule :=
  ⟨"河道的具体管理范围和护堤地的宽度及其立标定界等工作，由各级河道主管机关", .circumstance, "根据有关规定结合当地实际情况", "拟定，报有管辖权的人民政府批准"⟩
theorem rule_4345d7e6c99b_16 (e : Evidence) :
    review check_4345d7e6c99b_16 e = .recorded ↔ e.scope check_4345d7e6c99b_16.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4345d7e6c99b_16 e = .yes ∧ e.record check_4345d7e6c99b_16.action = .yes ∧
      e.follows check_4345d7e6c99b_16.basis check_4345d7e6c99b_16.action = .yes :=
  recorded_iff check_4345d7e6c99b_16 e
example : tests check_4345d7e6c99b_16 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十九条（节选）　公共信用信息提供组织根据履行职责的需要，依法应用信用信息。
所据情况和办理记录
-/
def check_e1a22fb29741_29 : Rule :=
  ⟨"公共信用信息提供组织", .circumstance, "根据履行职责的需要", "依法应用信用信息"⟩
theorem rule_e1a22fb29741_29 (e : Evidence) :
    review check_e1a22fb29741_29 e = .recorded ↔ e.scope check_e1a22fb29741_29.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e1a22fb29741_29 e = .yes ∧ e.record check_e1a22fb29741_29.action = .yes ∧
      e.follows check_e1a22fb29741_29.basis check_e1a22fb29741_29.action = .yes :=
  recorded_iff check_e1a22fb29741_29 e
example : tests check_e1a22fb29741_29 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十二条（节选）　用人单位规章制度与集体合同不一致的，按照集体合同执行。
明示办理依据和办理记录
-/
def check_505ecf508649_32 : Rule :=
  ⟨"用人单位规章制度与集体合同不一致的，", .standard, "按照集体合同", "执行"⟩
theorem rule_505ecf508649_32 (e : Evidence) :
    review check_505ecf508649_32 e = .recorded ↔ e.scope check_505ecf508649_32.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_505ecf508649_32 e = .yes ∧ e.record check_505ecf508649_32.action = .yes ∧
      e.follows check_505ecf508649_32.basis check_505ecf508649_32.action = .yes :=
  recorded_iff check_505ecf508649_32 e
example : tests check_505ecf508649_32 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
