import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十四条（节选）　罢免、补选各级人民代表大会代表和接受辞职，采用无记名方式表决。
投票表决方式与适用事项
-/
def check_e5d95655f0a8_54 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免、补选各级人民代表大会代表和接受辞职" && !exceptionFound && verified "罢免、补选各级人民代表大会代表和接受辞职" "采用" "无记名方式表决"
theorem rule_e5d95655f0a8_54 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_e5d95655f0a8_54 s r linked exempt = true ↔ linked = true ∧ s "罢免、补选各级人民代表大会代表和接受辞职" = true ∧ exempt = false ∧
    r "罢免、补选各级人民代表大会代表和接受辞职" "采用" "无记名方式表决" = true := by
  simp [check_e5d95655f0a8_54, and_assoc]
example : check_e5d95655f0a8_54 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_e5d95655f0a8_54 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_e5d95655f0a8_54 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_e5d95655f0a8_54 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_e5d95655f0a8_54 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
