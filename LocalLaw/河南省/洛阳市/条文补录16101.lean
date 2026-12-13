import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第二十条（节选）　犬只伤害他人的，养犬人或者携犬人应当立即制止，将被伤害人送医疗卫生机构诊治，先行垫付医疗费，并依法承担相应的法律责任。
分句明示条件·完整前件与应办分支
-/
def check_9b3fd1a20095_20 : Rule :=
  ⟨"犬只伤害他人的", "养犬人或者携犬人应当立即制止，将被伤害人送医疗卫生机构诊治，先行垫付医疗费，并依法承担相应的法律责任", .duty⟩
theorem rule_9b3fd1a20095_20 (e : Evidence) :
    applyRule check_9b3fd1a20095_20 e = result check_9b3fd1a20095_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b3fd1a20095_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b3fd1a20095_20.response = .yes :=
  triggered_iff check_9b3fd1a20095_20 e
example : tests check_9b3fd1a20095_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三十八条（节选）　当事人不服市政设施行政主管部门的具体行政行为的，可依法申请复议或者直接向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_9ed1898c7425_38 : Rule :=
  ⟨"当事人不服市政设施行政主管部门的具体行政行为的", "可依法申请复议或者直接向人民法院提起诉讼", .option⟩
theorem rule_9ed1898c7425_38 (e : Evidence) :
    applyRule check_9ed1898c7425_38 e = result check_9ed1898c7425_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ed1898c7425_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ed1898c7425_38.response = .yes :=
  triggered_iff check_9ed1898c7425_38 e
example : tests check_9ed1898c7425_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第三十三条（节选）　政府投资项目发生重大质量事故的，依法追究项目建设单位和勘察设计、施工、监理单位及其法定代表人和直接责任人的相关法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_7af87f512e5e_33 : Rule :=
  ⟨"政府投资项目发生重大质量事故的", "依法追究项目建设单位和勘察设计、施工、监理单位及其法定代表人和直接责任人的相关法律责任", .referral⟩
theorem rule_7af87f512e5e_33 (e : Evidence) :
    applyRule check_7af87f512e5e_33 e = result check_7af87f512e5e_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7af87f512e5e_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7af87f512e5e_33.response = .yes :=
  triggered_iff check_7af87f512e5e_33 e
example : tests check_7af87f512e5e_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第六条（节选）　以口头、电话、电报等方式提出申请的，主管机关不予受理。
分句明示条件·完整前件与排除分支
-/
def check_75a7336ad78d_6 : Rule :=
  ⟨"以口头、电话、电报等方式提出申请的", "主管机关不予受理", .exclusion⟩
theorem rule_75a7336ad78d_6 (e : Evidence) :
    applyRule check_75a7336ad78d_6 e = result check_75a7336ad78d_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75a7336ad78d_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75a7336ad78d_6.response = .yes :=
  triggered_iff check_75a7336ad78d_6 e
example : tests check_75a7336ad78d_6 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十七条（节选）　文物考古单位、高等院校等科研机构在龙门石窟保护区域内进行考古发掘的，应当征求龙门管委会意见后，依法报经有关部门批准。
分句明示条件·完整前件与应办分支
-/
def check_6b80aebe99ad_17 : Rule :=
  ⟨"文物考古单位、高等院校等科研机构在龙门石窟保护区域内进行考古发掘的", "应当征求龙门管委会意见后，依法报经有关部门批准", .duty⟩
theorem rule_6b80aebe99ad_17 (e : Evidence) :
    applyRule check_6b80aebe99ad_17 e = result check_6b80aebe99ad_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b80aebe99ad_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b80aebe99ad_17.response = .yes :=
  triggered_iff check_6b80aebe99ad_17 e
example : tests check_6b80aebe99ad_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
