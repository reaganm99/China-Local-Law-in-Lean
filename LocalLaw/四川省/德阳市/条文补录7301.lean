import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第二条（节选）　本条例所称文明行为，是指以社会主义核心价值观为引领，恪守新时代道德要求，遵守法律法规规定，维护公序良俗，推动社会进步的行为。
定义的属类与限定语核对
-/
def check_75944c281c74_2 : Rule :=
  ⟨"文明行为", "以社会主义核心价值观为引领，恪守新时代道德要求，遵守法律法规规定，维护公序良俗，推动社会进步", "行为", []⟩
theorem rule_75944c281c74_2 (e : Evidence) :
    review check_75944c281c74_2 e = .matched ↔ fits check_75944c281c74_2 e :=
  matched_iff check_75944c281c74_2 e
example : tests check_75944c281c74_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_6807aac419f3_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_6807aac419f3_3 (e : Evidence) :
    review check_6807aac419f3_3 e = .matched ↔ fits check_6807aac419f3_3 e :=
  matched_iff check_6807aac419f3_3 e
example : tests check_6807aac419f3_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
