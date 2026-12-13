import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十三条（节选）　本条例所称法定机构，是指依法设立，履行获得授权或者委托的行政管理权限和公共服务职能，具有独立法人地位的机构。
同版术语与属类核对
-/
def check_c0adb6b0108b_13 : Rule :=
  ⟨"c0adb6b0108b_13", "法定机构", none, "依法设立，履行获得授权或者委托的行政管理权限和公共服务职能，具有独立法人地位", "机构"⟩
theorem rule_c0adb6b0108b_13 (e : Evidence) :
    review check_c0adb6b0108b_13 e = .fits ↔ e.key = check_c0adb6b0108b_13.key ∧ validName check_c0adb6b0108b_13 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c0adb6b0108b_13.category = .yes ∧
      e.testFact e.objectId check_c0adb6b0108b_13.qualifier = .yes :=
  fits_iff check_c0adb6b0108b_13 e
example : tests check_c0adb6b0108b_13 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十六条（节选）　边境管理区，是指国家公布的对边境地区划定一定范围并实行特殊管理的区域。
同版术语与属类核对
-/
def check_a3235f4120e7_36 : Rule :=
  ⟨"a3235f4120e7_36", "边境管理区", none, "国家公布的对边境地区划定一定范围并实行特殊管理", "区域"⟩
theorem rule_a3235f4120e7_36 (e : Evidence) :
    review check_a3235f4120e7_36 e = .fits ↔ e.key = check_a3235f4120e7_36.key ∧ validName check_a3235f4120e7_36 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a3235f4120e7_36.category = .yes ∧
      e.testFact e.objectId check_a3235f4120e7_36.qualifier = .yes :=
  fits_iff check_a3235f4120e7_36 e
example : tests check_a3235f4120e7_36 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
