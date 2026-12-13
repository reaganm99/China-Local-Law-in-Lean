import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第三十九条（节选）　携带物品重量超过二十公斤、不超过三十公斤，体积超过零点一二五立方米、不超过零点二五立方米的，应当另行买同程票；
条件或办理时点对应的完整前件与应办分支
-/
def check_d2495461dbe2_39 : Rule :=
  ⟨"携带物品重量超过二十公斤、不超过三十公斤，体积超过零点一二五立方米、不超过零点二五立方米的", "应当另行买同程票", .duty⟩
theorem rule_d2495461dbe2_39 (e : Evidence) :
    applyRule check_d2495461dbe2_39 e = result check_d2495461dbe2_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2495461dbe2_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2495461dbe2_39.response = .yes :=
  triggered_iff check_d2495461dbe2_39 e
example : tests check_d2495461dbe2_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第三十八条（节选）　篡改、损毁、伪造或者擅自销毁城建档案的，由市或者区、县（市）档案主管部门给予警告，并对单位处一万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0567c9cbefc0_38 : Rule :=
  ⟨"篡改、损毁、伪造或者擅自销毁城建档案的", "由市或者区、县（市）档案主管部门给予警告，并对单位处一万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款", .assignment⟩
theorem rule_0567c9cbefc0_38 (e : Evidence) :
    applyRule check_0567c9cbefc0_38 e = result check_0567c9cbefc0_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0567c9cbefc0_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0567c9cbefc0_38.response = .yes :=
  triggered_iff check_0567c9cbefc0_38 e
example : tests check_0567c9cbefc0_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
