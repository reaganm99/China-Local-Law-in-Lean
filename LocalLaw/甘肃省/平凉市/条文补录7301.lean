import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第三条（节选）　本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，尊重他人合法权利，体现社会文明进步的行为。
定义的属类与限定语核对
-/
def check_b9227ab85a19_3 : Rule :=
  ⟨"文明行为", "以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，尊重他人合法权利，体现社会文明进步", "行为", []⟩
theorem rule_b9227ab85a19_3 (e : Evidence) :
    review check_b9227ab85a19_3 e = .matched ↔ fits check_b9227ab85a19_3 e :=
  matched_iff check_b9227ab85a19_3 e
example : tests check_b9227ab85a19_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第三条（节选）　本条例所称海绵城市，是指通过加强城市规划建设管理，发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
定义的属类与限定语核对
-/
def check_472b7fc01d59_3 : Rule :=
  ⟨"海绵城市", "通过加强城市规划建设管理，发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化", "城市发展方式", []⟩
theorem rule_472b7fc01d59_3 (e : Evidence) :
    review check_472b7fc01d59_3 e = .matched ↔ fits check_472b7fc01d59_3 e :=
  matched_iff check_472b7fc01d59_3 e
example : tests check_472b7fc01d59_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第三条（节选）　本条例所称物业管理，是指业主通过选聘物业服务人，由物业服务人按照物业服务合同约定，为业主提供相应服务，对物业进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
定义的属类与限定语核对
-/
def check_a9ee6ca36ba4_3 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务人，由物业服务人按照物业服务合同约定，为业主提供相应服务，对物业进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序", "活动", []⟩
theorem rule_a9ee6ca36ba4_3 (e : Evidence) :
    review check_a9ee6ca36ba4_3 e = .matched ↔ fits check_a9ee6ca36ba4_3 e :=
  matched_iff check_a9ee6ca36ba4_3 e
example : tests check_a9ee6ca36ba4_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
