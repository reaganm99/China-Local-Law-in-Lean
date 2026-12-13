import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十条（节选）　核心保护区，是指北至真武山、南至五马山、西至状元祠和龙溪河、东至锦隆路以东一百五十米的区域。
同版术语与属类核对
-/
def check_7f70057ee054_10 : Rule :=
  ⟨"7f70057ee054_10", "核心保护区", none, "北至真武山、南至五马山、西至状元祠和龙溪河、东至锦隆路以东一百五十米", "区域"⟩
theorem rule_7f70057ee054_10 (e : Evidence) :
    review check_7f70057ee054_10 e = .fits ↔ e.key = check_7f70057ee054_10.key ∧ validName check_7f70057ee054_10 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_7f70057ee054_10.category = .yes ∧
      e.testFact e.objectId check_7f70057ee054_10.qualifier = .yes :=
  fits_iff check_7f70057ee054_10 e
example : tests check_7f70057ee054_10 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
