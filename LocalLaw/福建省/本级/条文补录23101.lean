import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《福建省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280469224607
原文节选
第二条（节选）　省人民代表大会常务委员会主任会议（以下简称主任会议）由常务委员会主任、副主任、秘书长组成。
组织构成及任职来源
-/
def check_08620a7be872_2 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "省人民代表大会常务委员会主任会议（以下简称主任会议）" && !exceptionFound && verified "常务委员会主任、副主任、秘书长" "组成" "省人民代表大会常务委员会主任会议（以下简称主任会议）"
theorem rule_08620a7be872_2 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_08620a7be872_2 s r linked exempt = true ↔ linked = true ∧ s "省人民代表大会常务委员会主任会议（以下简称主任会议）" = true ∧ exempt = false ∧
    r "常务委员会主任、副主任、秘书长" "组成" "省人民代表大会常务委员会主任会议（以下简称主任会议）" = true := by
  simp [check_08620a7be872_2, and_assoc]
example : check_08620a7be872_2 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_08620a7be872_2 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_08620a7be872_2 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_08620a7be872_2 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_08620a7be872_2 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十五条（节选）　消费者权益保护委员会由有关政府行政管理部门、人民团体、新闻单位、行业协会的代表及消费者的代表组成。
组织构成及任职来源
-/
def check_daa5c4dc28a9_45 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "消费者权益保护委员会" && !exceptionFound && verified "有关政府行政管理部门、人民团体、新闻单位、行业协会的代表及消费者的代表" "组成" "消费者权益保护委员会"
theorem rule_daa5c4dc28a9_45 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_daa5c4dc28a9_45 s r linked exempt = true ↔ linked = true ∧ s "消费者权益保护委员会" = true ∧ exempt = false ∧
    r "有关政府行政管理部门、人民团体、新闻单位、行业协会的代表及消费者的代表" "组成" "消费者权益保护委员会" = true := by
  simp [check_daa5c4dc28a9_45, and_assoc]
example : check_daa5c4dc28a9_45 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_daa5c4dc28a9_45 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_daa5c4dc28a9_45 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_daa5c4dc28a9_45 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_daa5c4dc28a9_45 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第七条（节选）　县（市、区）指导组由同级党委、人大常委会、政府及有关部门人员组成。
组织构成及任职来源
-/
def check_ef70b5ebcc81_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "县（市、区）指导组" && !exceptionFound && verified "同级党委、人大常委会、政府及有关部门人员" "组成" "县（市、区）指导组"
theorem rule_ef70b5ebcc81_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ef70b5ebcc81_7 s r linked exempt = true ↔ linked = true ∧ s "县（市、区）指导组" = true ∧ exempt = false ∧
    r "同级党委、人大常委会、政府及有关部门人员" "组成" "县（市、区）指导组" = true := by
  simp [check_ef70b5ebcc81_7, and_assoc]
example : check_ef70b5ebcc81_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ef70b5ebcc81_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ef70b5ebcc81_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ef70b5ebcc81_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ef70b5ebcc81_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
