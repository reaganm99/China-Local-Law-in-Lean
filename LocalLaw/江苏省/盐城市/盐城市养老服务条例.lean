import Std

/- 《盐城市养老服务条例》
盐城市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市养老服务条例»

/- 原文
第十九条　未达到规划要求和建设标准或者拒不移交养老服务设施的，由自然资源和规划、住房和城乡建设、民政等部门按照职责责令限期整改，未按照要求整改的，建设单位不得组织竣工验收。
-/

/- 养老服务设施整改与竣工验收。设施不符合规划或建设标准或拒不移交的，按职责责令限期整改。被责令整改后未按要求整改的，建设单位不得组织竣工验收。 -/
def rectificationTrigger (planningOk standardsOk refusedTransfer : Bool) : Prop :=
  planningOk = false ∨ standardsOk = false ∨ refusedTransfer = true

def acceptanceBar (ordered corrected : Bool) : Prop :=
  ordered = true ∧ corrected = false

theorem refusedTransferTriggersRectification (planningOk standardsOk : Bool) :
    rectificationTrigger planningOk standardsOk true := Or.inr (Or.inr rfl)

example : rectificationTrigger true false false := Or.inr (Or.inl rfl)
example : ¬ rectificationTrigger true true false := by
  unfold rectificationTrigger
  decide
example : acceptanceBar true false := ⟨rfl, rfl⟩
example : ¬ acceptanceBar true true := by
  intro h
  cases h.2

/- 原文
第六十五条　市、县（市、区）人民政府应当为本市户籍老年人提供意外伤害保险，向本市户籍八十周岁以上老年人发放尊老金。
支持养老机构投保养老机构综合责任保险，提升运营风险保障水平，政府予以适当补贴。
-/

/- 本市户籍老年人的意外险和尊老金。本市户籍老年人享有政府提供的意外伤害保险，其中年满八十周岁的发放尊老金。 -/
def accidentInsurance (localRegistration elderly : Bool) : Prop :=
  localRegistration = true ∧ elderly = true

def seniorAllowance (localRegistration : Bool) (age : Nat) : Prop :=
  localRegistration = true ∧ 80 ≤ age

theorem localElderAtEightyQualifies : seniorAllowance true 80 :=
  ⟨rfl, Nat.le_refl 80⟩

example : seniorAllowance true 81 := by
  unfold seniorAllowance
  decide
example : ¬ seniorAllowance true 79 := by
  unfold seniorAllowance
  decide
example : ¬ seniorAllowance false 90 := by
  unfold seniorAllowance
  decide

end LocalLaw.«江苏省».«盐城市».«盐城市养老服务条例»


/- 《盐城市养老服务条例》
盐城市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市养老服务条例».Extra60

/- 原文
第六十条　推动人工智能、物联网、云计算、大数据等信息技术在养老服务领域的应用，重点扶持安全防护、照料护理、健康促进、精神慰藉等领域的智能产品、服务及支持平台，提升老年人生活品质。
-/

/- 智慧养老重点扶持范围。养老领域重点扶持安全防护、照料护理、健康促进、精神慰藉等智慧产品服务平台 -/
def smartElderCareSupport (digitalElderCare safetyProtection careServices healthPromotion emotionalSupport smartProduct service supportingPlatform : Bool) : Bool :=
  digitalElderCare && (safetyProtection || careServices || healthPromotion || emotionalSupport) && (smartProduct || service || supportingPlatform)

theorem smartElderCareSupportBoundary :
    smartElderCareSupport true true true true true true true true = true ∧ smartElderCareSupport false true true true true true true true = false := by decide

example : smartElderCareSupport true true true true true true true true = true := by decide
example : smartElderCareSupport false true true true true true true true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市养老服务条例».Extra60
