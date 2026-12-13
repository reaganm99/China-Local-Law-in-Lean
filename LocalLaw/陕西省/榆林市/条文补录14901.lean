import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第八条（节选）　市、县（市、区）人民政府应当将扬尘污染防治应急措施纳入重污染天气应急预案，依据重污染天气预警等级及时启动应急预案。
明示主体的整句履行义务
-/
def check_c17c298c4dee_8 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "将扬尘污染防治应急措施纳入重污染天气应急预案，依据重污染天气预警等级及时启动应急预案", .duty⟩
theorem rule_c17c298c4dee_8 (e : Evidence) :
    review check_c17c298c4dee_8 e = outcome check_c17c298c4dee_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c17c298c4dee_8.context = .yes ∧ e.party check_c17c298c4dee_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c17c298c4dee_8.action = .yes ∧ qualification check_c17c298c4dee_8 e = .yes :=
  review_iff check_c17c298c4dee_8 e
example : tests check_c17c298c4dee_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十六条（节选）　市、县（市、区）气象主管机构和有关部门应当根据重点单位易受影响的气象灾害种类，向重点单位宣传普及气象灾害防御知识，加强气象灾害应急预案编制、应急演练、气象灾害防御培训、隐患排查和应急处置等方面的指导服务，提高重点单位防灾避险、自救互救能力。
明示主体的整句履行义务
-/
def check_bfac67d6177d_16 : Rule :=
  ⟨"市、县（市、区）气象主管机构和有关部门", "市、县（市、区）气象主管机构和有关部门", "", "根据重点单位易受影响的气象灾害种类，向重点单位宣传普及气象灾害防御知识，加强气象灾害应急预案编制、应急演练、气象灾害防御培训、隐患排查和应急处置等方面的指导服务，提高重点单位防灾避险、自救互救能力", .duty⟩
theorem rule_bfac67d6177d_16 (e : Evidence) :
    review check_bfac67d6177d_16 e = outcome check_bfac67d6177d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfac67d6177d_16.context = .yes ∧ e.party check_bfac67d6177d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfac67d6177d_16.action = .yes ∧ qualification check_bfac67d6177d_16 e = .yes :=
  review_iff check_bfac67d6177d_16 e
example : tests check_bfac67d6177d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
