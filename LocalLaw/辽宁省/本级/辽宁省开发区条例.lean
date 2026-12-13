import Std

/- 《辽宁省开发区条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省开发区条例»

/- 原文
第二十四条　开发区推行"管委会+公司"的运行机制，管理机构负责开发区的政策制定、发展规划、行政审批、投资促进等工作，运营公司负责开发区土地开发、投融资、基础设施建设、招商引资等工作。
-/

/- 列举事项的职责分配。管理机构负责行政审批等事项，运营公司负责基础设施建设等事项 -/
inductive DevelopmentTask where
  | policy | planning | approval | investmentPromotion
  | landDevelopment | financing | infrastructure | investmentAttraction

inductive DevelopmentActor where
  | administration | operator
  deriving DecidableEq

def responsibleActor : DevelopmentTask → DevelopmentActor
  | .policy | .planning | .approval | .investmentPromotion => .administration
  | .landDevelopment | .financing | .infrastructure | .investmentAttraction => .operator

theorem approval_and_infrastructure :
    responsibleActor .approval = .administration ∧
      responsibleActor .infrastructure = .operator := by decide

example : responsibleActor .planning = .administration := by decide
example : responsibleActor .landDevelopment ≠ .administration := by decide

/- 原文
第三十一条　支持和服务开发区开展横向合作，与其他经济体以合作共建、委托管理等方式，建设跨区域合作产业园区或者产业合作联盟。
鼓励和服务有条件的开发区与其他国家（地区）、跨国公司开展国际合作，支持和服务各类国际合作产业园建设。
-/

/- 第二款的国际合作鼓励。对具备条件的开发区开展所列国际合作予以鼓励和服务 -/
inductive CooperationPartner where
  | foreignCountryOrRegion | multinational | domestic
  deriving DecidableEq

def coveredInternationalCooperation (qualified : Bool)
    (partner : CooperationPartner) : Bool :=
  qualified && (decide (partner = .foreignCountryOrRegion) ||
    decide (partner = .multinational))

theorem qualified_multinational_cooperation :
    coveredInternationalCooperation true .multinational = true := by decide

example : coveredInternationalCooperation true .foreignCountryOrRegion = true := by decide
example : coveredInternationalCooperation false .multinational = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省开发区条例»
