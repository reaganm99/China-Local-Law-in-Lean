import Std

/- 《朝阳市城市绿化管理规定》
朝阳市人民代表大会常务委员会 · 索引公布日 2019-11-28，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市城市绿化管理规定»

/- 原文
第九条　城市绿化应当坚持因地制宜、建管并重的原则，充分利用本地自然和人文条件，合理配置植物类型，提高自然生态效应和景观效果，选用、引进节水耐旱、抗病性强、美化效果好、经济环保的优良植物品种。
-/

/- 绿化规划原则。仅编码因地制宜、建管并重及利用本地自然与人文条件的要求。 -/
def planningPrinciplesMet (siteSpecific constructionAndManagement localNatural localCultural : Bool) : Bool :=
  siteSpecific && constructionAndManagement && localNatural && localCultural

theorem localContextRequired (siteSpecific constructionAndManagement localNatural : Bool) :
    planningPrinciplesMet siteSpecific constructionAndManagement localNatural false = false := by
  simp [planningPrinciplesMet]

example : planningPrinciplesMet true true true true = true := rfl
example : planningPrinciplesMet true true true false = false := rfl

/- 原文
第十六条　确因抢险需要砍伐、迁移、修剪树木或者挖掘、占用绿地的，抢险单位可以先行处理，但应当在抢险后四十八小时内向审批行政主管部门及城市绿化行政主管部门通报，并依法补办有关手续。
-/

/- 抢险先行处理后的通报及手续。确因抢险需要先行处理时，须自抢险后四十八小时内通报两主管部门，并依法补办手续。通报用分钟计，补办单独记录。 -/
def emergencyFollowup (needed : Bool) (approvalMinutes greeningMinutes : Nat)
    (paperwork : Bool) : Prop :=
  needed = true ∧ approvalMinutes ≤ 48 * 60 ∧ greeningMinutes ≤ 48 * 60 ∧ paperwork = true

theorem emergencyFollowupIncludesPaperwork (needed paperwork : Bool)
    (approvalMinutes greeningMinutes : Nat)
    (h : emergencyFollowup needed approvalMinutes greeningMinutes paperwork) :
    paperwork = true := h.2.2.2

example : emergencyFollowup true 2880 2880 true := by unfold emergencyFollowup; decide
example : ¬ emergencyFollowup true 2880 2881 true := by unfold emergencyFollowup; decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市城市绿化管理规定»
