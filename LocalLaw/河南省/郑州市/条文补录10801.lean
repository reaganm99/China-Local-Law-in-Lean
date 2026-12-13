import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第三条（节选）　临时停车场，是指在城市道路外，利用待建土地、存量建设用地、建筑区划内业主共有部分等设置，短期内供机动车停放的场所。
同版术语与属类核对
-/
def check_35b11c7e1a24_3 : Rule :=
  ⟨"35b11c7e1a24_3", "临时停车场", none, "在城市道路外，利用待建土地、存量建设用地、建筑区划内业主共有部分等设置，短期内供机动车停放", "场所"⟩
theorem rule_35b11c7e1a24_3 (e : Evidence) :
    review check_35b11c7e1a24_3 e = .fits ↔ e.key = check_35b11c7e1a24_3.key ∧ validName check_35b11c7e1a24_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_35b11c7e1a24_3.category = .yes ∧
      e.testFact e.objectId check_35b11c7e1a24_3.qualifier = .yes :=
  fits_iff check_35b11c7e1a24_3 e
example : tests check_35b11c7e1a24_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第七条（节选）　房地产转让是指房屋所有权人通过买卖、交换、赠与或其他合法方式，将房屋所有权及该房屋占用范围内的国有土地使用权转移给他人的行为。
同版术语与属类核对
-/
def check_1f60d6f30c91_7 : Rule :=
  ⟨"1f60d6f30c91_7", "房地产转让", none, "房屋所有权人通过买卖、交换、赠与或其他合法方式，将房屋所有权及该房屋占用范围内的国有土地使用权转移给他人", "行为"⟩
theorem rule_1f60d6f30c91_7 (e : Evidence) :
    review check_1f60d6f30c91_7 e = .fits ↔ e.key = check_1f60d6f30c91_7.key ∧ validName check_1f60d6f30c91_7 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_1f60d6f30c91_7.category = .yes ∧
      e.testFact e.objectId check_1f60d6f30c91_7.qualifier = .yes :=
  fits_iff check_1f60d6f30c91_7 e
example : tests check_1f60d6f30c91_7 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
