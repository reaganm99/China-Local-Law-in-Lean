import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第三十五条（节选）　农贸市场开办者、场内经营者阻碍行政执法人员依法执行职务的，依照《中华人民共和国治安管理处罚法》的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_713f456be461_35 : Rule :=
  ⟨"农贸市场开办者、场内经营者阻碍行政执法人员依法执行职务的", "依照《中华人民共和国治安管理处罚法》的规定处罚", .referral⟩
theorem rule_713f456be461_35 (e : Evidence) :
    applyRule check_713f456be461_35 e = result check_713f456be461_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_713f456be461_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_713f456be461_35.response = .yes :=
  triggered_iff check_713f456be461_35 e
example : tests check_713f456be461_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第四十五条（节选）　依据本条例作出的行政处罚决定，当事人拒不履行的，由法律授权的部门依法强制执行或者申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_7efeecd3398a_45 : Rule :=
  ⟨"依据本条例作出的行政处罚决定，当事人拒不履行的", "由法律授权的部门依法强制执行或者申请人民法院强制执行", .assignment⟩
theorem rule_7efeecd3398a_45 (e : Evidence) :
    applyRule check_7efeecd3398a_45 e = result check_7efeecd3398a_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7efeecd3398a_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7efeecd3398a_45.response = .yes :=
  triggered_iff check_7efeecd3398a_45 e
example : tests check_7efeecd3398a_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
