import Std

/- 《大同市人民代表大会常务委员会人事任免办法》
大同市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会人事任免办法»

/- 原文
第五条　在市人民代表大会闭会期间，在市长、市监委主任、市中级人民法院院长、市人民检察院检察长因故不能担任职务的时候，在副职领导人员中决定一名代理的人选，决定代理检察长应当报省人民检察院和省人民代表大会常务委员会备案。
-/

/- 代理检察长报备。决定代理检察长须同时报省人民检察院及省人大常委会备案 -/
def actingChiefProcuratorFiled (provincialProcuratorate provincialStandingCommittee : Bool) : Bool :=
  provincialProcuratorate && provincialStandingCommittee

theorem procuratorateFilingAloneInsufficient :
    actingChiefProcuratorFiled true false = false := rfl

example : actingChiefProcuratorFiled true true = true := rfl
example : actingChiefProcuratorFiled false true = false := rfl

/- 原文
第二十一条　提请市人大常委会决定任命、任命、批准任命的地方国家机关工作人员未获通过时，可根据工作需要和本人条件，经进一步协商后，由提请机关在以后的市人大常委会会议时继续提名。如果两次提名未获通过，在一年以内不得再提名为同一职务的人选。
-/

/- 再次提名限制。同一职务两次提名未获通过后，一年以内不得再提名；一年以内由已按适用口径核定的布尔值表示 -/
def nominationBar (failedNominations : Nat) (samePost withinOneYear : Bool) : Bool :=
  decide (2 ≤ failedNominations) && samePost && withinOneYear

theorem twoFailedNominationsBarSamePost :
    nominationBar 2 true true = true := rfl

example : nominationBar 1 true true = false := rfl
example : nominationBar 2 false true = false := rfl
example : nominationBar 2 true false = false := rfl

end LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会人事任免办法»
