import Std

/- 《河北省村镇规划建设管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2002-03-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
-/

namespace LocalLaw.«河北省».«本级».«河北省村镇规划建设管理条例»

/- 原文
第二十一条　跨度、跨径在九米以上或者高度在四点五米以上的厂房、公共设施和公益事业建设项目以及二层以上的住宅，必须由取得相应设计资质证书的单位进行设计，或者选用标准设计、通用设计。
-/

/- 达到规定规模的项目设计。以厘米表示跨度、跨径和高度，厂房、公共设施和公益事业项目达到任一尺寸门槛或住宅达到二层时，须由相应资质单位设计或选用标准设计、通用设计 -/
inductive DesignProject where
  | factoryOrPublicProject (span opening height : Nat)
  | residence (stories : Nat)
  | other

def designRestrictionApplies (project : DesignProject) : Bool :=
  match project with
  | .factoryOrPublicProject span opening height =>
      decide (900 ≤ span ∨ 900 ≤ opening ∨ 450 ≤ height)
  | .residence stories => decide (2 ≤ stories)
  | .other => false

def designRequirementMet (project : DesignProject)
    (qualifiedDesigner standardDesign generalDesign : Bool) : Bool :=
  !designRestrictionApplies project || qualifiedDesigner || standardDesign || generalDesign

theorem factoryAtSpanThreshold :
    designRestrictionApplies (.factoryOrPublicProject 900 0 0) = true ∧
    designRequirementMet (.factoryOrPublicProject 900 0 0) false true false = true := by
  decide

example : designRestrictionApplies (.factoryOrPublicProject 899 899 450) = true := rfl
example : designRestrictionApplies (.factoryOrPublicProject 899 899 449) = false := rfl
example : designRequirementMet (.residence 2) false false false = false := rfl

/- 原文
第三十四条　在建制镇、集镇规划区内，除居民自建住宅、中小学校和幼儿园、民政福利设施外，其他建设项目应当缴纳公用设施配套费，收费标准按省人民政府有关规定执行。
公用设施配套费必须专项用于该建制镇和集镇公用设施建设，不得挪作他用。
-/

/- 公用设施配套费的征收范围。建制镇、集镇规划区内的其他建设项目应缴费，列明的居民自建住宅、学校幼儿园和民政福利设施免于该款缴费义务 -/
inductive FeeProject where
  | residentBuiltHome
  | primarySecondarySchoolOrKindergarten
  | civilAffairsWelfareFacility
  | other

def owesInfrastructureFee (inTownPlanningArea : Bool) (project : FeeProject) : Bool :=
  inTownPlanningArea && (match project with
    | .other => true
    | _ => false)

theorem outsidePlanningAreaNoFeeDuty (project : FeeProject) :
    owesInfrastructureFee false project = false := rfl

example : owesInfrastructureFee true .other = true := rfl
example : owesInfrastructureFee true .civilAffairsWelfareFacility = false := rfl

end LocalLaw.«河北省».«本级».«河北省村镇规划建设管理条例»
