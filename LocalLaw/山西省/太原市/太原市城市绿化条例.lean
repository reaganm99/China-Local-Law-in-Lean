import Std

/- 《太原市城市绿化条例》
太原市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-10-10
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市绿化条例»

/- 原文
第十九条　工程建设项目的配套绿化工程应当与主体工程同时规划、同时设计、同时施工、同时验收。
绿化配套工程确因情况特殊不能与主体工程同时竣工的，经市人民政府城市绿化主管部门同意，可以推迟，但不得晚于主体工程竣工后的第一个绿化季节。
-/

/- 配套绿化工程推迟竣工。特殊情况导致不能同时竣工且经市绿化主管部门同意时，可推迟至主体工程竣工后的第一个绿化季节以内 -/
def art19MayDelay (exceptionPreventsConcurrentCompletion cityApproval : Bool)
    (seasonAfterMainCompletion : Nat) : Bool :=
  exceptionPreventsConcurrentCompletion && cityApproval && decide (seasonAfterMainCompletion ≤ 1)

theorem lateCompletionNotPermitted (exceptionPreventsConcurrentCompletion cityApproval : Bool)
    (seasonAfterMainCompletion : Nat) (late : 1 < seasonAfterMainCompletion) :
    art19MayDelay exceptionPreventsConcurrentCompletion cityApproval seasonAfterMainCompletion = false := by
  simp [art19MayDelay, Nat.not_le_of_gt late]

example : art19MayDelay true true 1 = true := by decide
example : art19MayDelay true false 1 = false := by decide
example : art19MayDelay true true 2 = false := by decide

/- 原文
第二十九条　下列区域应当划定城市绿线：
（一）现有的和规划的公园绿地、生产绿地、防护绿地、附属绿地以及其他绿地；
（二）城市规划区内的河流、湖泊、水塘、湿地、山体等城市景观生态控制区域；
（三）城市规划区内的风景名胜区、散生林植被规定的保护范围等；
（四）其他对城市生态和景观产生积极作用的区域。
-/

/- 城市绿线划定。现有或规划绿地、规划区内的特定景观生态控制区域及规定保护范围、其他有积极生态和景观作用区域均须划线 -/
def art29RequiresGreenLine (existingOrPlannedGreenSpace inPlanningArea ecologicalControlArea
    specifiedProtectedArea otherBeneficialArea : Bool) : Bool :=
  existingOrPlannedGreenSpace ||
    (inPlanningArea && (ecologicalControlArea || specifiedProtectedArea)) ||
    otherBeneficialArea

theorem plannedEcologicalControlAreaRequiresGreenLine
    (existingOrPlannedGreenSpace specifiedProtectedArea otherBeneficialArea : Bool) :
    art29RequiresGreenLine existingOrPlannedGreenSpace true true
      specifiedProtectedArea otherBeneficialArea = true := by
  simp [art29RequiresGreenLine]

example : art29RequiresGreenLine false true false true false = true := by decide
example : art29RequiresGreenLine false false true true false = false := by decide
example : art29RequiresGreenLine false false false false true = true := by decide

end LocalLaw.«山西省».«太原市».«太原市城市绿化条例»


/- 《太原市城市绿化条例》
太原市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-10-10
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市绿化条例».Extra7

/- 原文
第七条　政府鼓励和加强绿化科学研究和成果转化，推广先进技术和材料，加强生物多样性保护。
-/

/- 全文。政府支持绿化科研、成果转化、技术材料推广及生物多样性保护。 -/
def greeningSupport7 (government research resultsTransfer newTechnologyMaterials biodiversityProtection : Bool) : Bool := government && (research || resultsTransfer || newTechnologyMaterials || biodiversityProtection)
theorem greeningSupport7Positive : greeningSupport7 true false false false true = true := rfl
example : greeningSupport7 true false false false true = true := rfl
example : greeningSupport7 false false false false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市城市绿化条例».Extra7
