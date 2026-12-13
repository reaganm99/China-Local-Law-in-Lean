import Std

/- 《河北省沿海船舶边防治安管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2012-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
-/

namespace LocalLaw.«河北省».«本级».«河北省沿海船舶边防治安管理条例»

/- 原文
第三条　沿海船舶边防治安管理应当遵循积极预防、依法管理、教育与处罚相结合的原则。坚持公开、公平、公正，尊重和保障人权，保护公民的人格尊严。
-/

/- 人权保障和人格尊严。仅建模尊重和保障人权及保护公民人格尊严两项要求 -/
def meetsRightsPrinciples (respectsAndProtectsRights protectsDignity : Bool) : Bool :=
  respectsAndProtectsRights && protectsDignity

theorem rightsAndDignityRequired (rights dignity : Bool) :
    meetsRightsPrinciples rights dignity = true ↔ rights = true ∧ dignity = true := by
  simp [meetsRightsPrinciples]

example : meetsRightsPrinciples true true = true := by decide
example : meetsRightsPrinciples true false = false := by decide

/- 原文
第二十一条　对海事、渔事纠纷或者其他纠纷，当事人应当协商解决，协商解决不成的应当报告有关部门依法处理或者向人民法院提起诉讼，不得非法限制他人人身自由或者扣押他人的船舶、船上物品或者其他财物。
-/

/- 纠纷解决路径。当事人协商解决，协商不成时报告有关部门依法处理或者向人民法院提起诉讼 -/
def satisfiesDisputeRecourse (negotiated resolved reported sued : Bool) : Bool :=
  negotiated && (resolved || reported || sued)

theorem unresolvedDisputeRecourse (reported sued : Bool) :
    satisfiesDisputeRecourse true false reported sued = true ↔ reported = true ∨ sued = true := by
  simp [satisfiesDisputeRecourse]

example : satisfiesDisputeRecourse false false true true = false := by decide
example : satisfiesDisputeRecourse true false false true = true := by decide
example : satisfiesDisputeRecourse true false true false = true := by decide
example : satisfiesDisputeRecourse true false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省沿海船舶边防治安管理条例»
