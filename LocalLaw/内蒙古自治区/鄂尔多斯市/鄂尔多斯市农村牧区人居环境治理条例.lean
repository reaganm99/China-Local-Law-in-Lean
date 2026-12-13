import Std

/- 《鄂尔多斯市农村牧区人居环境治理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市农村牧区人居环境治理条例»

/- 原文
第十四条　农村牧区人居环境治理基础设施的所有权人应当维护人居环境治理基础设施。所有权人可以自行管理或者委托有管理能力的其他机构和自然人管理。
-/

/- 农村牧区人居环境治理基础设施所有权人的管理方式。可以自行管理，也可以委托具备管理能力的机构或自然人。 -/
inductive ManagementMode where
  | selfManaged
  | entrusted (hasCapacity : Bool)

def managementAllowed : ManagementMode → Bool
  | .selfManaged => true
  | .entrusted hasCapacity => hasCapacity

theorem entrustedManagementRequiresCapacity (capacity : Bool) :
    managementAllowed (.entrusted capacity) = true ↔ capacity = true := Iff.rfl

example : managementAllowed .selfManaged = true := rfl
example : managementAllowed (.entrusted true) = true := rfl
example : managementAllowed (.entrusted false) = false := rfl

/- 原文
第二十五条　任何组织和个人不得有影响垃圾治理的下列行为：
（一）在非指定地点堆放、弃置、倾倒垃圾；
（二）城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村牧区转移、倾倒、填埋或者跨行政区域倾倒、填埋；
（三）擅自拆除、迁移、改建、停用农村牧区生活垃圾收集、转运、处置设施、场所或者改变其用途；
（四）其他影响垃圾治理的行为。
-/

/- 第一项所列垃圾行为和第三项所列农村牧区生活垃圾设施行为。在非指定地点堆放、弃置或者倾倒垃圾，或者擅自实施第三项所列设施变动，均属于禁止行为。 -/
def listedWasteActionProhibited
    (wastePlacement designatedSite listedFacilityChange authorized : Bool) : Bool :=
  (wastePlacement && !designatedSite) || (listedFacilityChange && !authorized)

theorem listedWasteProhibition (a b c d : Bool) :
    listedWasteActionProhibited a b c d = true ↔
      (a = true ∧ b = false) ∨ (c = true ∧ d = false) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

example : listedWasteActionProhibited true false false true = true := rfl
example : listedWasteActionProhibited false true true false = true := rfl
example : listedWasteActionProhibited true true true true = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市农村牧区人居环境治理条例»


/- 《鄂尔多斯市农村牧区人居环境治理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市农村牧区人居环境治理条例».Extra22

/- 原文
第二十二条　建筑垃圾、医疗卫生垃圾、危险废弃物及放射性污染物等应当按照国家规定的标准分类处置，不得混入生活垃圾收集站、收集容器和垃圾消纳处置场。
-/

/- 禁止混入范围。特定废物应分类处置，不得混入生活垃圾收集站、容器和消纳处置场。 -/
def prohibitedWasteMixing22 (specialWaste householdStation householdContainer householdDisposalSite : Bool) : Bool := specialWaste && (householdStation || householdContainer || householdDisposalSite)
theorem prohibitedWasteMixing22Positive : prohibitedWasteMixing22 true false true false = true := rfl
example : prohibitedWasteMixing22 true false true false = true := rfl
example : prohibitedWasteMixing22 false true false true = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市农村牧区人居环境治理条例».Extra22
