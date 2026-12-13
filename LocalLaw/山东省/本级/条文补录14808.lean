import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第五条（节选）　县级以上人民政府土地行政主管部门和农业行政主管部门按照本级人民政府规定的职责分工，负责本行政区域内的基本农田保护管理工作。
授权范围和办理记录
-/
def check_8b9c7bb76098_5 : Rule :=
  ⟨"县级以上人民政府土地行政主管部门和农业行政主管部门", .authorization, "按照本级人民政府规定的职责分工", "负责本行政区域内的基本农田保护管理工作"⟩
theorem rule_8b9c7bb76098_5 (e : Evidence) :
    review check_8b9c7bb76098_5 e = .recorded ↔ e.scope check_8b9c7bb76098_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8b9c7bb76098_5 e = .yes ∧ e.record check_8b9c7bb76098_5.action = .yes ∧
      e.follows check_8b9c7bb76098_5.basis check_8b9c7bb76098_5.action = .yes :=
  recorded_iff check_8b9c7bb76098_5 e
example : tests check_8b9c7bb76098_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四十三条（节选）　村民委员会、居民委员会设立人民调解委员会，县（市、区）、乡镇、街道和企业事业单位、社会团体、其他组织根据需要设立人民调解委员会，调解民间纠纷。
所据情况和办理记录
-/
def check_9c7edd3960be_43 : Rule :=
  ⟨"村民委员会、居民委员会设立人民调解委员会，县（市、区）、乡镇、街道和企业事业单位、社会团体、其他组织", .circumstance, "根据需要", "设立人民调解委员会，调解民间纠纷"⟩
theorem rule_9c7edd3960be_43 (e : Evidence) :
    review check_9c7edd3960be_43 e = .recorded ↔ e.scope check_9c7edd3960be_43.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9c7edd3960be_43 e = .yes ∧ e.record check_9c7edd3960be_43.action = .yes ∧
      e.follows check_9c7edd3960be_43.basis check_9c7edd3960be_43.action = .yes :=
  recorded_iff check_9c7edd3960be_43 e
example : tests check_9c7edd3960be_43 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十一条（节选）　县级以上人民政府文化主管部门根据专家评审委员会的审议意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布。
所据情况和办理记录
-/
def check_362e5db5185c_21 : Rule :=
  ⟨"县级以上人民政府文化主管部门", .circumstance, "根据专家评审委员会的审议意见和公示结果", "拟订本级非物质文化遗产代表性项目名录，报本级人民政府批准、公布"⟩
theorem rule_362e5db5185c_21 (e : Evidence) :
    review check_362e5db5185c_21 e = .recorded ↔ e.scope check_362e5db5185c_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_362e5db5185c_21 e = .yes ∧ e.record check_362e5db5185c_21.action = .yes ∧
      e.follows check_362e5db5185c_21.basis check_362e5db5185c_21.action = .yes :=
  recorded_iff check_362e5db5185c_21 e
example : tests check_362e5db5185c_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
