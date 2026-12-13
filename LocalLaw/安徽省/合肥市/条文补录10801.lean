import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第九条（节选）　责任区是指单位或者个人所有、使用或者管理的建筑物、构筑物或者其他设施、场所及周边一定范围内的区域。
同版术语与属类核对
-/
def check_de04d8fbddfd_9 : Rule :=
  ⟨"de04d8fbddfd_9", "责任区", none, "单位或者个人所有、使用或者管理的建筑物、构筑物或者其他设施、场所及周边一定范围内", "区域"⟩
theorem rule_de04d8fbddfd_9 (e : Evidence) :
    review check_de04d8fbddfd_9 e = .fits ↔ e.key = check_de04d8fbddfd_9.key ∧ validName check_de04d8fbddfd_9 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_de04d8fbddfd_9.category = .yes ∧
      e.testFact e.objectId check_de04d8fbddfd_9.qualifier = .yes :=
  fits_iff check_de04d8fbddfd_9 e
example : tests check_de04d8fbddfd_9 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
