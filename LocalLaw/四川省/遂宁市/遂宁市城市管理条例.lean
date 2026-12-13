import Std

/- 《遂宁市城市管理条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市城市管理条例»

/- 原文
第十条　地下综合管廊应当同步配套消防、供水、供电、供气、照明、通信、监控与报警、通风、排水等设施。
-/

/- 地下综合管廊的供水和排水配套。地下综合管廊应同步配套供水和排水设施。 -/
def utilityTunnelWaterFacilities (concurrentWaterSupply concurrentDrainage : Bool) : Bool :=
  concurrentWaterSupply && concurrentDrainage

theorem utilityTunnelRequiresDrainage (concurrentWaterSupply concurrentDrainage : Bool) (h : utilityTunnelWaterFacilities concurrentWaterSupply concurrentDrainage = true) :
    concurrentDrainage = true := by
  cases concurrentWaterSupply <;> cases concurrentDrainage <;> simp [utilityTunnelWaterFacilities] at *

example : utilityTunnelWaterFacilities true true = true := rfl
example : utilityTunnelWaterFacilities true false = false := rfl

/- 原文
第五十四条　公共汽车、巡游出租汽车、人力载客三轮车等车身应当简洁美观，不得使用反光等影响交通视线的材料，不得使用与交通标识标线混淆的色彩和图案，不得影响公众识别和乘坐。
-/

/- 车身对公众识别和乘坐的影响。公共汽车等车身不得影响公众识别或乘坐。 -/
def bodyDesignAccess (preservesRecognition preservesAccess : Bool) : Bool :=
  preservesRecognition && preservesAccess

theorem bodyDesignMustPreserveAccess (preservesRecognition preservesAccess : Bool) (h : bodyDesignAccess preservesRecognition preservesAccess = true) :
    preservesAccess = true := by
  cases preservesRecognition <;> cases preservesAccess <;> simp [bodyDesignAccess] at *

example : bodyDesignAccess true true = true := rfl
example : bodyDesignAccess true false = false := rfl

/- 原文
第六十三条　已由城市管理综合行政执法部门相对集中行使的行政处罚权，原城市管理部门不再行使；继续行使的，其作出的行政处罚决定无效。原城市管理部门不得因行政处罚权的相对集中行使而改变或者放弃应当履行的行政管理和监督职责。
-/

/- 相对集中实施行政处罚后的权限与职责。原部门继续行使已集中的处罚权时决定无效，管理和监督职责仍应履行。 -/
def originalPenaltyPermitted (centralized : Bool) : Bool :=
  !centralized

def originalDepartmentComplies (centralized stillPunishes manages supervises : Bool) : Bool :=
  (!stillPunishes || originalPenaltyPermitted centralized) && manages && supervises

theorem centralizedPenaltyLeavesOversight :
    originalPenaltyPermitted true = false ∧
    originalDepartmentComplies true false true false = false := by
  decide

example : originalDepartmentComplies true false true true = true := rfl
example : originalDepartmentComplies true true true true = false := rfl

/- 原文
第七十二条　违反本条例第四十八条第一款规定，驾驶电动车未悬挂号牌、携带行驶证的，或者驾驶未经注册登记或者备案的电动车的，由公安机关交通管理部门责令改正，处警告或者五十元的罚款。
-/

/- 未经登记或者备案驾驶电动车时的处理。公安交管部门责令改正，并处警告或者五十元罚款。 -/
inductive Penalty where
  | warning
  | fine (amount : Nat)

def authorizedResponse (correctionOrdered : Bool) (penalty : Penalty) : Bool :=
  correctionOrdered && match penalty with
  | .warning => true
  | .fine amount => amount == 50

theorem differentFineExcluded (amount : Nat) (h : amount ≠ 50) :
    authorizedResponse true (.fine amount) = false := by
  simp [authorizedResponse, h]

example : authorizedResponse true (.fine 50) = true := rfl
example : authorizedResponse false .warning = false := rfl

end LocalLaw.«四川省».«遂宁市».«遂宁市城市管理条例»
