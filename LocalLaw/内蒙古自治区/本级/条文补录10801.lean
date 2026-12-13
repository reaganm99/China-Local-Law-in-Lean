import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第二条（节选）　本条例所称公共图书馆，是指向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育的公共文化设施。
同版术语与属类核对
-/
def check_f58708f0fc6f_2 : Rule :=
  ⟨"f58708f0fc6f_2", "公共图书馆", none, "向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育", "公共文化设施"⟩
theorem rule_f58708f0fc6f_2 (e : Evidence) :
    review check_f58708f0fc6f_2 e = .fits ↔ e.key = check_f58708f0fc6f_2.key ∧ validName check_f58708f0fc6f_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f58708f0fc6f_2.category = .yes ∧
      e.testFact e.objectId check_f58708f0fc6f_2.qualifier = .yes :=
  fits_iff check_f58708f0fc6f_2 e
example : tests check_f58708f0fc6f_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第四条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_a6b2de6fe3bb_4 : Rule :=
  ⟨"a6b2de6fe3bb_4", "归侨", none, "回国定居", "华侨"⟩
theorem rule_a6b2de6fe3bb_4 (e : Evidence) :
    review check_a6b2de6fe3bb_4 e = .fits ↔ e.key = check_a6b2de6fe3bb_4.key ∧ validName check_a6b2de6fe3bb_4 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a6b2de6fe3bb_4.category = .yes ∧
      e.testFact e.objectId check_a6b2de6fe3bb_4.qualifier = .yes :=
  fits_iff check_a6b2de6fe3bb_4 e
example : tests check_a6b2de6fe3bb_4 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
