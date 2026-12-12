import Std

/- 《浙江省综合行政执法条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
-/

namespace LocalLaw.«浙江省».«本级».«浙江省综合行政执法条例»

/- 原文
第十六条　行政执法机关行政处罚权依法纳入到综合行政执法范围或者交由乡镇人民政府、街道办事处行使的，该行政执法机关应当按照规定继续履行其他监督管理职责，并为综合行政执法部门或者乡镇人民政府、街道办事处开展行政执法活动提供专业技术、业务培训等方面的支持保障。
-/

/- 原机关持续履职及保障。行政处罚权依法纳入综合执法或下交乡镇街道的，均触发继续履行其他监管职责和向接收方提供支持的义务 -/
def retainedDuties (integrated delegated : Bool) : Bool × Bool :=
  (integrated || delegated, integrated || delegated)

theorem transferDuties (integrated delegated : Bool) :
    retainedDuties integrated delegated =
      (if integrated = true ∨ delegated = true then (true, true) else (false, false)) := by
  cases integrated <;> cases delegated <;> decide

example : retainedDuties false true = (true, true) := by decide
example : retainedDuties false false = (false, false) := by decide

/- 原文
第三十六条　行政执法机关不依法履行行政执法相关法定职责或者协作义务的，其他有关行政执法机关可以向其提出书面建议，或者提请本级人民政府予以纠正。
县级以上人民政府所属部门违反本条例规定，拒不履行行政执法协同职责的，由本级人民政府予以通报批评；乡镇人民政府和街道办事处违反本条例规定，拒不履行行政执法协同职责的，由县（市、区）人民政府予以通报批评。
-/

/- 第二款通报批评。违反本条例并拒不履行协同职责时，所属部门由本级政府通报批评，乡镇街道由县级政府通报批评 -/
inductive Actor36 where
  | department | townshipOrSubdistrict
  deriving DecidableEq

inductive Authority36 where
  | sameLevel | countyLevel
  deriving DecidableEq

def criticismBy (actor : Actor36) (breach refusal : Bool) : Option Authority36 :=
  if breach && refusal then
    match actor with
    | .department => some .sameLevel
    | .townshipOrSubdistrict => some .countyLevel
  else none

theorem criticismAuthority (breach refusal : Bool) :
    criticismBy .department breach refusal = some .sameLevel ∧
      criticismBy .townshipOrSubdistrict breach refusal = some .countyLevel ↔
      breach = true ∧ refusal = true := by
  cases breach <;> cases refusal <;> decide

example : criticismBy .townshipOrSubdistrict true true = some .countyLevel := by decide
example : criticismBy .department true false = none := by decide

end LocalLaw.«浙江省».«本级».«浙江省综合行政执法条例»
