import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第二十五条（节选）　经人工驯养繁殖的国家和省重点保护野生动物的子二代（第三代）或其产品，需要出售的，必须凭驯养繁殖许可证向具有经营利用野生动物或其产品资格的单位交售。
重点保护野生动物的交售凭证和对象
-/
-- 重点保护野生动物的交售凭证和对象。限原文指定子二代动物或产品需出售时，核对持证与受让单位资格。
def saleRequirement_5354f9d80627_25 (coveredThirdGenerationAnimalOrProduct saleNeeded licenseHeld eligibleBuyer : Bool)  : Bool :=
  coveredThirdGenerationAnimalOrProduct && saleNeeded && licenseHeld && eligibleBuyer
theorem rule_5354f9d80627_25 : saleRequirement_5354f9d80627_25 true true true true = true ∧ saleRequirement_5354f9d80627_25 true true false true = false := by decide
example : saleRequirement_5354f9d80627_25 true true true true = true := by decide
example : saleRequirement_5354f9d80627_25 true true false true = false := by decide
example : saleRequirement_5354f9d80627_25 true true true false = false := by decide
example : saleRequirement_5354f9d80627_25 false true true true = false := by decide

end LocalLaw.Supplement
