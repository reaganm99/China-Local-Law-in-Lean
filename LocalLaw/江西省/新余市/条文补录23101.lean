import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第五十五条（节选）　法规草案和法规解释草案的表决，采用无记名或举手表决方式。
投票表决方式与适用事项
-/
def check_f74f5f7998ea_55 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "法规草案和法规解释草案的表决" && !exceptionFound && verified "法规草案和法规解释草案的表决" "采用" "无记名或举手表决方式"
theorem rule_f74f5f7998ea_55 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_f74f5f7998ea_55 s r linked exempt = true ↔ linked = true ∧ s "法规草案和法规解释草案的表决" = true ∧ exempt = false ∧
    r "法规草案和法规解释草案的表决" "采用" "无记名或举手表决方式" = true := by
  simp [check_f74f5f7998ea_55, and_assoc]
example : check_f74f5f7998ea_55 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_f74f5f7998ea_55 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_f74f5f7998ea_55 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_f74f5f7998ea_55 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_f74f5f7998ea_55 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
