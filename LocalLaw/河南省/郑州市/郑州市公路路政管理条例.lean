import Std

/- 《郑州市公路路政管理条例》
郑州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284851cf0760
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市公路路政管理条例»

/- 原文
第二十条　运输易遗漏抛撒物资的车辆，应按有关规定采取防护措施，不得污染公路。污染公路的应负责清除或承担清理费用。
-/

/- 污染清理义务。运输易抛撒物资的车辆污染公路时，须清除污染或承担清理费用 -/
def pollutionCleanupComplies (spillProneLoad polluted removed paidCost : Bool) : Bool :=
  !(spillProneLoad && polluted) || removed || paidCost

theorem costDueWithoutRemoval (paidCost : Bool) :
    pollutionCleanupComplies true true false paidCost = paidCost := by
  cases paidCost <;> decide

example : pollutionCleanupComplies true true true false = true := by decide
example : pollutionCleanupComplies true true false false = false := by decide

/- 原文
第二十三条　规划、城乡建设和土地管理部门，在公路沿线进行城市、村镇规划、建设和批准用地时，应征求交通行政管理部门意见，在公路两侧建筑红线内不得批准永久性工程设施和建筑用地。
-/

/- 公路沿线规划审批。沿线规划、建设或用地审批须征求交通行政管理部门意见，且不得批准建筑红线内的永久性工程设施和建筑用地 -/
def roadsideDecisionComplies (coveredDecision consulted prohibitedApproval : Bool) : Bool :=
  !coveredDecision || (consulted && !prohibitedApproval)

theorem consultationCannotPermitRedLineApproval :
    roadsideDecisionComplies true true true = false := by decide

example : roadsideDecisionComplies true true false = true := by decide
example : roadsideDecisionComplies true false false = false := by decide

/- 原文
第三十二条　本条例所称公路用地是指公路两侧边沟（或者截水沟）及边沟（或者截水沟）以外一米范围的土地，已经征用超过一米的，以实际征用宽度为准。
本条例所称公路两侧建筑红线内的永久性工程设施是指在地面或地下，采用耐久性建筑材料构筑的，使用期限在半年以上的各种构造物或设施。公路设施除外。
-/

/- 第一款公路用地外延。以边沟或截水沟外一米为基准，已经征用超过一米时按实际征用宽度 -/
def outerRoadLandWidthCm (acquiredWidthCm : Nat) : Nat :=
  max 100 acquiredWidthCm

theorem widerAcquisitionControls (width : Nat) (h : 100 < width) :
    outerRoadLandWidthCm width = width :=
  Nat.max_eq_right (Nat.le_of_lt h)

example : outerRoadLandWidthCm 150 = 150 := by decide
example : outerRoadLandWidthCm 70 ≠ 70 := by decide

end LocalLaw.«河南省».«郑州市».«郑州市公路路政管理条例»


/- 《郑州市公路路政管理条例》
郑州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284851cf0760
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市公路路政管理条例».Extra10

/- 原文
第十条　在大型公路桥梁上下游各二百米范围内不得采挖砂石、修筑堤坝、倾倒垃圾、压缩或扩宽河床、进行爆破作业等妨碍桥梁安全畅通的行为。
在公路隧道上方和洞口外一百米范围内不得任意取土、采石、伐木、烧窑、刷坡、爆破等妨碍隧道安全畅通的行为。
-/

/- 道路桥隧保护范围的活动禁令。大型公路桥梁与公路隧道法定保护范围内分别不得从事危及安全畅通的作业 -/
def roadStructureProtectionAreaBan (largeBridge bridgeProtectionArea roadTunnel tunnelProtectionArea activityThreatensSafetyOrFlow : Bool) : Bool :=
  ((largeBridge && bridgeProtectionArea) || (roadTunnel && tunnelProtectionArea)) && activityThreatensSafetyOrFlow

theorem roadStructureProtectionAreaBanBoundary :
    roadStructureProtectionAreaBan true true true true true = true ∧ roadStructureProtectionAreaBan true true true true false = false := by decide

example : roadStructureProtectionAreaBan true true true true true = true := by decide
example : roadStructureProtectionAreaBan true true true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市公路路政管理条例».Extra10
