import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第三十七条（节选）　在景区内捕猎野生动物的，分别由城市管理、环境保护和林业行政主管部门依法处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9cf3b30dee67_37 : Rule :=
  ⟨"在景区内捕猎野生动物的", "分别由城市管理、环境保护和林业行政主管部门依法处罚", .assignment⟩
theorem rule_9cf3b30dee67_37 (e : Evidence) :
    applyRule check_9cf3b30dee67_37 e = result check_9cf3b30dee67_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9cf3b30dee67_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9cf3b30dee67_37.response = .yes :=
  triggered_iff check_9cf3b30dee67_37 e
example : tests check_9cf3b30dee67_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第四十五条（节选）　发现利用寄递渠道从事违法犯罪活动的，应当依法向有关部门报告，并协助做好相关调查工作。
条件或办理时点对应的完整前件与应办分支
-/
def check_263f170233a2_45 : Rule :=
  ⟨"发现利用寄递渠道从事违法犯罪活动的", "应当依法向有关部门报告，并协助做好相关调查工作", .duty⟩
theorem rule_263f170233a2_45 (e : Evidence) :
    applyRule check_263f170233a2_45 e = result check_263f170233a2_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_263f170233a2_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_263f170233a2_45.response = .yes :=
  triggered_iff check_263f170233a2_45 e
example : tests check_263f170233a2_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第五十四条（节选）　构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定予以处理；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_0bd80b8b2bd0_54 : Rule :=
  ⟨"构成违反治安管理行为的", "依照《中华人民共和国治安管理处罚法》的规定予以处理", .referral⟩
theorem rule_0bd80b8b2bd0_54 (e : Evidence) :
    applyRule check_0bd80b8b2bd0_54 e = result check_0bd80b8b2bd0_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0bd80b8b2bd0_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0bd80b8b2bd0_54.response = .yes :=
  triggered_iff check_0bd80b8b2bd0_54 e
example : tests check_0bd80b8b2bd0_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第五十条（节选）　接受院前医疗急救服务但拒不支付急救费用的，市急救中心或者急救网络医院可以依法向人民法院起诉。
条件或办理时点对应的完整前件与可选分支
-/
def check_fffddb5d76b9_50 : Rule :=
  ⟨"接受院前医疗急救服务但拒不支付急救费用的", "市急救中心或者急救网络医院可以依法向人民法院起诉", .option⟩
theorem rule_fffddb5d76b9_50 (e : Evidence) :
    applyRule check_fffddb5d76b9_50 e = result check_fffddb5d76b9_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fffddb5d76b9_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fffddb5d76b9_50.response = .yes :=
  triggered_iff check_fffddb5d76b9_50 e
example : tests check_fffddb5d76b9_50 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
