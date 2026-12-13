import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第四十八条（节选）　违反本条例规定，建设、施工单位在易燃易爆危险品输送管道保护范围内搭建建筑物、构筑物的，由自然资源和规划、住房和城乡建设、应急管理等相关部门根据各自职责依法予以处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5f98bc38da1f_48 : Rule :=
  ⟨"违反本条例规定，建设、施工单位在易燃易爆危险品输送管道保护范围内搭建建筑物、构筑物的", "由自然资源和规划、住房和城乡建设、应急管理等相关部门根据各自职责依法予以处理", .assignment⟩
theorem rule_5f98bc38da1f_48 (e : Evidence) :
    applyRule check_5f98bc38da1f_48 e = result check_5f98bc38da1f_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f98bc38da1f_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f98bc38da1f_48.response = .yes :=
  triggered_iff check_5f98bc38da1f_48 e
example : tests check_5f98bc38da1f_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第三十条（节选）　违反本条例规定，故意损坏文物、名胜古迹，倾倒、抛撒、堆放建筑垃圾，倾倒废土、废渣、废水等废弃物，焚烧垃圾，捕猎野生动物、擅自捕捞水生动植物，以炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞的，依照有关法律、法规的规定予以处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_16454eef4f5d_30 : Rule :=
  ⟨"违反本条例规定，故意损坏文物、名胜古迹，倾倒、抛撒、堆放建筑垃圾，倾倒废土、废渣、废水等废弃物，焚烧垃圾，捕猎野生动物、擅自捕捞水生动植物，以炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞的", "依照有关法律、法规的规定予以处罚", .referral⟩
theorem rule_16454eef4f5d_30 (e : Evidence) :
    applyRule check_16454eef4f5d_30 e = result check_16454eef4f5d_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16454eef4f5d_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16454eef4f5d_30.response = .yes :=
  triggered_iff check_16454eef4f5d_30 e
example : tests check_16454eef4f5d_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
