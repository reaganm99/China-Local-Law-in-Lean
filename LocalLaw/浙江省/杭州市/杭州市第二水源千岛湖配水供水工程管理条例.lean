import Std

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2019-06-14，施行日 2019-06-14
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市第二水源千岛湖配水供水工程管理条例»

/- 原文
第十八条　市水行政、建设、城市供水等部门应当按照职责分工对千岛湖配水供水工程施工质量和施工安全进行监督检查，发现存在工程质量问题或者安全隐患的，应当责令建设管理单位整改。
-/

/- 主管部门责令建设管理单位整改。按分工监督检查时，发现质量问题或安全隐患任一情形即应责令整改 -/
def correctionOrderRequired (qualityIssueFound safetyHazardFound : Bool) : Bool :=
  qualityIssueFound || safetyHazardFound

theorem hazardAloneTriggersCorrection :
    correctionOrderRequired false true = true := by
  decide

example : correctionOrderRequired true false = true := by decide
example : correctionOrderRequired false false = false := by decide

/- 原文
第二十三条　千岛湖配水工程建设管理单位应当在千岛湖配水工程管理和保护范围边界埋设界桩，设立保护标志；在千岛湖配水供水工程经过的路口、村庄、城镇等重要地段设立安全警示标志。
-/

/- 管理和保护范围边界及沿线重要地段的标志要求。边界须同时具备界桩和保护标志，沿线重要地段须具备安全警示标志 -/
def markerRequirementsMet
    (atBoundary atImportantSite boundaryStake protectionSign warningSign : Bool) : Bool :=
  (!atBoundary || (boundaryStake && protectionSign)) &&
    (!atImportantSite || warningSign)

theorem bothLocationsRequireAllMarkers
    (boundaryStake protectionSign warningSign : Bool) :
    markerRequirementsMet true true boundaryStake protectionSign warningSign =
      ((boundaryStake && protectionSign) && warningSign) := by
  rfl

example : markerRequirementsMet true false true true false = true := by decide
example : markerRequirementsMet true true true true false = false := by decide
example : markerRequirementsMet false true false false true = true := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市第二水源千岛湖配水供水工程管理条例»
