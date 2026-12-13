import Std

/- 《贵港市平南龚州生态园保护条例》
贵港市人民代表大会常务委员会 · 索引公布日 2021-12-07，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市平南龚州生态园保护条例»

/- 原文
第十二条　生态园内禁止新建、改建、扩建居民住宅，现有的居民住宅应当按照规划要求进行整治或者逐步搬迁。
-/

/- 园内居民住宅建设及已有住宅处置。生态园内不得新建、改建或扩建居民住宅，原有住宅依规划整治或者逐步搬迁。 -/
inductive Article12Activity where
  | build | rebuild | expand | rectifyExisting | relocateExisting

def article12Complies (insidePark conformsToPlan : Bool) (activity : Article12Activity) : Bool :=
  if insidePark then
    match activity with
    | .build | .rebuild | .expand => false
    | .rectifyExisting | .relocateExisting => conformsToPlan
  else true

theorem article12_inside_park (plan : Bool) :
    article12Complies true plan .build = false ∧
    article12Complies true plan .rebuild = false ∧
    article12Complies true plan .expand = false ∧
    article12Complies true plan .rectifyExisting = plan ∧
    article12Complies true plan .relocateExisting = plan :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

example : article12Complies true true .relocateExisting = true := rfl
example : article12Complies true true .expand = false := rfl

/- 原文
第二十五条　除导盲犬、扶助犬外，禁止携带犬只等动物入园。园林行政主管部门应当在入口处等显著位置设置禁止标识。
-/

/- 动物入园例外及管理部门标识义务。携带动物入园的例外为导盲犬及扶助犬，园林行政主管部门须在入口处等显著位置设置禁止标识。 -/
inductive Article25Animal where
  | guideDog | assistanceDog | other

def article25EntryAllowed : Article25Animal → Bool
  | .guideDog | .assistanceDog => true
  | .other => false

def article25SignDutyMet (prohibitionSign conspicuousLocation : Bool) : Bool :=
  prohibitionSign && conspicuousLocation

theorem article25_entry_exceptions :
    article25EntryAllowed .guideDog = true ∧
    article25EntryAllowed .assistanceDog = true ∧
    article25EntryAllowed .other = false := ⟨rfl, rfl, rfl⟩

example : article25SignDutyMet true true = true := rfl
example : article25SignDutyMet true false = false := rfl

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市平南龚州生态园保护条例»
