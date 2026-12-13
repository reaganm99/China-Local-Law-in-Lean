import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十二条（节选）　确因保护需要，无法按照相关标准和规范设置的，由越城区人民政府会同市规划行政主管部门和消防机构制定相应的保障方案、落实专项措施予以解决。
分句明示条件·完整前件与指定办理分支
-/
def check_d94837381a7b_32 : Rule :=
  ⟨"确因保护需要，无法按照相关标准和规范设置的", "由越城区人民政府会同市规划行政主管部门和消防机构制定相应的保障方案、落实专项措施予以解决", .assignment⟩
theorem rule_d94837381a7b_32 (e : Evidence) :
    applyRule check_d94837381a7b_32 e = result check_d94837381a7b_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d94837381a7b_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d94837381a7b_32.response = .yes :=
  triggered_iff check_d94837381a7b_32 e
example : tests check_d94837381a7b_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第四十一条（节选）　对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_77715e9478cf_41 : Rule :=
  ⟨"对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱的", "由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处理", .assignment⟩
theorem rule_77715e9478cf_41 (e : Evidence) :
    applyRule check_77715e9478cf_41 e = result check_77715e9478cf_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77715e9478cf_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77715e9478cf_41.response = .yes :=
  triggered_iff check_77715e9478cf_41 e
example : tests check_77715e9478cf_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
