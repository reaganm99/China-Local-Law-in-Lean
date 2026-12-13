import Std

/- 《长沙市餐饮业油烟污染防治若干规定》
长沙市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市餐饮业油烟污染防治若干规定»

/- 原文
第六条　房地产开发企业预售、销售未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层，应当书面告知买受人不得用于开设产生油烟的餐饮服务项目。
本规定第五条规定的禁止场所范围内的业主，在出租或者出借房屋时应当明确告知承租人或者借用人不得开设产生油烟的餐饮服务项目。
物业服务人对物业服务区域内违反本规定第五条规定的新建、改建、扩建产生油烟的餐饮服务项目的行为应当采取合理措施制止，及时向乡镇人民政府、街道办事处或者城市管理与综合执法部门等报告并协助处理。
-/

/- 油烟餐饮项目相关告知和物业处置。分别判断开发企业书面告知、业主明确告知以及物业服务人的三项处置义务。 -/
def developerNoticeRequired (presaleOrSale mixedUseWithoutFlue adjacentCommercial : Bool) : Bool :=
  presaleOrSale && (mixedUseWithoutFlue || adjacentCommercial)

def ownerNoticeRequired (prohibitedSite leaseOrLoan : Bool) : Bool :=
  prohibitedSite && leaseOrLoan

def propertyDutiesMet (withinServiceArea articleFiveViolation reasonableRestraint timelyReport assisted : Bool) : Bool :=
  !(withinServiceArea && articleFiveViolation) || (reasonableRestraint && timelyReport && assisted)

theorem propertyAssistanceRequired :
    propertyDutiesMet true true true true false = false := by decide

example : developerNoticeRequired true false true = true := by decide
example : developerNoticeRequired false true true = false := by decide
example : ownerNoticeRequired true true = true := by decide
example : ownerNoticeRequired false true = false := by decide
example : propertyDutiesMet true true true true true = true := by decide
example : propertyDutiesMet true true true false true = false := by decide

/- 原文
第七条　在餐饮业许可过程中，市场监督管理部门应当告知餐饮业经营者必须遵守的关于油烟污染防治的法律、法规规定。
-/

/- 餐饮业许可过程。判断许可过程中市场监督管理部门是否履行向经营者告知油烟污染防治法律、法规规定的义务。 -/
def licensingNoticeMet (duringCateringLicensing informedOperatorOfApplicableRules : Bool) : Bool :=
  !duringCateringLicensing || informedOperatorOfApplicableRules

theorem missingNoticeDuringLicensing : licensingNoticeMet true false = false := by decide

example : licensingNoticeMet true true = true := by decide
example : licensingNoticeMet false false = true := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市餐饮业油烟污染防治若干规定»
