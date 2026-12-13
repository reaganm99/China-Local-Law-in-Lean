import Std

/- 《河北省学校安全条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-05-30
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
-/

namespace LocalLaw.«河北省».«本级».«河北省学校安全条例»

/- 原文
第二十二条　供水、供电、供热、供气等单位应当对其运行维护责任范围内的学校及周边管网和设施开展安全隐患排查，发现问题及时整改。
-/

/- 供水、供电、供热、供气等单位的管网和设施。对运行维护责任范围内的学校及周边管网和设施排查隐患，发现问题及时整改 -/
def utilityInspectionRequired (withinMaintenanceScope : Bool) : Bool :=
  withinMaintenanceScope

def utilityCorrectionRequired (withinMaintenanceScope issueFound : Bool) : Bool :=
  withinMaintenanceScope && issueFound

theorem utilityInspectionAndCorrection :
    utilityInspectionRequired true = true ∧
    utilityCorrectionRequired true true = true := by decide

example : utilityCorrectionRequired true false = false := by decide
example : utilityInspectionRequired false = false ∧
    utilityCorrectionRequired false true = false := by decide

/- 原文
第五十条　公安机关、交通运输、住房和城乡建设等部门或者乡（镇）人民政府应当根据各自职责在学校附近设立学校标志，并在学校门前道路设置交通警示标志，施划交通标线，根据需要设置交通信号灯、减速装置等交通安全设施。
-/

/- 有相应职责的部门或者乡镇人民政府。设置学校标志、门前道路交通警示标志并施划交通标线，其他交通安全设施按需要设置 -/
structure SchoolRoadMeasures where
  schoolSign : Bool
  trafficWarningSign : Bool
  roadMarkings : Bool
  additionalSafetyFacilities : Bool
  deriving DecidableEq

def requiredSchoolRoadMeasures (hasRemit additionalFacilitiesNeeded : Bool) :
    SchoolRoadMeasures :=
  ⟨hasRemit, hasRemit, hasRemit, hasRemit && additionalFacilitiesNeeded⟩

theorem schoolRoadMeasuresByNeed (needed : Bool) :
    requiredSchoolRoadMeasures true needed = ⟨true, true, true, needed⟩ := rfl

example : requiredSchoolRoadMeasures true true = ⟨true, true, true, true⟩ := by decide
example : requiredSchoolRoadMeasures true false = ⟨true, true, true, false⟩ := by decide
example : requiredSchoolRoadMeasures false true = ⟨false, false, false, false⟩ := by decide

end LocalLaw.«河北省».«本级».«河北省学校安全条例»
