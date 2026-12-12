import Std

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国文物保护法》办法»

/- 原文
第十五条　在文物保护单位建设控制地带内修建的建筑物或者构筑物，其形式、高度、体量、色调等必须与文物保护单位周围的环境风貌相协调。其设计方案应当征得同级文物行政主管部门的同意，并报同级城乡建设规划部门批准。
-/

/- 文物保护单位建设控制地带内新修建筑物或构筑物。风貌须协调，设计方案须征得同级文物行政主管部门同意并获同级城乡建设规划部门批准。 -/
def meetsControlledZoneConstructionRequirements
    (harmonizes heritageConsent planningApproval : Bool) : Bool :=
  harmonizes && heritageConsent && planningApproval

theorem planningApprovalRequired (harmonizes heritageConsent : Bool) :
    meetsControlledZoneConstructionRequirements harmonizes heritageConsent false = false := by
  simp [meetsControlledZoneConstructionRequirements]

example : meetsControlledZoneConstructionRequirements true true true = true := by decide
example : meetsControlledZoneConstructionRequirements true false true = false := by decide

/- 原文
第十六条　被列为旅游景点的文物保护单位，由文物行政主管部门指导具体管理部门制定保护方案；保护方案由文物保护单位的管理者负责实施。
被列为旅游景点的文物保护单位，其管理者应当将门票收入中不低于20%的资金专户储存，专门用于文物保护单位本体的修缮和保养，并将年度提取的资金数额和使用情况通报文物行政主管部门和财政部门，接受文物行政主管部门和财政部门的监督检查。
-/

/- 被列为旅游景点的文物保护单位门票收入专户提取比例。专户提取额至少为门票收入的百分之二十，用同一货币单位交叉相乘。 -/
def meetsTicketReserveMinimum (ticketReceipts reserved : Nat) : Prop :=
  ticketReceipts ≤ 5 * reserved

theorem ticketReserveAtThreshold (reserved : Nat) :
    meetsTicketReserveMinimum (5 * reserved) reserved := Nat.le_refl _

example : meetsTicketReserveMinimum 103 21 := by
  unfold meetsTicketReserveMinimum
  decide
example : ¬ meetsTicketReserveMinimum 103 20 := by
  unfold meetsTicketReserveMinimum
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国文物保护法》办法»
