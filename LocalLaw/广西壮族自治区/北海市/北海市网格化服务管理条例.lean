import Std

/- 《北海市网格化服务管理条例》
北海市人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市网格化服务管理条例»

/- 原文
第十条　网格长具体负责本网格内网格化服务管理事项的落实，开展宣传法律法规、采集基础信息、走访服务群众、排查风险隐患、化解矛盾纠纷和信息上报等网格化服务管理工作。
网格员负责协助网格长开展网格化服务管理工作，及时向网格长上报有关信息。
-/

/- 网格工作中的信息上报。网格员及时向网格长上报有关信息。 -/
inductive GridRole where
  | leader
  | member
  deriving DecidableEq

def memberReportValid (recipient : GridRole) (timely : Bool) : Bool :=
  decide (recipient = .leader) && timely

theorem timelyLeaderReport : memberReportValid .leader true = true := by decide

example : memberReportValid .member true = false := by decide
example : memberReportValid .leader false = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市网格化服务管理条例»
