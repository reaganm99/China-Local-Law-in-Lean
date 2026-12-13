import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第十一条（节选）　环境卫生管理责任制是指责任人在划定责任区域内负责做好环境卫生工作，并承担相应责任的制度。
同版术语与属类核对
-/
def check_82213b7c4ea9_11 : Rule :=
  ⟨"82213b7c4ea9_11", "环境卫生管理责任制", none, "责任人在划定责任区域内负责做好环境卫生工作，并承担相应责任", "制度"⟩
theorem rule_82213b7c4ea9_11 (e : Evidence) :
    review check_82213b7c4ea9_11 e = .fits ↔ e.key = check_82213b7c4ea9_11.key ∧ validName check_82213b7c4ea9_11 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_82213b7c4ea9_11.category = .yes ∧
      e.testFact e.objectId check_82213b7c4ea9_11.qualifier = .yes :=
  fits_iff check_82213b7c4ea9_11 e
example : tests check_82213b7c4ea9_11 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
