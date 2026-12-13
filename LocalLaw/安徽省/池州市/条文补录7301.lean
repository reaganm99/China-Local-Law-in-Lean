import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三条（节选）　本条例所称城市管理，是指对城市规划建设、市政设施、道路交通、市容市貌、环境卫生、园林绿化、环境保护、物业管理、安全与应急等方面的公共事务和秩序进行管理的活动。
定义的属类与限定语核对
-/
def check_9ddf1a8e5ec8_3 : Rule :=
  ⟨"城市管理", "对城市规划建设、市政设施、道路交通、市容市貌、环境卫生、园林绿化、环境保护、物业管理、安全与应急等方面的公共事务和秩序进行管理", "活动", []⟩
theorem rule_9ddf1a8e5ec8_3 (e : Evidence) :
    review check_9ddf1a8e5ec8_3 e = .matched ↔ fits check_9ddf1a8e5ec8_3 e :=
  matched_iff check_9ddf1a8e5ec8_3 e
example : tests check_9ddf1a8e5ec8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第二条（节选）　本条例所称海绵城市，是指在城市建设和管理过程中，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_6f9b970f7a58_2 : Rule :=
  ⟨"海绵城市", "在城市建设和管理过程中，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_6f9b970f7a58_2 (e : Evidence) :
    review check_6f9b970f7a58_2 e = .matched ↔ fits check_6f9b970f7a58_2 e :=
  matched_iff check_6f9b970f7a58_2 e
example : tests check_6f9b970f7a58_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
