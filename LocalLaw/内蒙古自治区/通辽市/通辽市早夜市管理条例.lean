import Std

/- 《通辽市早夜市管理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2025-12-31
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市早夜市管理条例»

/- 原文
第六条　市、旗县级人民政府城市管理综合行政执法部门牵头开展早夜市行政执法，负责对早夜市及周边的环境卫生、经营秩序等进行监督管理。
公安机关负责对早夜市及其周边治安秩序、道路交通秩序进行监督管理，在早夜市周边合理施划限时停车泊位，在早夜市起止点设置限时停放车辆交通标志。
市场监督管理部门负责对早夜市食品安全、交易秩序、经营范围等进行监督管理。
消防救援机构负责对早夜市消防安全进行综合监督管理，指导镇人民政府、街道办事处对辖区内早夜市开展消防安全检查和宣传教育。
农牧部门负责对早夜市动物产品经营、加工等活动中的动物防疫实施监督管理。
卫生健康部门负责做好早夜市突发公共卫生事件处置等工作。
发展改革、财政、住房和城乡建设、生态环境、应急管理、文化和旅游、民政、人力资源和社会保障、司法行政、网信等部门根据各自职责，依法做好相关工作。
-/

/- 早夜市综合执法牵头。市、旗县级政府的城市管理综合行政执法部门牵头开展早夜市行政执法 -/
inductive MarketGovernmentLevel where
  | city | bannerCounty | town

def leadsMarketEnforcement (level : MarketGovernmentLevel)
    (urbanManagementEnforcement : Bool) : Bool :=
  match level with
  | .city | .bannerCounty => urbanManagementEnforcement
  | .town => false

theorem marketEnforcementLeadLevels (level : MarketGovernmentLevel) (urban : Bool) :
    leadsMarketEnforcement level urban = true ↔
      (level = .city ∨ level = .bannerCounty) ∧ urban = true := by
  cases level <;> simp [leadsMarketEnforcement]

example : leadsMarketEnforcement .bannerCounty true = true := rfl
example : leadsMarketEnforcement .town true = false := rfl

/- 原文
第十条　违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
-/

/- 违规行为的处罚依据。违规行为按照有关法律、法规的规定予以处罚 -/
def marketPenaltyConditions (ordinanceViolation applicablePenaltyProvision : Bool) : Bool :=
  ordinanceViolation && applicablePenaltyProvision

theorem marketPenaltyNeedsExternalProvision (violation : Bool) :
    marketPenaltyConditions violation false = false := by
  simp [marketPenaltyConditions]

example : marketPenaltyConditions true true = true := rfl
example : marketPenaltyConditions true false = false := rfl

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市早夜市管理条例»
