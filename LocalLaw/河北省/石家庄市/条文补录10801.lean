import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第四十一条（节选）　道路红线是指城市规划确定的快速路、主干路、次干路和支路等城市道路用地的边界控制线。
同版术语与属类核对
-/
def check_b966712276a8_41 : Rule :=
  ⟨"b966712276a8_41", "道路红线", none, "城市规划确定的快速路、主干路、次干路和支路等城市道路用地", "边界控制线"⟩
theorem rule_b966712276a8_41 (e : Evidence) :
    review check_b966712276a8_41 e = .fits ↔ e.key = check_b966712276a8_41.key ∧ validName check_b966712276a8_41 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_b966712276a8_41.category = .yes ∧
      e.testFact e.objectId check_b966712276a8_41.qualifier = .yes :=
  fits_iff check_b966712276a8_41 e
example : tests check_b966712276a8_41 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二条（节选）　出租汽车客运是指出租汽车客运经营者按照乘客意愿提供不定线客运服务，并按行驶里程、时间计费的经营活动。
同版术语与属类核对
-/
def check_4f130a964b2d_2 : Rule :=
  ⟨"4f130a964b2d_2", "出租汽车客运", none, "出租汽车客运经营者按照乘客意愿提供不定线客运服务，并按行驶里程、时间计费", "经营活动"⟩
theorem rule_4f130a964b2d_2 (e : Evidence) :
    review check_4f130a964b2d_2 e = .fits ↔ e.key = check_4f130a964b2d_2.key ∧ validName check_4f130a964b2d_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4f130a964b2d_2.category = .yes ∧
      e.testFact e.objectId check_4f130a964b2d_2.qualifier = .yes :=
  fits_iff check_4f130a964b2d_2 e
example : tests check_4f130a964b2d_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第四十八条（节选）　自建排水设施，是指产权单位自行投资建设和管理的排水设施。
同版术语与属类核对
-/
def check_8af34adee6d2_48 : Rule :=
  ⟨"8af34adee6d2_48", "自建排水设施", none, "产权单位自行投资建设和管理", "排水设施"⟩
theorem rule_8af34adee6d2_48 (e : Evidence) :
    review check_8af34adee6d2_48 e = .fits ↔ e.key = check_8af34adee6d2_48.key ∧ validName check_8af34adee6d2_48 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8af34adee6d2_48.category = .yes ∧
      e.testFact e.objectId check_8af34adee6d2_48.qualifier = .yes :=
  fits_iff check_8af34adee6d2_48 e
example : tests check_8af34adee6d2_48 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第二条（节选）　本条例所称西柏坡红色旅游区，是指以西柏坡纪念馆文物保护区为核心的西柏坡镇行政区域。
同版术语与属类核对
-/
def check_529e4f948d9e_2 : Rule :=
  ⟨"529e4f948d9e_2", "西柏坡红色旅游区", none, "以西柏坡纪念馆文物保护区为核心", "西柏坡镇行政区域"⟩
theorem rule_529e4f948d9e_2 (e : Evidence) :
    review check_529e4f948d9e_2 e = .fits ↔ e.key = check_529e4f948d9e_2.key ∧ validName check_529e4f948d9e_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_529e4f948d9e_2.category = .yes ∧
      e.testFact e.objectId check_529e4f948d9e_2.qualifier = .yes :=
  fits_iff check_529e4f948d9e_2 e
example : tests check_529e4f948d9e_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
