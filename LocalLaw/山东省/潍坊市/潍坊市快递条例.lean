import Std

/- 《潍坊市快递条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2023-01-10，施行日 2023-03-15
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市快递条例»

/- 原文
第十四条　经营快递业务的企业分拣作业时，应当按照快件的种类、时限分别处理，分区作业，规范操作，并及时录入处理信息，上传网络，不得在露天场地堆放快件，不得直接着地处理快件，不得占用道路分拣和投递快件。
-/

/- 快递企业分拣条件和禁止行为。按种类与时限分区规范作业并及时录入和上传信息。不得露天堆放、直接着地处理或占用道路分拣和投递。 -/
def courierSortingReady
    (byCategory byDeadline zoned standard timelyRecord timelyUpload : Bool) : Bool :=
  byCategory && byDeadline && zoned && standard && timelyRecord && timelyUpload

def prohibitedSortingPractice (outdoorStack groundHandling roadOccupation : Bool) : Bool :=
  outdoorStack || groundHandling || roadOccupation

theorem roadOccupationProhibited (outdoorStack groundHandling : Bool) :
    prohibitedSortingPractice outdoorStack groundHandling true = true := by
  cases outdoorStack <;> cases groundHandling <;> decide

example : courierSortingReady true true true true true true = true := by decide
example : prohibitedSortingPractice false false false = false := by decide

/- 原文
第十六条　经营快递业务的企业无正当理由不得低于成本价格提供快递服务。
-/

/- 快递服务低于成本定价。快递企业无正当理由不得低于成本价提供快递服务。 -/
def prohibitedCourierPrice (price cost : Nat) (justified : Bool) : Bool :=
  decide (price < cost) && !justified

theorem atCostOutsideProhibition (cost : Nat) (justified : Bool) :
    prohibitedCourierPrice cost cost justified = false := by
  simp [prohibitedCourierPrice]

example : prohibitedCourierPrice 8 9 false = true := by decide
example : prohibitedCourierPrice 8 9 true = false := by decide

end LocalLaw.«山东省».«潍坊市».«潍坊市快递条例»
