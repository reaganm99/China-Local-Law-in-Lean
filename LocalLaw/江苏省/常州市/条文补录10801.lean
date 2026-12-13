import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十四条（节选）　传统风貌建筑是指具有一定建成历史，能够反映历史风貌和地方特色的建筑物。
同版术语与属类核对
-/
def check_b939f66f4944_24 : Rule :=
  ⟨"b939f66f4944_24", "传统风貌建筑", none, "具有一定建成历史，能够反映历史风貌和地方特色", "建筑物"⟩
theorem rule_b939f66f4944_24 (e : Evidence) :
    review check_b939f66f4944_24 e = .fits ↔ e.key = check_b939f66f4944_24.key ∧ validName check_b939f66f4944_24 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_b939f66f4944_24.category = .yes ∧
      e.testFact e.objectId check_b939f66f4944_24.qualifier = .yes :=
  fits_iff check_b939f66f4944_24 e
example : tests check_b939f66f4944_24 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
