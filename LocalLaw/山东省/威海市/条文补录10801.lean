import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第三条（节选）　本条例所称城市风貌保护，是指对影响城市风貌特色的自然要素、人文要素和空间控制要素进行综合性的管理与控制，达到保护城市的空间格局、历史风貌、地域特征和文化特色等目的的行为。
同版术语与属类核对
-/
def check_aa6d0d64f364_3 : Rule :=
  ⟨"aa6d0d64f364_3", "城市风貌保护", none, "对影响城市风貌特色的自然要素、人文要素和空间控制要素进行综合性的管理与控制，达到保护城市的空间格局、历史风貌、地域特征和文化特色等目的", "行为"⟩
theorem rule_aa6d0d64f364_3 (e : Evidence) :
    review check_aa6d0d64f364_3 e = .fits ↔ e.key = check_aa6d0d64f364_3.key ∧ validName check_aa6d0d64f364_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_aa6d0d64f364_3.category = .yes ∧
      e.testFact e.objectId check_aa6d0d64f364_3.qualifier = .yes :=
  fits_iff check_aa6d0d64f364_3 e
example : tests check_aa6d0d64f364_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
