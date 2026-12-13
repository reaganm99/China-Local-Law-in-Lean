import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《沈阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f8f13abd
原文节选
第十四条（节选）　本市历史城区是指至建国初期形成的城区。
同版术语与属类核对
-/
def check_cdd50cb917f6_14 : Rule :=
  ⟨"cdd50cb917f6_14", "本市历史城区", none, "至建国初期形成", "城区"⟩
theorem rule_cdd50cb917f6_14 (e : Evidence) :
    review check_cdd50cb917f6_14 e = .fits ↔ e.key = check_cdd50cb917f6_14.key ∧ validName check_cdd50cb917f6_14 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_cdd50cb917f6_14.category = .yes ∧
      e.testFact e.objectId check_cdd50cb917f6_14.qualifier = .yes :=
  fits_iff check_cdd50cb917f6_14 e
example : tests check_cdd50cb917f6_14 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二条（节选）　本条例所称的公共体育设施管理单位，是指负责公共体育设施的维护和管理，为公众开展体育活动提供服务的相关单位。
同版术语与属类核对
-/
def check_e2642e249346_2 : Rule :=
  ⟨"e2642e249346_2", "公共体育设施管理单位", none, "负责公共体育设施的维护和管理，为公众开展体育活动提供服务", "相关单位"⟩
theorem rule_e2642e249346_2 (e : Evidence) :
    review check_e2642e249346_2 e = .fits ↔ e.key = check_e2642e249346_2.key ∧ validName check_e2642e249346_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e2642e249346_2.category = .yes ∧
      e.testFact e.objectId check_e2642e249346_2.qualifier = .yes :=
  fits_iff check_e2642e249346_2 e
example : tests check_e2642e249346_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第三条（节选）　本条例所称的城市地下空间，是指本市城市规划区内地表以下的空间。
同版术语与属类核对
-/
def check_bb6f50f8b131_3 : Rule :=
  ⟨"bb6f50f8b131_3", "城市地下空间", none, "本市城市规划区内地表以下", "空间"⟩
theorem rule_bb6f50f8b131_3 (e : Evidence) :
    review check_bb6f50f8b131_3 e = .fits ↔ e.key = check_bb6f50f8b131_3.key ∧ validName check_bb6f50f8b131_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_bb6f50f8b131_3.category = .yes ∧
      e.testFact e.objectId check_bb6f50f8b131_3.qualifier = .yes :=
  fits_iff check_bb6f50f8b131_3 e
example : tests check_bb6f50f8b131_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第三条（节选）　公共停车场是指根据规划独立建设或者与公共建筑配套建设，向社会开放的机动车停放场所。
同版术语与属类核对
-/
def check_2429ea763ce3_3 : Rule :=
  ⟨"2429ea763ce3_3", "公共停车场", none, "根据规划独立建设或者与公共建筑配套建设，向社会开放", "机动车停放场所"⟩
theorem rule_2429ea763ce3_3 (e : Evidence) :
    review check_2429ea763ce3_3 e = .fits ↔ e.key = check_2429ea763ce3_3.key ∧ validName check_2429ea763ce3_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2429ea763ce3_3.category = .yes ∧
      e.testFact e.objectId check_2429ea763ce3_3.qualifier = .yes :=
  fits_iff check_2429ea763ce3_3 e
example : tests check_2429ea763ce3_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
同版术语与属类核对
-/
def check_a94f6905ce35_3 : Rule :=
  ⟨"a94f6905ce35_3", "海绵城市", none, "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式"⟩
theorem rule_a94f6905ce35_3 (e : Evidence) :
    review check_a94f6905ce35_3 e = .fits ↔ e.key = check_a94f6905ce35_3.key ∧ validName check_a94f6905ce35_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a94f6905ce35_3.category = .yes ∧
      e.testFact e.objectId check_a94f6905ce35_3.qualifier = .yes :=
  fits_iff check_a94f6905ce35_3 e
example : tests check_a94f6905ce35_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二十五条（节选）　科普场所是指科技馆（宫）、博物馆、天文馆、图书馆、青少年科技活动中心、青少年宫、科普基地等开展科普活动的场所。
同版术语与属类核对
-/
def check_8911e70accc4_25 : Rule :=
  ⟨"8911e70accc4_25", "科普场所", none, "科技馆（宫）、博物馆、天文馆、图书馆、青少年科技活动中心、青少年宫、科普基地等开展科普活动", "场所"⟩
theorem rule_8911e70accc4_25 (e : Evidence) :
    review check_8911e70accc4_25 e = .fits ↔ e.key = check_8911e70accc4_25.key ∧ validName check_8911e70accc4_25 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8911e70accc4_25.category = .yes ∧
      e.testFact e.objectId check_8911e70accc4_25.qualifier = .yes :=
  fits_iff check_8911e70accc4_25 e
example : tests check_8911e70accc4_25 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《沈阳市耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aed60a17
原文节选
第三条（节选）　本条例所称耕地，是指用于农作物种植的土地。
同版术语与属类核对
-/
def check_cc8bf1ee6755_3 : Rule :=
  ⟨"cc8bf1ee6755_3", "耕地", none, "用于农作物种植", "土地"⟩
theorem rule_cc8bf1ee6755_3 (e : Evidence) :
    review check_cc8bf1ee6755_3 e = .fits ↔ e.key = check_cc8bf1ee6755_3.key ∧ validName check_cc8bf1ee6755_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_cc8bf1ee6755_3.category = .yes ∧
      e.testFact e.objectId check_cc8bf1ee6755_3.qualifier = .yes :=
  fits_iff check_cc8bf1ee6755_3 e
example : tests check_cc8bf1ee6755_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
