import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十八条（节选）　预备会议、主席团会议、全体会议进行表决采用无记名按电子表决器方式，表决器系统无法使用的，采用举手方式。
投票表决方式与适用事项
-/
def check_7984eee300de_68 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "预备会议、主席团会议、全体会议进行表决" && !exceptionFound && verified "预备会议、主席团会议、全体会议进行表决" "采用" "无记名按电子表决器方式"
theorem rule_7984eee300de_68 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_7984eee300de_68 s r linked exempt = true ↔ linked = true ∧ s "预备会议、主席团会议、全体会议进行表决" = true ∧ exempt = false ∧
    r "预备会议、主席团会议、全体会议进行表决" "采用" "无记名按电子表决器方式" = true := by
  simp [check_7984eee300de_68, and_assoc]
example : check_7984eee300de_68 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_7984eee300de_68 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_7984eee300de_68 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_7984eee300de_68 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_7984eee300de_68 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
