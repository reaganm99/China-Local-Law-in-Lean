import Std

/- 《齐齐哈尔市违法建设治理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2023-12-27，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市违法建设治理条例»

/- 原文
第三条　本条例所称违法建设，包括违反城乡规划管理法律、法规的下列情形：
（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
（三）未经批准进行临时建设，未按照批准内容进行临时建设或者临时建设超过批准期限不拆除的；
（四）城乡规划管理法律、法规规定的其他情形。
已建成的建筑物、构筑物、设施等，是否属于违法建设，依照建设当时施行的法律、法规和规划予以认定。
-/

/- 前三项许可和临时建设情形。建设工程或乡村建设缺少相应许可或不按许可建设，临时建设未经批准、违反批准内容或逾期未拆除，均落入列举情形。 -/
def listedIllegalConstruction (urban rural temporary approved conforms overdueUndemolished : Bool) : Bool :=
  ((urban || rural) && (!approved || !conforms)) ||
    (temporary && (!approved || !conforms || overdueUndemolished))

theorem expiredTemporaryConstructionQualifies :
    listedIllegalConstruction false false true true true true = true := by decide

example : listedIllegalConstruction true false false false false false = true := by decide
example : listedIllegalConstruction false true false true true false = false := by decide

/- 原文
第六条　市人民政府负责领导、组织全市违法建设的治理工作，并组织实施本条例。
县（市）区人民政府是所辖行政区域违法建设治理工作的责任主体，负责制定违法建设治理规划，组织、协调有关部门开展违法建设治理工作。
城市管理行政主管部门、城乡规划行政主管部门和乡镇人民政府（以下统称违法建设治理机关）负责所辖行政区域违法建设治理工作。街道办事处依法承接违法建设治理相关事权的，按照有关规定执行。
住房和城乡建设、市场监督管理、应急管理、公安、卫生健康等有关部门，按照各自职责做好违法建设治理相关工作。
-/

/- 市政府与县级政府的职责分工。市政府领导和组织全市治理并组织实施条例，县（市）区政府制定辖区治理规划并组织协调有关部门。 -/
inductive GovernmentLevel where
  | city | county

inductive GovernanceDuty where
  | leadCitywide | implementOrdinance | planLocal | coordinateLocal

def hasGovernanceDuty : GovernmentLevel → GovernanceDuty → Bool
  | .city, .leadCitywide | .city, .implementOrdinance => true
  | .county, .planLocal | .county, .coordinateLocal => true
  | _, _ => false

theorem countyGovernmentPlansLocalGovernance :
    hasGovernanceDuty .county .planLocal = true := by decide

example : hasGovernanceDuty .city .implementOrdinance = true := by decide
example : hasGovernanceDuty .county .leadCitywide = false := by decide

/- 原文
第十四条　对于正在进行的违法建设，城市管理行政主管部门、城乡规划行政主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地县（市）区人民政府可以责成有关部门履行法定程序后采取查封施工现场、强制拆除等措施。
-/

/- 所在地县级政府责成采取措施的程序前提。正在进行的违法建设须有主管部门的责令停止或限期拆除决定，且当事人继续建设或逾期未拆除；有关部门采取措施前须履行法定程序。 -/
def enforcementPrerequisites
    (ongoing illegal stopOrder stillBuilding removalOrder overdue procedureComplete : Bool) : Bool :=
  ongoing && illegal && ((stopOrder && stillBuilding) || (removalOrder && overdue)) &&
    procedureComplete

theorem statutoryProcedureRequired (ongoing illegal stopOrder stillBuilding removalOrder overdue : Bool) :
    enforcementPrerequisites ongoing illegal stopOrder stillBuilding removalOrder overdue false = false := by
  simp [enforcementPrerequisites]

example : enforcementPrerequisites true true true true false false true = true := by decide
example : enforcementPrerequisites true true true false true false true = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市违法建设治理条例»
