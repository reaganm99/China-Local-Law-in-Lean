import Std

/- 《温州市荣誉市民条例》
温州市人民代表大会 · 索引公布日 2020-08-07，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
-/

namespace LocalLaw.«浙江省».«温州市».«温州市荣誉市民条例»

/- 原文
第十二条　荣誉市民称号为其获得者终身享有，但依照本条例规定被撤销或者终止的除外。
荣誉市民应当珍视并保持荣誉，模范遵守宪法和法律法规，自觉维护荣誉市民称号的声誉。
-/

/- 第一款称号存续。获得称号后终身享有，但依法撤销或终止的除外 -/
def retainsHonor (awarded revoked terminated : Bool) : Bool :=
  awarded && !revoked && !terminated

theorem honorEndsOnRevocationOrTermination (revoked terminated : Bool) :
    retainsHonor true revoked terminated = !(revoked || terminated) := by
  cases revoked <;> cases terminated <;> decide

example : retainsHonor true false false = true := by decide
example : retainsHonor true false true = false := by decide
example : retainsHonor false false false = false := by decide

/- 原文
第十四条　对到访本市的外国友好城市行政首长、议会议长以及国际知名人士等需要授予荣誉市民称号的，可以不适用本条例第五条的规定。
-/

/- 第五条程序的适用例外。到访本市且属于条文所列范围、确有授予需要时，可不适用第五条 -/
def mayOmitArticleFive (visiting coveredGuest awardNeeded : Bool) : Bool :=
  visiting && coveredGuest && awardNeeded

theorem visitingCoveredGuestRequiresAwardNeed (awardNeeded : Bool) :
    mayOmitArticleFive true true awardNeeded = awardNeeded := by
  cases awardNeeded <;> decide

example : mayOmitArticleFive true true true = true := by decide
example : mayOmitArticleFive false true true = false := by decide
example : mayOmitArticleFive true true false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市荣誉市民条例»
