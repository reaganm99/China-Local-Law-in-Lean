import Std

/- 《河北省社区矫正若干规定》
河北省人民代表大会常务委员会 · 索引公布日 2023-09-21，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
-/

namespace LocalLaw.«河北省».«本级».«河北省社区矫正若干规定»

/- 原文
第二条　本省行政区域内对社区矫正对象的监督管理和教育帮扶等活动，适用本规定。
社区矫正对象包括被判处管制、宣告缓刑、假释和暂予监外执行的罪犯。
-/

/- 第一款。本省行政区域内的社区矫正教育帮扶活动适用本规定 -/
def educationSupportCovered (withinProvince correctionRecipient educationalSupport : Bool) : Bool :=
  withinProvince && correctionRecipient && educationalSupport

theorem educationSupportWithinProvince (withinProvince correctionRecipient educationalSupport : Bool)
    (h : educationSupportCovered withinProvince correctionRecipient educationalSupport = true) :
    withinProvince = true ∧ correctionRecipient = true ∧ educationalSupport = true := by
  cases withinProvince <;> cases correctionRecipient <;> cases educationalSupport <;>
    simp_all [educationSupportCovered]

example : educationSupportCovered true true true = true := by decide
example : educationSupportCovered false true true = false := by decide

/- 原文
第二十六条　司法行政部门根据社区矫正工作需要组织协调法律服务机构，为社区矫正对象提供法律咨询、法治教育、法律援助等法律服务。
-/

/- 法律服务的组织协调。司法行政部门根据社区矫正工作需要协调法律服务机构提供咨询、法治教育、法律援助等服务 -/
inductive ListedCorrectionLegalService where
  | consultation | legalEducation | legalAid
  deriving DecidableEq

def coordinateCorrectionLegalService (needed : Bool) (service : ListedCorrectionLegalService) :
    Option ListedCorrectionLegalService :=
  if needed then some service else none

theorem consultationAndAidWithinCoordination (needed : Bool) (h : needed = true) :
    coordinateCorrectionLegalService needed .consultation = some .consultation ∧
    coordinateCorrectionLegalService needed .legalAid = some .legalAid := by
  simp [coordinateCorrectionLegalService, h]

example : coordinateCorrectionLegalService true .legalEducation = some .legalEducation := by decide
example : coordinateCorrectionLegalService false .legalAid = none := by decide

end LocalLaw.«河北省».«本级».«河北省社区矫正若干规定»
