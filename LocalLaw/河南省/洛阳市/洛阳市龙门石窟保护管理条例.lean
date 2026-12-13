import Std

/- 《洛阳市龙门石窟保护管理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2012-11-13，施行日 2013-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市龙门石窟保护管理条例»

/- 原文
第一条　为了加强龙门石窟和洛阳龙门风景名胜区（以下简称"龙门景区"）的保护和管理，根据《中华人民共和国文物保护法》（以下简称《文物保护法》）、国务院《风景名胜区条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 制定目的及依据。保护管理对象为龙门石窟和龙门景区，制定依据包括文物保护法和风景名胜区条例，并结合本市实际。 -/
def longmenPurposeFramework (grottoes scenic relicLaw scenicRule localFacts : Bool) : Bool :=
  grottoes && scenic && relicLaw && scenicRule && localFacts

theorem longmenPurposeNeedsBothBases :
    longmenPurposeFramework true true true false true = false := by decide

example : longmenPurposeFramework true true true true true = true := by decide
example : longmenPurposeFramework false true true true true = false := by decide

/- 原文
第五条　龙门石窟保护区域分为保护范围和建设控制地带。
保护范围为：自奉先寺卢舍那大佛佛座向东2000米至张合山，向西700米至洛伊公路，向南800米至二道桥，向北2400米至广化市场街。
建设控制地带为：自保护范围边线向东800米至二广（洛界）高速公路，向西1200米至王城大道，向南2000米至草店伊河大桥，向北400米至园林场。
-/

/- 四向边界及建设控制地带。以佛座为四向距离起点，保护范围四至分别为张合山、洛伊公路、二道桥和广化市场街。自各边线分别继续向东800米至二广高速、向西1200米至王城大道、向南2000米至草店伊河大桥、向北400米至园林场。以同一方向的距离表示边界，不把四至当作实测地图。 -/
inductive GrottoDirection where
  | east | west | south | north

def protectionLimit : GrottoDirection → Nat
  | .east => 2000
  | .west => 700
  | .south => 800
  | .north => 2400

def extensionLimit : GrottoDirection → Nat
  | .east => 800
  | .west => 1200
  | .south => 2000
  | .north => 400

def inConstructionBelt (direction : GrottoDirection) (distance : Nat) : Bool :=
  decide (protectionLimit direction < distance ∧
    distance ≤ protectionLimit direction + extensionLimit direction)

theorem eastOuterLimit : inConstructionBelt .east 2800 = true := by decide

example : inConstructionBelt .west 1900 = true := by decide
example : inConstructionBelt .north 2801 = false := by decide

/- 原文
第六条　龙门景区的范围为：东至二广（洛界）高速公路，西至洛伊公路向西500米，南至魏湾村旱渠与乾元山南山角连线，北至龙门北桥以南300米。
-/

/- 景区四至。以位于四条边界内侧或边界上作为输入。东界二广高速，西界洛伊公路向西500米，南界魏湾村旱渠与乾元山南山角连线，北界龙门北桥以南300米。 -/
def withinScenicBoundary (eastHighway westRoadOffset southLine northBridgeOffset : Bool) : Bool :=
  eastHighway && westRoadOffset && southLine && northBridgeOffset

theorem scenicBoundaryRequiresNorth (east west south : Bool) :
    withinScenicBoundary east west south false = false := by
  simp [withinScenicBoundary]

example : withinScenicBoundary true true true true = true := by decide
example : withinScenicBoundary true false true true = false := by decide

/- 原文
第三十条　龙门管委会、市文物行政部门和其他相关行政部门及其工作人员有下列行为之一的，由市人民政府责令改正；情节严重的，对主管人员和直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）违反有关规定，借用或者非法侵占国有文物的
（二）利用职务或者工作上的便利，侵吞、盗窃国有文物的；
（三）超过允许容量接纳游客或者在没有安全保障的区域开展游览活动的；
（四）无法定依据或者违反法定程序执法的；
（五）使用暴力、胁迫等手段执法的；
（六）将规划、管理和监督等行政管理职能委托给企业或者个人行使的；
（七）违反规划，违法批准建设项目的；
（八）因管理不善造成文物资源、自然资源和环境破坏的；
（九）发现违法行为不予查处的；
（十）滥用职权、玩忽职守、徇私舞弊的其他行为。
-/

/- 行政责任触发条件。行为以十个法定列项之一表示。适格主体实施任一列项由市政府责令改正，情节严重时主管人员和直接责任人员依法受行政处分，构成犯罪时依法追究刑事责任。 -/
inductive GrottoMisconduct where
  | irregularBorrowingOrOccupation | theftUsingOffice | improperVisitorAdmission
  | unlawfulEnforcement | coerciveEnforcement | delegationToPrivateParty
  | unlawfulProjectApproval | resourceDamageFromMismanagement
  | failureToInvestigate | otherOfficialMisconduct

def grottoAccountability (coveredActor : Bool) (conduct : Option GrottoMisconduct)
    (serious criminal : Bool) : Bool × Bool × Bool :=
  let correction := coveredActor && conduct.isSome
  (correction, correction && serious, correction && criminal)

theorem listedSeriousCrimeTriggersAll (conduct : GrottoMisconduct) :
    grottoAccountability true (some conduct) true true = (true, true, true) := by rfl

example : grottoAccountability true (some .unlawfulProjectApproval) false false =
    (true, false, false) := by decide
example : grottoAccountability true none true true = (false, false, false) := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市龙门石窟保护管理条例»
