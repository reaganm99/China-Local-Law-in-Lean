import Std

/- 《榆林市红碱淖国家级自然保护区条例》
榆林市人民代表大会常务委员会 · 索引公布日 2025-04-08，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市红碱淖国家级自然保护区条例»

/- 原文
第一条　为了加强红碱淖国家级自然保护区（以下简称红碱淖保护区）的保护和管理，维护其生态功能和生物多样性，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》、《中华人民共和国自然保护区条例》等有关法律法规，结合实际，制定本条例。
-/

/- 立法目的中的保护区保护与管理。加强红碱淖保护区的保护和管理是条文列明的目的。 -/
def reservePurposeRule (protect manage : Bool) : Bool :=
  protect && manage
theorem reservePurpose : reservePurposeRule true false = false := rfl
example : reservePurposeRule true true = true := by decide
example : reservePurposeRule false true = false := by decide

/- 原文
第十五条　红碱淖保护区内禁止下列行为，但法律、行政法规另有规定的除外：
（一）非法野外用火；
（二）非法采集野生植物或者破坏其生长环境；
（三）砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；
（四）违法运输、交易野生动物，破坏野生动物栖息地；
（五）从事捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的；
（六）法律法规禁止的其他行为。
-/

/- 保护区开矿及上位法例外。保护区内禁止开矿，法律或行政法规另有规定的除外。 -/
def reserveMiningRule (inside mining legalException : Bool) : Bool :=
  inside && mining && !legalException
theorem reserveMining : reserveMiningRule true true true = false := rfl
example : reserveMiningRule true true false = true := by decide
example : reserveMiningRule false true false = false := by decide

/- 原文
第二十条　红碱淖保护区管理机构应当逐步恢复红碱淖保护区内植被，适当进行人工促进更新、补植，宜林则林、宜草则草，修复水生植物群落，对靠近湖泊的区域可以选择耐寒、耐旱、耐盐碱的本地多年生植物；加强水生生物资源养护，开展增殖放流，提升红碱淖保护区生态功能。
-/

/- 管理机构逐步恢复植被的职责。保护区管理机构负有逐步恢复区内植被的职责。 -/
def vegetationDutyRule (managementAgency withinReserve gradualRestoration : Bool) : Bool :=
  !(managementAgency && withinReserve) || gradualRestoration
theorem vegetationDuty : vegetationDutyRule true true false = false := rfl
example : vegetationDutyRule true true true = true := by decide
example : vegetationDutyRule true true false = false := by decide

/- 原文
第二十三条　红碱淖保护区内船舶应当在科学划定的航行区域内航行，严格执行限速、降噪、限定通航时间等相关要求，减少对水生生物、候鸟栖息繁殖空间的挤占和干扰。
-/

/- 船舶航区和通航时间。保护区内船舶须符合航行区域及通航时间要求。 -/
def navigationComplianceRule (inside designatedArea allowedTime : Bool) : Bool :=
  !inside || (designatedArea && allowedTime)
theorem navigationCompliance : navigationComplianceRule true true false = false := rfl
example : navigationComplianceRule true true true = true := by decide
example : navigationComplianceRule true false true = false := by decide

end LocalLaw.«陕西省».«榆林市».«榆林市红碱淖国家级自然保护区条例»
