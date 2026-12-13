import Std

/- 《襄阳市汉江流域水环境保护条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2016-12-19，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市汉江流域水环境保护条例»

/- 原文
第十三条　重点保护区以外的汉江干流洲滩实行原生态保护，除执行本条例第十二条规定外,不得从事畜禽养殖、放牧、餐饮经营等可能污染水环境的活动。
本条例实施前,前款规定区域内已经存在的养殖、餐饮场所，由所在地县（市、区）人民政府依法限期拆除。
-/

/- 重点保护区以外的汉江干流洲滩。该区域禁止可能污染水环境的活动，条例施行前已存在的养殖、餐饮场所由所在地县级人民政府依法限期拆除。 -/
def pollutingActivityProhibited (coveredMainstreamShoal potentiallyPolluting : Bool) :
    Bool :=
  coveredMainstreamShoal && potentiallyPolluting

def deadlineRemovalRequired (coveredMainstreamShoal preexisting farming catering : Bool) :
    Bool :=
  coveredMainstreamShoal && preexisting && (farming || catering)

theorem preexistingCateringSiteSubjectToRemoval :
    deadlineRemovalRequired true true false true = true := by decide

example : deadlineRemovalRequired true false false true = false := by decide
example : pollutingActivityProhibited true true = true := by decide
example : pollutingActivityProhibited false true = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市汉江流域水环境保护条例»


/- 《襄阳市汉江流域水环境保护条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2016-12-19，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市汉江流域水环境保护条例».Extra24

/- 原文
第二十四条　在汉江流域饮用水水源一级、二级保护区的外围划定准保护区，并设立明确的地理界标、护栏围网和明显的警示标志、宣传标语。
饮用水水源准保护区内，不得从事堆放、倾倒、处置工业废渣、城市垃圾、医疗废弃物等固体废物以及法律、法规禁止的其他行为。
-/

/- 汉江流域饮用水水源准保护区的划定、标识与区内禁行。已划定的准保护区应在一级、二级保护区外围，并具备规定的界标、护栏围网、警示标志及宣传标语。区内禁止堆放、倾倒、处置固体废物及法律、法规禁止的其他行为。 -/
def meetsQuasiZoneRequirements (outerPerimeter clearBoundaryMarkers fencing
    conspicuousWarnings publicitySlogans : Bool) : Bool :=
  outerPerimeter && clearBoundaryMarkers && fencing && conspicuousWarnings && publicitySlogans

inductive WasteActivity where
  | stockpile | dump | dispose | other

def handlesSolidWaste : WasteActivity → Bool
  | .stockpile | .dump | .dispose => true
  | .other => false

def prohibitedInQuasiZone (inZone solidWaste otherwiseProhibited : Bool)
    (activity : WasteActivity) : Bool :=
  inZone && ((solidWaste && handlesSolidWaste activity) || otherwiseProhibited)

theorem dumping_solid_waste_in_zone_prohibited (otherwiseProhibited : Bool) :
    prohibitedInQuasiZone true true otherwiseProhibited .dump = true := by
  simp [prohibitedInQuasiZone, handlesSolidWaste]

example : meetsQuasiZoneRequirements true true true true true = true := by decide
example : meetsQuasiZoneRequirements true true true false true = false := by decide
example : prohibitedInQuasiZone true true false .dispose = true := by decide
example : prohibitedInQuasiZone false true false .stockpile = false := by decide
example : prohibitedInQuasiZone true false true .other = true := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市汉江流域水环境保护条例».Extra24
