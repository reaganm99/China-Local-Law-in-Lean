import Std

/- 《中国（上海）自由贸易试验区条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
-/

namespace LocalLaw.«上海市».«中国（上海）自由贸易试验区条例»

/- 原文
第五条　充分激发经营主体活力，法律、法规、规章未禁止的事项，鼓励自然人、法人和非法人组织在自贸试验区积极开展改革创新活动。
本市营造自贸试验区敢为人先、改革创新、宽容失败的社会氛围。改革创新未能实现预期目标，但有关单位和个人依照国家和本市有关规定决策、实施，且勤勉尽责、未牟取私利的，不作负面评价，依法免除相关责任。
-/

/- 未达预期目标的改革创新。依照国家和本市有关规定决策、实施，且勤勉尽责、未牟取私利的，不作负面评价并依法免除相关责任。 -/
def qualifiesForInnovationProtection (missedGoal compliantDecision
    compliantImplementation diligent privateGain : Bool) : Bool :=
  missedGoal && compliantDecision && compliantImplementation && diligent && !privateGain

theorem privateGainDefeatsInnovationProtection :
    qualifiesForInnovationProtection true true true true true = false := by decide

example : qualifiesForInnovationProtection true true true true false = true := by decide
example : qualifiesForInnovationProtection true true false true false = false := by decide

/- 原文
第十三条　自贸试验区落实外商投资准入前国民待遇加负面清单管理制度。外国投资者、外商投资企业在自贸试验区内投资，应当符合《自由贸易试验区外商投资准入特别管理措施（负面清单）》的有关规定。负面清单以外的领域，按照内外资一致原则实施管理，不得设置隐性壁垒。
负面清单以内的领域，符合自贸试验区发展实际的特殊投资项目，自贸试验区可以按照国家规定，实行外商投资试验性政策措施，开展更高水平开放试点。
-/

/- 负面清单内特殊投资项目的试点措施。对负面清单以内且符合自贸试验区发展实际的特殊投资项目，可以按照国家规定实行试验性政策措施。 -/
def meetsInvestmentPilotConditions (insideNegativeList specialProject
    fitsZoneDevelopment followsNationalRules : Bool) : Bool :=
  insideNegativeList && specialProject && fitsZoneDevelopment && followsNationalRules

theorem listedSpecialProjectMeetsPilotConditions :
    meetsInvestmentPilotConditions true true true true = true := by decide

example : meetsInvestmentPilotConditions true true false true = false := by decide
example : meetsInvestmentPilotConditions true true true false = false := by decide
example : meetsInvestmentPilotConditions true true true true = true := by decide

end LocalLaw.«上海市».«中国（上海）自由贸易试验区条例»
