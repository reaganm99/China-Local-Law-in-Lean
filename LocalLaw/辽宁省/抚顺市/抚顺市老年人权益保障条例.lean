import Std

/- 《抚顺市老年人权益保障条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2006-09-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市老年人权益保障条例»

/- 原文
第十九条　七十周岁以上老年人持《高龄老年人优待证》，在本行政区域内可以享受下列待遇：
（一）免费乘坐市内公共汽车和电铁客车；
（二）在卫生部门所属医院或者老年人原单位医院就医，免收普诊挂号费；
（三）公园、旅游景点对老年人免费或者优惠开放；
（四）在影剧院、俱乐部、文化宫观看影剧（特殊演出除外），可以半价购买门票入场；
（五）免费参观各类画展、摄影展、书法展和文物展；
（六）免费使用收费厕所。
-/

/- 第四项的观演门票优待。年满七十周岁、持高龄老年人优待证者在本行政区域内，于影剧院、俱乐部或文化宫观看影剧，可半价购票，特殊演出除外 -/
inductive PerformanceVenue where
  | theater | club | culturalPalace | other
  deriving DecidableEq

def eligibleForHalfPrice (age : Nat) (hasCard inJurisdiction : Bool)
    (venue : PerformanceVenue) (watchingFilmOrPlay specialPerformance : Bool) : Bool :=
  decide (70 ≤ age) && hasCard && inJurisdiction && decide (venue ≠ .other) &&
    watchingFilmOrPlay && !specialPerformance

theorem specialPerformanceExcludesHalfPrice (age : Nat) (hasCard inJurisdiction : Bool)
    (venue : PerformanceVenue) (watchingFilmOrPlay specialPerformance : Bool)
    (hSpecial : specialPerformance = true) :
    eligibleForHalfPrice age hasCard inJurisdiction venue watchingFilmOrPlay
      specialPerformance = false := by
  simp [eligibleForHalfPrice, hSpecial]

example : eligibleForHalfPrice 70 true true .theater true false = true := by decide
example : eligibleForHalfPrice 69 true true .theater true false = false := by decide
example : eligibleForHalfPrice 70 true true .club true true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市老年人权益保障条例»
