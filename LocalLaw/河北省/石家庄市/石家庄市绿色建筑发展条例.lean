import Std

/- 《石家庄市绿色建筑发展条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市绿色建筑发展条例»

/- 原文
第二十条　绿色建筑交付使用时，建设单位应当依法向建筑所有权人或者受托管理人提供绿色建筑相关资料。
-/

/- 绿色建筑交付资料。仅建模交付时建设单位向合格接收方依法提供相关资料的要求 -/
def handoverDocumentsProvided (delivered owner entrusted lawfullyProvided : Bool) : Bool :=
  !delivered || ((owner || entrusted) && lawfullyProvided)

theorem handoverDocumentsRequirements (owner entrusted lawfullyProvided : Bool) :
    handoverDocumentsProvided true owner entrusted lawfullyProvided = true ↔
      (owner = true ∨ entrusted = true) ∧ lawfullyProvided = true := by
  cases owner <;> cases entrusted <;> cases lawfullyProvided <;> decide

example : handoverDocumentsProvided true false true true = true := by decide
example : handoverDocumentsProvided true false false true = false := by decide
example : handoverDocumentsProvided true true false false = false := by decide

/- 原文
第二十九条　市、县级人民政府应当根据绿色建筑专项规划，安排资金重点支持下列活动：
（一）纳入政府采购绿色建材示范工程项目的建设；
（二）星级绿色建筑、装配式建筑、超低能耗建筑、被动式超低能耗建筑、近零能耗建筑、零碳建筑项目的评审、评价；
（三）国家、河北省规定的其他应当支持的绿色建筑发展活动。
-/

/- 政府资金重点支持活动。建模专项规划下三类重点支持活动，示范工程以纳入政府采购绿色建材示范工程项目为条件 -/
def priorityFundingActivity
    (includedDemonstrationConstruction listedProjectAssessment nationalOther provincialOther : Bool) :
    Bool :=
  includedDemonstrationConstruction || listedProjectAssessment || nationalOther || provincialOther

theorem excludedWhenNoFundingActivityApplies :
    priorityFundingActivity false false false false = false := by decide

example : priorityFundingActivity false true false false = true := by decide
example : priorityFundingActivity false false false true = true := by decide
example : priorityFundingActivity false false false false ≠ true := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市绿色建筑发展条例»
