import Std

/- 《山西省女职工劳动保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2015-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
-/

namespace LocalLaw.«山西省».«本级».«山西省女职工劳动保护条例»

/- 原文
第二十四条　用人单位违反本条例规定，侵害女职工合法权益的，经县级以上人民政府人力资源社会保障行政部门责令改正逾期不改的，由其记入社会保障守法诚信档案并向社会公布。
-/

/- 责令改正逾期未改后的诚信档案与公布。用人单位违反条例并侵害女职工权益，经县级以上人社行政部门责令改正且逾期不改的，由该部门记入诚信档案并向社会公布 -/
def recordAndPublishConditions
    (violatesRegulation infringesRights qualifyingCorrectionOrder uncorrectedAfterDeadline : Bool) :
    Bool :=
  violatesRegulation && infringesRights && qualifyingCorrectionOrder && uncorrectedAfterDeadline

theorem noDisclosureWithoutUncorrectedDeadline
    (violatesRegulation infringesRights qualifyingCorrectionOrder : Bool) :
    recordAndPublishConditions violatesRegulation infringesRights qualifyingCorrectionOrder
      false = false := by
  cases violatesRegulation <;> cases infringesRights <;> cases qualifyingCorrectionOrder <;> rfl

example : recordAndPublishConditions true true true true = true := rfl
example : recordAndPublishConditions true true true false = false := rfl
example : recordAndPublishConditions true true false true = false := rfl

/- 原文
第二十七条　用人单位违反本条例规定，侵害女职工合法权益的，女职工可以依法投诉、举报、申诉，依法向劳动人事争议调解仲裁机构申请调解仲裁，对仲裁裁决不服的，依法向人民法院提起诉讼。
-/

/- 女职工对仲裁裁决不服时的诉讼途径。用人单位违反条例并侵害女职工合法权益的，对仲裁裁决不服的女职工可以依法向人民法院提起诉讼 -/
def postArbitrationLawsuitConditions
    (violatesRegulation infringesRights dissatisfiedWithAward : Bool) : Bool :=
  violatesRegulation && infringesRights && dissatisfiedWithAward

theorem lawsuitRequiresInfringement (violatesRegulation dissatisfiedWithAward : Bool) :
    postArbitrationLawsuitConditions violatesRegulation false dissatisfiedWithAward = false := by
  cases violatesRegulation <;> rfl

example : postArbitrationLawsuitConditions true true true = true := rfl
example : postArbitrationLawsuitConditions true true false = false := rfl
example : postArbitrationLawsuitConditions true false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省女职工劳动保护条例»
