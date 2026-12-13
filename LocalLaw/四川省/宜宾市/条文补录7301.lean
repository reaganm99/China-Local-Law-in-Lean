import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第二条（节选）　本条例所称的农村，是指宜宾市实行城镇化管理以外的区域。
定义的属类与限定语核对
-/
def check_b4f1c5c264b9_2 : Rule :=
  ⟨"农村", "宜宾市实行城镇化管理以外", "区域", []⟩
theorem rule_b4f1c5c264b9_2 (e : Evidence) :
    review check_b4f1c5c264b9_2 e = .matched ↔ fits check_b4f1c5c264b9_2 e :=
  matched_iff check_b4f1c5c264b9_2 e
example : tests check_b4f1c5c264b9_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_bc812ecb41d5_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_bc812ecb41d5_2 (e : Evidence) :
    review check_bc812ecb41d5_2 e = .matched ↔ fits check_bc812ecb41d5_2 e :=
  matched_iff check_bc812ecb41d5_2 e
example : tests check_bc812ecb41d5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
