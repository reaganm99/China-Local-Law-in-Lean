import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第四十九条（节选）　在禁止吸烟的场所和区域吸烟不听劝阻的，由卫生健康等相关行政主管部门按照职责范围责令终止吸烟行为，处以五十元罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_c36ce0762149_49 : Rule :=
  ⟨"在禁止吸烟的场所和区域吸烟不听劝阻的", "由卫生健康等相关行政主管部门按照职责范围责令终止吸烟行为，处以五十元罚款", .assignment⟩
theorem rule_c36ce0762149_49 (e : Evidence) :
    applyRule check_c36ce0762149_49 e = result check_c36ce0762149_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c36ce0762149_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c36ce0762149_49.response = .yes :=
  triggered_iff check_c36ce0762149_49 e
example : tests check_c36ce0762149_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五十三条（节选）　在公共交通工具上扰乱乘车秩序，干扰驾驶员正常行车安全的，由公安机关依法予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_c36ce0762149_53 : Rule :=
  ⟨"在公共交通工具上扰乱乘车秩序，干扰驾驶员正常行车安全的", "由公安机关依法予以处罚", .assignment⟩
theorem rule_c36ce0762149_53 (e : Evidence) :
    applyRule check_c36ce0762149_53 e = result check_c36ce0762149_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c36ce0762149_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c36ce0762149_53.response = .yes :=
  triggered_iff check_c36ce0762149_53 e
example : tests check_c36ce0762149_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五十七条（节选）　对于违法情节轻微、仅受到罚款处罚的行为人自愿参加社会服务的，有关行政主管部门可以按照规定安排其参加相应的社会服务；
分句明示条件·完整前件与可选分支
-/
def check_c36ce0762149_57 : Rule :=
  ⟨"对于违法情节轻微、仅受到罚款处罚的行为人自愿参加社会服务的", "有关行政主管部门可以按照规定安排其参加相应的社会服务", .option⟩
theorem rule_c36ce0762149_57 (e : Evidence) :
    applyRule check_c36ce0762149_57 e = result check_c36ce0762149_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c36ce0762149_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c36ce0762149_57.response = .yes :=
  triggered_iff check_c36ce0762149_57 e
example : tests check_c36ce0762149_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
