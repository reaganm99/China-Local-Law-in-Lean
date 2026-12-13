import Std

/- 《营口市人才发展促进条例》
营口市人民代表大会常务委员会 · 索引公布日 2025-12-22，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市人才发展促进条例»

/- 原文
第三十三条　经相关主管部门认定的高层次人才，可以按照有关规定为其提供医疗保障、家属安置、入住人才公寓等服务。
-/

/- 人才公寓服务。依本条提供入住人才公寓服务涉及主管部门认定和有关规定。 -/
def talentApartmentService (recognized meetsRules : Bool) : Bool :=
  recognized && meetsRules

theorem talentApartmentRequiresRecognition (recognized meetsRules : Bool)
    (h : talentApartmentService recognized meetsRules = true) :
    recognized = true ∧ meetsRules = true := by
  simpa [talentApartmentService] using h

example : talentApartmentService true true = true := by decide
example : talentApartmentService true false = false := by decide
example : talentApartmentService false true = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市人才发展促进条例»
