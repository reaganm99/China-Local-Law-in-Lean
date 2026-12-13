import Std

/- 《株洲市电力设施保护若干规定》
株洲市人民代表大会常务委员会 · 索引公布日 2026-02-03，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市电力设施保护若干规定»

/- 原文
第五条　电力用户应当对其电力设施开展经常性的检查和维护，及时排除安全隐患，不得危及公用电力设施安全。
专用变压器用户应当建立健全安全用电管理制度和操作规程，规范设置受电装置标识和安全警示标识，落实安全用电责任制。
鼓励专用变压器用户安装具备自动化功能的断路器等智能装备，实现自动隔离故障，防止故障影响电网安全运行。
-/

/- 电力用户检查维护。电力用户应经常检查和维护自有电力设施。 -/
def article5 (electricityUser regularInspectionAndMaintenance : Bool) : Bool :=
  !electricityUser || regularInspectionAndMaintenance

theorem electricityUsersMustInspectAndMaintain : article5 true false = false := by
  simp [article5]

example : article5 true true = true := by decide
example : article5 false false = true := by decide

/- 原文
第七条　鼓励供电企业联合乡（镇）人民政府、街道办事处、园区管理机构建立健全乡村、社区、园区的电力设施网格化协同保护模式，深化供电服务网格与乡村、社区、园区基层治理网格融合，促进电力服务融入基层治理，实现电网与“村网”、“社网”、“园网”共建共治共享。
-/

/- 协同保护鼓励。供电企业与所列基层机关或者园区机构共同推进网格化协同保护，属于该项鼓励事项。 -/
def article7 (eligibleJointParticipants developsGridCoordination : Bool) : Bool :=
  eligibleJointParticipants && developsGridCoordination

theorem eligiblePartnershipRequiresGridCoordination : article7 true false = false := by
  simp [article7]

example : article7 true true = true := by decide
example : article7 false true = false := by decide

end LocalLaw.«湖南省».«株洲市».«株洲市电力设施保护若干规定»
