import Std

/- 《沧州市餐厨垃圾管理条例》
沧州市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市餐厨垃圾管理条例»

/- 原文
第十二条　餐厨垃圾产生者应当按照要求将餐厨垃圾单独存放，不得混入餐具、废纸等其它垃圾，并严格执行相关技术规范，每日按时分类投放餐厨垃圾。
-/

/- 餐厨垃圾产生者的存放与投放义务。分别检查单独存放、未混入其他垃圾、执行技术规范、每日按时分类投放 -/
def foodWasteDisposal (storedSeparately mixedOtherWaste meetsTechnicalRules
    dailyOnTime sorted : Bool) : Bool :=
  storedSeparately && !mixedOtherWaste && meetsTechnicalRules && dailyOnTime && sorted

theorem mixed_waste_defeats_compliance :
    foodWasteDisposal true true true true true = false := by decide

example : foodWasteDisposal true false true true true = true := by decide
example : foodWasteDisposal true false true false true = false := by decide

/- 原文
第十四条　餐厨垃圾产生者应当与符合条件的餐厨垃圾收集、运输企业签订餐厨垃圾收集、运输协议。
-/

/- 餐厨垃圾产生者的收集运输协议。须与符合条件的收集运输企业签订收集运输协议 -/
def foodWasteAgreement (companyQualified signed : Bool) : Bool :=
  companyQualified && signed

theorem signed_agreement_requires_qualified_company (companyQualified : Bool) :
    foodWasteAgreement companyQualified true = companyQualified := by
  simp [foodWasteAgreement]

example : foodWasteAgreement true true = true := by decide
example : foodWasteAgreement false true = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市餐厨垃圾管理条例»
