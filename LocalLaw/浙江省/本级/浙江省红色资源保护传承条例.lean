import Std

/- 《浙江省红色资源保护传承条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-03-29，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
-/

namespace LocalLaw.«浙江省».«本级».«浙江省红色资源保护传承条例»

/- 原文
第十三条　省红色资源保护传承工作协调机制应当组织省文化广播电视和旅游（文物）、退役军人事务、住房城乡建设、档案等部门，根据红色资源重要程度，以及法律法规规定的分类分级保护要求，制定红色资源认定标准和办法。
国家级和省级的文物、英雄烈士纪念设施等属于红色资源的，列入省级红色资源名录；市级和县级的文物、英雄烈士纪念设施等属于红色资源的，分别列入市级、县级红色资源名录，也可以根据红色资源重要程度列入上级红色资源名录。
-/

/- 第二款名录层级。符合红色资源认定条件的各级对象应列入对应名录，市级和县级对象依重要程度可列入上级名录 -/
inductive ResourceRank where
  | national | provincial | municipal | county
  deriving DecidableEq

inductive RegisterRank where
  | provincial | municipal | county
  deriving DecidableEq

def requiredRegister (rank : ResourceRank) : RegisterRank :=
  match rank with
  | .national | .provincial => .provincial
  | .municipal => .municipal
  | .county => .county

def allowedHigherRegister (rank : ResourceRank) (importanceSupports : Bool)
    (target : RegisterRank) : Bool :=
  importanceSupports && (match rank, target with
  | .municipal, .provincial | .county, .provincial | .county, .municipal => true
  | _, _ => false)

theorem importantCountyResourceListings :
    requiredRegister .county = .county ∧
    allowedHigherRegister .county true .provincial = true ∧
    allowedHigherRegister .county true .municipal = true := by
  exact ⟨rfl, rfl, rfl⟩

example : requiredRegister .national = .provincial := rfl
example : allowedHigherRegister .county false .municipal = false := rfl

/- 原文
第二十六条　红色资源中不可移动文物、英雄烈士纪念设施和历史建筑，依法划定保护范围、建设控制地带，并采取相应保护措施。
前款规定以外的其他不可移动红色资源，可以根据需要合理划定保护范围，并向社会公布。划定红色资源保护范围的，由县级以上人民政府根据红色资源等级分别划定。
禁止侵占保护范围内的土地，污损、侵占、破坏相关设施，或者在保护范围内开展有损红色资源环境和氛围的活动。
-/

/- 第一、二款保护范围及建设控制地带。三类红色资源依法划定保护范围和建设控制地带并采取保护措施，其他不可移动红色资源可按需要划定保护范围 -/
inductive ImmovableResourceKind where
  | culturalRelic | martyrMemorial | historicBuilding | otherRedResource

structure MandatoryProtection where
  delineateProtectionArea : Bool
  delineateConstructionControlZone : Bool
  takeProtectionMeasures : Bool

def firstParagraphProtection (kind : ImmovableResourceKind) : MandatoryProtection :=
  match kind with
  | .culturalRelic | .martyrMemorial | .historicBuilding => ⟨true, true, true⟩
  | .otherRedResource => ⟨false, false, false⟩

def secondParagraphDelineation (kind : ImmovableResourceKind) (needed : Bool) : Bool :=
  match kind with
  | .otherRedResource => needed
  | _ => false

theorem otherImmovableUsesDiscretionaryBoundary (needed : Bool) :
    firstParagraphProtection .otherRedResource = ⟨false, false, false⟩ ∧
    secondParagraphDelineation .otherRedResource needed = needed :=
  ⟨rfl, rfl⟩

example : (firstParagraphProtection .historicBuilding).delineateConstructionControlZone = true :=
  rfl
example : secondParagraphDelineation .otherRedResource false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省红色资源保护传承条例»
