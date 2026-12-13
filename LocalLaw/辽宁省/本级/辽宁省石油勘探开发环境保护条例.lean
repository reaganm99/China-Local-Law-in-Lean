import Std

/- 《辽宁省石油勘探开发环境保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-09-27
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省石油勘探开发环境保护条例»

/- 原文
第十四条　石油勘探开发作业产生的固体废物应当回收、处理。对暂时不利用或者不能利用的，应当建设符合国家标准的存贮场所。存贮的固体废物应当定期清理，防止污染环境。
产生的含有毒化学药剂的泥浆、含油岩屑、污油、油泥或者清罐浮渣、底泥等污染物，应当按照危险废物管理规定进行转移、贮存和处理。
-/

/- 第一款暂时不利用或不能利用的作业固体废物。两种情形任一成立即须建设符合国家标准的存贮场所 -/
def compliantStorageRequired (temporarilyUnused unusable : Bool) : Bool :=
  temporarilyUnused || unusable

theorem unusableWasteRequiresStorage (temporarilyUnused : Bool) :
    compliantStorageRequired temporarilyUnused true = true := by
  cases temporarilyUnused <;> rfl

example : compliantStorageRequired true false = true := rfl
example : compliantStorageRequired false false = false := rfl

/- 原文
第二十六条　违反本条例规定的其他违法行为，按照有关法律、法规的规定予以处罚。
-/

/- 违反本条例的其他违法行为的处罚依据。如属违反本条例的其他违法行为，按有关法律法规规定处罚 -/
def referToRelevantPenaltyProvisions (violatesRegulation coveredBySpecificPenalty : Bool) :
    Bool :=
  violatesRegulation && !coveredBySpecificPenalty

theorem specificPenaltyExcludesResidualReferral (violatesRegulation : Bool) :
    referToRelevantPenaltyProvisions violatesRegulation true = false := by
  cases violatesRegulation <;> rfl

example : referToRelevantPenaltyProvisions true false = true := rfl
example : referToRelevantPenaltyProvisions false false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省石油勘探开发环境保护条例»
