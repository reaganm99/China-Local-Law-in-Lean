import Std

/- 《浙江省实施《中华人民共和国慈善法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国慈善法》办法»

/- 原文
第三十条　县级以上人民政府民政、财政、税务等部门在办理慈善组织登记和认定、公开募捐资格审批、公开募捐方案备案、变更捐赠财产用途备案、慈善信托备案、税费优惠等事项时，应当减少办理环节，整合办理材料，缩短办理时限，优化办理流程，实行网上办理，提高办理效率。
-/

/- 列举事项的办理流程要求。县级以上政府有关部门办理列举的慈善事项时，流程优化包括网上办理。 -/
def processCompliant (fewerSteps consolidatedMaterials shorterTimes optimizedFlow online higherEfficiency : Bool) : Prop :=
  fewerSteps = true ∧ consolidatedMaterials = true ∧ shorterTimes = true ∧
  optimizedFlow = true ∧ online = true ∧ higherEfficiency = true

theorem onlineRequiredForProcessCompliance
    (steps materials times flow online efficiency : Bool)
    (h : processCompliant steps materials times flow online efficiency) : online = true :=
  h.2.2.2.2.1

example : processCompliant true true true true true true := by unfold processCompliant; decide
example : ¬ processCompliant true true true true false true := by unfold processCompliant; decide

/- 原文
第三十六条　违反本办法第十条第三款规定，慈善组织采购物资、服务明显高于市场价格，造成慈善财产损失的，由县级以上人民政府民政部门按照慈善法第一百一十条、第一百一十二条规定予以处罚。
违反本办法规定的其他行为，按照慈善法和其他有关法律、法规的规定追究法律责任。
-/

/- 第一款对慈善组织高价采购造成损失的处罚情形。将违反第十条第三款、采购明显高于市场价格和造成慈善财产损失作为三项事实输入。 -/
def specificPenaltyTriggered (violatesArticleTen aboveMarket charitableLoss : Bool) : Prop :=
  violatesArticleTen = true ∧ aboveMarket = true ∧ charitableLoss = true

theorem noLossPrecludesSpecificPenalty (violation overpriced : Bool) :
    ¬ specificPenaltyTriggered violation overpriced false := by
  intro h
  cases h.2.2

example : specificPenaltyTriggered true true true := by unfold specificPenaltyTriggered; decide
example : ¬ specificPenaltyTriggered true false true := by unfold specificPenaltyTriggered; decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国慈善法》办法»
