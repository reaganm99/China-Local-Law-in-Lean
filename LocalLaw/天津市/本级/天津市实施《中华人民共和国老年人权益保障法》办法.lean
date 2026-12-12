import Std

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
天津市人民代表大会常务委员会 · 索引公布日 1998-11-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国老年人权益保障法》办法»

/- 原文
第十五条　各级人民政府根据条件，可以在参观、游览、乘坐公共交通工具等方面，对老年人给予优待和照顾。
七十周岁以上的老年人，凭本人的《居民身份证》，游览公园免收门票费（不包括园内门票）；观看日场电影享受半费优待。
-/

/- 第二款游园门票与日场电影优待。年满七十周岁且凭本人居民身份证时，公园入园门票免收，日场电影半费，园内门票不在免收范围 -/
inductive Activity where
  | parkAdmission | internalParkTicket | daytimeFilm
  deriving DecidableEq

inductive TicketBenefit where
  | freeAdmission | halfPrice | noBenefit
  deriving DecidableEq

def ticketBenefit (age : Nat) (ownResidentId : Bool) (activity : Activity) : TicketBenefit :=
  if decide (70 ≤ age) && ownResidentId then
    match activity with
    | .parkAdmission => .freeAdmission
    | .daytimeFilm => .halfPrice
    | .internalParkTicket => .noBenefit
  else .noBenefit

theorem internalParkTicketExcluded (age : Nat) (ownResidentId : Bool) :
    ticketBenefit age ownResidentId .internalParkTicket = .noBenefit := by
  unfold ticketBenefit
  split <;> rfl

example : ticketBenefit 70 true .parkAdmission = .freeAdmission := by decide
example : ticketBenefit 70 true .daytimeFilm = .halfPrice := by decide
example : ticketBenefit 69 true .parkAdmission = .noBenefit := by decide
example : ticketBenefit 71 false .daytimeFilm = .noBenefit := by decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国老年人权益保障法》办法»
