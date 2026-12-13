import Std

/- 《衢州市历史文化街区保护条例》
衢州市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市历史文化街区保护条例»

/- 原文
第三十一条　因保持或者恢复传统格局、历史风貌的需要，在历史文化街区内按照原房屋用途申请改建、翻建建筑物，符合历史文化街区保护规划，且不突破原有建筑基底、建筑高度和建筑面积，不减少相邻居住建筑原有日照时间的，由
自然资源和规划部门依法核发建设工程规划许可证或者乡村建设规划许可证。
-/

/- 历史文化街区内改建翻建的特定情形。同时核对传统格局或风貌需要、原用途、保护规划和四项原有尺度 -/
def meetsArticle31 (inDistrict preservationNeed originalUse planCompliant : Bool)
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat) : Bool :=
  inDistrict && preservationNeed && originalUse && planCompliant &&
    decide (newFootprint ≤ oldFootprint) && decide (newHeight ≤ oldHeight) &&
    decide (newArea ≤ oldArea) && decide (oldSunlight ≤ newSunlight)

theorem reducedSunlightPrecludesArticle31
    (inDistrict preservationNeed originalUse planCompliant : Bool)
    (oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight : Nat)
    (reduced : newSunlight < oldSunlight) :
    meetsArticle31 inDistrict preservationNeed originalUse planCompliant
      oldFootprint newFootprint oldHeight newHeight oldArea newArea oldSunlight newSunlight = false := by
  simp [meetsArticle31, Nat.not_le_of_gt reduced]

example : meetsArticle31 true true true true 30 29 8 8 64 60 5 5 = true := by decide
example : meetsArticle31 true true true true 30 29 8 8 64 60 5 4 = false := by decide

/- 原文
第三十二条　在历史文化街区内，违法搭建建筑物、构筑物及其他设施的，依照《浙江省违法建筑处置规定》处理。
现有建筑物、构筑物及户外广告、招牌、泛光照明、空调外机、排烟管道、雨篷等户外设施不符合历史文化街区保护规划要求的，应当逐步实施改造或者拆除措施**，**导致所有权人或者经营者的合法权益损害的，依法予以补偿。
-/

/- 第二款既有建筑物、构筑物和户外设施。不符合保护规划须逐步改造或者拆除，措施造成所有权人或经营者合法权益损害时依法补偿 -/
def requiresCorrection (existingFacility planCompliant : Bool) : Bool :=
  existingFacility && !planCompliant

def triggersCompensation (existingFacility planCompliant harmToOwner harmToOperator : Bool) : Bool :=
  requiresCorrection existingFacility planCompliant && (harmToOwner || harmToOperator)

theorem compensationRequiresQualifyingHarm (existing compliant owner operator : Bool) :
    triggersCompensation existing compliant owner operator = true ↔
      existing = true ∧ compliant = false ∧ (owner = true ∨ operator = true) := by
  simp [triggersCompensation, requiresCorrection, and_assoc]

example : triggersCompensation true false false true = true := by decide
example : triggersCompensation true false false false = false := by decide
example : triggersCompensation true true true false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市历史文化街区保护条例»


/- 《衢州市历史文化街区保护条例》
衢州市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市历史文化街区保护条例».Extra19

/- 原文
第十九条　市**、**县(市、区)人民政府应当定期组织有关部门、市历史文化街区保护专家委员会成员对历史文化街区的保护情况进行检查与评估，检查与评估情况应当向本级人民代表大会常务委员会报告。
-/

/- 历史文化街区保护检查评估及报告。市及县级人民政府定期组织有关部门和保护专家委员会成员开展检查、评估，并向本级人大常委会报告。 -/
def protectionReviewComplies
    (regular departments experts inspected assessed reportToSameLevel : Bool) : Bool :=
  regular && departments && experts && inspected && assessed && reportToSameLevel

theorem review_requires_report_to_same_level (p d e i a : Bool) :
    protectionReviewComplies p d e i a false = false := by
  simp [protectionReviewComplies]

example : protectionReviewComplies true true true true true true = true := rfl
example : protectionReviewComplies true true true true true false = false := rfl
example : protectionReviewComplies true true false true true true = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市历史文化街区保护条例».Extra19
