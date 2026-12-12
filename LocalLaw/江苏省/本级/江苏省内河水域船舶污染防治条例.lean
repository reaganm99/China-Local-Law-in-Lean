import Std

/- 《江苏省内河水域船舶污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
-/

namespace LocalLaw.«江苏省».«本级».«江苏省内河水域船舶污染防治条例»

/- 原文
第二条　在本省内河水域（不含长江水域）航行、停泊、作业的船舶以及从事船舶修造、拆解、装卸等与内河水域环境有关作业活动的单位或者个人，应当遵守本条例。
-/

/- 江苏省内河水域船舶及相关作业主体。非长江的本省内河范围内，航行、停泊或作业的船舶，以及从事与该水域环境有关作业的单位或个人适用本条例。 -/
def coveredByInlandRule (inProvinceInland onYangtze : Bool)
    (vesselNavigating vesselMoored vesselOperating : Bool)
    (unitOrIndividual environmentRelatedWork : Bool) : Bool :=
  inProvinceInland && !onYangtze &&
    (vesselNavigating || vesselMoored || vesselOperating ||
      (unitOrIndividual && environmentRelatedWork))

theorem yangtze_excluded (inland navigation moored operating unit work : Bool) :
    coveredByInlandRule inland true navigation moored operating unit work = false := by
  cases inland <;> rfl

example : coveredByInlandRule true false false true false false false = true := rfl
example : coveredByInlandRule true false false false false true true = true := rfl
example : coveredByInlandRule true false false false false true false = false := rfl
example : coveredByInlandRule true true true false false false false = false := rfl

/- 原文
第六条　交通运输主管部门、海事管理机构应当加强船舶污染防治法律、法规和本条例的宣传，在航道沿岸设置宣传设施，免费发放宣传资料；加大监督检查力度，贯彻处罚与教育相结合的原则，增强船员等水上作业人员的污染防治意识。
交通运输主管部门、海事管理机构、市容环卫管理部门应当建立健全内河水域船舶污染防治的行政执法责任制度，依法行政，文明执法，加强服务，公布举报电话、信箱或者电子邮件地址，受理对船舶污染行为的举报，并及时予以处理。
-/

/- 交通运输、海事和市容环卫管理部门的举报办理。第二款的举报办理要求包括至少公开一种联系渠道、受理举报并及时处理。 -/
def reportingDutiesMet (phone mailbox email accepted timely : Bool) : Bool :=
  (phone || mailbox || email) && accepted && timely

theorem late_handling_fails (phone mailbox email : Bool) :
    reportingDutiesMet phone mailbox email true false = false := by
  cases phone <;> cases mailbox <;> cases email <;> rfl

example : reportingDutiesMet false false true true true = true := rfl
example : reportingDutiesMet false false false true true = false := rfl
example : reportingDutiesMet true false false false true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省内河水域船舶污染防治条例»
