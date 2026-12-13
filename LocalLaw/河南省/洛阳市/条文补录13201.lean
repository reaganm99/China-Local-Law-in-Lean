import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第二十二条（节选）　农业行政主管部门工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的，依照有关规定处理。
完整前件与适用依据分支
-/
def check_0fd3b75f2297_22 : Rule :=
  ⟨"农业行政主管部门工作人员违反本条例规定，滥用职权、徇私舞弊、玩忽职守的", "依照有关规定处理", .referral⟩
theorem rule_0fd3b75f2297_22 (e : Evidence) :
    applyRule check_0fd3b75f2297_22 e = result check_0fd3b75f2297_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0fd3b75f2297_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0fd3b75f2297_22.response = .yes :=
  triggered_iff check_0fd3b75f2297_22 e
example : tests check_0fd3b75f2297_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第三十八条（节选）　符合“洛阳牡丹”地理标志证明商标使用管理规则规定申请使用的，商标注册人应当予以许可。
完整前件与应办分支
-/
def check_7028c42ba2d4_38 : Rule :=
  ⟨"符合“洛阳牡丹”地理标志证明商标使用管理规则规定申请使用的", "商标注册人应当予以许可", .duty⟩
theorem rule_7028c42ba2d4_38 (e : Evidence) :
    applyRule check_7028c42ba2d4_38 e = result check_7028c42ba2d4_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7028c42ba2d4_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7028c42ba2d4_38.response = .yes :=
  triggered_iff check_7028c42ba2d4_38 e
example : tests check_7028c42ba2d4_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第十一条（节选）　保护范围依法重新划定的，从其新的规定。
完整前件与适用依据分支
-/
def check_662c775b5d3c_11 : Rule :=
  ⟨"保护范围依法重新划定的", "从其新的规定", .referral⟩
theorem rule_662c775b5d3c_11 (e : Evidence) :
    applyRule check_662c775b5d3c_11 e = result check_662c775b5d3c_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_662c775b5d3c_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_662c775b5d3c_11.response = .yes :=
  triggered_iff check_662c775b5d3c_11 e
example : tests check_662c775b5d3c_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第十二条（节选）　建设控制地带依法重新划定的，从其新的规定。
完整前件与适用依据分支
-/
def check_662c775b5d3c_12 : Rule :=
  ⟨"建设控制地带依法重新划定的", "从其新的规定", .referral⟩
theorem rule_662c775b5d3c_12 (e : Evidence) :
    applyRule check_662c775b5d3c_12 e = result check_662c775b5d3c_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_662c775b5d3c_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_662c775b5d3c_12.response = .yes :=
  triggered_iff check_662c775b5d3c_12 e
example : tests check_662c775b5d3c_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第七条（节选）　保护范围重新划定的，从其新的规定。
完整前件与适用依据分支
-/
def check_8c0e0afa0314_7 : Rule :=
  ⟨"保护范围重新划定的", "从其新的规定", .referral⟩
theorem rule_8c0e0afa0314_7 (e : Evidence) :
    applyRule check_8c0e0afa0314_7 e = result check_8c0e0afa0314_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c0e0afa0314_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c0e0afa0314_7.response = .yes :=
  triggered_iff check_8c0e0afa0314_7 e
example : tests check_8c0e0afa0314_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第八条（节选）　建设控制地带重新划定的，从其新的规定。
完整前件与适用依据分支
-/
def check_8c0e0afa0314_8 : Rule :=
  ⟨"建设控制地带重新划定的", "从其新的规定", .referral⟩
theorem rule_8c0e0afa0314_8 (e : Evidence) :
    applyRule check_8c0e0afa0314_8 e = result check_8c0e0afa0314_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c0e0afa0314_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c0e0afa0314_8.response = .yes :=
  triggered_iff check_8c0e0afa0314_8 e
example : tests check_8c0e0afa0314_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第七条（节选）　龙门石窟保护区域和龙门景区范围依法重新划定的，从其新的规定。
完整前件与适用依据分支
-/
def check_6b80aebe99ad_7 : Rule :=
  ⟨"龙门石窟保护区域和龙门景区范围依法重新划定的", "从其新的规定", .referral⟩
theorem rule_6b80aebe99ad_7 (e : Evidence) :
    applyRule check_6b80aebe99ad_7 e = result check_6b80aebe99ad_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b80aebe99ad_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b80aebe99ad_7.response = .yes :=
  triggered_iff check_6b80aebe99ad_7 e
example : tests check_6b80aebe99ad_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
