import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第八条（节选）　罢免代表，采用无记名投票或者电子表决器方式表决。
投票表决方式与适用事项
-/
def check_9fd599223f74_8 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免代表" && !exceptionFound && verified "罢免代表" "采用" "无记名投票或者电子表决器方式表决"
theorem rule_9fd599223f74_8 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fd599223f74_8 s r linked exempt = true ↔ linked = true ∧ s "罢免代表" = true ∧ exempt = false ∧
    r "罢免代表" "采用" "无记名投票或者电子表决器方式表决" = true := by
  simp [check_9fd599223f74_8, and_assoc]
example : check_9fd599223f74_8 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fd599223f74_8 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fd599223f74_8 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fd599223f74_8 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fd599223f74_8 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十八条（节选）　补选代表，采用无记名投票的表决方式。
投票表决方式与适用事项
-/
def check_9fd599223f74_18 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "补选代表" && !exceptionFound && verified "补选代表" "采用" "无记名投票的表决方式"
theorem rule_9fd599223f74_18 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fd599223f74_18 s r linked exempt = true ↔ linked = true ∧ s "补选代表" = true ∧ exempt = false ∧
    r "补选代表" "采用" "无记名投票的表决方式" = true := by
  simp [check_9fd599223f74_18, and_assoc]
example : check_9fd599223f74_18 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fd599223f74_18 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fd599223f74_18 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fd599223f74_18 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fd599223f74_18 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
