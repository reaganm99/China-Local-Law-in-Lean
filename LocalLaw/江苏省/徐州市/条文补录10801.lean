import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第三条（节选）　本条例所称城市地下空间，是指城市规划区内地表以下的空间。
同版术语与属类核对
-/
def check_54790fd5b64a_3 : Rule :=
  ⟨"54790fd5b64a_3", "城市地下空间", none, "城市规划区内地表以下", "空间"⟩
theorem rule_54790fd5b64a_3 (e : Evidence) :
    review check_54790fd5b64a_3 e = .fits ↔ e.key = check_54790fd5b64a_3.key ∧ validName check_54790fd5b64a_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_54790fd5b64a_3.category = .yes ∧
      e.testFact e.objectId check_54790fd5b64a_3.qualifier = .yes :=
  fits_iff check_54790fd5b64a_3 e
example : tests check_54790fd5b64a_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
