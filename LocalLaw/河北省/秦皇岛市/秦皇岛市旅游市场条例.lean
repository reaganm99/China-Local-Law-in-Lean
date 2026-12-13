import Std

/- 《秦皇岛市旅游市场条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市旅游市场条例»

/- 原文
第二十四条　景区接待旅游团队时，应当核实旅行社提供的旅游行程单，对未提供旅游行程单的旅游团队，不得出售团队门票，并向旅游主管部门报告。
-/

/- 景区接待旅游团队。行程单未提供时不得出售团队门票，并须报告旅游主管部门 -/
def teamTicketBarred (receivingTeam hasItinerary : Bool) : Bool :=
  receivingTeam && !hasItinerary

def tourismReportRequired (receivingTeam hasItinerary : Bool) : Bool :=
  receivingTeam && !hasItinerary

theorem missingItineraryConsequences :
    teamTicketBarred true false = true ∧ tourismReportRequired true false = true :=
  ⟨rfl, rfl⟩

example : teamTicketBarred true true = false := rfl
example : tourismReportRequired false false = false := rfl

/- 原文
第三十七条　旅行社组织、接待旅游者，不得指定具体购物场所，不得安排另行付费旅游项目。但是，经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的除外。
经与旅游者协商一致或者旅游者要求指定具体购物场所、安排另行付费旅游项目的，应当订立书面合同，明示具体购物场所、另行付费旅游项目的基本信息以及可能存在的消费风险。
-/

/- 指定购物场所或安排另付费项目。协商一致或旅游者要求时，还须不影响其他旅游者行程，例外内仍须书面合同及信息和风险明示 -/
def shoppingException (agreement requested disruptsOthers : Bool) : Bool :=
  (agreement || requested) && !disruptsOthers

def shoppingArrangementMeetsArticle37
    (agreement requested disruptsOthers writtenContract basicInfo riskDisclosure : Bool) : Bool :=
  shoppingException agreement requested disruptsOthers &&
    writtenContract && basicInfo && riskDisclosure

theorem disruptionDefeatsShoppingException (agreement requested : Bool) :
    shoppingException agreement requested true = false := by
  simp [shoppingException]

example : shoppingArrangementMeetsArticle37 false true false true true true = true := rfl
example : shoppingArrangementMeetsArticle37 true false false true true false = false := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市旅游市场条例»
