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


/- 《济南市关于集会游行示威的若干规定》
济南市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e4491a234a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4491a234a
-/

namespace LocalLaw.«山东省».«济南市».«济南市关于集会游行示威的若干规定».Extra16

/- 原文
第十六条　为维持正常的工作、生产秩序，在集会、游行、示威过程中，主管机关可以在下列单位所在地附近设置临时警戒线，未经人民警察许可，不得逾越：
（一）中国共产党山东省委员会、省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院、济南军区机关、省军区机关和省级其他要害部门；
（二）中国共产党济南市委员会、市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院、济南军分区机关；
（三）县、区党政领导机关和驻地军事机关；
（四）省、市、县、区广播电台、电视台、报社；
（五）供水、供电、供气、电信和油库、粮库等要害单位。
集会、游行、示威的负责人要求越过临时警戒线表达意愿的，经人民警察现场负责人许可，可以推举一至三名代表进入，其他人员不得逾越。
临时警戒线为金黄色标志的警戒牌、警戒绳带、警戒栅栏、或者警戒标兵线。
-/

/- 第二款许可和人数。现场负责人许可后，可推举一至三名代表进入。 -/
def authorizedEntry16 (eventOrganizerRequested policeApproval : Bool) (representatives : Nat) : Bool :=
  eventOrganizerRequested && policeApproval && decide (1 ≤ representatives ∧ representatives ≤ 3)
theorem representativeCount16 : authorizedEntry16 true true 3 = true := by decide
example : authorizedEntry16 true true 1 = true := by decide
example : authorizedEntry16 true true 4 = false := by decide
example : authorizedEntry16 true false 1 = false := by decide

end LocalLaw.«山东省».«济南市».«济南市关于集会游行示威的若干规定».Extra16
