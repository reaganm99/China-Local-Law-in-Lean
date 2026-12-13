import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十八条（节选）　因疫病流行，按照国家有关规定，需要对犬只进行捕杀的，由公安机关、农业农村部门、卫生健康等部门依法处置，养犬人应予配合。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6bfb76cfe082_38 : Rule :=
  ⟨"因疫病流行，按照国家有关规定，需要对犬只进行捕杀的", "由公安机关、农业农村部门、卫生健康等部门依法处置，养犬人应予配合", .assignment⟩
theorem rule_6bfb76cfe082_38 (e : Evidence) :
    applyRule check_6bfb76cfe082_38 e = result check_6bfb76cfe082_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6bfb76cfe082_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6bfb76cfe082_38.response = .yes :=
  triggered_iff check_6bfb76cfe082_38 e
example : tests check_6bfb76cfe082_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第四十条（节选）　违反本条例规定，在住宅小区内饲养烈性犬、大型犬的，携犬出户未束犬链（绳）的，由公安机关或者市、县级人民政府确定的其他行政主管部门依照《保定市养犬管理条例》进行处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2d968b67fcb9_40 : Rule :=
  ⟨"违反本条例规定，在住宅小区内饲养烈性犬、大型犬的，携犬出户未束犬链（绳）的", "由公安机关或者市、县级人民政府确定的其他行政主管部门依照《保定市养犬管理条例》进行处罚", .assignment⟩
theorem rule_2d968b67fcb9_40 (e : Evidence) :
    applyRule check_2d968b67fcb9_40 e = result check_2d968b67fcb9_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d968b67fcb9_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d968b67fcb9_40.response = .yes :=
  triggered_iff check_2d968b67fcb9_40 e
example : tests check_2d968b67fcb9_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第二十六条（节选）　对堤防、护岸和其他水工程设施造成损坏或者造成河道淤积的，由责任者负责修复、清淤或者承担相关费用。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_75e68386fdae_26 : Rule :=
  ⟨"对堤防、护岸和其他水工程设施造成损坏或者造成河道淤积的", "由责任者负责修复、清淤或者承担相关费用", .assignment⟩
theorem rule_75e68386fdae_26 (e : Evidence) :
    applyRule check_75e68386fdae_26 e = result check_75e68386fdae_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75e68386fdae_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75e68386fdae_26.response = .yes :=
  triggered_iff check_75e68386fdae_26 e
example : tests check_75e68386fdae_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
