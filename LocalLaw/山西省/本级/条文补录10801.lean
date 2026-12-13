import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第八条（节选）　房地产转让，是指房地产权利人通过买卖、赠与或者其他合法方式将其房地产转移给他人的行为。
同版术语与属类核对
-/
def check_f9c337ff9d6b_8 : Rule :=
  ⟨"f9c337ff9d6b_8", "房地产转让", none, "房地产权利人通过买卖、赠与或者其他合法方式将其房地产转移给他人", "行为"⟩
theorem rule_f9c337ff9d6b_8 (e : Evidence) :
    review check_f9c337ff9d6b_8 e = .fits ↔ e.key = check_f9c337ff9d6b_8.key ∧ validName check_f9c337ff9d6b_8 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f9c337ff9d6b_8.category = .yes ∧
      e.testFact e.objectId check_f9c337ff9d6b_8.qualifier = .yes :=
  fits_iff check_f9c337ff9d6b_8 e
example : tests check_f9c337ff9d6b_8 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第九条（节选）　建设控制区是指由惠济河、柳根街、顺城路、中都街围合的区域。
同版术语与属类核对
-/
def check_5b7b12dccc7e_9 : Rule :=
  ⟨"5b7b12dccc7e_9", "建设控制区", none, "由惠济河、柳根街、顺城路、中都街围合", "区域"⟩
theorem rule_5b7b12dccc7e_9 (e : Evidence) :
    review check_5b7b12dccc7e_9 e = .fits ↔ e.key = check_5b7b12dccc7e_9.key ∧ validName check_5b7b12dccc7e_9 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_5b7b12dccc7e_9.category = .yes ∧
      e.testFact e.objectId check_5b7b12dccc7e_9.qualifier = .yes :=
  fits_iff check_5b7b12dccc7e_9 e
example : tests check_5b7b12dccc7e_9 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
