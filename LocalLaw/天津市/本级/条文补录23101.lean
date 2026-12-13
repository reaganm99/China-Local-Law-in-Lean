import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第七十条（节选）　会议表决采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_afc2181346ad_70 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "会议表决" && !exceptionFound && verified "会议表决" "采用" "无记名按表决器方式"
theorem rule_afc2181346ad_70 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_afc2181346ad_70 s r linked exempt = true ↔ linked = true ∧ s "会议表决" = true ∧ exempt = false ∧
    r "会议表决" "采用" "无记名按表决器方式" = true := by
  simp [check_afc2181346ad_70, and_assoc]
example : check_afc2181346ad_70 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_afc2181346ad_70 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_afc2181346ad_70 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_afc2181346ad_70 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_afc2181346ad_70 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十九条（节选）　补选代表，采用无记名投票方式。
投票表决方式与适用事项
-/
def check_6c08b68ed8d9_59 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "补选代表" && !exceptionFound && verified "补选代表" "采用" "无记名投票方式"
theorem rule_6c08b68ed8d9_59 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_6c08b68ed8d9_59 s r linked exempt = true ↔ linked = true ∧ s "补选代表" = true ∧ exempt = false ∧
    r "补选代表" "采用" "无记名投票方式" = true := by
  simp [check_6c08b68ed8d9_59, and_assoc]
example : check_6c08b68ed8d9_59 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_6c08b68ed8d9_59 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_6c08b68ed8d9_59 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_6c08b68ed8d9_59 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_6c08b68ed8d9_59 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
