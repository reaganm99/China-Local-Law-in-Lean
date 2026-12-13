import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三条（节选）　本条例所称建设施工现场（以下简称施工现场），是指各类房屋建筑、市政基础设施工程及其附属设施的建造、拆除、装饰装修和与其配套的线路、管道、设备的安装等施工活动的场地。
同版术语及简称与属类核对
-/
def check_873902405857_3 : Rule :=
  ⟨"873902405857_3", "建设施工现场", some "施工现场", "各类房屋建筑、市政基础设施工程及其附属设施的建造、拆除、装饰装修和与其配套的线路、管道、设备的安装等施工活动", "场地"⟩
theorem rule_873902405857_3 (e : Evidence) :
    review check_873902405857_3 e = .fits ↔ e.key = check_873902405857_3.key ∧ validName check_873902405857_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_873902405857_3.category = .yes ∧
      e.testFact e.objectId check_873902405857_3.qualifier = .yes :=
  fits_iff check_873902405857_3 e
example : tests check_873902405857_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
