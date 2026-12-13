import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第二条（节选）　本条例所称公共图书馆，是指向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育的公共文化设施。
同版术语与属类核对
-/
def check_50741d75a530_2 : Rule :=
  ⟨"50741d75a530_2", "公共图书馆", none, "向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育", "公共文化设施"⟩
theorem rule_50741d75a530_2 (e : Evidence) :
    review check_50741d75a530_2 e = .fits ↔ e.key = check_50741d75a530_2.key ∧ validName check_50741d75a530_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_50741d75a530_2.category = .yes ∧
      e.testFact e.objectId check_50741d75a530_2.qualifier = .yes :=
  fits_iff check_50741d75a530_2 e
example : tests check_50741d75a530_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第八十三条（节选）　特困老年人，是指无劳动能力、无生活来源且无法定赡养、扶养义务人，或者其法定赡养、扶养义务人无赡养、扶养能力的老年人。
同版术语与属类核对
-/
def check_1fe3565e0c3c_83 : Rule :=
  ⟨"1fe3565e0c3c_83", "特困老年人", none, "无劳动能力、无生活来源且无法定赡养、扶养义务人，或者其法定赡养、扶养义务人无赡养、扶养能力", "老年人"⟩
theorem rule_1fe3565e0c3c_83 (e : Evidence) :
    review check_1fe3565e0c3c_83 e = .fits ↔ e.key = check_1fe3565e0c3c_83.key ∧ validName check_1fe3565e0c3c_83 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_1fe3565e0c3c_83.category = .yes ∧
      e.testFact e.objectId check_1fe3565e0c3c_83.qualifier = .yes :=
  fits_iff check_1fe3565e0c3c_83 e
example : tests check_1fe3565e0c3c_83 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第十九条（节选）　民用机场电磁环境保护区域，是指为保证民用机场通信设施、设备正常工作而在其周围划定的限制电磁干扰信号和电磁障碍物体的区域。
同版术语与属类核对
-/
def check_d4fdb04e05a8_19 : Rule :=
  ⟨"d4fdb04e05a8_19", "民用机场电磁环境保护区域", none, "为保证民用机场通信设施、设备正常工作而在其周围划定的限制电磁干扰信号和电磁障碍物体", "区域"⟩
theorem rule_d4fdb04e05a8_19 (e : Evidence) :
    review check_d4fdb04e05a8_19 e = .fits ↔ e.key = check_d4fdb04e05a8_19.key ∧ validName check_d4fdb04e05a8_19 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d4fdb04e05a8_19.category = .yes ∧
      e.testFact e.objectId check_d4fdb04e05a8_19.qualifier = .yes :=
  fits_iff check_d4fdb04e05a8_19 e
example : tests check_d4fdb04e05a8_19 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第三条（节选）　信用服务机构是指依法设立，从事信用评级、信用管理咨询、信用风险控制等相关经营性活动的中介服务机构。
同版术语与属类核对
-/
def check_6b9207781be9_3 : Rule :=
  ⟨"6b9207781be9_3", "信用服务机构", none, "依法设立，从事信用评级、信用管理咨询、信用风险控制等相关经营性活动", "中介服务机构"⟩
theorem rule_6b9207781be9_3 (e : Evidence) :
    review check_6b9207781be9_3 e = .fits ↔ e.key = check_6b9207781be9_3.key ∧ validName check_6b9207781be9_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_6b9207781be9_3.category = .yes ∧
      e.testFact e.objectId check_6b9207781be9_3.qualifier = .yes :=
  fits_iff check_6b9207781be9_3 e
example : tests check_6b9207781be9_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
