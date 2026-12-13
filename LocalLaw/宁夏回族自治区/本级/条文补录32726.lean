import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十一条（节选）　乡、镇人民代表大会每次会议举行预备会议，由主席团主持，通过本次会议的议程和其他准备事项的决定。
审议与决定的明示主体
-/
def check_2cc02d9c2927_11 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "乡、镇人民代表大会每次会议举行预备会议" && !exceptionFound && verified "主席团" "主持" "乡、镇人民代表大会每次会议举行预备会议"
theorem rule_2cc02d9c2927_11 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_2cc02d9c2927_11 s r linked exempt = true ↔ linked = true ∧ s "乡、镇人民代表大会每次会议举行预备会议" = true ∧ exempt = false ∧
    r "主席团" "主持" "乡、镇人民代表大会每次会议举行预备会议" = true := by
  simp [check_2cc02d9c2927_11, and_assoc]
example : check_2cc02d9c2927_11 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_2cc02d9c2927_11 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_2cc02d9c2927_11 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_2cc02d9c2927_11 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_2cc02d9c2927_11 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十二条（节选）　主席团成员的人选，由召集会议的上一届人民代表大会主席团提出，代表大会预备会议通过。
审议与决定的明示主体
-/
def check_2cc02d9c2927_22 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "主席团成员的人选" && !exceptionFound && verified "召集会议的上一届人民代表大会主席团" "提出" "主席团成员的人选"
theorem rule_2cc02d9c2927_22 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_2cc02d9c2927_22 s r linked exempt = true ↔ linked = true ∧ s "主席团成员的人选" = true ∧ exempt = false ∧
    r "召集会议的上一届人民代表大会主席团" "提出" "主席团成员的人选" = true := by
  simp [check_2cc02d9c2927_22, and_assoc]
example : check_2cc02d9c2927_22 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_2cc02d9c2927_22 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_2cc02d9c2927_22 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_2cc02d9c2927_22 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_2cc02d9c2927_22 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
