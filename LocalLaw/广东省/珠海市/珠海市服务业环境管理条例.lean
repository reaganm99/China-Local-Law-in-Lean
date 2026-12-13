import Std

/- 《珠海市服务业环境管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2020-08-06，施行日 2020-08-06
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市服务业环境管理条例»

/- 原文
第十三条　建设单位在申报的规划设计图纸中设计有专门烟道，并经自然资源部门批准的，方可作为开设产生油烟污染的餐饮项目的选址。
-/

/- 产生油烟污染的餐饮项目选址。申报规划设计图纸须设计专门烟道，并经自然资源部门批准。 -/
def meetsSiteConditions (dedicatedFlue approvedDesign : Bool) : Bool :=
  dedicatedFlue && approvedDesign

theorem unapprovedSiteIneligible (dedicatedFlue : Bool) :
    meetsSiteConditions dedicatedFlue false = false := by cases dedicatedFlue <;> decide

example : meetsSiteConditions true true = true := by decide
example : meetsSiteConditions false true = false := by decide

/- 原文
第二十二条　服务项目依法执行排污申报制度和排污许可证制度。
-/

/- 服务项目排污管理。服务项目依法执行排污申报制度和排污许可证制度。 -/
def compliesWithBothSystems (declarationCompliance permitCompliance : Bool) : Bool :=
  declarationCompliance && permitCompliance

theorem permitAloneInsufficient :
    compliesWithBothSystems false true = false := by decide

example : compliesWithBothSystems true true = true := by decide
example : compliesWithBothSystems true false = false := by decide

/- 原文
第二十七条　被处以警告、罚款的服务项目，不免除消除污染、排除危害和赔偿损失的责任。
-/

/- 警告或罚款后的责任。警告或罚款不免除消除污染、排除危害和赔偿损失的责任。 -/
inductive Sanction where
  | warning | fine | noSanction
  deriving DecidableEq

inductive Liability where
  | removePollution | removeHazard | compensateLoss
  deriving DecidableEq

def preservedUnderArticle27 (sanction : Sanction) (liability : Liability) : Bool :=
  match sanction, liability with
  | .warning, _ | .fine, _ => true
  | .noSanction, _ => false

theorem listedSanctionsPreserveLiability (liability : Liability) :
    preservedUnderArticle27 .warning liability = true ∧
      preservedUnderArticle27 .fine liability = true :=
  ⟨rfl, rfl⟩

example : preservedUnderArticle27 .fine .compensateLoss = true := by decide
example : preservedUnderArticle27 .noSanction .removePollution = false := by decide

/- 原文
第三十一条　本条例下列用语的含义是：
“楼层间隔”是指经自然资源部门批准的建筑物的楼层。
“住宅楼”是指在规划功能上从首层至顶楼全部为住宅使用功能的建筑物。
“有住宅使用功能的楼宇”是指在规划功能上部分为住宅使用功能，部分为其他使用功能的建筑物。
“住宅小区”是指按照城市的规划，配套建设的成规模的居住生活聚居地。
-/

/- 楼层间隔、建筑用途和住宅小区。楼层间隔取经自然资源部门批准的建筑物楼层。住宅楼从首层至顶楼均为住宅功能，有住宅使用功能的楼宇同时有住宅和其他功能。住宅小区按城市规划配套建设并形成成规模的居住生活聚居地。 -/
inductive PlannedUse where
  | residential | other
  deriving DecidableEq

def approvedFloorLevel (approved : Bool) (floor : Nat) : Option Nat :=
  if approved then some floor else none

def residentialBuilding (floors : List PlannedUse) : Bool :=
  !floors.isEmpty && floors.all (fun use => decide (use = .residential))

def mixedUseBuilding (floors : List PlannedUse) : Bool :=
  floors.any (fun use => decide (use = .residential)) &&
    floors.any (fun use => decide (use = .other))

def residentialCommunity (planned supportingConstruction scaledSettlement : Bool) : Bool :=
  planned && supportingConstruction && scaledSettlement

theorem mixedUseExcludesResidentialBuilding :
    mixedUseBuilding [.other, .residential] = true ∧
      residentialBuilding [.other, .residential] = false := by decide

example : residentialBuilding [.residential, .residential] = true := by decide
example : mixedUseBuilding [.other, .other] = false := by decide
example : approvedFloorLevel true 2 = some 2 := by decide
example : approvedFloorLevel false 2 = none := by decide
example : residentialCommunity true true true = true := by decide
example : residentialCommunity true false true = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市服务业环境管理条例»
