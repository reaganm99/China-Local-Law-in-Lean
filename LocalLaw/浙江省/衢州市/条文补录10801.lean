import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三条（节选）　本条例所称南孔文化，是指南宋初年孔子第四十八世孙、衍圣公孔端友率族人随宋高宗赵构南渡，后孔氏大宗被南宋朝廷赐居衢州，敕建孔氏家庙，在此基础上形成的以衢州为中心、以孔氏南宗家庙为重要载体、以祭孔大典（南孔祭典）为代表性仪式，以孔子思想为代表的儒家文化与地方文化相融合的特色文化。
同版术语与属类核对
-/
def check_a7216d840af1_3 : Rule :=
  ⟨"a7216d840af1_3", "南孔文化", none, "南宋初年孔子第四十八世孙、衍圣公孔端友率族人随宋高宗赵构南渡，后孔氏大宗被南宋朝廷赐居衢州，敕建孔氏家庙，在此基础上形成的以衢州为中心、以孔氏南宗家庙为重要载体、以祭孔大典（南孔祭典）为代表性仪式，以孔子思想为代表的儒家文化与地方文化相融合", "特色文化"⟩
theorem rule_a7216d840af1_3 (e : Evidence) :
    review check_a7216d840af1_3 e = .fits ↔ e.key = check_a7216d840af1_3.key ∧ validName check_a7216d840af1_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a7216d840af1_3.category = .yes ∧
      e.testFact e.objectId check_a7216d840af1_3.qualifier = .yes :=
  fits_iff check_a7216d840af1_3 e
example : tests check_a7216d840af1_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
