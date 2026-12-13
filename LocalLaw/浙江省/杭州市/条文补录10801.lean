import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第三条（节选）　本条例所称具身智能机器人，是指具备物理形态，通过融合人工智能技术实现感知、认知、决策和行动一体化自主能力，可与真实环境进行实时交互，并完成多种复杂任务的智能机器人。
同版术语与属类核对
-/
def check_abe2750c26eb_3 : Rule :=
  ⟨"abe2750c26eb_3", "具身智能机器人", none, "具备物理形态，通过融合人工智能技术实现感知、认知、决策和行动一体化自主能力，可与真实环境进行实时交互，并完成多种复杂任务", "智能机器人"⟩
theorem rule_abe2750c26eb_3 (e : Evidence) :
    review check_abe2750c26eb_3 e = .fits ↔ e.key = check_abe2750c26eb_3.key ∧ validName check_abe2750c26eb_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_abe2750c26eb_3.category = .yes ∧
      e.testFact e.objectId check_abe2750c26eb_3.qualifier = .yes :=
  fits_iff check_abe2750c26eb_3 e
example : tests check_abe2750c26eb_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十四条（节选）　城市公共供水工程是指水厂及其取水设施、公共供水管道及其附属设施的工程。
同版术语与属类核对
-/
def check_0d59ff57251f_14 : Rule :=
  ⟨"0d59ff57251f_14", "城市公共供水工程", none, "水厂及其取水设施、公共供水管道及其附属设施", "工程"⟩
theorem rule_0d59ff57251f_14 (e : Evidence) :
    review check_0d59ff57251f_14 e = .fits ↔ e.key = check_0d59ff57251f_14.key ∧ validName check_0d59ff57251f_14 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_0d59ff57251f_14.category = .yes ∧
      e.testFact e.objectId check_0d59ff57251f_14.qualifier = .yes :=
  fits_iff check_0d59ff57251f_14 e
example : tests check_0d59ff57251f_14 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第三条（节选）　本条例所称综合开发实施单位，是指综合开发项目的建设主体。
同版术语与属类核对
-/
def check_19a52761a995_3 : Rule :=
  ⟨"19a52761a995_3", "综合开发实施单位", none, "综合开发项目", "建设主体"⟩
theorem rule_19a52761a995_3 (e : Evidence) :
    review check_19a52761a995_3 e = .fits ↔ e.key = check_19a52761a995_3.key ∧ validName check_19a52761a995_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_19a52761a995_3.category = .yes ∧
      e.testFact e.objectId check_19a52761a995_3.qualifier = .yes :=
  fits_iff check_19a52761a995_3 e
example : tests check_19a52761a995_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三条（节选）　本条例所称市政公用事业特许经营（以下简称特许经营），是指市政府依法通过市场竞争机制选择市政公用事业投资者或者经营者，明确其在一定期限和范围内经营某项市政公用产品或者提供某项服务的制度。
同版术语及简称与属类核对
-/
def check_e7856c8760e3_3 : Rule :=
  ⟨"e7856c8760e3_3", "市政公用事业特许经营", some "特许经营", "市政府依法通过市场竞争机制选择市政公用事业投资者或者经营者，明确其在一定期限和范围内经营某项市政公用产品或者提供某项服务", "制度"⟩
theorem rule_e7856c8760e3_3 (e : Evidence) :
    review check_e7856c8760e3_3 e = .fits ↔ e.key = check_e7856c8760e3_3.key ∧ validName check_e7856c8760e3_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e7856c8760e3_3.category = .yes ∧
      e.testFact e.objectId check_e7856c8760e3_3.qualifier = .yes :=
  fits_iff check_e7856c8760e3_3 e
example : tests check_e7856c8760e3_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第四十四条（节选）　本条例所称电梯使用单位，是指依照法律、法规的规定，实际履行电梯安全管理义务，承担使用安全责任的主体。
同版术语与属类核对
-/
def check_def53be66664_44 : Rule :=
  ⟨"def53be66664_44", "电梯使用单位", none, "依照法律、法规的规定，实际履行电梯安全管理义务，承担使用安全责任", "主体"⟩
theorem rule_def53be66664_44 (e : Evidence) :
    review check_def53be66664_44 e = .fits ↔ e.key = check_def53be66664_44.key ∧ validName check_def53be66664_44 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_def53be66664_44.category = .yes ∧
      e.testFact e.objectId check_def53be66664_44.qualifier = .yes :=
  fits_iff check_def53be66664_44 e
example : tests check_def53be66664_44 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
