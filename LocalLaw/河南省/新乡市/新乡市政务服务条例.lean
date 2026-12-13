import Std

/- 《新乡市政务服务条例》
新乡市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市政务服务条例»

/- 原文
第二十四条　分类编制并公布惠企政策、惠民政策、人才政策、招商政策、金融服务政策等清单，推动免申即享全覆盖。
-/

/- 列举的五类政策清单及免申即享。分类编制并公布惠企、惠民、人才、招商及金融服务政策清单，并推动免申即享全覆盖。 -/
structure PolicyLists where
  business : Bool
  residents : Bool
  talent : Bool
  investment : Bool
  finance : Bool

def policyMeasuresFulfilled (prepared published : PolicyLists)
    (promotesCoverage : Bool) : Bool :=
  (prepared.business && published.business) &&
  (prepared.residents && published.residents) &&
  (prepared.talent && published.talent) &&
  (prepared.investment && published.investment) &&
  (prepared.finance && published.finance) &&
  promotesCoverage

theorem missingTalentListPreventsFulfillment :
    policyMeasuresFulfilled ⟨true, true, false, true, true⟩
      ⟨true, true, true, true, true⟩ true = false := rfl

example : policyMeasuresFulfilled ⟨true, true, true, true, true⟩
    ⟨true, true, true, true, true⟩ true = true := rfl
example : policyMeasuresFulfilled ⟨true, true, true, true, true⟩
    ⟨true, true, true, false, true⟩ true = false := rfl
example : policyMeasuresFulfilled ⟨true, true, true, true, true⟩
    ⟨true, true, true, true, true⟩ false = false := rfl

end LocalLaw.«河南省».«新乡市».«新乡市政务服务条例»
