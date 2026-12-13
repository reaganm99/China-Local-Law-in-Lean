import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第三条（节选）　本条例所称场内经营者，是指在农贸市场内从事经营活动的自然人、法人或者非法人组织。
定义的列明主体择一核对
-/
def check_e89975e9bbcb_3 : Rule :=
  ⟨"场内经营者", "在农贸市场内从事经营活动", "自然人", ["法人", "非法人组织"]⟩
theorem rule_e89975e9bbcb_3 (e : Evidence) :
    review check_e89975e9bbcb_3 e = .matched ↔ fits check_e89975e9bbcb_3 e :=
  matched_iff check_e89975e9bbcb_3 e
example : tests check_e89975e9bbcb_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市建设和管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_e854c666f069_3 : Rule :=
  ⟨"海绵城市", "通过加强城市建设和管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_e854c666f069_3 (e : Evidence) :
    review check_e854c666f069_3 e = .matched ↔ fits check_e854c666f069_3 e :=
  matched_iff check_e854c666f069_3 e
example : tests check_e854c666f069_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
