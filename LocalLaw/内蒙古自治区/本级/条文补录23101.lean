import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第四十条（节选）　常务委员会表决议案，采用无记名方式、举手方式或者其他方式。
投票表决方式与适用事项
-/
def check_b034799a37f9_40 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "常务委员会表决议案" && !exceptionFound && verified "常务委员会表决议案" "采用" "无记名方式、举手方式或者其他方式"
theorem rule_b034799a37f9_40 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_b034799a37f9_40 s r linked exempt = true ↔ linked = true ∧ s "常务委员会表决议案" = true ∧ exempt = false ∧
    r "常务委员会表决议案" "采用" "无记名方式、举手方式或者其他方式" = true := by
  simp [check_b034799a37f9_40, and_assoc]
example : check_b034799a37f9_40 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_b034799a37f9_40 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_b034799a37f9_40 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_b034799a37f9_40 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_b034799a37f9_40 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第七十四条（节选）　会议表决议案采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_f3c0ede61e6b_74 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "会议表决议案" && !exceptionFound && verified "会议表决议案" "采用" "无记名按表决器方式"
theorem rule_f3c0ede61e6b_74 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_f3c0ede61e6b_74 s r linked exempt = true ↔ linked = true ∧ s "会议表决议案" = true ∧ exempt = false ∧
    r "会议表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_f3c0ede61e6b_74, and_assoc]
example : check_f3c0ede61e6b_74 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_f3c0ede61e6b_74 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_f3c0ede61e6b_74 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_f3c0ede61e6b_74 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_f3c0ede61e6b_74 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四十七条（节选）　嘎查村民会议由本嘎查村十八周岁以上的嘎查村民组成。
组织构成及任职来源
-/
def check_701d4899eb57_47 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "嘎查村民会议" && !exceptionFound && verified "本嘎查村十八周岁以上的嘎查村民" "组成" "嘎查村民会议"
theorem rule_701d4899eb57_47 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_701d4899eb57_47 s r linked exempt = true ↔ linked = true ∧ s "嘎查村民会议" = true ∧ exempt = false ∧
    r "本嘎查村十八周岁以上的嘎查村民" "组成" "嘎查村民会议" = true := by
  simp [check_701d4899eb57_47, and_assoc]
example : check_701d4899eb57_47 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_701d4899eb57_47 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_701d4899eb57_47 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_701d4899eb57_47 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_701d4899eb57_47 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第六条（节选）　各级科协由本行政区域内自然科学、技术科学、工程技术及其相关科学学会、研究会、协会（以下通称学会）和下一级科协及科协基层组织组成。
组织构成及任职来源
-/
def check_f5fc88e3f300_6 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "各级科协" && !exceptionFound && verified "本行政区域内自然科学、技术科学、工程技术及其相关科学学会、研究会、协会（以下通称学会）和下一级科协及科协基层组织" "组成" "各级科协"
theorem rule_f5fc88e3f300_6 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_f5fc88e3f300_6 s r linked exempt = true ↔ linked = true ∧ s "各级科协" = true ∧ exempt = false ∧
    r "本行政区域内自然科学、技术科学、工程技术及其相关科学学会、研究会、协会（以下通称学会）和下一级科协及科协基层组织" "组成" "各级科协" = true := by
  simp [check_f5fc88e3f300_6, and_assoc]
example : check_f5fc88e3f300_6 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_f5fc88e3f300_6 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_f5fc88e3f300_6 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_f5fc88e3f300_6 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_f5fc88e3f300_6 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
