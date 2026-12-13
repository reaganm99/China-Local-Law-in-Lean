import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十九条（节选）　装饰装修，是指使房屋内、外空间达到一定的环境质量要求，使用装饰装修材料，对房屋外表和内部进行修饰处理的活动。
同版术语与属类核对
-/
def check_2b4bde82e44b_49 : Rule :=
  ⟨"2b4bde82e44b_49", "装饰装修", none, "使房屋内、外空间达到一定的环境质量要求，使用装饰装修材料，对房屋外表和内部进行修饰处理", "活动"⟩
theorem rule_2b4bde82e44b_49 (e : Evidence) :
    review check_2b4bde82e44b_49 e = .fits ↔ e.key = check_2b4bde82e44b_49.key ∧ validName check_2b4bde82e44b_49 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2b4bde82e44b_49.category = .yes ∧
      e.testFact e.objectId check_2b4bde82e44b_49.qualifier = .yes :=
  fits_iff check_2b4bde82e44b_49 e
example : tests check_2b4bde82e44b_49 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第四十一条（节选）　土地使用权抵押是指以土地出让、租赁或者转让方式取得土地使用权的土地使用者，作为债务人将土地使用权及地上建筑物、其它附着物抵押给债权人的债务担保行为。
同版术语与属类核对
-/
def check_a7efacf4f037_41 : Rule :=
  ⟨"a7efacf4f037_41", "土地使用权抵押", none, "以土地出让、租赁或者转让方式取得土地使用权的土地使用者，作为债务人将土地使用权及地上建筑物、其它附着物抵押给债权人", "债务担保行为"⟩
theorem rule_a7efacf4f037_41 (e : Evidence) :
    review check_a7efacf4f037_41 e = .fits ↔ e.key = check_a7efacf4f037_41.key ∧ validName check_a7efacf4f037_41 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a7efacf4f037_41.category = .yes ∧
      e.testFact e.objectId check_a7efacf4f037_41.qualifier = .yes :=
  fits_iff check_a7efacf4f037_41 e
example : tests check_a7efacf4f037_41 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
