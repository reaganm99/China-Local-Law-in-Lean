import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第四条（节选）　市和县级市、区人事行政主管部门根据职业教育和职工教育宏观管理的要求，负责本行政区域内专业技术人员的继续教育工作。
明示办理依据和办理记录
-/
def check_2a212e78adea_4 : Rule :=
  ⟨"市和县级市、区人事行政主管部门", .standard, "根据职业教育和职工教育宏观管理的要求", "负责本行政区域内专业技术人员的继续教育工作"⟩
theorem rule_2a212e78adea_4 (e : Evidence) :
    review check_2a212e78adea_4 e = .recorded ↔ e.scope check_2a212e78adea_4.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a212e78adea_4 e = .yes ∧ e.record check_2a212e78adea_4.action = .yes ∧
      e.follows check_2a212e78adea_4.basis check_2a212e78adea_4.action = .yes :=
  recorded_iff check_2a212e78adea_4 e
example : tests check_2a212e78adea_4 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十三条（节选）　根据妇女、残疾人、老年人、外来务工人员等群体特点，开展有针对性的法治宣传教育活动，提高其依法维护权益的意识和能力。
所据情况和办理记录
-/
def check_e1b40d7d1d8a_33 : Rule :=
  ⟨"", .circumstance, "根据妇女、残疾人、老年人、外来务工人员等群体特点", "开展有针对性的法治宣传教育活动，提高其依法维护权益的意识和能力"⟩
theorem rule_e1b40d7d1d8a_33 (e : Evidence) :
    review check_e1b40d7d1d8a_33 e = .recorded ↔ e.scope check_e1b40d7d1d8a_33.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e1b40d7d1d8a_33 e = .yes ∧ e.record check_e1b40d7d1d8a_33.action = .yes ∧
      e.follows check_e1b40d7d1d8a_33.basis check_e1b40d7d1d8a_33.action = .yes :=
  recorded_iff check_e1b40d7d1d8a_33 e
example : tests check_e1b40d7d1d8a_33 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第十四条（节选）　各级河长按照认河、巡河、治河、护河的流程履行职责，统筹上下游、左右岸、干支流治理工作，实现水岸共治，推行河道综合管护模式，提升河道生态环境质量。
授权范围和办理记录
-/
def check_11feb2690c8f_14 : Rule :=
  ⟨"各级河长", .authorization, "按照认河、巡河、治河、护河的流程履行职责", "统筹上下游、左右岸、干支流治理工作，实现水岸共治，推行河道综合管护模式，提升河道生态环境质量"⟩
theorem rule_11feb2690c8f_14 (e : Evidence) :
    review check_11feb2690c8f_14 e = .recorded ↔ e.scope check_11feb2690c8f_14.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_11feb2690c8f_14 e = .yes ∧ e.record check_11feb2690c8f_14.action = .yes ∧
      e.follows check_11feb2690c8f_14.basis check_11feb2690c8f_14.action = .yes :=
  recorded_iff check_11feb2690c8f_14 e
example : tests check_11feb2690c8f_14 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二十三条（节选）　市、县级市（区）人民政府及其有关部门根据湿地保护规划和湿地保护需要，依法申请设立国家公园、自然保护区、自然公园或者建立湿地保护小区，加强湿地资源保护。
所据情况和办理记录
-/
def check_e1a12cb1528a_23 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", .circumstance, "根据湿地保护规划和湿地保护需要", "依法申请设立国家公园、自然保护区、自然公园或者建立湿地保护小区，加强湿地资源保护"⟩
theorem rule_e1a12cb1528a_23 (e : Evidence) :
    review check_e1a12cb1528a_23 e = .recorded ↔ e.scope check_e1a12cb1528a_23.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e1a12cb1528a_23 e = .yes ∧ e.record check_e1a12cb1528a_23.action = .yes ∧
      e.follows check_e1a12cb1528a_23.basis check_e1a12cb1528a_23.action = .yes :=
  recorded_iff check_e1a12cb1528a_23 e
example : tests check_e1a12cb1528a_23 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第五条（节选）　鼓励和支持中国（江苏）自由贸易试验区苏州片区、长三角生态绿色一体化发展示范区、苏南国家自主创新示范区等区域，以及国家技术转移苏南中心、先进技术成果长三角转化中心等单位，根据国家授权开展先行先试，创新知识产权保护与促进工作机制，完善落实相关政策措施，形成可复制可推广的改革创新经验和成果。
授权范围和办理记录
-/
def check_8b84fdd07b63_5 : Rule :=
  ⟨"鼓励和支持中国（江苏）自由贸易试验区苏州片区、长三角生态绿色一体化发展示范区、苏南国家自主创新示范区等区域，以及国家技术转移苏南中心、先进技术成果长三角转化中心等单位，", .authorization, "根据国家授权", "开展先行先试，创新知识产权保护与促进工作机制，完善落实相关政策措施，形成可复制可推广的改革创新经验和成果"⟩
theorem rule_8b84fdd07b63_5 (e : Evidence) :
    review check_8b84fdd07b63_5 e = .recorded ↔ e.scope check_8b84fdd07b63_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8b84fdd07b63_5 e = .yes ∧ e.record check_8b84fdd07b63_5.action = .yes ∧
      e.follows check_8b84fdd07b63_5.basis check_8b84fdd07b63_5.action = .yes :=
  recorded_iff check_8b84fdd07b63_5 e
example : tests check_8b84fdd07b63_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
