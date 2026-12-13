import Std

/- 《平顶山市住宅电梯安全管理条例》
国家库镜像公布日 2025-01-02，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
从接到电梯乘用人被困报告起计，城市建成区的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。
-/

namespace LocalLaw.«河南省».«平顶山市».«电梯到场时间»

/- 原文 · 第十七条（全文）
第十七条　电梯维护保养单位应当制定应急救援预案，应急救援电话应当保持二十四小时即时有效应答。接到电梯乘用人被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区以外区域的，应当在一个小时内到达现场，并采取必要的应急救援措施。
-/
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide

end LocalLaw.«河南省».«平顶山市».«电梯到场时间»


/- 《平顶山市住宅电梯安全管理条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2025-01-02，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市住宅电梯安全管理条例».Extra24

/- 原文
第二十四条　平顶山市城乡一体化示范区管委会、平顶山市高新技术产业开发区管委会根据市人民政府的授权，依据本条例做好本辖区住宅电梯安全管理工作。
-/

/- 两处管委会的管理权限。城乡一体化示范区和高新技术产业开发区的管委会依市人民政府授权，依据本条例管理本辖区住宅电梯安全。 -/
inductive ElevatorAdministrationArea where
  | urbanRuralIntegrationDemonstration
  | highTechIndustrialDevelopment
  deriving DecidableEq

def committeeManagesResidentialElevator
    (committeeArea elevatorArea : ElevatorAdministrationArea)
    (authorizedByMunicipalGovernment isResidential : Bool) : Bool :=
  authorizedByMunicipalGovernment && isResidential && decide (committeeArea = elevatorArea)

theorem bothCommitteesManageWithinAuthorizedJurisdiction (area : ElevatorAdministrationArea) :
    committeeManagesResidentialElevator area area true true = true := by
  cases area <;> decide

example : committeeManagesResidentialElevator .highTechIndustrialDevelopment
    .highTechIndustrialDevelopment true true = true := by decide

example : committeeManagesResidentialElevator .highTechIndustrialDevelopment
    .urbanRuralIntegrationDemonstration true true = false := by decide

example : committeeManagesResidentialElevator .urbanRuralIntegrationDemonstration
    .urbanRuralIntegrationDemonstration false true = false := by decide

example : committeeManagesResidentialElevator .urbanRuralIntegrationDemonstration
    .urbanRuralIntegrationDemonstration true false = false := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市住宅电梯安全管理条例».Extra24
