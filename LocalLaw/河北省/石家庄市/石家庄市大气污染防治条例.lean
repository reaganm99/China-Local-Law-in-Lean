import Std

/- 《石家庄市大气污染防治条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2016-12-05，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市大气污染防治条例»

/- 原文
第十五条　企业事业单位和其他生产经营者向大气排放污染物的，浓度不得超过国家和省、市规定的排放标准，重点大气污染物排放总量不得超过总量控制指标。
-/

/- 大气排放限值。排放浓度不得超过适用标准，重点大气污染物排放总量还不得超过控制指标。 -/
def emissionLimitsMet (isKey : Bool) (concentration limit total cap : Nat) : Bool :=
  decide (concentration ≤ limit) && (!isKey || decide (total ≤ cap))

theorem keyPollutantRequiresTotalLimit (concentration limit total cap : Nat)
    (h : cap < total) :
    emissionLimitsMet true concentration limit total cap = false := by
  have bounds : ¬ total ≤ cap := Nat.not_le_of_gt h
  simp [emissionLimitsMet, bounds]

example : emissionLimitsMet true 2 2 5 5 = true := by decide
example : emissionLimitsMet true 2 2 6 5 = false := by decide
example : emissionLimitsMet false 3 2 1 5 = false := by decide

/- 原文
第四十条　裸露地面应当由下列单位或个人采取绿化、硬化或者透水铺装等方法防治扬尘污染：
（一）国有土地由使用人或管理人负责；
（二）没有使用人或管理人的国有土地，由市、县级人民政府确定的部门负责；
（三）城市建成区和市、县级人民政府划定区域内的集体土地，由所有人、使用人负责。
-/

/- 裸露地面扬尘防治责任主体。国有土地由使用人或管理人负责，无使用人或管理人时由市县政府确定的部门负责；规定区域内的集体土地由所有人、使用人负责。 -/
inductive DustResponsibility where
  | userOrManager
  | designatedDepartment
  | collectiveOwnerAndUser
  deriving BEq, DecidableEq

def bareLandResponsibility (stateOwned hasUser hasManager inDesignatedArea : Bool) :
    Option DustResponsibility :=
  if stateOwned then
    if hasUser || hasManager then some .userOrManager else some .designatedDepartment
  else if inDesignatedArea then some .collectiveOwnerAndUser else none

theorem unusedStateLandAssignedToDepartment (inDesignatedArea : Bool) :
    bareLandResponsibility true false false inDesignatedArea = some .designatedDepartment := by
  rfl

example : bareLandResponsibility true false true false = some .userOrManager := by decide
example : bareLandResponsibility false true false true = some .collectiveOwnerAndUser := by decide
example : bareLandResponsibility false true false false = none := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市大气污染防治条例»
