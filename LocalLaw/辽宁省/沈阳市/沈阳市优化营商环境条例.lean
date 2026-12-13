import Std

/- 《沈阳市优化营商环境条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2023-11-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市优化营商环境条例»

/- 原文
第二十六条　市和区、县（市）人民政府及其有关主管部门应当根据市场主体需求整合政务服务事项，形成“一件事一次办”政务服务事项清单。
办理政务服务事项推行一次申办、当场办理、限时办结；采取集中办理、就近办理、网上办理、异地可办等方式提供便利化服务；根据需要为市场主体提供错时服务和个性化、定制化服务，不得增设政务服务事项的办理条件和环节，需要市场主体补正相关材料、手续的，应当一次性告知需要补正的内容。
-/

/- 政务服务补正和办理限制。不得增设办理条件和环节，需要补正相关材料或者手续时应一次性告知补正内容。 -/
def ProcedureCompliant (addedCondition addedStep needsCorrection singleNotice : Prop) : Prop :=
  ¬ addedCondition ∧ ¬ addedStep ∧ (needsCorrection → singleNotice)

theorem noCorrectionNeededPreservesProcedureCompliance
    (addedCondition addedStep needsCorrection singleNotice : Prop)
    (hc : ¬ addedCondition) (hs : ¬ addedStep) (hn : ¬ needsCorrection) :
    ProcedureCompliant addedCondition addedStep needsCorrection singleNotice :=
  ⟨hc, hs, fun need => False.elim (hn need)⟩

example : ProcedureCompliant False False False False :=
  noCorrectionNeededPreservesProcedureCompliance False False False False id id id
example : ¬ ProcedureCompliant False False True False :=
  fun complies => complies.2.2 trivial

/- 原文
第三十六条　本市推行惠企政策“免申即享”模式，通过有关主管部门信息共享等方式，实现符合条件的企业免于申报、直接享受政策。
惠企政策应当由企业提出申请后方能享受的，市和区、县（市）有关主管部门应当公开申请条件，简化申报手续，实现一次申报、全程网办、快速兑现。
-/

/- 须由企业申请的惠企政策。在政策须申请后方能享受时，主管部门应公开条件、简化手续并实现一次申报、全程网办和快速兑现。 -/
def ApplicationServiceCompliant
    (requiresApplication published simplified singleSubmission fullyOnline promptDelivery : Prop) :
    Prop :=
  requiresApplication → published ∧ simplified ∧ singleSubmission ∧ fullyOnline ∧ promptDelivery

theorem applicationPolicyFailsWithoutFullOnlineProcessing
    (requiresApplication published simplified singleSubmission fullyOnline promptDelivery : Prop)
    (application : requiresApplication) (missing : ¬ fullyOnline) :
    ¬ ApplicationServiceCompliant requiresApplication published simplified singleSubmission
        fullyOnline promptDelivery :=
  fun compliant => missing (compliant application).2.2.2.1

example : ApplicationServiceCompliant True True True True True True :=
  fun _ => ⟨trivial, trivial, trivial, trivial, trivial⟩
example : ¬ ApplicationServiceCompliant True True True True False True :=
  applicationPolicyFailsWithoutFullOnlineProcessing True True True True False True trivial id

/- 原文
第五十一条　制定与市场主体生产经营活动密切相关的地方性法规、政府规章、行政规范性文件，应当按照国家有关规定充分听取市场主体、行业协会商会等方面的意见建议；除依法需要保密外，应当向社会公开征求意见，并建立健全意见采纳情况反馈机制。
-/

/- 制定与市场主体生产经营活动密切相关的规范。对三个法定文件类型建模。制定适用文件应充分听取相关方意见，依法需要保密的情形排除公开征求意见义务。模型仅核对听取意见与公开征求意见。 -/
inductive InstrumentKind where
  | localRegulation
  | governmentRule
  | administrativeNormativeDocument
  | other

def CoveredInstrument : InstrumentKind → Prop
  | .other => False
  | _ => True

def ConsultationCompliant (kind : InstrumentKind)
    (closelyRelated legallyConfidential heardStakeholders publicSolicitation : Prop) : Prop :=
  CoveredInstrument kind ∧ closelyRelated →
    heardStakeholders ∧ (¬ legallyConfidential → publicSolicitation)

theorem confidentialCoveredDraftMayMeetConsultationRequirements (kind : InstrumentKind)
    (closelyRelated legallyConfidential heardStakeholders publicSolicitation : Prop)
    (confidential : legallyConfidential) (heard : heardStakeholders) :
    ConsultationCompliant kind closelyRelated legallyConfidential heardStakeholders
      publicSolicitation :=
  fun _ => ⟨heard, fun notConfidential => False.elim (notConfidential confidential)⟩

example : ConsultationCompliant .localRegulation True True True False :=
  confidentialCoveredDraftMayMeetConsultationRequirements .localRegulation True True True False
    trivial trivial
example : ¬ ConsultationCompliant .governmentRule True False True False :=
  fun compliant => (compliant ⟨trivial, trivial⟩).2 id

end LocalLaw.«辽宁省».«沈阳市».«沈阳市优化营商环境条例»


/- 《沈阳市优化营商环境条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2023-11-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市优化营商环境条例».Extra24

/- 原文
第二十四条　本市建设以舒心就业、幸福教育、健康沈阳、品质养老为主要内容的宜居宜业城市发展环境，持续改善生态环境质量，不断提升城市功能品质、服务品质、生态品质、文化品质。
-/

/- 适宜工作和居住的营商环境建设。发展环境包括就业教育健康养老并持续提升生态和服务品质 -/
def businessEnvironmentCivicPriorities (employmentPriority educationPriority healthPriority elderCarePriority improvesEnvironment : Bool) : Bool :=
  employmentPriority && educationPriority && healthPriority && elderCarePriority && improvesEnvironment

theorem businessEnvironmentCivicPrioritiesBoundary :
    businessEnvironmentCivicPriorities true true true true true = true ∧ businessEnvironmentCivicPriorities true true true true false = false := by decide

example : businessEnvironmentCivicPriorities true true true true true = true := by decide
example : businessEnvironmentCivicPriorities true true true true false = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市优化营商环境条例».Extra24
