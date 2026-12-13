import Std

/- 《合肥市市政设施管理条例》
合肥市人民代表大会常务委员会 · 施行日 2004-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市市政设施管理条例»

/- 原文
第三十三条　履带车、铁轮车、超过道路负荷量的机动车辆确需在城市道路、桥梁上通行的，应当采取必要的保护措施，并应事先征得市政管理部门同意，按照公安交通管理部门指定的时间和路线通行。
-/

/- 全条，特定车辆通行条件。特定车辆确需在城市道路、桥梁通行时，应采取保护措施、事先获市政管理部门同意，并遵守指定时间及路线。 -/
def SpecialVehiclePassageCompliant (protectionTaken priorConsent specifiedTime specifiedRoute : Prop) : Prop :=
  protectionTaken ∧ priorConsent ∧ specifiedTime ∧ specifiedRoute

theorem special_vehicle_missing_prior_consent
    {protectionTaken priorConsent specifiedTime specifiedRoute : Prop} (hNoConsent : ¬ priorConsent) :
    ¬ SpecialVehiclePassageCompliant protectionTaken priorConsent specifiedTime specifiedRoute :=
  fun h => hNoConsent h.2.1

example : SpecialVehiclePassageCompliant True True True True :=
  ⟨trivial, trivial, trivial, trivial⟩
example : ¬ SpecialVehiclePassageCompliant True True True False := fun h => h.2.2.2

/- 原文
第四十九条　当事人对行政处罚不服的，可依法申请行政复议或提起行政诉讼；逾期不申请复议、不向人民法院起诉又不履行处罚决定的，可以由作出处罚决定的机关申请人民法院强制执行。
-/

/- 第二分句，申请法院强制执行。逾期未申请复议、未提起诉讼且未履行行政处罚决定时，作出处罚决定的机关可以申请法院强制执行。 -/
def CourtEnforcementRequestAllowed (deadlinePassed reviewApplied courtSuit penaltyPerformed : Prop) :
    Prop :=
  deadlinePassed ∧ ¬ reviewApplied ∧ ¬ courtSuit ∧ ¬ penaltyPerformed

theorem review_application_blocks_article_forty_nine_trigger
    {deadlinePassed reviewApplied courtSuit penaltyPerformed : Prop} (hReview : reviewApplied) :
    ¬ CourtEnforcementRequestAllowed deadlinePassed reviewApplied courtSuit penaltyPerformed :=
  fun h => h.2.1 hReview

example : CourtEnforcementRequestAllowed True False False False :=
  ⟨trivial, id, id, id⟩
example : ¬ CourtEnforcementRequestAllowed True False True False :=
  fun h => h.2.2.1 trivial

end LocalLaw.«安徽省».«合肥市».«合肥市市政设施管理条例»
