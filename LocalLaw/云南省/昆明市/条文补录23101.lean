import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第十四条（节选）　业主大会由物业管理区域内全体业主组成，代表和维护物业管理区域内全体业主在物业管理活动中的合法权益。
组织构成及任职来源
-/
def check_d9b6de488bcc_14 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "业主大会" && !exceptionFound && verified "物业管理区域内全体业主" "组成" "业主大会"
theorem rule_d9b6de488bcc_14 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_d9b6de488bcc_14 s r linked exempt = true ↔ linked = true ∧ s "业主大会" = true ∧ exempt = false ∧
    r "物业管理区域内全体业主" "组成" "业主大会" = true := by
  simp [check_d9b6de488bcc_14, and_assoc]
example : check_d9b6de488bcc_14 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_d9b6de488bcc_14 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_d9b6de488bcc_14 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_d9b6de488bcc_14 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_d9b6de488bcc_14 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
