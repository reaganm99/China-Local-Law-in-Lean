import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第九条（节选）　继续教育的教师由具有高、中级职称的专业技术人员或具有理论水平和实践经验的管理人员担任。
组织构成及任职来源
-/
def check_8d91c83b2b61_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "继续教育的教师" && !exceptionFound && verified "具有高、中级职称的专业技术人员或具有理论水平和实践经验的管理人员" "担任" "继续教育的教师"
theorem rule_8d91c83b2b61_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_8d91c83b2b61_9 s r linked exempt = true ↔ linked = true ∧ s "继续教育的教师" = true ∧ exempt = false ∧
    r "具有高、中级职称的专业技术人员或具有理论水平和实践经验的管理人员" "担任" "继续教育的教师" = true := by
  simp [check_8d91c83b2b61_9, and_assoc]
example : check_8d91c83b2b61_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_8d91c83b2b61_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_8d91c83b2b61_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_8d91c83b2b61_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_8d91c83b2b61_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第四十九条（节选）　专题询问的工作方案由有关委员会提出，经主任会议通过后组织实施。
审议与决定的明示主体
-/
def check_3bc990566fe4_49 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "专题询问的工作方案" && !exceptionFound && verified "有关委员会" "提出" "专题询问的工作方案"
theorem rule_3bc990566fe4_49 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_3bc990566fe4_49 s r linked exempt = true ↔ linked = true ∧ s "专题询问的工作方案" = true ∧ exempt = false ∧
    r "有关委员会" "提出" "专题询问的工作方案" = true := by
  simp [check_3bc990566fe4_49, and_assoc]
example : check_3bc990566fe4_49 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_3bc990566fe4_49 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_3bc990566fe4_49 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_3bc990566fe4_49 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_3bc990566fe4_49 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
