import Std

/- 《石嘴山市湿地保护条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市湿地保护条例»

/- 原文
第一条　为了加强湿地保护，维护湿地生态功能及生物多样性，促进湿地资源可持续利用，根据《中华人民共和国湿地保护法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。以条例列举的三个目的检验完整性。 -/
def wetlandPurposesRule (protection ecology sustainable : Bool) : Bool := protection && ecology && sustainable
theorem wetlandPurposes (p e : Bool) : wetlandPurposesRule p e false = false := by simp [wetlandPurposesRule]
example : wetlandPurposesRule true true true = true := by decide
example : wetlandPurposesRule true true false = false := by decide

/- 原文
第十四条　市、县（区）人民政府对破碎化严重或者功能退化的自然湿地进行综合整治和修复，经科学论证，对具备恢复条件的湿地，因地制宜采取措施恢复湿地生态功能。
-/

/- 自然湿地修复程序。科学论证确认具备恢复条件后，对严重破碎化或功能退化的自然湿地采取恢复措施。 -/
def wetlandRestorationRule (fragmented degraded assessed recoverable : Bool) : Bool := (fragmented || degraded) && assessed && recoverable
theorem wetlandRestoration : wetlandRestorationRule false false true true = false := by simp [wetlandRestorationRule]
example : wetlandRestorationRule true false true true = true := by decide
example : wetlandRestorationRule true false false true = false := by decide

/- 原文
第十五条　湿地修复应当按照批准的湿地保护规划、湿地修复方案实施，符合国家和自治区有关湿地保护的标准和技术规范，维持湿地区域生物多样性及湿地生态系统结构与功能的完整性，不得破坏或者影响野生动物栖息环境、破坏自然景观和地质遗址等。
-/

/- 修复方案审批。湿地修复须按批准的规划和修复方案实施。 -/
def approvedRestorationRule (plan proposal : Bool) : Bool := plan && proposal
theorem approvedRestoration (p : Bool) : approvedRestorationRule p false = false := by simp [approvedRestorationRule]
example : approvedRestorationRule true true = true := by decide
example : approvedRestorationRule true false = false := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市湿地保护条例»
