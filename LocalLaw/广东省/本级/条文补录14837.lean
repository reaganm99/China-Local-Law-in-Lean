import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第三十八条（节选）　规模化供水工程，是指设计日供水量一千立方米以上或者设计供水人口一万人以上的集中式供水工程。
同版术语与属类核对
-/
def check_941dbcbe1aaf_38 : Rule :=
  ⟨"941dbcbe1aaf_38", "规模化供水工程", none, "设计日供水量一千立方米以上或者设计供水人口一万人以上", "集中式供水工程"⟩
theorem rule_941dbcbe1aaf_38 (e : Evidence) :
    review check_941dbcbe1aaf_38 e = .fits ↔ e.key = check_941dbcbe1aaf_38.key ∧ validName check_941dbcbe1aaf_38 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_941dbcbe1aaf_38.category = .yes ∧
      e.testFact e.objectId check_941dbcbe1aaf_38.qualifier = .yes :=
  fits_iff check_941dbcbe1aaf_38 e
example : tests check_941dbcbe1aaf_38 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第七十条（节选）　本条例所称特种设备的使用，是指利用特种设备从事生产、经营或者为他人提供服务的行为。
同版术语与属类核对
-/
def check_ecbb29321be5_70 : Rule :=
  ⟨"ecbb29321be5_70", "特种设备的使用", none, "利用特种设备从事生产、经营或者为他人提供服务", "行为"⟩
theorem rule_ecbb29321be5_70 (e : Evidence) :
    review check_ecbb29321be5_70 e = .fits ↔ e.key = check_ecbb29321be5_70.key ∧ validName check_ecbb29321be5_70 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_ecbb29321be5_70.category = .yes ∧
      e.testFact e.objectId check_ecbb29321be5_70.qualifier = .yes :=
  fits_iff check_ecbb29321be5_70 e
example : tests check_ecbb29321be5_70 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
