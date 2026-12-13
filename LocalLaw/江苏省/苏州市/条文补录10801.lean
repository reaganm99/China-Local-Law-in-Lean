import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四十七条（节选）　本条例所称历史文化街区，是指历史城区内保存文物特别丰富、古建筑和传统民居集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的街区。
同版术语与属类核对
-/
def check_f0485f73fb01_47 : Rule :=
  ⟨"f0485f73fb01_47", "历史文化街区", none, "历史城区内保存文物特别丰富、古建筑和传统民居集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "街区"⟩
theorem rule_f0485f73fb01_47 (e : Evidence) :
    review check_f0485f73fb01_47 e = .fits ↔ e.key = check_f0485f73fb01_47.key ∧ validName check_f0485f73fb01_47 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f0485f73fb01_47.category = .yes ∧
      e.testFact e.objectId check_f0485f73fb01_47.qualifier = .yes :=
  fits_iff check_f0485f73fb01_47 e
example : tests check_f0485f73fb01_47 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第八十四条（节选）　本条例所称住宅区物业管理，是指住宅物业管理区域内的业主通过选聘物业服务人或者业主自行对物业管理区域内的建筑物及其附属设施设备进行维修、养护、管理，维护环境卫生和相关秩序的活动。
同版术语与属类核对
-/
def check_fe2ad679a073_84 : Rule :=
  ⟨"fe2ad679a073_84", "住宅区物业管理", none, "住宅物业管理区域内的业主通过选聘物业服务人或者业主自行对物业管理区域内的建筑物及其附属设施设备进行维修、养护、管理，维护环境卫生和相关秩序", "活动"⟩
theorem rule_fe2ad679a073_84 (e : Evidence) :
    review check_fe2ad679a073_84 e = .fits ↔ e.key = check_fe2ad679a073_84.key ∧ validName check_fe2ad679a073_84 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_fe2ad679a073_84.category = .yes ∧
      e.testFact e.objectId check_fe2ad679a073_84.qualifier = .yes :=
  fits_iff check_fe2ad679a073_84 e
example : tests check_fe2ad679a073_84 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
