import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第三条（节选）　本条例所称农贸市场，是指依法设立，有市场名称，由开办者提供固定场所和相应设施，市场经营管理者实施经营管理，经营者进场集中公开进行农产品、农副产品交易的场所。
定义的属类与限定语核对
-/
def check_a218b639cc4c_3 : Rule :=
  ⟨"农贸市场", "依法设立，有市场名称，由开办者提供固定场所和相应设施，市场经营管理者实施经营管理，经营者进场集中公开进行农产品、农副产品交易", "场所", []⟩
theorem rule_a218b639cc4c_3 (e : Evidence) :
    review check_a218b639cc4c_3 e = .matched ↔ fits check_a218b639cc4c_3 e :=
  matched_iff check_a218b639cc4c_3 e
example : tests check_a218b639cc4c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第四十二条（节选）　本条例所称养殖专业户，是指畜禽年出栏或者存栏数量未达到自治区人民政府确定的养殖规模标准，从事经营性畜禽养殖活动的单位和个人。
定义的列明主体择一核对
-/
def check_61ffad8d2e7d_42 : Rule :=
  ⟨"养殖专业户", "畜禽年出栏或者存栏数量未达到自治区人民政府确定的养殖规模标准，从事经营性畜禽养殖活动", "单位", ["个人"]⟩
theorem rule_61ffad8d2e7d_42 (e : Evidence) :
    review check_61ffad8d2e7d_42 e = .matched ↔ fits check_61ffad8d2e7d_42 e :=
  matched_iff check_61ffad8d2e7d_42 e
example : tests check_61ffad8d2e7d_42 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_0201aaa4c06d_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_0201aaa4c06d_2 (e : Evidence) :
    review check_0201aaa4c06d_2 e = .matched ↔ fits check_0201aaa4c06d_2 e :=
  matched_iff check_0201aaa4c06d_2 e
example : tests check_0201aaa4c06d_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
