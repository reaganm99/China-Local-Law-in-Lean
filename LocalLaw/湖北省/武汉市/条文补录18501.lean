import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第四十条（节选）　违反本条例第六条第一款规定，饲养、出售烈性犬的，由公安机关处以警告；
按条内指引核对完整前件与指定办理分支
-/
def check_c6901a439bd2_40 : Rule :=
  ⟨"违反本条例第六条第一款规定，饲养、出售烈性犬的", "由公安机关处以警告", .assignment⟩
theorem rule_c6901a439bd2_40 (e : Evidence) :
    applyRule check_c6901a439bd2_40 e = result check_c6901a439bd2_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c6901a439bd2_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c6901a439bd2_40.response = .yes :=
  triggered_iff check_c6901a439bd2_40 e
example : tests check_c6901a439bd2_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第四十五条（节选）　单位和个人有下列行为之一的，工会经审会应当向同级工会提出处理建议。
按条内指引核对完整前件与应办分支
-/
def check_c6bac84f89d1_45 : Rule :=
  ⟨"单位和个人有下列行为之一的", "工会经审会应当向同级工会提出处理建议", .duty⟩
theorem rule_c6bac84f89d1_45 (e : Evidence) :
    applyRule check_c6bac84f89d1_45 e = result check_c6bac84f89d1_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c6bac84f89d1_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c6bac84f89d1_45.response = .yes :=
  triggered_iff check_c6bac84f89d1_45 e
example : tests check_c6bac84f89d1_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十二条（节选）　对吸烟者不听劝阻的或者禁止吸烟场所的经营者、管理者不履行控制吸烟义务的，有权投诉举报。
按条内指引核对完整前件与行权分支
-/
def check_a55396d5dbd2_12 : Rule :=
  ⟨"对吸烟者不听劝阻的或者禁止吸烟场所的经营者、管理者不履行控制吸烟义务的", "有权投诉举报", .right⟩
theorem rule_a55396d5dbd2_12 (e : Evidence) :
    applyRule check_a55396d5dbd2_12 e = result check_a55396d5dbd2_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a55396d5dbd2_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a55396d5dbd2_12.response = .yes :=
  triggered_iff check_a55396d5dbd2_12 e
example : tests check_a55396d5dbd2_12 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第三十条（节选）　医疗保护性住院治疗的精神障碍者经具有主治医师以上职称的精神科执业医师诊断，认定可以出院的，由精神障碍者的监护人或者近亲属办理出院手续；
按条内指引核对完整前件与指定办理分支
-/
def check_61745e5b11f8_30 : Rule :=
  ⟨"医疗保护性住院治疗的精神障碍者经具有主治医师以上职称的精神科执业医师诊断，认定可以出院的", "由精神障碍者的监护人或者近亲属办理出院手续", .assignment⟩
theorem rule_61745e5b11f8_30 (e : Evidence) :
    applyRule check_61745e5b11f8_30 e = result check_61745e5b11f8_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_61745e5b11f8_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_61745e5b11f8_30.response = .yes :=
  triggered_iff check_61745e5b11f8_30 e
example : tests check_61745e5b11f8_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
