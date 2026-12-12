import Std

/- 《浙江省固体废物污染环境防治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
-/

namespace LocalLaw.«浙江省».«本级».«浙江省固体废物污染环境防治条例»

/- 原文
第十九条　产生工业固体废物、危险废物的单位和产生建筑垃圾的工程施工单位，应当按照省有关规定，通过省固体废物治理系统如实记录有关固体废物的种类、数量、流向、贮存、利用、处置等信息。生态环境主管部门和环境卫生主管部门应当加强指导和服务。
通过省固体废物治理系统如实记录相关信息的，视为已按照规定建立管理台账并已履行报送相关信息义务。对可以通过数据共享获得的信息，不得要求当事人重复报送。
-/

/- 固体废物治理系统的台账和报送效力。通过省固体废物治理系统如实记录相关信息，视为建立管理台账并履行相关信息报送义务。 -/
def deemedWasteDuties (viaProvincialSystem truthfullyRecorded : Bool) : Bool × Bool :=
  let deemedPerformed := viaProvincialSystem && truthfullyRecorded
  (deemedPerformed, deemedPerformed)

theorem truthfulSystemEntryDischargesBoth (viaSystem truthful : Bool)
    (hSystem : viaSystem = true) (hTruth : truthful = true) :
    deemedWasteDuties viaSystem truthful = (true, true) := by
  simp [deemedWasteDuties, hSystem, hTruth]

example : deemedWasteDuties true true = (true, true) := by decide
example : deemedWasteDuties true false = (false, false) := by decide
example : deemedWasteDuties false true = (false, false) := by decide

/- 原文
第四十二条　建筑垃圾处置前应当按照下列规定先行利用：
（一）工程渣土，用于土方平衡、林业用土、环境治理、路基填垫、山体修复、堆坡造景、绿地覆土等；
（二）工程泥浆，按照技术规范固化处理后参照工程渣土进行利用或者进行综合利用；
（三）工程垃圾、拆除垃圾、装修垃圾，按照技术规范进行综合利用。
-/

/- 工程泥浆处置前的利用途径。工程泥浆可以在按技术规范固化处理后参照工程渣土利用，或者进行综合利用。 -/
def slurryPreDisposalUse (solidifiedToStandard usesAsExcavatedSoil comprehensivelyUsed : Bool) : Bool :=
  (solidifiedToStandard && usesAsExcavatedSoil) || comprehensivelyUsed

theorem slurryComprehensiveUseSuffices (solidified usesAsSoil : Bool) :
    slurryPreDisposalUse solidified usesAsSoil true = true := by
  simp [slurryPreDisposalUse]

example : slurryPreDisposalUse true true false = true := by decide
example : slurryPreDisposalUse false true false = false := by decide
example : slurryPreDisposalUse false false true = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省固体废物污染环境防治条例»
