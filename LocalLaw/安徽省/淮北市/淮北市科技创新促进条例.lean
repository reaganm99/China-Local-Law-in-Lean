import Std

/- 《淮北市科技创新促进条例》
淮北市人民代表大会常务委员会 · 索引公布日 2026-01-05，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市科技创新促进条例»

/- 原文
第三十条　利用财政性资金资助的探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科技人员已经履行勤勉尽责义务仍不能完成的，经项目主管部门组织专家论证后，可以允许该项目结题。承担该项目的单位和科技人员继续申请利用财政性资金的创新项目不受影响。
科学技术人员在承担探索性强、风险度高的科技创新活动中依法履职、勤勉尽责，但是由于客观原因未达到预期目标的，可以按照规定免除相关责任。
-/

/- 第一款的结题许可。财政资助、探索性强、风险性高、原始记录证明勤勉尽责、仍不能完成且主管部门已组织专家论证时，可以允许结题。 -/
def meetsClosureConditions
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish reviewed : Bool) : Bool :=
  publicFunding && exploratory && highRisk && recordsShowDiligence && unableToFinish && reviewed

theorem closure_conditions_require_expert_review
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish : Bool) :
    meetsClosureConditions publicFunding exploratory highRisk recordsShowDiligence unableToFinish
      false = false := by
  simp [meetsClosureConditions]

example : meetsClosureConditions true true true true true true = true := by decide
example : meetsClosureConditions true true true false true true = false := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市科技创新促进条例»


/- 《淮北市科技创新促进条例》
淮北市人民代表大会常务委员会 · 索引公布日 2026-01-05，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市科技创新促进条例».Extra11

/- 原文
第十一条　建立健全以增加知识价值为导向的科技成果权益分配机制，支持高等院校、科研机构等主体探索赋予科技人员职务科技成果所有权或者长期使用权制度，保障科技成果转化过程中各方主体的合法权益。
-/

/- 全条，分别描述分配机制、探索制度和转化中合法权益保障。分配机制以增加知识价值为导向。支持高等院校、科研机构等主体探索赋予科技人员职务科技成果所有权或长期使用权的制度。保障科技成果转化过程各方主体的合法权益。 -/
def distributionMechanismMatches (established improved knowledgeValueOriented : Bool) : Bool :=
  established && improved && knowledgeValueOriented

inductive ExploringEntity where
  | higherEducation | researchInstitution | otherCoveredEntity | outsideScope
  deriving DecidableEq

inductive ExploredRight where
  | ownership | longTermUse | other
  deriving DecidableEq

def explorationSupported (entity : ExploringEntity)
    (sciencePersonnel workRelatedResult : Bool) (right : ExploredRight) : Bool :=
  let coveredEntity := match entity with
    | .higherEducation | .researchInstitution | .otherCoveredEntity => true
    | .outsideScope => false
  let coveredRight := match right with
    | .ownership | .longTermUse => true
    | .other => false
  coveredEntity && sciencePersonnel && workRelatedResult && coveredRight

def legalRightsProtected (inTransformation partyToTransformation lawfulRight : Bool) : Bool :=
  inTransformation && partyToTransformation && lawfulRight

theorem explorationSupportConditions (entity : ExploringEntity)
    (sciencePersonnel workRelatedResult : Bool) (right : ExploredRight) :
    explorationSupported entity sciencePersonnel workRelatedResult right = true ↔
      entity ≠ .outsideScope ∧ sciencePersonnel = true ∧ workRelatedResult = true ∧
        (right = .ownership ∨ right = .longTermUse) := by
  cases entity <;> cases sciencePersonnel <;> cases workRelatedResult <;> cases right <;> decide

example : explorationSupported .higherEducation true true .ownership = true := rfl
example : explorationSupported .researchInstitution true true .longTermUse = true := rfl
example : explorationSupported .otherCoveredEntity true false .ownership = false := rfl
example : explorationSupported .researchInstitution true true .other = false := rfl
example : distributionMechanismMatches true true true = true := rfl
example : distributionMechanismMatches true true false = false := rfl
example : legalRightsProtected true true true = true := rfl
example : legalRightsProtected true true false = false := rfl

end LocalLaw.«安徽省».«淮北市».«淮北市科技创新促进条例».Extra11
