import Std

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-09-24，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区见义勇为人员奖励和保护条例»

/- 原文
第十条　见义勇为工作机构应当自收到申请、推荐材料之日起二十个工作日内作出确认或者不予确认见义勇为人员的决定，并书面告知申请人、推荐人。情况复杂的，不能在规定期限内作出确认决定的，可以延长十个工作日，并告知申请人、推荐人。
需要以有关部门的处理、鉴定结论作为确认依据的，所需时间不计入确认期限。
-/

/- 确认决定工作日期限。自收到材料起通常为二十个工作日。情况复杂且不能按期作出决定时，可以延长十个工作日，并应告知相关申请人、推荐人。作为确认依据所需的有关部门处理、鉴定时间不计入。 -/
def decisionDayLimit (complex cannotDecideInTime notified : Bool) : Nat :=
  if complex && cannotDecideInTime && notified then 30 else 20

def decisionWithinLimit (elapsed excluded : Nat)
    (complex cannotDecideInTime notified : Bool) : Bool :=
  decide (elapsed ≤ decisionDayLimit complex cannotDecideInTime notified + excluded)

theorem simpleCaseKeepsTwentyDayLimit (cannotDecideInTime : Bool) :
    decisionDayLimit false cannotDecideInTime true = 20 := by rfl

example : decisionWithinLimit 25 5 false false false = true := by decide
example : decisionWithinLimit 31 0 true true true = false := by decide
example : decisionWithinLimit 30 0 true true true = true := by decide
example : decisionWithinLimit 21 0 true true false = false := by decide

/- 原文
第二十五条　住房和城乡建设部门对符合保障性住房条件的城市见义勇为人员家庭，应当优先纳入住房保障体系，优先配租、配售或者发放住房补贴。对符合农村危房改造条件的见义勇为人员家庭，应当优先予以安排。
-/

/- 住房保障和农村危房改造优先安排。城市见义勇为人员家庭符合保障性住房条件时，享受住房保障优先安排。见义勇为人员家庭符合农村危房改造条件时，享受相应的优先安排。 -/
def priorityForUrbanHousing (recognizedHousehold urban eligible : Bool) : Bool :=
  recognizedHousehold && urban && eligible

def priorityForRuralRenovation (recognizedHousehold eligible : Bool) : Bool :=
  recognizedHousehold && eligible

theorem housingPriorityRequiresRecognizedHousehold (urban housingEligible renovationEligible : Bool) :
    priorityForUrbanHousing false urban housingEligible = false ∧
      priorityForRuralRenovation false renovationEligible = false := by
  exact ⟨rfl, rfl⟩

example : priorityForUrbanHousing true true true = true := by decide
example : priorityForUrbanHousing true false true = false := by decide
example : priorityForRuralRenovation true true = true := by decide
example : priorityForRuralRenovation true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区见义勇为人员奖励和保护条例»
