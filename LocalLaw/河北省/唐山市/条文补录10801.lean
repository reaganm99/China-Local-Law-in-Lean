import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第三条（节选）　本条例所称全民健身活动是指以增进全体公民身心健康为目的的各种群众性体育健身活动。
同版术语与属类核对
-/
def check_3a09da08384f_3 : Rule :=
  ⟨"3a09da08384f_3", "全民健身活动", none, "以增进全体公民身心健康为目的", "各种群众性体育健身活动"⟩
theorem rule_3a09da08384f_3 (e : Evidence) :
    review check_3a09da08384f_3 e = .fits ↔ e.key = check_3a09da08384f_3.key ∧ validName check_3a09da08384f_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3a09da08384f_3.category = .yes ∧
      e.testFact e.objectId check_3a09da08384f_3.qualifier = .yes :=
  fits_iff check_3a09da08384f_3 e
example : tests check_3a09da08384f_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
