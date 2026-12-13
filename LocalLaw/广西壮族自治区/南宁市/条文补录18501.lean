import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第十五条（节选）　物业服务企业、小区管理单位应当与业主书面约定双方的消防安全责任，并对占用、堵塞或者封闭疏散通道、安全出口以及消防车通道等行为予以劝阻、要求改正，对不听劝阻、不予改正的，应当及时向消防救援机构或者公安派出所报告。
按条内指引核对完整前件与应办分支
-/
def check_4ce3e9d15f02_15 : Rule :=
  ⟨"物业服务企业、小区管理单位应当与业主书面约定双方的消防安全责任，并对占用、堵塞或者封闭疏散通道、安全出口以及消防车通道等行为予以劝阻、要求改正，对不听劝阻、不予改正的", "应当及时向消防救援机构或者公安派出所报告", .duty⟩
theorem rule_4ce3e9d15f02_15 (e : Evidence) :
    applyRule check_4ce3e9d15f02_15 e = result check_4ce3e9d15f02_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ce3e9d15f02_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ce3e9d15f02_15.response = .yes :=
  triggered_iff check_4ce3e9d15f02_15 e
example : tests check_4ce3e9d15f02_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十二条（节选）　在非禁止吸烟场所和区域吸烟的，应当避让人群密集区域和行人必经通道，不乱弹烟灰，不乱扔烟头。
按条内指引核对完整前件与应办分支
-/
def check_5c3f6b84805c_22 : Rule :=
  ⟨"在非禁止吸烟场所和区域吸烟的", "应当避让人群密集区域和行人必经通道，不乱弹烟灰，不乱扔烟头", .duty⟩
theorem rule_5c3f6b84805c_22 (e : Evidence) :
    applyRule check_5c3f6b84805c_22 e = result check_5c3f6b84805c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c3f6b84805c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c3f6b84805c_22.response = .yes :=
  triggered_iff check_5c3f6b84805c_22 e
example : tests check_5c3f6b84805c_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第十四条（节选）　因违法悬挂、张贴、喷涂、刻画、散发小广告受到罚款处罚的，违法行为人可以向查处机关申请参加清理违法小广告等社会服务，经查处机关同意并完成相应社会服务的，可以减免罚款。
按条内指引核对完整前件与可选分支
-/
def check_cdbf14db2846_14 : Rule :=
  ⟨"因违法悬挂、张贴、喷涂、刻画、散发小广告受到罚款处罚的，违法行为人可以向查处机关申请参加清理违法小广告等社会服务，经查处机关同意并完成相应社会服务的", "可以减免罚款", .option⟩
theorem rule_cdbf14db2846_14 (e : Evidence) :
    applyRule check_cdbf14db2846_14 e = result check_cdbf14db2846_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cdbf14db2846_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cdbf14db2846_14.response = .yes :=
  triggered_iff check_cdbf14db2846_14 e
example : tests check_cdbf14db2846_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
