import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第三条（节选）　道路内停车泊位是指在城市道路内设置，供机动车临时停放的区域。
同版术语与属类核对
-/
def check_566527715ce2_3 : Rule :=
  ⟨"566527715ce2_3", "道路内停车泊位", none, "在城市道路内设置，供机动车临时停放", "区域"⟩
theorem rule_566527715ce2_3 (e : Evidence) :
    review check_566527715ce2_3 e = .fits ↔ e.key = check_566527715ce2_3.key ∧ validName check_566527715ce2_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_566527715ce2_3.category = .yes ∧
      e.testFact e.objectId check_566527715ce2_3.qualifier = .yes :=
  fits_iff check_566527715ce2_3 e
example : tests check_566527715ce2_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第二条（节选）　本条例所称海绵城市是指通过加强城市规划建设管理，保护和修复水生态系统，发挥建筑、道路和绿地、水系、管网等对雨水的收集、吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化和水资源循环利用的城市发展方式。
同版术语与属类核对
-/
def check_437c84a13893_2 : Rule :=
  ⟨"437c84a13893_2", "海绵城市", none, "通过加强城市规划建设管理，保护和修复水生态系统，发挥建筑、道路和绿地、水系、管网等对雨水的收集、吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化和水资源循环利用", "城市发展方式"⟩
theorem rule_437c84a13893_2 (e : Evidence) :
    review check_437c84a13893_2 e = .fits ↔ e.key = check_437c84a13893_2.key ∧ validName check_437c84a13893_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_437c84a13893_2.category = .yes ∧
      e.testFact e.objectId check_437c84a13893_2.qualifier = .yes :=
  fits_iff check_437c84a13893_2 e
example : tests check_437c84a13893_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
