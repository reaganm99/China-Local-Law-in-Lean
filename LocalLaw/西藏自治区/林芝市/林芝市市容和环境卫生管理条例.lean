import Std

/- 《林芝市市容和环境卫生管理条例》
林芝市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市市容和环境卫生管理条例»

/- 原文
第二十六条　机动车辆、非机动车辆停放应当遵守“规范停车、不越线、不越界”的原则，不得占用或者堵塞盲行道、消防通道、疏散通道等专用通道，不得在人行道、公交站点、广场、步行街、城市绿地及其他公共场所乱停乱放、越线停车，不得有碍市容市貌和环境卫生整洁。
-/

/- 机动车、非机动车停车限制。禁止占用或者堵塞专用通道，禁止在公共场所乱停或越线停车。 -/
def parkingViolationCondition (blocksReservedRoute : Bool) (publicPlace : Bool) (disorderlyOrOverLine : Bool) : Bool :=
  blocksReservedRoute || (publicPlace && disorderlyOrOverLine)

theorem parkingViolation_iff (blocksReservedRoute : Bool) (publicPlace : Bool) (disorderlyOrOverLine : Bool) :
    parkingViolationCondition blocksReservedRoute publicPlace disorderlyOrOverLine = true ↔ blocksReservedRoute = true ∨ (publicPlace = true ∧ disorderlyOrOverLine = true) := by
  simp [parkingViolationCondition, Bool.and_eq_true, Bool.or_eq_true]

example : parkingViolationCondition false true true = true := by decide
example : parkingViolationCondition false false true = false := by decide

/- 原文
第三十七条　医疗机构、科研单位、屠宰场、生物制品厂、畜牧兽医等单位和私营者产生的危险废物，应当按照国家相关规定处理。
-/

/- 危险废物的管理规范适用。所列单位和私营者产生的危险废物依国家相关规定处理。 -/
def nationalWasteRulesCondition (coveredGenerator : Bool) (hazardousWaste : Bool) : Bool :=
  coveredGenerator && hazardousWaste

theorem nationalWasteRules_iff (coveredGenerator : Bool) (hazardousWaste : Bool) :
    nationalWasteRulesCondition coveredGenerator hazardousWaste = true ↔ coveredGenerator = true ∧ hazardousWaste = true := by
  simp [nationalWasteRulesCondition, Bool.and_eq_true]

example : nationalWasteRulesCondition true true = true := by decide
example : nationalWasteRulesCondition true false = false := by decide

/- 原文
第五十条　违反本条例第二十八条规定的，予以警告，责令改正，拒不改正的，予以没收，并按照家畜每头二百元、家禽每只一百元的标准处以罚款。
-/

/- 拒不改正后的罚款计量。违反第二十八条的先警告并责令改正，拒不改正的没收并按家畜每头二百元、家禽每只一百元罚款。 -/
def fine (violated refused : Bool) (livestock poultry : Nat) : Nat :=
  if violated && refused then 200 * livestock + 100 * poultry else 0

theorem fineOnRefusal (livestock poultry : Nat) :
    fine true true livestock poultry = 200 * livestock + 100 * poultry := by
  rfl

example : fine true true 2 3 = 700 := by decide
example : fine true false 2 3 = 0 := by decide

/- 原文
第五十六条　本条例规定的代为履行费用及造成的损失由违法行为人承担；违法行为人拒不履行给付义务的，依法追偿。
-/

/- 代为履行费用和损失的追偿。代为履行费用及造成的损失由违法行为人承担，拒不履行给付义务的依法追偿。 -/
def recoverSubstitutePerformanceCondition (violator : Bool) (coveredPayment : Bool) (refused : Bool) : Bool :=
  violator && coveredPayment && refused

theorem recoverSubstitutePerformance_iff (violator : Bool) (coveredPayment : Bool) (refused : Bool) :
    recoverSubstitutePerformanceCondition violator coveredPayment refused = true ↔ (violator = true ∧ coveredPayment = true) ∧ refused = true := by
  simp [recoverSubstitutePerformanceCondition, Bool.and_eq_true]

example : recoverSubstitutePerformanceCondition true true true = true := by decide
example : recoverSubstitutePerformanceCondition true true false = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市市容和环境卫生管理条例»
