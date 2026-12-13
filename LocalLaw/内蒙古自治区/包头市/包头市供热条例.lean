import Std

/- 《包头市供热条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市供热条例»

/- 原文
第九条　新建、改建、扩建建设工程需要配套建设的相应供热设施，应当与主体工程同时设计、同时施工、同时使用。
-/

/- 供热设施配套建设。新建、改建或扩建工程需要配套供热设施时，三个阶段均须与主体工程同步 -/
inductive ProjectKind where
  | newConstruction | reconstruction | expansion
  deriving DecidableEq

def heatingSynchronizationSatisfied (kind : ProjectKind)
    (needsFacilities designTogether buildTogether useTogether : Bool) : Bool :=
  match kind with
  | .newConstruction | .reconstruction | .expansion =>
    !needsFacilities || (designTogether && buildTogether && useTogether)

theorem expansionMissingConcurrentUse (designTogether buildTogether : Bool) :
    heatingSynchronizationSatisfied .expansion true designTogether buildTogether false = false := by
  cases designTogether <;> cases buildTogether <;> rfl

example : heatingSynchronizationSatisfied .newConstruction true true true true = true := rfl
example : heatingSynchronizationSatisfied .reconstruction true true false true = false := rfl
example : heatingSynchronizationSatisfied .expansion false false false false = true := rfl

/- 原文
第二十五条　供热价格实行政府定价。
供热价格由市价格行政主管部门按照居民供热价格和非居民供热价格分别核定，居民住宅、居民自用车库、社区公益用房、居民委员会和村民委员会工作用房、社会福利机构用房等执行居民供热价格。居民住宅用于经营活动的，执行非居民供热价格。
-/

/- 指定用房的供热价格类别。条文明列的居民类用房执行居民供热价，居民住宅用于经营活动时执行非居民供热价 -/
inductive ListedPremises where
  | dwelling (businessUse : Bool)
  | residentPrivateGarage | communityPublicUse | residentsCommitteeOffice
  | villagersCommitteeOffice | socialWelfarePremises
  deriving DecidableEq

inductive HeatingTariff where
  | resident | nonresident
  deriving DecidableEq

def listedHeatingTariff : ListedPremises → HeatingTariff
  | .dwelling true => .nonresident
  | .dwelling false | .residentPrivateGarage | .communityPublicUse
  | .residentsCommitteeOffice | .villagersCommitteeOffice | .socialWelfarePremises => .resident

theorem dwellingTariffDependsOnBusinessUse (businessUse : Bool) :
    listedHeatingTariff (.dwelling businessUse) = .nonresident ↔ businessUse = true := by
  cases businessUse <;> decide

example : listedHeatingTariff (.dwelling true) = .nonresident := rfl
example : listedHeatingTariff (.dwelling false) ≠ .nonresident := by decide
example : listedHeatingTariff .communityPublicUse = .resident := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市供热条例»
