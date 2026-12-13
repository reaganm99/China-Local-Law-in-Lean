import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二十二条（节选）　无法按照标准和规范设置的，由歙县人民政府公安机关消防机构会同徽州古城保护管理机构、城乡规划等有关部门以及徽城镇人民政府制订相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_e00c3f7fa86a_22 : Rule :=
  ⟨"无法按照标准和规范设置的", "由歙县人民政府公安机关消防机构会同徽州古城保护管理机构、城乡规划等有关部门以及徽城镇人民政府制订相应的防火安全保障方案", .assignment⟩
theorem rule_e00c3f7fa86a_22 (e : Evidence) :
    applyRule check_e00c3f7fa86a_22 e = result check_e00c3f7fa86a_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e00c3f7fa86a_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e00c3f7fa86a_22.response = .yes :=
  triggered_iff check_e00c3f7fa86a_22 e
example : tests check_e00c3f7fa86a_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第十四条（节选）　确因保护需要，无法按照标准和规范设置的，由屯溪区住房城乡建设部门会同同级消防救援机构制订相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_0a4f9a15755d_14 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由屯溪区住房城乡建设部门会同同级消防救援机构制订相应的防火安全保障方案", .assignment⟩
theorem rule_0a4f9a15755d_14 (e : Evidence) :
    applyRule check_0a4f9a15755d_14 e = result check_0a4f9a15755d_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a4f9a15755d_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a4f9a15755d_14.response = .yes :=
  triggered_iff check_0a4f9a15755d_14 e
example : tests check_0a4f9a15755d_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第三十一条（节选）　采取辱骂、威胁、侮辱、推搡、殴打等方式打击报复劝阻人、举报人的，依照相关法律法规予以处理。
分句明示条件·完整前件与适用依据分支
-/
def check_96bf4bd3dc1d_31 : Rule :=
  ⟨"采取辱骂、威胁、侮辱、推搡、殴打等方式打击报复劝阻人、举报人的", "依照相关法律法规予以处理", .referral⟩
theorem rule_96bf4bd3dc1d_31 (e : Evidence) :
    applyRule check_96bf4bd3dc1d_31 e = result check_96bf4bd3dc1d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96bf4bd3dc1d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96bf4bd3dc1d_31.response = .yes :=
  triggered_iff check_96bf4bd3dc1d_31 e
example : tests check_96bf4bd3dc1d_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
