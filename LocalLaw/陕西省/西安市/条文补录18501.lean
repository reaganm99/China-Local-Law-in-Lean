import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十一条（节选）　单位应当按照规定的职工范围和标准缴存住房公积金，未按规定缴存的，应当为职工补缴。
按条内指引核对完整前件与应办分支
-/
def check_aa3fb0c3dd9d_21 : Rule :=
  ⟨"单位应当按照规定的职工范围和标准缴存住房公积金，未按规定缴存的", "应当为职工补缴", .duty⟩
theorem rule_aa3fb0c3dd9d_21 (e : Evidence) :
    applyRule check_aa3fb0c3dd9d_21 e = result check_aa3fb0c3dd9d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa3fb0c3dd9d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa3fb0c3dd9d_21.response = .yes :=
  triggered_iff check_aa3fb0c3dd9d_21 e
example : tests check_aa3fb0c3dd9d_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第三十九条（节选）　需要追究刑事责任的，由司法机关依法予以追究。
按条内指引核对完整前件与指定办理分支
-/
def check_db0e6432d667_39 : Rule :=
  ⟨"需要追究刑事责任的", "由司法机关依法予以追究", .assignment⟩
theorem rule_db0e6432d667_39 (e : Evidence) :
    applyRule check_db0e6432d667_39 e = result check_db0e6432d667_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db0e6432d667_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db0e6432d667_39.response = .yes :=
  triggered_iff check_db0e6432d667_39 e
example : tests check_db0e6432d667_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十八条（节选）　企业工会和兼职的工会委员召开会议或者组织职工活动，应当在生产、工作时间以外进行，需要占用生产、工作时间的，应当事先征得企业同意。
按条内指引核对完整前件与应办分支
-/
def check_8c883f548e4a_28 : Rule :=
  ⟨"企业工会和兼职的工会委员召开会议或者组织职工活动，应当在生产、工作时间以外进行，需要占用生产、工作时间的", "应当事先征得企业同意", .duty⟩
theorem rule_8c883f548e4a_28 (e : Evidence) :
    applyRule check_8c883f548e4a_28 e = result check_8c883f548e4a_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c883f548e4a_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c883f548e4a_28.response = .yes :=
  triggered_iff check_8c883f548e4a_28 e
example : tests check_8c883f548e4a_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
