import Std

/- 《日喀则市河道采砂管理条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市河道采砂管理条例»

/- 原文
第一条　为了加强河道采砂管理，规范采砂行为，维护河势稳定，保障涉水工程安全，保护河道生态环境，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。以原文所列目的识别立法目的事项。 -/
def sandPurpose (item : String) : Bool :=
  (["加强河道采砂管理", "规范采砂行为", "维护河势稳定", "保障涉水工程安全", "保护河道生态环境"] : List String).contains item

theorem sandPurposeRule  : sandPurpose "加强河道采砂管理" = true := by
  simp [sandPurpose]

example : sandPurpose "保护河道生态环境" = true := by decide
example : sandPurpose "与本条无关的事项" = false := by decide

/- 原文
第三条　河道砂石资源属于国家所有，禁止任何单位和个人非法侵占或者破坏河道砂石资源。
-/

/- 资源权属和禁止行为。对单位和个人，非法侵占或破坏国家所有的河道砂石资源均触发禁止。 -/
def resourceViolation (illegalOccupancy : Bool) (damage : Bool) : Bool :=
  illegalOccupancy || damage

theorem resourceViolationRule (damage : Bool) : resourceViolation true damage = true := by
  simp [resourceViolation]

example : resourceViolation false true = true := by decide
example : resourceViolation false false = false := by decide

/- 原文
第十三条　下列区域为禁采区：
（一）饮用水水源保护区、水产种质资源保护区；
（二）自然保护区、湿地保护区（公园）、风景名胜区、国家公园、地质公园以及天然林保护范围；
（三）河道防洪工程、河道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施的安全保护范围；
（四）桥梁、过河电缆、管道、隧道等工程及其附属设施的安全保护范围；
（五）河道顶冲段、险工、险段、护堤地；
（六）依法禁止采砂的其他区域。
-/

/- 禁采区。任一法定区域类别成立即为禁采区。 -/
def prohibitedArea (sourceOrGermplasm : Bool) (protectedLandscape : Bool) (waterWorksBuffer : Bool) (crossingWorksBuffer : Bool) (riskyReachOrDike : Bool) (otherByLaw : Bool) : Bool :=
  sourceOrGermplasm || protectedLandscape || waterWorksBuffer || crossingWorksBuffer || riskyReachOrDike || otherByLaw

theorem prohibitedAreaRule (a : Bool) (b : Bool) (c : Bool) (d : Bool) (e : Bool) : prohibitedArea true a b c d e = true := by
  simp [prohibitedArea]

example : prohibitedArea false false false false true false = true := by decide
example : prohibitedArea false false false false false false = false := by decide

/- 原文
第十四条　下列时段为禁采期：
（一）主汛期；
（二）河道达到或者超过警戒水位时，水库达到或者超过汛期限制水位时；
（三）采砂存在明显安全隐患时；
（四）依法禁止采砂的其他时段。
-/

/- 禁采期。主汛期、水位达相应阈值、明显安全隐患或者其他法定事由任一成立即禁采。 -/
def prohibitedPeriod (mainFlood : Bool) (riverAtWarning : Bool) (reservoirAtLimit : Bool) (evidentHazard : Bool) (otherByLaw : Bool) : Bool :=
  mainFlood || riverAtWarning || reservoirAtLimit || evidentHazard || otherByLaw

theorem prohibitedPeriodRule (a : Bool) (b : Bool) (c : Bool) (d : Bool) : prohibitedPeriod true a b c d = true := by
  simp [prohibitedPeriod]

example : prohibitedPeriod false false true false false = true := by decide
example : prohibitedPeriod false false false false false = false := by decide

/- 原文
第三十八条　违反本条例规定，应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
-/

/- 处罚衔接。违反本条例且应受治安管理处罚时适用治安管理处罚法有关规定。 -/
def publicOrderPenalty (violates : Bool) (warrantsPublicOrderPenalty : Bool) : Bool :=
  violates && warrantsPublicOrderPenalty

theorem publicOrderPenaltyRule (warrants : Bool) : publicOrderPenalty false warrants = false := by
  simp [publicOrderPenalty]

example : publicOrderPenalty true true = true := by decide
example : publicOrderPenalty true false = false := by decide

/- 原文
第三十九条　违反本条例规定应当给予处罚的其他行为，按照有关法律法规的规定执行。
-/

/- 其他处罚衔接。其他违反本条例的行为依法应当处罚时，依相关法律法规处理。 -/
def otherPenalty (violates : Bool) (otherConduct : Bool) (warrantsPenalty : Bool) : Bool :=
  violates && otherConduct && warrantsPenalty

theorem otherPenaltyRule (violates : Bool) (otherConduct : Bool) : otherPenalty violates otherConduct false = false := by
  simp [otherPenalty]

example : otherPenalty true true true = true := by decide
example : otherPenalty true false true = false := by decide

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市河道采砂管理条例»
