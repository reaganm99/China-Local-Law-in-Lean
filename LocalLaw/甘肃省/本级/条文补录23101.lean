import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第六十三条（节选）　会议表决议案采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_12b985e4e692_63 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "会议表决议案" && !exceptionFound && verified "会议表决议案" "采用" "无记名按表决器方式"
theorem rule_12b985e4e692_63 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_12b985e4e692_63 s r linked exempt = true ↔ linked = true ∧ s "会议表决议案" = true ∧ exempt = false ∧
    r "会议表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_12b985e4e692_63, and_assoc]
example : check_12b985e4e692_63 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_12b985e4e692_63 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_12b985e4e692_63 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_12b985e4e692_63 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_12b985e4e692_63 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第五十二条（节选）　罢免各级人民代表大会代表，采用无记名的表决方式。
投票表决方式与适用事项
-/
def check_c41837ddbaee_52 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免各级人民代表大会代表" && !exceptionFound && verified "罢免各级人民代表大会代表" "采用" "无记名的表决方式"
theorem rule_c41837ddbaee_52 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_c41837ddbaee_52 s r linked exempt = true ↔ linked = true ∧ s "罢免各级人民代表大会代表" = true ∧ exempt = false ∧
    r "罢免各级人民代表大会代表" "采用" "无记名的表决方式" = true := by
  simp [check_c41837ddbaee_52, and_assoc]
example : check_c41837ddbaee_52 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_c41837ddbaee_52 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_c41837ddbaee_52 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_c41837ddbaee_52 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_c41837ddbaee_52 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
