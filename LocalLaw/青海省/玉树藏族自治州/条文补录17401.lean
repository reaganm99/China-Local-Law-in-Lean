import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第四十二条（节选）　违反本条例规定，在饮用水水源一级保护区内组织进行水葬或者以其他形式的丧葬或者屠宰畜禽、清洗动物内脏、丢弃动物尸体造成水体污染的，由州、县（市）人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5548bee23828_42 : Rule :=
  ⟨"违反本条例规定，在饮用水水源一级保护区内组织进行水葬或者以其他形式的丧葬或者屠宰畜禽、清洗动物内脏、丢弃动物尸体造成水体污染的", "由州、县（市）人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款", .assignment⟩
theorem rule_5548bee23828_42 (e : Evidence) :
    applyRule check_5548bee23828_42 e = result check_5548bee23828_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5548bee23828_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5548bee23828_42.response = .yes :=
  triggered_iff check_5548bee23828_42 e
example : tests check_5548bee23828_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第二十一条（节选）　造成石刻文物历史风貌破坏的，由县（市）人民政府文化主管部门责令停止违法行为，没收违法所得，处五万元以上五十万元以下的罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1d3a9db63382_21 : Rule :=
  ⟨"造成石刻文物历史风貌破坏的", "由县（市）人民政府文化主管部门责令停止违法行为，没收违法所得，处五万元以上五十万元以下的罚款", .assignment⟩
theorem rule_1d3a9db63382_21 (e : Evidence) :
    applyRule check_1d3a9db63382_21 e = result check_1d3a9db63382_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d3a9db63382_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d3a9db63382_21.response = .yes :=
  triggered_iff check_1d3a9db63382_21 e
example : tests check_1d3a9db63382_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
