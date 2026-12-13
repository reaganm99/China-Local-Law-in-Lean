import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二条（节选）　本条例所称成都市都江堰灌区（以下简称灌区），是指省人民政府、国务院水行政主管部门批准的都江堰灌区总体规划覆盖的成都市行政区域。
同版术语及简称与属类核对
-/
def check_54ccddac04ca_2 : Rule :=
  ⟨"54ccddac04ca_2", "成都市都江堰灌区", some "灌区", "省人民政府、国务院水行政主管部门批准的都江堰灌区总体规划覆盖", "成都市行政区域"⟩
theorem rule_54ccddac04ca_2 (e : Evidence) :
    review check_54ccddac04ca_2 e = .fits ↔ e.key = check_54ccddac04ca_2.key ∧ validName check_54ccddac04ca_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_54ccddac04ca_2.category = .yes ∧
      e.testFact e.objectId check_54ccddac04ca_2.qualifier = .yes :=
  fits_iff check_54ccddac04ca_2 e
example : tests check_54ccddac04ca_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
