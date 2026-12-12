import Std

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2014-03-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区梧州骑楼文化街区保护条例»

/- 原文
第九条　骑楼街区保护总体规划由梧州市人民政府组织编制，报自治区人民政府审批。详细规划由梧州市人民政府住房和城乡建设主管部门组织编制，报梧州市人民政府审批，并向社会公布。
经批准的骑楼街区的总体规划和详细规划，任何单位和个人不得擅自修改。确需修改的，应当依照原审批程序办理。
-/

/- 第二款已批准规划的修改。已批准的保护总体规划和详细规划确需修改时，应依照原审批程序办理 -/
def approvedPlanAmendmentComplies (needsAmendment originalProcedure : Bool) : Bool :=
  needsAmendment && originalProcedure

theorem approvedPlanAmendmentRequiresOriginalProcedure (needsAmendment : Bool) :
    approvedPlanAmendmentComplies needsAmendment false = false := by
  cases needsAmendment <;> rfl

example : approvedPlanAmendmentComplies true true = true := by decide
example : approvedPlanAmendmentComplies true false = false := by decide
example : approvedPlanAmendmentComplies false true = false := by decide

/- 原文
第十四条　骑楼街区建筑物所有权人确不具备维护和修缮能力的，梧州市人民政府应当给予适当补助；愿意迁出骑楼街区外居住的，政府可以采取收购、置换产权等方式予以保护利用。
出售由政府给予维护和修缮补助的骑楼建筑，在同等条件下，政府可以优先收购。
鼓励和支持单位和个人以各种形式投资或者购买骑楼建筑物，对骑楼建筑物进行保护利用。
-/

/- 第二款政府优先收购。出售获政府维护和修缮补助的骑楼建筑时，在同等条件下政府可以优先收购 -/
def governmentPriorityPurchase (forSale subsidized equalTerms : Bool) : Bool :=
  forSale && subsidized && equalTerms

theorem subsidizedSalePriorityUnderEqualTerms (equalTerms : Bool) :
    governmentPriorityPurchase true true equalTerms = equalTerms := by
  rfl

example : governmentPriorityPurchase true true true = true := by decide
example : governmentPriorityPurchase true false true = false := by decide
example : governmentPriorityPurchase true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区梧州骑楼文化街区保护条例»
