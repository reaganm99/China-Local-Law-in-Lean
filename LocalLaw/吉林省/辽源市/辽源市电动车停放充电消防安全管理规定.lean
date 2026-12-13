import Std

/- 《辽源市电动车停放充电消防安全管理规定》
辽源市人民代表大会常务委员会 · 索引公布日 2024-12-02，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市电动车停放充电消防安全管理规定»

/- 原文
第三条　本规定所称电动车，是指以车载蓄电池为能源，实现电助力或者电驱动的电动自行车、电动轻便摩托车、电动摩托车、电动三轮车、低速电动四轮车等。
-/

/- 列举车型的能源和驱动条件。已列举车型须使用车载蓄电池并具备电助力或电驱动。 -/
def listedVehicle (category onboard assisted driven : Bool) : Bool := category && onboard && (assisted || driven)

theorem listedVehicleRule (c a d : Bool) : listedVehicle c false a d = false := by simp [listedVehicle]

example : listedVehicle true true false true = true := by decide
example : listedVehicle true false true false = false := by decide

/- 原文
第四条　电动车停放充电消防安全管理工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
-/

/- 管理原则。记录政府统一领导、部门依法监管、单位全面负责和公民积极参与四项。 -/
def governancePrinciples (government department organization citizens : Bool) : Bool := government && department && organization && citizens

theorem governancePrinciplesRule (g d o : Bool) : governancePrinciples g d o false = false := by simp [governancePrinciples]

example : governancePrinciples true true true true = true := by decide
example : governancePrinciples true true false true = false := by decide

/- 原文
第六条　乡（镇）人民政府、街道办事处应当落实消防安全网格化管理措施，指导、支持和帮助村（居）民委员会开展电动车停放充电消防安全检查等工作；指导督促物业服务人对其服务管理区域内电动车停放场所和充电设施等涉及消防安全的管理工作。
-/

/- 基层政府履职要素。乡镇政府或街道办落实网格管理、协助村居委并指导督促物业服务人。 -/
def localGovernmentDuties (grid support supervise : Bool) : Bool := grid && support && supervise

theorem localGovernmentDutiesRule (g s : Bool) : localGovernmentDuties g s false = false := by simp [localGovernmentDuties]

example : localGovernmentDuties true true true = true := by decide
example : localGovernmentDuties true false true = false := by decide

/- 原文
第八条　住宅小区的电动车停放场所和充电设施的消防安全由物业服务人负责管理；无物业服务人的，由依法确定的管理人负责管理。
-/

/- 住宅小区责任主体。有物业服务人时由其管理，否则由依法确定的管理人管理。 -/
inductive ParkingManager where
  | propertyService
  | legallyDesignated
  deriving DecidableEq

def residentialManager (hasService : Bool) : ParkingManager :=
  if hasService then .propertyService else .legallyDesignated

theorem noServiceUsesDesignated : residentialManager false = .legallyDesignated := rfl

example : residentialManager true = .propertyService := by decide
example : residentialManager false ≠ .propertyService := by decide

/- 原文
第九条　机关、团体、企业、事业等单位以及住宅小区以外居住人员较为集中的集体宿舍、公寓等场所的管理责任人对管理区域内的电动车停放场所和充电设施的消防安全进行管理。
-/

/- 管理责任适用范围。机关等单位或小区外人员较集中场所的管理责任人负责管理区域内的设施。 -/
def venueDuty (organization concentratedOutside inArea : Bool) : Bool := (organization || concentratedOutside) && inArea

theorem venueDutyRule (o c : Bool) : venueDuty o c false = false := by simp [venueDuty]

example : venueDuty false true true = true := by decide
example : venueDuty true false false = false := by decide

/- 原文
第十一条　电动车停放场所和充电设施应当符合有关技术标准和下列要求：
（一）应当与其他建筑、疏散通道、安全出口保持有效的安全距离，并按照消防技术标准配备消防设施、器材，不得占用防火间距、消防车通道和消防车登高操作场地；
（二）确需毗邻其他建筑、疏散通道、安全出口或者设置在建筑内停车场中的，应当符合相关消防安全要求；
（三）充电设施线路敷设应当符合技术标准和消防安全管理规定，设置专用充电配电箱；充电设施应当具备过充断开、过流保护、短路保护等功能，按照规范配备监控、报警、灭火等设备；在室内场所设置的，还应当采取防火防烟分隔措施；
（四）设置充电柜、换电柜等充电设施应当符合国家标准；
（五）其他有关电动车停放场所和充电设施的消防安全要求。
-/

/- 国标适用范围。将第四项中的充电柜和换电柜作为应符合国家标准的列举对象。 -/
def nationalStandardApplies (chargingCabinet swappingCabinet : Bool) : Bool := chargingCabinet || swappingCabinet

theorem nationalStandardAppliesRule (c : Bool) : nationalStandardApplies c true = true := by simp [nationalStandardApplies]

example : nationalStandardApplies false true = true := by decide
example : nationalStandardApplies false false = false := by decide

/- 原文
第十五条　电动车和电动车蓄电池集中充电设施所有人、管理人，应当履行下列职责：
（一）投入运营的充电设施以及运营场所设置应当符合国家、省、市有关规范标准和要求，同时与居民住宅保持安全距离；
（二）集中充电设施应当符合本规定第十一条第三项的有关安全要求；
（三）建立消防安全管理制度，全面落实消防安全管理主体责任，加强检查巡查，建立健全应急预案，定期开展应急疏散演练；
（四）加强充电设施日常安全检查，确保运营、维护的充电设施、电池符合安全要求，其中电池还应当符合电动车电池出厂核定电压要求。
（五）其他依法应当履行的消防安全职责。
-/

/- 集中充电运营管理制度。第三项明示管理制度、主体责任、巡查、应急预案及定期疏散演练。 -/
def managementDuties (system responsibility patrol plan drills : Bool) : Bool := system && responsibility && patrol && plan && drills

theorem managementDutiesRule (s r p e : Bool) : managementDuties s r p e false = false := by simp [managementDuties]

example : managementDuties true true true true true = true := by decide
example : managementDuties true true true false true = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市电动车停放充电消防安全管理规定»
