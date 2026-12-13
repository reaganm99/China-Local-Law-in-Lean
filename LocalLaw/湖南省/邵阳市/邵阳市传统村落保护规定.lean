import Std

/- 《邵阳市传统村落保护规定》
邵阳市人民代表大会常务委员会 · 索引公布日 2023-12-21，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市传统村落保护规定»

/- 原文
第三条　市、县（市、区）人民政府应当将传统村落保护纳入国民经济和社会发展规划，建立健全传统村落保护工作协调机制，根据实际情况安排保护经费，并纳入财政预算。
市、县（市、区）人民政府住房和城乡建设主管部门负责传统村落保护的指导、协调和监督管理工作。市、县（市、区）人民政府财政、自然资源、农业农村、文旅广体、应急管理等相关部门应当按照各自职责，做好传统村落保护和发展工作。
传统村落所在地乡（镇）人民政府、街道办事处应当在上级主管部门的指导下，配合编制和组织实施传统村落保护发展规划，完善传统村落基础和公共服务设施，落实消防安全和白蚁病虫害防治，指导督促村（居）民委员会做好传统村落保护。
传统村落所在地村（居）民委员会应当向村（居）民宣传传统村落保护的相关法律法规，组织村（居）民代表会议将保护事项纳入村规民约，督促村（居）民按照保护要求合理使用传统建筑，组织指导村（居）民开展民俗文化活动，并安排专人负责传统村落保护工作。
-/

/- 传统村落保护经费安排。市、县级人民政府根据实际情况安排经费并纳入财政预算。 -/
def villageProtectionFunding (fundsArrangedAsNeeded includedInBudget : Bool) : Bool :=
  fundsArrangedAsNeeded && includedInBudget

theorem villageProtectionFundingNeedsIncludedInBudget (fundsArrangedAsNeeded : Bool) :
    villageProtectionFunding fundsArrangedAsNeeded false = false := by
  cases fundsArrangedAsNeeded <;> rfl

example : villageProtectionFunding true true = true := by decide
example : villageProtectionFunding true false = false := by decide

end LocalLaw.«湖南省».«邵阳市».«邵阳市传统村落保护规定»
