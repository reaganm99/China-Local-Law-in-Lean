import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第五条（节选）　本条例所称养犬人是指饲养、管理犬只的单位和个人。
定义的列明主体择一核对
-/
def check_2c9f7054c36e_5 : Rule :=
  ⟨"养犬人", "饲养、管理犬只", "单位", ["个人"]⟩
theorem rule_2c9f7054c36e_5 (e : Evidence) :
    review check_2c9f7054c36e_5 e = .matched ↔ fits check_2c9f7054c36e_5 e :=
  matched_iff check_2c9f7054c36e_5 e
example : tests check_2c9f7054c36e_5 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，保护和利用城市自然山体、河湖湿地、耕地、林地、草地等生态空间，发挥建筑、道路、绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_1b6df95c55ff_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，保护和利用城市自然山体、河湖湿地、耕地、林地、草地等生态空间，发挥建筑、道路、绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_1b6df95c55ff_2 (e : Evidence) :
    review check_1b6df95c55ff_2 e = .matched ↔ fits check_1b6df95c55ff_2 e :=
  matched_iff check_1b6df95c55ff_2 e
example : tests check_1b6df95c55ff_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
