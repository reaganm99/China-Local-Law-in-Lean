import Std

/- 《河池市城市建筑垃圾管理条例》
河池市人民代表大会常务委员会 · 索引公布日 2025-06-13，施行日 2025-06-13
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市城市建筑垃圾管理条例»

/- 原文
第二条　本条例适用于本市城市规划区内建筑垃圾的排放、运输、消纳、综合利用等处置活动及其监督管理。
本条例所称城市规划区，是指城市建成区以及因城市建设和发展需要必须实行规划控制的区域。
本条例所称建筑垃圾，是指单位和个人新建、改建、扩建、拆除建筑物、构筑物、管网等各类工程以及装饰装修、维修房屋所产生的弃土、弃料及其它废弃物。
前款规定行为过程中产生的危险废物，按照相关法律、法规、规章的规定处理。
-/

/- 地域与事项范围。普通建筑垃圾处置及监督以建成区或必须实行规划控制的区域为地域范围，危险废物另循有关规定 -/
inductive DebrisActivity where
  | disposal | supervision | unrelated
def localDebrisScope (builtUp planningControl hazardous : Bool) (activity : DebrisActivity) : Bool :=
  (builtUp || planningControl) && !hazardous &&
    (match activity with | .disposal | .supervision => true | .unrelated => false)
theorem planning_control_suffices_for_local_scope : localDebrisScope false true false .disposal = true ∧ localDebrisScope false true false .supervision = true := by decide
example : localDebrisScope true false false .supervision = true := by decide
example : localDebrisScope true false true .disposal = false := by decide

/- 原文
第五条　城区街道办事处接受市容环境卫生主管部门的指导，对本辖区内建筑垃圾处置活动进行监督管理。
-/

/- 街道监督职责。城区街道办在市容环境卫生主管部门指导下监督本辖区的建筑垃圾处置 -/
def streetDebrisOversight (urbanStreet withinJurisdiction debrisDisposal : Bool) : Bool :=
  urbanStreet && withinJurisdiction && debrisDisposal
theorem outside_street_scope (urbanStreet debrisDisposal : Bool) : streetDebrisOversight urbanStreet false debrisDisposal = false := by simp [streetDebrisOversight]
example : streetDebrisOversight true true true = true := by decide
example : streetDebrisOversight true true false = false := by decide

/- 原文
第十一条　属于下列情形的，不需要办理《建筑垃圾处置（排放）许可证》：
（一）因抢险、救灾等特殊情况需要紧急施工的；
（二）市政零星施工、维修的；
（三）单位零星施工或者个人居住房屋装饰装修、维修以及依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工的。
-/

/- 排放许可豁免。紧急抢险救灾等施工、市政零星施工维修及条文所列零星工程免办排放许可 -/
def dischargePermitExempt (emergency municipalMinor unitMinor homeRepairs smallOrHeritageWithoutPermit : Bool) : Bool :=
  emergency || municipalMinor || unitMinor || homeRepairs || smallOrHeritageWithoutPermit
theorem home_repairs_are_exempt (emergency municipalMinor unitMinor smallOrHeritageWithoutPermit : Bool) : dischargePermitExempt emergency municipalMinor unitMinor true smallOrHeritageWithoutPermit = true := by simp [dischargePermitExempt]
example : dischargePermitExempt false true false false false = true := by decide
example : dischargePermitExempt false false false false false = false := by decide

/- 原文
第十五条　单位零星施工或者个人居住房屋装饰装修、维修以及依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工排放建筑垃圾的，业主或者施工单位应当实行袋装化收集或者采取其他防撒漏措施，并自行清运至市容环境卫生主管部门指定的建筑垃圾堆放点；未能自行清运的，按照下列规定处置：
（一）实行物业管理的，委托物业服务企业或者其他管理人通过取得建筑垃圾运输经营资格的运输企业或者个人处置；
（二）未实行物业管理的，委托环境卫生专业服务单位或取得建筑垃圾运输经营资格的运输企业或者个人处置。
按前款规定处置建筑垃圾所产生的费用由排放建筑垃圾的单位或者个人承担。
-/

/- 清运与费用。指定类别施工的弃料需袋装或防撒漏，能自行清运时送指定点，否则依物业管理状态委托，排放者负担费用 -/
inductive DebrisRoute where
  | designatedSite | propertyManagerViaQualifiedCarrier | sanitationServiceOrQualifiedCarrier
  deriving DecidableEq
def minorDebrisPlan (bagged spillProtected selfHaul managed : Bool) : Option DebrisRoute :=
  if bagged || spillProtected then
    some (if selfHaul then .designatedSite else
      if managed then .propertyManagerViaQualifiedCarrier else .sanitationServiceOrQualifiedCarrier)
  else none
def dischargePartyPays (plan : Option DebrisRoute) : Bool :=
  plan.isSome
theorem management_changes_delegated_route : minorDebrisPlan true false false true ≠ minorDebrisPlan true false false false := by decide
example : minorDebrisPlan false true true false = some .designatedSite := by decide
example : dischargePartyPays (minorDebrisPlan true false false true) = true := by decide
example : minorDebrisPlan false false false true = none := by decide

/- 原文
第十七条　承运建筑垃圾的运输车辆，需要在限制、禁止通行的区域或者路段通行、停靠的，应当在实施运输前，持建筑垃圾运输合同和运输申报表向建筑垃圾运出地的公安机关交通管理部门申请办理通行证件。
-/

/- 建筑垃圾运输通行证件。拟通行或停靠于限行、禁行区域或路段时须在运输前向运出地交管部门凭合同和申报表提出申请 -/
def transitApplicationRequired (carryingDebris restrictedArea passes stops : Bool) : Bool :=
  carryingDebris && restrictedArea && (passes || stops)
def transitApplicationComplete (beforeTransport originTrafficPolice contract declaration : Bool) : Bool :=
  beforeTransport && originTrafficPolice && contract && declaration
theorem permit_documents_required (beforeTransport originTrafficPolice declaration : Bool) : transitApplicationComplete beforeTransport originTrafficPolice false declaration = false := by simp [transitApplicationComplete]
example : transitApplicationRequired true true false true = true := by decide
example : transitApplicationComplete true true true false = false := by decide

/- 原文
第三十二条　市、城区人民政府有关部门按照下列分工，对建筑垃圾处置行为实施监督管理：
（一）市容环境卫生、城市管理执法、规划、建设、环境保护、自然资源、水利、林业等主管部门应当对被许可人从事建筑垃圾处置许可事项的活动进行监督检查；
（二）道路运输管理部门应当对建筑垃圾运输企业或者个人的道路运输经营行为进行监督检查；
（三）公安机关交通管理部门应当对建筑垃圾运输中的道路交通安全行为进行监督检查。
-/

/- 运输监督分工。区分许可事项经营监督、道路运输经营监督和道路交通安全监督 -/
inductive DebrisInspection where
  | licensedActivity | roadBusiness | roadSafety
inductive DebrisInspectionAuthorities where
  | listedSectorDepartments | roadTransportAdministration | policeTrafficAdministration
  deriving DecidableEq
def debrisInspectionAuthorities : DebrisInspection → DebrisInspectionAuthorities
  | .licensedActivity => .listedSectorDepartments
  | .roadBusiness => .roadTransportAdministration
  | .roadSafety => .policeTrafficAdministration
theorem distinct_transport_supervision : debrisInspectionAuthorities .roadBusiness ≠ debrisInspectionAuthorities .roadSafety := by decide
example : debrisInspectionAuthorities .licensedActivity = .listedSectorDepartments := by decide
example : debrisInspectionAuthorities .roadBusiness ≠ .policeTrafficAdministration := by decide

/- 原文
第四十条　违反本条例第十八条第一款第二项规定的，由公安机关交通管理部门给予警告，处每车次二百元罚款。
-/

/- 警告与按车次罚款。对构成所援引违规的车次由公安机关交通管理部门给予警告并按车次罚款二百元 -/
def debrisTrafficSanction (violationTrips : Nat) : Bool × Nat :=
  (0 < violationTrips, violationTrips * 200)
theorem fine_increases_per_trip (trips : Nat) : (debrisTrafficSanction (trips + 1)).2 = (debrisTrafficSanction trips).2 + 200 := by simp [debrisTrafficSanction, Nat.add_mul]
example : debrisTrafficSanction 3 = (true, 600) := by decide
example : debrisTrafficSanction 0 = (false, 0) := by decide

/- 原文
第四十六条　本条例自2019年1月1日起施行。
-/

/- 正文所载施行起日。以第四六条所载日期表示起日，题录另有施行日字段 -/
def debrisCommencedByText (date : Nat) : Bool := 20190101 ≤ date
theorem debris_original_commencement_boundary : debrisCommencedByText 20181231 = false ∧ debrisCommencedByText 20190101 = true := by decide
example : debrisCommencedByText 20190102 = true := by decide
example : debrisCommencedByText 20181230 = false := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市城市建筑垃圾管理条例»
