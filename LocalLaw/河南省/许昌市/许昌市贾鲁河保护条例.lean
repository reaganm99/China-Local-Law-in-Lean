import Std

/- 《许昌市贾鲁河保护条例》
许昌市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市贾鲁河保护条例»

/- 原文
第一条　为了加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，促进跨行政区域流域协同保护，推动经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的包括推进跨行政区域流域协同保护。立法目的包括推进跨行政区域流域协同保护作为所选条件对应的规则。 -/
def isCoordinationPurpose (crossRegion basinProtection : Bool) : Bool := crossRegion && basinProtection

theorem isCoordinationPurposeApplies : isCoordinationPurpose true true = true := by decide

example : isCoordinationPurpose true true = true := by decide
example : isCoordinationPurpose false true = false := by decide

/- 原文
第六条　贾鲁河流域保护实行河湖长制。贾鲁河流域各级河湖长分级分段负责贾鲁河流域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监督等工作。
-/

/- 各级河湖长在所分管级别和河段承担水资源保护等职责。各级河湖长在所分管级别和河段承担水资源保护等职责作为所选条件对应的规则。 -/
def isWithinRiverChiefAssignment (assignedLevel assignedSegment : Bool) : Bool := assignedLevel && assignedSegment

theorem isWithinRiverChiefAssignmentApplies : isWithinRiverChiefAssignment true true = true := by decide

example : isWithinRiverChiefAssignment true true = true := by decide
example : isWithinRiverChiefAssignment true false = false := by decide

end LocalLaw.«河南省».«许昌市».«许昌市贾鲁河保护条例»
