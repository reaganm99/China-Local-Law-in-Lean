import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第三十一条（节选）　逾期不缴纳的，由财政部门依法申请人民法院强制执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_074fdcd7c4ad_31 : Rule :=
  ⟨"逾期不缴纳的", "由财政部门依法申请人民法院强制执行", .assignment⟩
theorem rule_074fdcd7c4ad_31 (e : Evidence) :
    applyRule check_074fdcd7c4ad_31 e = result check_074fdcd7c4ad_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_074fdcd7c4ad_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_074fdcd7c4ad_31.response = .yes :=
  triggered_iff check_074fdcd7c4ad_31 e
example : tests check_074fdcd7c4ad_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第二十九条（节选）　违反本条例规定，有危害地震观测环境、破坏地震监测设施、未按照抗震设防要求进行设计和施工、未依法履行职责以及制造、传播地震谣言等行为的，按照《中华人民共和国防震减灾法》等有关法律、法规的规定处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ed5be2a05b62_29 : Rule :=
  ⟨"违反本条例规定，有危害地震观测环境、破坏地震监测设施、未按照抗震设防要求进行设计和施工、未依法履行职责以及制造、传播地震谣言等行为的", "按照《中华人民共和国防震减灾法》等有关法律、法规的规定处理", .referral⟩
theorem rule_ed5be2a05b62_29 (e : Evidence) :
    applyRule check_ed5be2a05b62_29 e = result check_ed5be2a05b62_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed5be2a05b62_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed5be2a05b62_29.response = .yes :=
  triggered_iff check_ed5be2a05b62_29 e
example : tests check_ed5be2a05b62_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
