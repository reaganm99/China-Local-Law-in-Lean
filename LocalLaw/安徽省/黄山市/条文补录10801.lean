import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第三条（节选）　本条例所称古建筑是指本市境内建于1949年以前具有历史、艺术、科学价值，能够反映历史风貌和地方特色，并列入保护名录的各类建筑物。
同版术语与属类核对
-/
def check_3fbcb742542d_3 : Rule :=
  ⟨"3fbcb742542d_3", "古建筑", none, "本市境内建于1949年以前具有历史、艺术、科学价值，能够反映历史风貌和地方特色，并列入保护名录", "各类建筑物"⟩
theorem rule_3fbcb742542d_3 (e : Evidence) :
    review check_3fbcb742542d_3 e = .fits ↔ e.key = check_3fbcb742542d_3.key ∧ validName check_3fbcb742542d_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3fbcb742542d_3.category = .yes ∧
      e.testFact e.objectId check_3fbcb742542d_3.qualifier = .yes :=
  fits_iff check_3fbcb742542d_3 e
example : tests check_3fbcb742542d_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
