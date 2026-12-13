import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第三条（节选）　本条例所称会展业，是指通过举办会展活动，促进贸易、科技、旅游、文化、体育、教育等领域发展的综合性产业。
同版术语与属类核对
-/
def check_56181f5cf451_3 : Rule :=
  ⟨"56181f5cf451_3", "会展业", none, "通过举办会展活动，促进贸易、科技、旅游、文化、体育、教育等领域发展", "综合性产业"⟩
theorem rule_56181f5cf451_3 (e : Evidence) :
    review check_56181f5cf451_3 e = .fits ↔ e.key = check_56181f5cf451_3.key ∧ validName check_56181f5cf451_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_56181f5cf451_3.category = .yes ∧
      e.testFact e.objectId check_56181f5cf451_3.qualifier = .yes :=
  fits_iff check_56181f5cf451_3 e
example : tests check_56181f5cf451_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第三条（节选）　本规定所称住宅物业管理（以下简称物业管理），是指住宅区内的业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，或者通过其他形式，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序的活动。
同版术语及简称与属类核对
-/
def check_8951bc663b8b_3 : Rule :=
  ⟨"8951bc663b8b_3", "住宅物业管理", some "物业管理", "住宅区内的业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，或者通过其他形式，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护相关区域内的环境卫生和秩序", "活动"⟩
theorem rule_8951bc663b8b_3 (e : Evidence) :
    review check_8951bc663b8b_3 e = .fits ↔ e.key = check_8951bc663b8b_3.key ∧ validName check_8951bc663b8b_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8951bc663b8b_3.category = .yes ∧
      e.testFact e.objectId check_8951bc663b8b_3.qualifier = .yes :=
  fits_iff check_8951bc663b8b_3 e
example : tests check_8951bc663b8b_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_ddbce27c6e02_2 : Rule :=
  ⟨"ddbce27c6e02_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_ddbce27c6e02_2 (e : Evidence) :
    review check_ddbce27c6e02_2 e = .fits ↔ e.key = check_ddbce27c6e02_2.key ∧ validName check_ddbce27c6e02_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_ddbce27c6e02_2.category = .yes ∧
      e.testFact e.objectId check_ddbce27c6e02_2.qualifier = .yes :=
  fits_iff check_ddbce27c6e02_2 e
example : tests check_ddbce27c6e02_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第八条（节选）　公共信用信息是指行政机关、司法机关、公共企业事业单位等公共信用信息提供单位，在履行职责、提供服务过程中产生或者获取的社会信用信息。
同版术语与属类核对
-/
def check_a75a1106ebe2_8 : Rule :=
  ⟨"a75a1106ebe2_8", "公共信用信息", none, "行政机关、司法机关、公共企业事业单位等公共信用信息提供单位，在履行职责、提供服务过程中产生或者获取", "社会信用信息"⟩
theorem rule_a75a1106ebe2_8 (e : Evidence) :
    review check_a75a1106ebe2_8 e = .fits ↔ e.key = check_a75a1106ebe2_8.key ∧ validName check_a75a1106ebe2_8 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a75a1106ebe2_8.category = .yes ∧
      e.testFact e.objectId check_a75a1106ebe2_8.qualifier = .yes :=
  fits_iff check_a75a1106ebe2_8 e
example : tests check_a75a1106ebe2_8 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
