import Std

/- 《长治市生活垃圾分类管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2020-12-14，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
-/

namespace LocalLaw.«山西省».«长治市».«长治市生活垃圾分类管理条例»

/- 原文
第二十一条　现有居住小区未配套建设垃圾房或者垃圾房不符合生活垃圾分类投放要求的，由乡（镇）人民政府、街道办事处按照有关规定，配齐生活垃圾分类收集容器。
农村地区根据实际需要，可以配套建设符合生活垃圾分类要求的垃圾房，配备生活垃圾分类收集容器。
-/

/- 第一款。现有居住小区无配套垃圾房或其垃圾房不符合分类投放要求时，由乡镇政府、街道办事处配齐分类收集容器 -/
def mustProvideContainers (existingCommunity hasRoom compliantRoom : Bool) : Bool :=
  existingCommunity && (!hasRoom || !compliantRoom)

theorem existingCommunityWithNonconformingRoom (hasRoom : Bool) :
    mustProvideContainers true hasRoom false = true := by
  cases hasRoom <;> decide

example : mustProvideContainers true false false = true := by decide
example : mustProvideContainers true true true = false := by decide
example : mustProvideContainers false false false = false := by decide

/- 原文
第二十五条　国家机关、事业单位和使用财政性资金的其他组织应当实行绿色办公，推广无纸化办公，优先采购可以循环利用、资源化利用的办公用品，不得采购办公场所使用的一次性杯具。集中用餐的，不得提供一次性餐具。\
 
鼓励其他单位和社会组织使用可以循环利用、资源化利用的办公用品，减少使用一次性杯具和餐具。鼓励个人减少使用或者不使用一次性用品。 
-/

/- 第一款的一次性餐具规则。国家机关、事业单位及使用财政性资金的其他组织集中用餐时不得提供一次性餐具 -/
inductive OfficeKind
  | stateAgency | publicInstitution | other (usesFiscalFunds : Bool)

def disposableTablewareForbidden (kind : OfficeKind) (organizedMeal : Bool) : Bool :=
  organizedMeal && (match kind with
    | .stateAgency | .publicInstitution => true
    | .other usesFiscalFunds => usesFiscalFunds)

theorem publiclyFundedOrganizedMeal :
    disposableTablewareForbidden (.other true) true = true := by decide

example : disposableTablewareForbidden .publicInstitution true = true := by decide
example : disposableTablewareForbidden .stateAgency false = false := by decide
example : disposableTablewareForbidden (.other false) true = false := by decide

end LocalLaw.«山西省».«长治市».«长治市生活垃圾分类管理条例»
