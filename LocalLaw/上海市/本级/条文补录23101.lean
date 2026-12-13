import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第四十四条（节选）　市母婴保健医学技术鉴定委员会成员由市卫生行政部门提名，报经市人民政府批准。
组织构成及任职来源
-/
def check_014077948906_44 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "市母婴保健医学技术鉴定委员会成员" && !exceptionFound && verified "市卫生行政部门" "提名" "市母婴保健医学技术鉴定委员会成员"
theorem rule_014077948906_44 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_014077948906_44 s r linked exempt = true ↔ linked = true ∧ s "市母婴保健医学技术鉴定委员会成员" = true ∧ exempt = false ∧
    r "市卫生行政部门" "提名" "市母婴保健医学技术鉴定委员会成员" = true := by
  simp [check_014077948906_44, and_assoc]
example : check_014077948906_44 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_014077948906_44 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_014077948906_44 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_014077948906_44 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_014077948906_44 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十一条（节选）　罢免代表，采用无记名表决方式。
投票表决方式与适用事项
-/
def check_a0cea540447a_11 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免代表" && !exceptionFound && verified "罢免代表" "采用" "无记名表决方式"
theorem rule_a0cea540447a_11 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a0cea540447a_11 s r linked exempt = true ↔ linked = true ∧ s "罢免代表" = true ∧ exempt = false ∧
    r "罢免代表" "采用" "无记名表决方式" = true := by
  simp [check_a0cea540447a_11, and_assoc]
example : check_a0cea540447a_11 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a0cea540447a_11 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a0cea540447a_11 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a0cea540447a_11 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a0cea540447a_11 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第二十三条（节选）　补选代表，采用无记名投票方式。
投票表决方式与适用事项
-/
def check_a0cea540447a_23 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "补选代表" && !exceptionFound && verified "补选代表" "采用" "无记名投票方式"
theorem rule_a0cea540447a_23 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a0cea540447a_23 s r linked exempt = true ↔ linked = true ∧ s "补选代表" = true ∧ exempt = false ∧
    r "补选代表" "采用" "无记名投票方式" = true := by
  simp [check_a0cea540447a_23, and_assoc]
example : check_a0cea540447a_23 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a0cea540447a_23 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a0cea540447a_23 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a0cea540447a_23 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a0cea540447a_23 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
