import Std

/- 《邯郸市城市排水与污水处理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-04-12，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市排水与污水处理条例»

/- 原文
第二十条　直接向城市排水管理单位缴纳污水处理费的排水户应当与城市排水管理单位实行数据联网，并按规定时限，如实填报取水量数据。
代征污水处理费的部门或者单位应当与城市排水管理单位实行数据联网，实现信息共享；并按规定时限，如实填报用水量和收费数据。
-/

/- 两类污水处理费填报主体的要求。直接缴费排水户须联网并如实按时填报取水量，代征部门或者单位须联网共享信息并如实按时填报用水量和收费数据 -/
inductive FeeReportingRole where
  | directPayer
  | collector

def feeReportingCompliant (role : FeeReportingRole)
    (networked sharing timelyAccurateIntake timelyAccurateUsage timelyAccurateFees : Bool) : Bool :=
  networked && (match role with
    | .directPayer => timelyAccurateIntake
    | .collector => sharing && timelyAccurateUsage && timelyAccurateFees)

theorem collectorRequiresFeeData (networked sharing intake usage : Bool) :
    feeReportingCompliant .collector networked sharing intake usage false = false := by
  simp [feeReportingCompliant]

example : feeReportingCompliant .directPayer true false true false false = true := rfl
example : feeReportingCompliant .collector true true false true false = false := rfl

/- 原文
第二十二条　在再生水管网覆盖范围内的单位和个人，具备再生水使用条件的，下列用水应当优先使用再生水：
（一）城市绿化、道路清扫和观赏性景观、湿地等环境用水；
（二）钢铁、电力、化工等高耗水企业生产用水；
（三）车辆冲洗、建筑施工等其它生产生活非饮用水。
-/

/- 列举用途的再生水优先义务。在再生水管网覆盖范围内且具备使用条件的单位和个人，对列举的非饮用水用途优先使用再生水 -/
inductive WaterUse where
  | environmental
  | waterIntensiveProduction
  | otherListedNonpotable
  | outsideListedUses

def reclaimedWaterPriority (covered usable : Bool) (use : WaterUse) : Bool :=
  covered && usable && (match use with
    | .outsideListedUses => false
    | _ => true)

theorem priorityRequiresUsability (covered : Bool) (use : WaterUse) :
    reclaimedWaterPriority covered false use = false := by
  simp [reclaimedWaterPriority]

example : reclaimedWaterPriority true true .environmental = true := rfl
example : reclaimedWaterPriority true false .waterIntensiveProduction = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市城市排水与污水处理条例»
