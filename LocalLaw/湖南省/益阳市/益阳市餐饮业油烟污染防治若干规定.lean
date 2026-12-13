import Std

/- 《益阳市餐饮业油烟污染防治若干规定》
益阳市人民代表大会常务委员会 · 索引公布日 2024-10-25，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市餐饮业油烟污染防治若干规定»

/- 原文
第八条　房地产开发企业在预售、销售住宅楼和未配套设立专用烟道的商业楼、商住综合楼以及商住综合楼内与居住层相邻的商业楼层时，应当书面告知买受人不得用于开设产生油烟、异味、废气的餐饮业经营项目。
本规定第六条第二款规定的禁止场所范围内的业主，在出租或者出借房屋时应当明确告知承租人或者借用人不得用于开设产生油烟、异味、废气的餐饮业经营项目。
物业服务人对物业服务区域内违反本规定第六条第二款规定的行为应当劝阻、制止，劝阻、制止无效的及时向乡镇人民政府、街道办事处或者城市管理和综合执法部门等报告并协助处理。
-/

/- 交易告知及物业处置。开发企业在指定楼层或楼栋售房时书面告知；禁止场所业主出租或出借时明确告知；物业区域内违规劝阻制止无效时及时报告并协助处理。 -/
inductive Premises where
  | residential | commercial | mixedUseBuilding | commercialFloorInMixedUse | other
  deriving DecidableEq

def developerWrittenNoticeRequired
    (preSaleOrSale : Bool) (premises : Premises) (dedicatedFlue adjacentToHousing : Bool) : Bool :=
  preSaleOrSale && (match premises with
    | .residential => true
    | .commercial | .mixedUseBuilding => !dedicatedFlue
    | .commercialFloorInMixedUse => adjacentToHousing
    | .other => false)

def ownerExpressNoticeRequired (inProhibitedPremises rentOrLend : Bool) : Bool :=
  inProhibitedPremises && rentOrLend

def propertyInterventionRequired (violationInServiceArea : Bool) : Bool :=
  violationInServiceArea

def propertyReportAndAssistRequired (violationInServiceArea interventionFailed : Bool) : Bool :=
  propertyInterventionRequired violationInServiceArea && interventionFailed

theorem failed_intervention_requires_reporting_and_assistance :
    propertyReportAndAssistRequired true true = true := rfl

example : propertyReportAndAssistRequired true false = false := rfl
example : developerWrittenNoticeRequired true .commercial false false = true := rfl
example : developerWrittenNoticeRequired true .commercialFloorInMixedUse true false = false := rfl
example : ownerExpressNoticeRequired true true = true := rfl
example : ownerExpressNoticeRequired false true = false := rfl

end LocalLaw.«湖南省».«益阳市».«益阳市餐饮业油烟污染防治若干规定»
