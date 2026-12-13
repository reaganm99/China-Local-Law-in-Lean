import Std

/- 《辽宁省农业集体经济承包合同条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省农业集体经济承包合同条例»

/- 原文
第九条　发包的项目、方式及承包形式、指标、期限、分配方法等，应当经资源、资产权属单位的成员（村民）大会或者代表会议充分协商、讨论决定。
-/

/- 发包事项的会议决定。会议须为权属单位的成员（村民）大会或代表会议，并经充分协商、讨论后作出决定。 -/
def passesContractDecisionChecks (membersMeeting representativesMeeting consultation discussion decision : Bool) : Bool :=
  (membersMeeting || representativesMeeting) && consultation && discussion && decision

theorem discussion_is_required (membersMeeting representativesMeeting consultation decision : Bool) :
    passesContractDecisionChecks membersMeeting representativesMeeting consultation false decision = false := by
  simp [passesContractDecisionChecks]

example : passesContractDecisionChecks false true true true true = true := by decide
example : passesContractDecisionChecks false false true true true = false := by decide

/- 原文
第十一条　承包期限，应当本着有利于发展生产，调动承包者的积极性，正确处理国家、集体、个人三者关系，保护自然资源和生态平衡，提高经济效益和社会效益的原则确定。
耕地的承包期为30年；草地的承包期为30年至50年。林地的承包期为30年至70年；特殊林木的林地承包期，经国务院林业行政主管部门批准可以延长。
承包方在承包期间，信守合同、履行义务、依法经营的，合同期满后，享有接续承包的优先权。
-/

/- 不同用地的承包期限。耕地是30年，草地30至50年，林地30至70年。记录特殊林木林地超过70年时须获国务院林业行政主管部门批准。 -/
inductive LandKind where
  | cropland
  | grassland
  | forest
  | specialForest

def passesTermCheck (kind : LandKind) (years : Nat) (extensionApproved : Bool) : Bool :=
  match kind with
  | .cropland => decide (years = 30)
  | .grassland => decide (30 ≤ years ∧ years ≤ 50)
  | .forest => decide (30 ≤ years ∧ years ≤ 70)
  | .specialForest => decide (30 ≤ years) && (decide (years ≤ 70) || extensionApproved)

theorem special_forest_over_seventy_requires_approval (years : Nat) (h : 70 < years) :
    passesTermCheck .specialForest years false = false := by
  have outside : ¬ years ≤ 70 := Nat.not_le_of_gt h
  simp [passesTermCheck, outside]

example : passesTermCheck .specialForest 71 true = true := by decide
example : passesTermCheck .specialForest 71 false = false := by decide
example : passesTermCheck .grassland 50 false = true := by decide
example : passesTermCheck .grassland 51 true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省农业集体经济承包合同条例»
