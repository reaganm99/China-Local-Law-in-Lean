import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第三条（节选）　道路停车泊位是指在道路内用交通标志、标线依法设置的供机动车停放的区域。
同版术语与属类核对
-/
def check_526414e6e088_3 : Rule :=
  ⟨"526414e6e088_3", "道路停车泊位", none, "在道路内用交通标志、标线依法设置的供机动车停放", "区域"⟩
theorem rule_526414e6e088_3 (e : Evidence) :
    review check_526414e6e088_3 e = .fits ↔ e.key = check_526414e6e088_3.key ∧ validName check_526414e6e088_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_526414e6e088_3.category = .yes ∧
      e.testFact e.objectId check_526414e6e088_3.qualifier = .yes :=
  fits_iff check_526414e6e088_3 e
example : tests check_526414e6e088_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
