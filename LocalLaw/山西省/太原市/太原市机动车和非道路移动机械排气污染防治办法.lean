import Std

/- 《太原市机动车和非道路移动机械排气污染防治办法》
太原市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
-/

namespace LocalLaw.«山西省».«太原市».«太原市机动车和非道路移动机械排气污染防治办法»

/- 原文
第十九条　市公安机关交通管理部门对未达到本地执行的机动车污染物排放标准的机动车，不得核发安全技术检验合格标志。
新购置的列入环保达标车型目录的轻型汽油车、柴油车在注册登记时，免予机动车大气污染物排放检验。
-/

/- 第二款注册登记排放免检。同时满足新购置、列入环保达标车型目录、车型适格和注册登记时免予排放检验 -/
def registrationEmissionExemption
    (newlyPurchased catalogued eligibleVehicleType atRegistration : Bool) : Bool :=
  newlyPurchased && catalogued && eligibleVehicleType && atRegistration

theorem exemptionRequiresAllConditions
    (newlyPurchased catalogued eligibleVehicleType atRegistration : Bool) :
    registrationEmissionExemption newlyPurchased catalogued eligibleVehicleType
        atRegistration = true ↔
      newlyPurchased = true ∧ catalogued = true ∧
        eligibleVehicleType = true ∧ atRegistration = true := by
  simp [registrationEmissionExemption, and_assoc]

example : registrationEmissionExemption true true true true = true := by decide
example : registrationEmissionExemption true false true true = false := by decide
example : registrationEmissionExemption true true true false = false := by decide

/- 原文
第三十九条　违反本办法规定，使用排放不合格的非道路移动机械或者在用非道路移动机械未按照规定加装、更换符合要求的排放控制系统或者采取其他有效措施的，由生态环境主管部门按照职责责令改正，处每辆五千元的罚款。
-/

/- 按辆计罚。使用排放不合格机械或在用机械违反规定的控制措施要求，每辆罚款五千元，同辆机械按是否符合任一情形计入 -/
def nonroadMachineFine (usedWithNoncompliantEmissions lacksRequiredControl : Bool) : Nat :=
  if usedWithNoncompliantEmissions || lacksRequiredControl then 5000 else 0

theorem oneMachineFineForEitherGround (usedWithNoncompliantEmissions
    lacksRequiredControl : Bool) :
    nonroadMachineFine usedWithNoncompliantEmissions lacksRequiredControl = 5000 ↔
      usedWithNoncompliantEmissions = true ∨ lacksRequiredControl = true := by
  cases usedWithNoncompliantEmissions <;> cases lacksRequiredControl <;> decide

example : nonroadMachineFine true false = 5000 := by decide
example : nonroadMachineFine false true = 5000 := by decide
example : nonroadMachineFine false false = 0 := by decide

end LocalLaw.«山西省».«太原市».«太原市机动车和非道路移动机械排气污染防治办法»
