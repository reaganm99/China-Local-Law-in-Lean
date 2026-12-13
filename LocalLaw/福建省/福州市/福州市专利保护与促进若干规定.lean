import Std

/- 《福州市专利保护与促进若干规定》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612812a1115328
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
-/

namespace LocalLaw.«福建省».«福州市».«福州市专利保护与促进若干规定»

/- 原文
第九条　市、县（市、区）人民政府财政资金资助为主的项目所产生的专利，权属归项目承担单位所有，政府主管部门与项目承担单位另有约定的除外。
-/

/- 主要由市、县（市、区）人民政府财政资金资助的项目所产生的专利。政府主管部门与项目承担单位无另行约定时，权属归项目承担单位 -/
def defaultPatentOwner {Party : Type} (projectUndertaker : Party)
    (mainLocalGovernmentFunding separateAgreement : Bool) : Option Party :=
  if mainLocalGovernmentFunding && !separateAgreement then
    some projectUndertaker
  else
    none

theorem defaultPatentOwnerOfMainPublicFunding {Party : Type} (projectUndertaker : Party) :
    defaultPatentOwner projectUndertaker true false = some projectUndertaker := rfl

example : defaultPatentOwner "项目承担单位" true false = some "项目承担单位" := rfl
example : defaultPatentOwner "项目承担单位" true true = none := rfl
example : defaultPatentOwner "项目承担单位" false false = none := rfl

end LocalLaw.«福建省».«福州市».«福州市专利保护与促进若干规定»
