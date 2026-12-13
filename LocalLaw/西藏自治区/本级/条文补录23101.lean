import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四十一条（节选）　常务委员会会议表决议案，采用无记名按表决器方式；
投票表决方式与适用事项
-/
def check_fa0928595963_41 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "常务委员会会议表决议案" && !exceptionFound && verified "常务委员会会议表决议案" "采用" "无记名按表决器方式"
theorem rule_fa0928595963_41 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_fa0928595963_41 s r linked exempt = true ↔ linked = true ∧ s "常务委员会会议表决议案" = true ∧ exempt = false ∧
    r "常务委员会会议表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_fa0928595963_41, and_assoc]
example : check_fa0928595963_41 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_fa0928595963_41 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_fa0928595963_41 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_fa0928595963_41 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_fa0928595963_41 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十一条（节选）　补选代表，采用无记名投票或举手表决的方式。
投票表决方式与适用事项
-/
def check_41dd7a62095c_11 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "补选代表" && !exceptionFound && verified "补选代表" "采用" "无记名投票或举手表决的方式"
theorem rule_41dd7a62095c_11 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_41dd7a62095c_11 s r linked exempt = true ↔ linked = true ∧ s "补选代表" = true ∧ exempt = false ∧
    r "补选代表" "采用" "无记名投票或举手表决的方式" = true := by
  simp [check_41dd7a62095c_11, and_assoc]
example : check_41dd7a62095c_11 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_41dd7a62095c_11 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_41dd7a62095c_11 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_41dd7a62095c_11 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_41dd7a62095c_11 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
