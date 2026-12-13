import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规，践行社会主义核心价值观，维护公序良俗，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_44829883b391_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规，践行社会主义核心价值观，维护公序良俗，推动社会文明进步", "行为", []⟩
theorem rule_44829883b391_3 (e : Evidence) :
    review check_44829883b391_3 e = .matched ↔ fits check_44829883b391_3 e :=
  matched_iff check_44829883b391_3 e
example : tests check_44829883b391_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第二条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_f0ec535b201b_2 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_f0ec535b201b_2 (e : Evidence) :
    review check_f0ec535b201b_2 e = .matched ↔ fits check_f0ec535b201b_2 e :=
  matched_iff check_f0ec535b201b_2 e
example : tests check_f0ec535b201b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
