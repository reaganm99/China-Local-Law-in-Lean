import Std

/- 《阳泉市物业管理条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2024-04-09，施行日 2024-04-09
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市物业管理条例»

/- 原文
第十三条　业主大会由物业管理区域内的全体业主组成，代表和维护全体业主在物业管理中的合法权益。
一个物业管理区域成立一个业主大会。
只有一个业主的，由其履行业主大会、业主委员会职责。
业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
-/

/- 少数业主共同履职。已有多名业主且人数较少时，只有全体一致同意不成立业主大会，方适用共同履职例外 -/
def jointOwnerDuties (owners : Nat) (few unanimous : Bool) : Bool :=
  decide (1 < owners) && few && unanimous

theorem dissentPrecludesJointDuties (owners : Nat) (few : Bool) :
    jointOwnerDuties owners few false = false := by
  simp [jointOwnerDuties]

example : jointOwnerDuties 3 true true = true := by decide
example : jointOwnerDuties 3 false true = false := by decide
example : jointOwnerDuties 1 true true = false := by decide

/- 原文
第五十一条　物业保修期届满后，共有部分、共用设施设备的日常维修在物业费中列支。
物业保修期届满后，共有部分、共用设施设备的大修、中修、更新和改造费用，已经设立专项维修资金的，按照有关规定申请使用在专项维修资金中列支；无专项维修资金的，由共有该物业的业主按照各自拥有的房屋建筑面积比例共同承担。
人为造成物业共有部分、共用设施设备的损坏的，维修费用由责任人承担。
-/

/- 保修期届满后共有物业大修、中修、更新和改造。在条文第二款所列项目中，无专项维修资金时，共有业主按所拥有的房屋建筑面积比例分担 -/
def ownerCostShare (ownerArea totalArea cost payment : Nat) : Prop :=
  0 < totalArea ∧ payment * totalArea = ownerArea * cost

theorem doubleAreaDoubleShare (area total cost first second : Nat)
    (hfirst : ownerCostShare (2 * area) total cost first)
    (hsecond : ownerCostShare area total cost second) : first = 2 * second := by
  apply Nat.eq_of_mul_eq_mul_right hfirst.1
  calc
    first * total = (2 * area) * cost := hfirst.2
    _ = 2 * (area * cost) := Nat.mul_assoc 2 area cost
    _ = (2 * second) * total := by rw [← hsecond.2, Nat.mul_assoc]

example : ownerCostShare 80 200 500 200 := by unfold ownerCostShare; decide
example : ¬ ownerCostShare 80 200 500 250 := by unfold ownerCostShare; decide

end LocalLaw.«山西省».«阳泉市».«阳泉市物业管理条例»


/- 《阳泉市物业管理条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2024-04-09，施行日 2024-04-09
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市物业管理条例».Extra8

/- 原文
第八条　抢险救灾、疫情防控等公共突发事件应对期间，街道办事处、乡（镇）人民政府指导物业服务人依法实施应急处置措施和其他管理措施。
-/

/- 突发事件应对期间的行政指导。抢险救灾应对期间，街道办事处或乡镇政府指导物业服务人依法实施处置及管理措施。 -/
inductive GuidanceBody where
  | subdistrict | township | other
def shouldGuideDuringDisasterResponse (body : GuidanceBody) (responseUnderway : Bool) : Bool :=
  responseUnderway && (match body with | .other => false | _ => true)
theorem disasterResponseGuidance :
    shouldGuideDuringDisasterResponse .subdistrict true = true ∧
    shouldGuideDuringDisasterResponse .township true = true := ⟨rfl, rfl⟩
example : shouldGuideDuringDisasterResponse .township true = true := rfl
example : shouldGuideDuringDisasterResponse .subdistrict false = false := rfl

/- 原文
第十一条　房屋的所有权人为业主。
物业的承租人或者实际使用物业的其他人为物业使用人。
-/

/- 业主和物业使用人。房屋所有权人属于业主，承租人或其他实际使用物业的人属于物业使用人。 -/
def propertyRoles (ownsHouse tenant otherActualUser : Bool) : Bool × Bool :=
  (ownsHouse, tenant || otherActualUser)
theorem tenantIsPropertyUser (ownsHouse otherActualUser : Bool) :
    (propertyRoles ownsHouse true otherActualUser).2 = true := rfl
example : propertyRoles false true false = (false, true) := rfl
example : propertyRoles false false false ≠ (true, true) := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市物业管理条例».Extra8
