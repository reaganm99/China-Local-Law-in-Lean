import Std

/- 《唐山市出租汽车管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市出租汽车管理条例»

/- 原文
第十七条　从事网约车经营的，申请人应当向市交通运输主管部门提出申请，并符合下列条件：
（一）具有企业法人资格；
（二）具备符合规定的线上线下服务条件；
（三）在服务所在地有相应服务机构及服务能力；
（四）有健全的经营管理、安全生产管理、服务质量保障和投诉举报处理等制度；
（五）法律、法规和部门规章规定的其他条件。
外商投资网约车经营的，除符合上述条件外，还应当符合外商投资相关法律、法规的规定。
-/

/- 网约车经营许可实体条件。五项一般条件须同时满足，外商投资经营另须符合外商投资规定 -/
def rideHailingConditionsMet (legalPerson services localPresence management otherConditions
    foreignInvested foreignCompliance : Bool) : Bool :=
  legalPerson && services && localPresence && management && otherConditions &&
    (!foreignInvested || foreignCompliance)

theorem foreignInvestmentNeedsCompliance (legalPerson services localPresence management
    otherConditions foreignCompliance : Bool)
    (met : rideHailingConditionsMet legalPerson services localPresence management
      otherConditions true foreignCompliance = true) : foreignCompliance = true := by
  simp [rideHailingConditionsMet, and_assoc] at met
  exact met.2.2.2.2.2

example : rideHailingConditionsMet true true true true true false false = true := by decide
example : rideHailingConditionsMet true true true true true true false = false := by decide
example : rideHailingConditionsMet true true false true true true true = false := by decide

/- 原文
第二十四条　网约车自行驶证初始登记起，使用年限达到八年或者行驶里程达到六十万公里的，网络预约出租汽车运输证自动失效，车辆应当退出经营。
-/

/- 网约车运输证自动失效与退出经营。自初始登记起达到八年或六十万公里即触发失效及退出 -/
def automaticExpiryAndExit (yearsSinceFirstRegistration kilometers : Nat) : Prop :=
  8 ≤ yearsSinceFirstRegistration ∨ 600000 ≤ kilometers

theorem belowBothLimitsToAvoidExit (yearsSinceFirstRegistration kilometers : Nat) :
    ¬ automaticExpiryAndExit yearsSinceFirstRegistration kilometers ↔
      yearsSinceFirstRegistration < 8 ∧ kilometers < 600000 := by
  simp [automaticExpiryAndExit, not_or, Nat.not_le]

example : automaticExpiryAndExit 8 599999 := by
  unfold automaticExpiryAndExit
  decide

example : automaticExpiryAndExit 7 600000 := by
  unfold automaticExpiryAndExit
  decide

example : ¬ automaticExpiryAndExit 7 599999 := by
  unfold automaticExpiryAndExit
  decide

end LocalLaw.«河北省».«唐山市».«唐山市出租汽车管理条例»


/- 《唐山市出租汽车管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市出租汽车管理条例».Extra29

/- 原文
第二十九条　在机场、车站、码头、商场、医院、旅游景区、旅游集散地等大型公共场所，由市、县级人民政府规划建设有明显标志的出租汽车专用通道或者候客区域，并负责设施养护、环境卫生、营运秩序、安全生产等。
-/

/- 大型公共地点出租车区。市县政府在大型公共场所规划建设明显标志专用通道或候客区，并负责养护卫生、秩序安全。 -/
def publicTaxiStandAdministration (coveredMajorPublicVenue municipalOrCountyGovernmentPlansAndBuilds markedLaneOrWaitingArea facilityMaintenance environmentalSanitation operatingOrder workSafety : Bool) : Bool :=
  !(coveredMajorPublicVenue) || (municipalOrCountyGovernmentPlansAndBuilds && markedLaneOrWaitingArea && facilityMaintenance && environmentalSanitation && operatingOrder && workSafety)
theorem publicTaxiStandAdministrationRequired (municipalOrCountyGovernmentPlansAndBuilds markedLaneOrWaitingArea facilityMaintenance environmentalSanitation operatingOrder workSafety : Bool) :
    publicTaxiStandAdministration true municipalOrCountyGovernmentPlansAndBuilds markedLaneOrWaitingArea facilityMaintenance environmentalSanitation operatingOrder workSafety = true ↔ municipalOrCountyGovernmentPlansAndBuilds = true ∧ markedLaneOrWaitingArea = true ∧ facilityMaintenance = true ∧ environmentalSanitation = true ∧ operatingOrder = true ∧ workSafety = true := by
  simp [publicTaxiStandAdministration, Bool.and_eq_true, and_assoc]
example : publicTaxiStandAdministration true true true true true true true = true := by decide
example : publicTaxiStandAdministration true false true true true true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市出租汽车管理条例».Extra29
