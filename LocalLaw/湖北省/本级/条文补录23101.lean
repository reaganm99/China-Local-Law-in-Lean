import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第七条（节选）　补选代表采用无记名投票表决方式。
投票表决方式与适用事项
-/
def check_c3099b1ff433_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "补选代表" && !exceptionFound && verified "补选代表" "采用" "无记名投票表决方式"
theorem rule_c3099b1ff433_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_c3099b1ff433_7 s r linked exempt = true ↔ linked = true ∧ s "补选代表" = true ∧ exempt = false ∧
    r "补选代表" "采用" "无记名投票表决方式" = true := by
  simp [check_c3099b1ff433_7, and_assoc]
example : check_c3099b1ff433_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_c3099b1ff433_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_c3099b1ff433_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_c3099b1ff433_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_c3099b1ff433_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十四条（节选）　根据本级监察委员会主任提名，任免监察委员会副主任、委员。
提请或提名与具体人事事项
-/
def check_6d0701d9bc1f_14 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "本级监察委员会主任" "提名" "任免监察委员会副主任、委员"
theorem rule_6d0701d9bc1f_14 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_6d0701d9bc1f_14 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "本级监察委员会主任" "提名" "任免监察委员会副主任、委员" = true := by
  simp [check_6d0701d9bc1f_14, and_assoc]
example : check_6d0701d9bc1f_14 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_6d0701d9bc1f_14 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_6d0701d9bc1f_14 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_6d0701d9bc1f_14 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_6d0701d9bc1f_14 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第十八条（节选）　根据本级人民法院院长提名，任免人民法院副院长、审判委员会委员、庭长、副庭长、审判员。
提请或提名与具体人事事项
-/
def check_6d0701d9bc1f_18 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "本级人民法院院长" "提名" "任免人民法院副院长、审判委员会委员、庭长、副庭长、审判员"
theorem rule_6d0701d9bc1f_18 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_6d0701d9bc1f_18 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "本级人民法院院长" "提名" "任免人民法院副院长、审判委员会委员、庭长、副庭长、审判员" = true := by
  simp [check_6d0701d9bc1f_18, and_assoc]
example : check_6d0701d9bc1f_18 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_6d0701d9bc1f_18 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_6d0701d9bc1f_18 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_6d0701d9bc1f_18 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_6d0701d9bc1f_18 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十三条（节选）　根据本级人民检察院检察长提名，任免人民检察院副检察长、检察委员会委员、检察员。
提请或提名与具体人事事项
-/
def check_6d0701d9bc1f_23 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "本级人民检察院检察长" "提名" "任免人民检察院副检察长、检察委员会委员、检察员"
theorem rule_6d0701d9bc1f_23 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_6d0701d9bc1f_23 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "本级人民检察院检察长" "提名" "任免人民检察院副检察长、检察委员会委员、检察员" = true := by
  simp [check_6d0701d9bc1f_23, and_assoc]
example : check_6d0701d9bc1f_23 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_6d0701d9bc1f_23 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_6d0701d9bc1f_23 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_6d0701d9bc1f_23 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_6d0701d9bc1f_23 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十四条（节选）　根据本级人民检察院检察长提名，批准任免下一级人民检察院检察长。
提请或提名与具体人事事项
-/
def check_6d0701d9bc1f_24 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "本级人民检察院检察长" "提名" "批准任免下一级人民检察院检察长"
theorem rule_6d0701d9bc1f_24 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_6d0701d9bc1f_24 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "本级人民检察院检察长" "提名" "批准任免下一级人民检察院检察长" = true := by
  simp [check_6d0701d9bc1f_24, and_assoc]
example : check_6d0701d9bc1f_24 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_6d0701d9bc1f_24 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_6d0701d9bc1f_24 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_6d0701d9bc1f_24 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_6d0701d9bc1f_24 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第八条（节选）　居民委员会成员由具备遵纪守法、作风民主、办事公道、热心为居民服务等条件的居民担任。
组织构成及任职来源
-/
def check_8fce6ce59e44_8 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "居民委员会成员" && !exceptionFound && verified "具备遵纪守法、作风民主、办事公道、热心为居民服务等条件的居民" "担任" "居民委员会成员"
theorem rule_8fce6ce59e44_8 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_8fce6ce59e44_8 s r linked exempt = true ↔ linked = true ∧ s "居民委员会成员" = true ∧ exempt = false ∧
    r "具备遵纪守法、作风民主、办事公道、热心为居民服务等条件的居民" "担任" "居民委员会成员" = true := by
  simp [check_8fce6ce59e44_8, and_assoc]
example : check_8fce6ce59e44_8 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_8fce6ce59e44_8 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_8fce6ce59e44_8 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_8fce6ce59e44_8 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_8fce6ce59e44_8 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
