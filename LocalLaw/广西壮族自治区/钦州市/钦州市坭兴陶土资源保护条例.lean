import Std

/- 《钦州市坭兴陶土资源保护条例》
钦州市人民代表大会常务委员会 · 索引公布日 2017-03-30，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市坭兴陶土资源保护条例»

/- 原文
第三条　本条例所称坭兴陶土，是指在本市行政区域内，由地质作用形成的，可以用于生产坭兴陶等陶制品的，呈显微鳞片泥质结构、具有特定化学组成的白泥和紫红泥，其中白泥是土状构造的风化残积粘土，紫红泥是块状构造的风化紫红色泥岩。
坭兴陶土的具体化学组成执行广西壮族自治区地方标准。
-/

/- 坭兴陶土认定。陶土须形成于本市，具有规定成因、用途、泥质结构、化学组成和两类泥之一的特征。 -/
def regionalCompositionRequiredRule (inCity geological pottery microstructure composition whiteClay purpleMudstone : Bool) : Bool :=
  inCity && geological && pottery && microstructure && composition && (whiteClay || purpleMudstone)

theorem regionalCompositionRequired : regionalCompositionRequiredRule true true true true false true false = false := by
  decide

example : regionalCompositionRequiredRule true true true true true false true = true := by decide
example : regionalCompositionRequiredRule true true true true false true false = false := by decide

/- 原文
第四条　坭兴陶土资源保护工作坚持政府领导、统一规划、有效保护、科学开采、集约利用、公众参与的原则。
-/

/- 资源保护工作原则。资源保护同时涵盖政府领导、统一规划、有效保护、科学开采、集约利用和公众参与。 -/
def participationCompletesPrinciplesRule (leadership planning preservation scientificMining intensiveUse participation : Bool) : Bool :=
  leadership && planning && preservation && scientificMining && intensiveUse && participation

theorem participationCompletesPrinciples : participationCompletesPrinciplesRule true true true true true false = false := by
  decide

example : participationCompletesPrinciplesRule true true true true true true = true := by decide
example : participationCompletesPrinciplesRule true true true true true false = false := by decide

/- 原文
第十五条　开采下列坭兴陶土资源，由市人民政府国土资源主管部门审批登记，颁发采矿许可证：
（一）储量规模为中型的；
（二）矿区范围跨县级行政区域的；
（三）自治区人民政府国土资源主管部门授权审批发证的；
（四）市级财政出资勘查探明产地的。
开采前款规定以外的储量规模为小型的坭兴陶土资源，以及市人民政府国土资源主管部门授权审批发证的坭兴陶土资源，应当向所在地的县（区）人民政府国土资源主管部门申请办理采矿许可证。
-/

/- 采矿许可审批层级。市级授权县区审批时可向县区申请。其余情况中，符合四类市级条件之一由市级审批，其他小型资源向县区申请。 -/
def miningPermitLevel
    (medium crossCounty regionDelegation cityFunded small cityDelegation : Bool) : Option Bool :=
  if cityDelegation then some false
  else if medium || crossCounty || regionDelegation || cityFunded then some true
  else if small then some false else none

theorem crossCountyEvenIfSmall :
    miningPermitLevel false true false false true false = some true := by decide

example : miningPermitLevel false false false false true false = some false := by decide
example : miningPermitLevel false false false false false false = none := by decide

/- 原文
第二十七条　违反本条例第十八条第二款的规定，由市、县（区）人民政府国土资源主管部门按照管理权限，分别按照下列规定予以处罚：
（一）超出年度开采量开采坭兴陶土的，责令改正，没收超量开采的坭兴陶土和违法所得；拒不改正的，可以并处违法所得百分之三十以下的罚款。
（二）越界开采坭兴陶土的，责令退回批准的范围内开采、赔偿损失，没收越界采出的坭兴陶土和违法所得，可以并处违法所得百分之三十以下的罚款；拒不退回批准的范围内开采，造成坭兴陶土资源破坏的，吊销采矿许可证。
（三）采取破坏性的开采方法开采坭兴陶土，造成坭兴陶土资源破坏的，除责令停止违法行为、赔偿损失外，损失价值不满五万元的，并处损失价值百分之二十以上百分之三十以下的罚款；损失价值在五万元以上不满十万元的，并处损失价值百分之三十以上百分之四十以下的罚款；损失价值在十万元以上的，并处损失价值百分之四十以上百分之五十以下的罚款；情节严重的，吊销采矿许可证。
-/

/- 破坏性开采罚款比例。破坏性开采造成资源破坏时，损失价值不满五万元、五万元以上不满十万元、十万元以上分别对应百分之二十至三十、三十至四十、四十至五十。 -/
def destructiveMiningFineBand (destructive resourceDamage : Bool) (loss : Nat) :
    Option (Nat × Nat) :=
  if destructive && resourceDamage then
    if loss < 50000 then some (20, 30)
    else if loss < 100000 then some (30, 40)
    else some (40, 50)
  else none

theorem tenThousandTimesTenUsesHighestBand :
    destructiveMiningFineBand true true 100000 = some (40, 50) := by decide

example : destructiveMiningFineBand true true 49999 = some (20, 30) := by decide
example : destructiveMiningFineBand true true 50000 = some (30, 40) := by decide
example : destructiveMiningFineBand true false 100000 = none := by decide

/- 原文
第三十二条　市、县（区）人民政府有关行政主管部门及其工作人员不履行监督管理职责，发现违法违规行为不予查处的，以及有其他玩忽职守、滥用职权、徇私舞弊行为的，由有关部门按照管理权限，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
-/

/- 直接责任人员的行政处分。存在列举的失职、滥用职权、徇私舞弊等情形时，有关部门按权限对直接责任人员依法处分。 -/
def disciplineRequiresDirectResponsibilityRule (departmentJurisdiction directlyResponsible neglected ignoredViolation dereliction abused favoritism : Bool) : Bool :=
  departmentJurisdiction && directlyResponsible && (neglected || ignoredViolation || dereliction || abused || favoritism)

theorem disciplineRequiresDirectResponsibility : disciplineRequiresDirectResponsibilityRule true false true true true true true = false := by
  decide

example : disciplineRequiresDirectResponsibilityRule true true false false false true false = true := by decide
example : disciplineRequiresDirectResponsibilityRule true false true true true true true = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市坭兴陶土资源保护条例»
