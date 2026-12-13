import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第三条（节选）　查海遗址是指位于阜新蒙古族自治县沙拉镇查海村，经国务院公布为第四批全国重点文物保护单位的新石器时代遗址。
同版术语与属类核对
-/
def check_f1358fea9ff0_3 : Rule :=
  ⟨"f1358fea9ff0_3", "查海遗址", none, "位于阜新蒙古族自治县沙拉镇查海村，经国务院公布为第四批全国重点文物保护单位", "新石器时代遗址"⟩
theorem rule_f1358fea9ff0_3 (e : Evidence) :
    review check_f1358fea9ff0_3 e = .fits ↔ e.key = check_f1358fea9ff0_3.key ∧ validName check_f1358fea9ff0_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f1358fea9ff0_3.category = .yes ∧
      e.testFact e.objectId check_f1358fea9ff0_3.qualifier = .yes :=
  fits_iff check_f1358fea9ff0_3 e
example : tests check_f1358fea9ff0_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
