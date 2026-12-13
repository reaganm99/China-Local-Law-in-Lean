import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十三条（节选）　常务委员会会议表决议案，采用无记名投票方式、举手方式或者其他方式。
投票表决方式与适用事项
-/
def check_5b9d75f7c1e4_33 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "常务委员会会议表决议案" && !exceptionFound && verified "常务委员会会议表决议案" "采用" "无记名投票方式、举手方式或者其他方式"
theorem rule_5b9d75f7c1e4_33 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_5b9d75f7c1e4_33 s r linked exempt = true ↔ linked = true ∧ s "常务委员会会议表决议案" = true ∧ exempt = false ∧
    r "常务委员会会议表决议案" "采用" "无记名投票方式、举手方式或者其他方式" = true := by
  simp [check_5b9d75f7c1e4_33, and_assoc]
example : check_5b9d75f7c1e4_33 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_5b9d75f7c1e4_33 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_5b9d75f7c1e4_33 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_5b9d75f7c1e4_33 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_5b9d75f7c1e4_33 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十五条（节选）　罢免代表采用无记名的表决方式。
投票表决方式与适用事项
-/
def check_a29e12877af3_55 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免代表" && !exceptionFound && verified "罢免代表" "采用" "无记名的表决方式"
theorem rule_a29e12877af3_55 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a29e12877af3_55 s r linked exempt = true ↔ linked = true ∧ s "罢免代表" = true ∧ exempt = false ∧
    r "罢免代表" "采用" "无记名的表决方式" = true := by
  simp [check_a29e12877af3_55, and_assoc]
example : check_a29e12877af3_55 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a29e12877af3_55 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a29e12877af3_55 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a29e12877af3_55 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a29e12877af3_55 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
