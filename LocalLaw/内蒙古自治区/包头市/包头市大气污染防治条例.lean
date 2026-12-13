import Std

/- 《包头市大气污染防治条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市大气污染防治条例»

/- 原文
第七条　市和旗县区人民政府在作出可能对大气环境产生重大影响的经济建设决策前，应当依法履行征求意见、专家论证、大气环境风险评估、合法性审查等程序，必要时进行听证。
-/

/- 可能对大气环境产生重大影响的经济建设决策。市和旗县区政府作出此类决策前，应完成所列程序，必要时举行听证 -/
def listedDecisionProcedures (comments experts risk legality hearingNeeded hearingHeld : Bool) : Bool :=
  comments && experts && risk && legality && (!hearingNeeded || hearingHeld)

theorem missingRequiredHearingBlocksProcedure (comments experts risk legality : Bool) :
    listedDecisionProcedures comments experts risk legality true false = false := by
  simp [listedDecisionProcedures]

example : listedDecisionProcedures true true true true false false = true := by decide
example : listedDecisionProcedures true true true true true false = false := by decide

/- 原文
第二十三条　有下列情形之一的企业，应当实施强制性清洁生产审核：
（一）污染物排放超过国家或者地方规定的排放标准，或者虽未超过国家或者地方规定的排放标准，但超过重点污染物排放总量控制指标的；
（二）使用有毒有害原料进行生产或者在生产中排放有毒有害物质的；
（三）国家规定应当实施强制性清洁生产审核的其他情形。
实施强制性清洁生产审核的企业，应当将审核结果向市和旗县区人民政府发展改革、生态环境部门报告，并采取便于公众知晓的方式公开，接受公众监督，但涉及商业秘密的除外。
鼓励其他排污单位开展自愿性清洁生产审核。
-/

/- 企业强制性清洁生产审核。超标或超总量控制指标、使用有毒有害原料、排放有毒有害物质或国家规定的其他情形触发审核 -/
def mandatoryAudit (aboveStandard aboveTotal usesHarmfulMaterials emitsHarmfulSubstances
    nationallyRequired : Bool) : Bool :=
  aboveStandard || aboveTotal || usesHarmfulMaterials || emitsHarmfulSubstances || nationallyRequired

theorem excessTotalTriggersAudit (usesMaterials emitsSubstances nationallyRequired : Bool) :
    mandatoryAudit false true usesMaterials emitsSubstances nationallyRequired = true := by
  simp [mandatoryAudit]

example : mandatoryAudit false true false false false = true := by decide
example : mandatoryAudit false false false false false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市大气污染防治条例»
