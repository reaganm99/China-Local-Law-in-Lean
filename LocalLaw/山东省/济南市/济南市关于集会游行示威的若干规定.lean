import Std

/- 《济南市关于集会游行示威的若干规定》
济南市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e4491a234a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
-/

namespace LocalLaw.«山东省».«济南市».«济南市关于集会游行示威的若干规定»

/- 原文
第四条　本市集会、游行、示威的主管机关是集会、游行、示威举行地的区公安分局、县公安局；游行、示威路线经过两个以上区、县的，主管机关为济南市公安局。
-/

/- 行政主管机关。以举行地机关为通常主管机关，跨至少两个区县的游行或示威由市公安局主管。 -/
inductive EventKind where
  | assembly | procession | demonstration

inductive Authority where
  | districtBranch | countyBureau | municipalBureau
  deriving DecidableEq

def competentAuthority (event : EventKind) (districtsAndCounties : Nat)
    (isCounty : Bool) : Authority :=
  match event with
  | .assembly => if isCounty then .countyBureau else .districtBranch
  | .procession | .demonstration =>
    if 2 ≤ districtsAndCounties then .municipalBureau
    else if isCounty then .countyBureau else .districtBranch

theorem crossDistrictHasMunicipalAuthority (n : Nat) (county : Bool) (h : 2 ≤ n) :
    competentAuthority .procession n county = .municipalBureau ∧
    competentAuthority .demonstration n county = .municipalBureau := by
  simp [competentAuthority, h]

example : competentAuthority .procession 2 false = .municipalBureau := by decide
example : competentAuthority .demonstration 1 true ≠ .municipalBureau := by decide

/- 原文
第十一条　游行队伍包括游行车辆在道路上行进时，横排最宽为四米，并靠道路右侧行进。
-/

/- 道路行进规则。对道路上行进的游行队伍（含车辆）检查横排上限和右侧通行，以厘米表示宽度。 -/
def roadProcessionComplies (widthCm : Nat) (keepsRight : Bool) : Bool :=
  decide (widthCm ≤ 400) && keepsRight

theorem roadProcessionRequiresWidthAndSide (widthCm : Nat) (keepsRight : Bool)
    (h : roadProcessionComplies widthCm keepsRight = true) :
    widthCm ≤ 400 ∧ keepsRight = true := by
  simpa [roadProcessionComplies] using h

example : roadProcessionComplies 400 true = true := by decide
example : roadProcessionComplies 401 true = false := by decide
example : roadProcessionComplies 400 false = false := by decide

/- 原文
第二十条　本规定自山东省人民代表大会常务委员会批准公布之日起施行。
-/

/- 施行日。以山东省人民代表大会常务委员会批准公布当日作为施行起点，按连续日序数建模。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def assemblyRegulationCommencementReached (approvalAndPublicationDay day : Int) : Bool :=
  decide (approvalAndPublicationDay ≤ day)

theorem assemblyRegulationCommencementBoundary (approvalAndPublicationDay : Int) :
    assemblyRegulationCommencementReached approvalAndPublicationDay
      approvalAndPublicationDay = true ∧
    assemblyRegulationCommencementReached approvalAndPublicationDay
      (approvalAndPublicationDay - 1) = false := by
  simp [assemblyRegulationCommencementReached]
  omega

example : assemblyRegulationCommencementReached 100 100 = true := by decide
example : assemblyRegulationCommencementReached 100 99 = false := by decide

end LocalLaw.«山东省».«济南市».«济南市关于集会游行示威的若干规定»
