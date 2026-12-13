import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第二条（节选）　本条例所称机动车，是指以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
同版术语与属类核对
-/
def check_3ba297b75882_2 : Rule :=
  ⟨"3ba297b75882_2", "机动车", none, "以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业", "轮式车辆"⟩
theorem rule_3ba297b75882_2 (e : Evidence) :
    review check_3ba297b75882_2 e = .fits ↔ e.key = check_3ba297b75882_2.key ∧ validName check_3ba297b75882_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3ba297b75882_2.category = .yes ∧
      e.testFact e.objectId check_3ba297b75882_2.qualifier = .yes :=
  fits_iff check_3ba297b75882_2 e
example : tests check_3ba297b75882_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第二条（节选）　本条例所称赣抚平原灌区（以下简称灌区）是指柴埠口、焦石枢纽工程及其以下水利工程的受益区域。
同版术语及简称与属类核对
-/
def check_8b6d3b098901_2 : Rule :=
  ⟨"8b6d3b098901_2", "赣抚平原灌区", some "灌区", "柴埠口、焦石枢纽工程及其以下水利工程", "受益区域"⟩
theorem rule_8b6d3b098901_2 (e : Evidence) :
    review check_8b6d3b098901_2 e = .fits ↔ e.key = check_8b6d3b098901_2.key ∧ validName check_8b6d3b098901_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8b6d3b098901_2.category = .yes ∧
      e.testFact e.objectId check_8b6d3b098901_2.qualifier = .yes :=
  fits_iff check_8b6d3b098901_2 e
example : tests check_8b6d3b098901_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
