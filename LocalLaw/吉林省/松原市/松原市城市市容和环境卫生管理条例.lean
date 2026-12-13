import Std

/- 《松原市城市市容和环境卫生管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2021-12-01，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城市市容和环境卫生管理条例»

/- 原文
第二十七条　禁止下列影响环境卫生的行为:
(一)随地吐痰、便溺;
(二)乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等;
(三)乱倒垃圾、污水、粪便,乱弃动物尸体及各类废弃物;
(四)在露天场所或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物;
(五)抛撒、焚烧祭祀物品；
(六)车内的垃圾、废弃物向公共道路及其他非垃圾收纳场所抛撒、倾倒；
(七)法律、法规规定的其他影响环境卫生的行为。
-/

/- 第二十七条第六项。禁止把车内垃圾和废弃物抛撒或倾倒至公共道路及其他非垃圾收纳场所 -/
def prohibitedVehicleWasteDisposal
    (fromVehicle isWaste scatteredOrDumped publicRoad nonWasteSite : Bool) : Bool :=
  fromVehicle && isWaste && scatteredOrDumped && (publicRoad || nonWasteSite)

theorem vehicleWasteOnPublicRoadProhibited
    (fromVehicle isWaste scatteredOrDumped nonWasteSite : Bool)
    (hVehicle : fromVehicle = true) (hWaste : isWaste = true)
    (hAction : scatteredOrDumped = true) :
    prohibitedVehicleWasteDisposal fromVehicle isWaste scatteredOrDumped true nonWasteSite = true := by
  simp [prohibitedVehicleWasteDisposal, hVehicle, hWaste, hAction]

example : prohibitedVehicleWasteDisposal true true true false true = true := by decide
example : prohibitedVehicleWasteDisposal true true true false false = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市城市市容和环境卫生管理条例»


/- 《松原市城市市容和环境卫生管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2021-12-01，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城市市容和环境卫生管理条例».Extra5

/- 原文
第五条　市、县（市、区)人民政府及其市容和环境卫生行政主管部门应当加强市容和环境卫生知识及其相关法律法规宣传，增强公民市容和环境卫生意识，提高公民的公共道德水平。
-/

/- 宣传义务。市、县（市、区）人民政府及其市容和环境卫生行政主管部门应当宣传市容环境卫生知识与相关法律法规，以增强意识并提高公共道德水平 -/
inductive PublicityActor where
  | municipalGovernment | countyLevelGovernment
  | municipalSanitationDepartment | countyLevelSanitationDepartment | other
  deriving DecidableEq

def requiredPublicityMet (actor : PublicityActor) (knowledge regulations : Bool) : Bool :=
  match actor with
  | .other => true
  | _ => knowledge && regulations

theorem departmentKnowledgeAloneInsufficient :
    requiredPublicityMet .municipalSanitationDepartment true false = false ∧
    requiredPublicityMet .countyLevelSanitationDepartment true false = false := by decide

example : requiredPublicityMet .countyLevelGovernment true true = true := by decide
example : requiredPublicityMet .municipalGovernment false true = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市城市市容和环境卫生管理条例».Extra5
