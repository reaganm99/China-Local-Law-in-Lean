import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第三条（节选）　本办法所称体育设施管理者，是指负责体育设施维护管理，为公众开展体育活动提供服务的单位或者个人。
定义的列明主体择一核对
-/
def check_b331c9de7f92_3 : Rule :=
  ⟨"体育设施管理者", "负责体育设施维护管理，为公众开展体育活动提供服务", "单位", ["个人"]⟩
theorem rule_b331c9de7f92_3 (e : Evidence) :
    review check_b331c9de7f92_3 e = .matched ↔ fits check_b331c9de7f92_3 e :=
  matched_iff check_b331c9de7f92_3 e
example : tests check_b331c9de7f92_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，符合社会主义道德和公序良俗要求，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_f2d790909ac1_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，践行社会主义核心价值观，符合社会主义道德和公序良俗要求，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_f2d790909ac1_3 (e : Evidence) :
    review check_f2d790909ac1_3 e = .matched ↔ fits check_f2d790909ac1_3 e :=
  matched_iff check_f2d790909ac1_3 e
example : tests check_f2d790909ac1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_8fd637efd0d6_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_8fd637efd0d6_3 (e : Evidence) :
    review check_8fd637efd0d6_3 e = .matched ↔ fits check_8fd637efd0d6_3 e :=
  matched_iff check_8fd637efd0d6_3 e
example : tests check_8fd637efd0d6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
