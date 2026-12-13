import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第二十五条（节选）　携带犬只乘坐小型出租汽车时，应当征得驾驶员同意，并为犬只佩戴嘴套，或者将犬只装入犬袋、犬笼，或者怀抱。
条件或办理时点对应的完整前件与应办分支
-/
def check_d62ee5de5ed7_25 : Rule :=
  ⟨"携带犬只乘坐小型出租汽车时", "应当征得驾驶员同意，并为犬只佩戴嘴套，或者将犬只装入犬袋、犬笼，或者怀抱", .duty⟩
theorem rule_d62ee5de5ed7_25 (e : Evidence) :
    applyRule check_d62ee5de5ed7_25 e = result check_d62ee5de5ed7_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d62ee5de5ed7_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d62ee5de5ed7_25.response = .yes :=
  triggered_iff check_d62ee5de5ed7_25 e
example : tests check_d62ee5de5ed7_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第四条（节选）　在城区举行集会、游行、示威的以及游行、示威路线和集会地点跨两个以上县、区的，由市公安局主管。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4ea976024e74_4 : Rule :=
  ⟨"在城区举行集会、游行、示威的以及游行、示威路线和集会地点跨两个以上县、区的", "由市公安局主管", .assignment⟩
theorem rule_4ea976024e74_4 (e : Evidence) :
    applyRule check_4ea976024e74_4 e = result check_4ea976024e74_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ea976024e74_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ea976024e74_4.response = .yes :=
  triggered_iff check_4ea976024e74_4 e
example : tests check_4ea976024e74_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第二十四条（节选）　对违反集会游行示威法、西藏自治区实施办法和本办法的，依照刑法和治安管理处罚条例的有关规定追究集会、游行、示威的负责人和直接责任人员的法律责任，破坏公私财物或者侵害他人身体造成伤亡的，还应当依法承担赔偿责任。
条件或办理时点对应的完整前件与应办分支
-/
def check_4ea976024e74_24 : Rule :=
  ⟨"对违反集会游行示威法、西藏自治区实施办法和本办法的，依照刑法和治安管理处罚条例的有关规定追究集会、游行、示威的负责人和直接责任人员的法律责任，破坏公私财物或者侵害他人身体造成伤亡的", "还应当依法承担赔偿责任", .duty⟩
theorem rule_4ea976024e74_24 (e : Evidence) :
    applyRule check_4ea976024e74_24 e = result check_4ea976024e74_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ea976024e74_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ea976024e74_24.response = .yes :=
  triggered_iff check_4ea976024e74_24 e
example : tests check_4ea976024e74_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三十四条（节选）　违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
条件或办理时点对应的完整前件与排除分支
-/
def check_4f8c9b50beff_34 : Rule :=
  ⟨"违法行为轻微并及时纠正，没有造成危害后果的", "不予行政处罚", .exclusion⟩
theorem rule_4f8c9b50beff_34 (e : Evidence) :
    applyRule check_4f8c9b50beff_34 e = result check_4f8c9b50beff_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f8c9b50beff_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f8c9b50beff_34.response = .yes :=
  triggered_iff check_4f8c9b50beff_34 e
example : tests check_4f8c9b50beff_34 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第三十九条（节选）　业主委员会委员集体辞职或者业主委员会任期届满但未能及时换届选举产生新一届业主委员会的，在新一届业主委员会产生之前，由物业所在地街道办事处、乡镇人民政府代为履行业主委员会职责。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6ce3c5d2fad8_39 : Rule :=
  ⟨"业主委员会委员集体辞职或者业主委员会任期届满但未能及时换届选举产生新一届业主委员会的，在新一届业主委员会产生之前", "由物业所在地街道办事处、乡镇人民政府代为履行业主委员会职责", .assignment⟩
theorem rule_6ce3c5d2fad8_39 (e : Evidence) :
    applyRule check_6ce3c5d2fad8_39 e = result check_6ce3c5d2fad8_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ce3c5d2fad8_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ce3c5d2fad8_39.response = .yes :=
  triggered_iff check_6ce3c5d2fad8_39 e
example : tests check_6ce3c5d2fad8_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
