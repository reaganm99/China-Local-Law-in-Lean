import Std

/- 《晋中市燃煤污染防治条例》
晋中市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市燃煤污染防治条例»

/- 原文
第十三条　禁煤区内禁止任何单位和个人销售煤炭及其制品。
禁煤区内除燃煤电厂、集中供热站和原料用煤单位外，禁止其他单位和个人燃用煤炭及其制品。
-/

/- 禁煤区煤炭及其制品销售与燃用。任何单位和个人不得在禁煤区销售煤炭及其制品，燃用禁令设有三类单位例外。 -/
inductive CoalUser where
  | powerPlant | centralHeatingStation | feedstockUser | other
  deriving DecidableEq

def coalUseExempt : CoalUser → Bool
  | .other => false
  | _ => true

def saleProhibited (inRestrictedZone sellsCoalOrProducts : Bool) : Bool :=
  inRestrictedZone && sellsCoalOrProducts

def burningProhibited (inRestrictedZone burnsCoalOrProducts : Bool) (user : CoalUser) : Bool :=
  inRestrictedZone && burnsCoalOrProducts && !coalUseExempt user

theorem saleProhibitedEvenForExemptUser (user : CoalUser)
    (exempt : coalUseExempt user = true) :
    saleProhibited true true = true ∧ burningProhibited true true user = false := by
  simp [saleProhibited, burningProhibited, exempt]

example : burningProhibited true true .other = true := by decide
example : burningProhibited true true .centralHeatingStation = false := by decide
example : saleProhibited false true = false := by decide

/- 原文
第二十八条　违反本条例第十四条第一款规定，运输煤炭
及其制品的车辆进入禁煤区的，由公安交通管理部门处警告或者二百元以下的罚款。
-/

/- 违反禁煤区车辆通行限制的处罚。公安交通管理部门可以处警告或者二百元以下罚款。 -/
inductive CoalEntryPenalty where
  | warning
  | fine (yuan : Nat)

def penaltyWithinArticle (violatesArticle14Paragraph1 : Bool) : CoalEntryPenalty → Bool
  | .warning => violatesArticle14Paragraph1
  | .fine yuan => violatesArticle14Paragraph1 && decide (yuan ≤ 200)

theorem fineLimit (yuan : Nat) :
    penaltyWithinArticle true (.fine yuan) = true ↔ yuan ≤ 200 := by
  simp [penaltyWithinArticle]

example : penaltyWithinArticle true (.fine 200) = true := by decide
example : penaltyWithinArticle true (.fine 201) = false := by decide
example : penaltyWithinArticle true .warning = true := by decide
example : penaltyWithinArticle false .warning = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市燃煤污染防治条例»
