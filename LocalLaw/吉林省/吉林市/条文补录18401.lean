import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第七条（节选）　市、县（市）区人民政府和开发区管委会应当设立节能专项资金，
首项明确行为的履行义务
-/
def check_0939d49d0a2d_7 : Rule :=
  ⟨"市、县（市）区人民政府和开发区管委会", "本分句依上下文确定的适用主体", "", "设立节能专项资金", .duty⟩
theorem rule_0939d49d0a2d_7 (e : Evidence) :
    review check_0939d49d0a2d_7 e = outcome check_0939d49d0a2d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0939d49d0a2d_7.context = .yes ∧ e.party check_0939d49d0a2d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0939d49d0a2d_7.action = .yes ∧ qualification check_0939d49d0a2d_7 e = .yes :=
  review_iff check_0939d49d0a2d_7 e
example : tests check_0939d49d0a2d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四十六条（节选）　市、县（市）旅游管理部门应当组织有关部门和单位制定本行政区旅游安全应急预案，
首项明确行为的履行义务
-/
def check_ef06595ad1cd_46 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）旅游管理部门", "", "组织有关部门和单位制定本行政区旅游安全应急预案", .duty⟩
theorem rule_ef06595ad1cd_46 (e : Evidence) :
    review check_ef06595ad1cd_46 e = outcome check_ef06595ad1cd_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef06595ad1cd_46.context = .yes ∧ e.party check_ef06595ad1cd_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef06595ad1cd_46.action = .yes ∧ qualification check_ef06595ad1cd_46 e = .yes :=
  review_iff check_ef06595ad1cd_46 e
example : tests check_ef06595ad1cd_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十二条（节选）　民办学校应当按月向教职工支付工资，
首项明确行为的履行义务
-/
def check_a3f4c0a03ef0_22 : Rule :=
  ⟨"本条适用范围与共同条件", "民办学校", "", "按月向教职工支付工资", .duty⟩
theorem rule_a3f4c0a03ef0_22 (e : Evidence) :
    review check_a3f4c0a03ef0_22 e = outcome check_a3f4c0a03ef0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3f4c0a03ef0_22.context = .yes ∧ e.party check_a3f4c0a03ef0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3f4c0a03ef0_22.action = .yes ∧ qualification check_a3f4c0a03ef0_22 e = .yes :=
  review_iff check_a3f4c0a03ef0_22 e
example : tests check_a3f4c0a03ef0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
