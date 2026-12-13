import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二条（节选）　主任会议由常务委员会主任、副主任和秘书长组成。
组织构成及任职来源
-/
def check_9b4706e3e2e7_2 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "主任会议" && !exceptionFound && verified "常务委员会主任、副主任和秘书长" "组成" "主任会议"
theorem rule_9b4706e3e2e7_2 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9b4706e3e2e7_2 s r linked exempt = true ↔ linked = true ∧ s "主任会议" = true ∧ exempt = false ∧
    r "常务委员会主任、副主任和秘书长" "组成" "主任会议" = true := by
  simp [check_9b4706e3e2e7_2, and_assoc]
example : check_9b4706e3e2e7_2 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9b4706e3e2e7_2 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9b4706e3e2e7_2 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9b4706e3e2e7_2 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9b4706e3e2e7_2 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十九条（节选）　大会全体会议表决议案，采用无记名投票方式或者举手方式。
投票表决方式与适用事项
-/
def check_cad2e06e1f75_59 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "大会全体会议表决议案" && !exceptionFound && verified "大会全体会议表决议案" "采用" "无记名投票方式或者举手方式"
theorem rule_cad2e06e1f75_59 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_cad2e06e1f75_59 s r linked exempt = true ↔ linked = true ∧ s "大会全体会议表决议案" = true ∧ exempt = false ∧
    r "大会全体会议表决议案" "采用" "无记名投票方式或者举手方式" = true := by
  simp [check_cad2e06e1f75_59, and_assoc]
example : check_cad2e06e1f75_59 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_cad2e06e1f75_59 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_cad2e06e1f75_59 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_cad2e06e1f75_59 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_cad2e06e1f75_59 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
