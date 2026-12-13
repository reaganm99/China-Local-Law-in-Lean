import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第七条（节选）　根据主任会议的提名，任免市人大常委会副秘书长，办公室、研究室主任、副主任，信访办主任，各工作委员会主任、副主任。
提请或提名与具体人事事项
-/
def check_9fe493ce44e8_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提名" "任免市人大常委会副秘书长"
theorem rule_9fe493ce44e8_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fe493ce44e8_7 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提名" "任免市人大常委会副秘书长" = true := by
  simp [check_9fe493ce44e8_7, and_assoc]
example : check_9fe493ce44e8_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fe493ce44e8_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fe493ce44e8_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fe493ce44e8_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fe493ce44e8_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第九条（节选）　根据监察委员会主任的提名，任免市监察委员会副主任、委员。
提请或提名与具体人事事项
-/
def check_9fe493ce44e8_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "监察委员会主任" "提名" "任免市监察委员会副主任、委员"
theorem rule_9fe493ce44e8_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fe493ce44e8_9 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "监察委员会主任" "提名" "任免市监察委员会副主任、委员" = true := by
  simp [check_9fe493ce44e8_9, and_assoc]
example : check_9fe493ce44e8_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fe493ce44e8_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fe493ce44e8_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fe493ce44e8_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fe493ce44e8_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十条（节选）　根据市中级人民法院院长的提名，任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员。
提请或提名与具体人事事项
-/
def check_9fe493ce44e8_10 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市中级人民法院院长" "提名" "任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员"
theorem rule_9fe493ce44e8_10 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fe493ce44e8_10 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市中级人民法院院长" "提名" "任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员" = true := by
  simp [check_9fe493ce44e8_10, and_assoc]
example : check_9fe493ce44e8_10 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fe493ce44e8_10 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fe493ce44e8_10 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fe493ce44e8_10 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fe493ce44e8_10 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十一条（节选）　根据市人民检察院检察长的提名，任免市人民检察院副检察长、检察委员会委员、检察员，批准任免县（区）人民检察院检察长。
提请或提名与具体人事事项
-/
def check_9fe493ce44e8_11 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市人民检察院检察长" "提名" "任免市人民检察院副检察长、检察委员会委员、检察员"
theorem rule_9fe493ce44e8_11 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fe493ce44e8_11 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市人民检察院检察长" "提名" "任免市人民检察院副检察长、检察委员会委员、检察员" = true := by
  simp [check_9fe493ce44e8_11, and_assoc]
example : check_9fe493ce44e8_11 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fe493ce44e8_11 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fe493ce44e8_11 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fe493ce44e8_11 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fe493ce44e8_11 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十二条（节选）　根据市人大常委会主任会议的提名，任免市人大常委会代表资格审查委员会主任委员、副主任委员和委员；
提请或提名与具体人事事项
-/
def check_9fe493ce44e8_12 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市人大常委会主任会议" "提名" "任免市人大常委会代表资格审查委员会主任委员、副主任委员和委员"
theorem rule_9fe493ce44e8_12 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fe493ce44e8_12 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市人大常委会主任会议" "提名" "任免市人大常委会代表资格审查委员会主任委员、副主任委员和委员" = true := by
  simp [check_9fe493ce44e8_12, and_assoc]
example : check_9fe493ce44e8_12 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fe493ce44e8_12 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fe493ce44e8_12 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fe493ce44e8_12 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fe493ce44e8_12 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十三条（节选）　根据市监察委员会主任的提请，决定撤销市监察委员会副主任、委员的职务。
提请或提名与具体人事事项
-/
def check_9fe493ce44e8_33 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市监察委员会主任" "提请" "决定撤销市监察委员会副主任、委员的职务"
theorem rule_9fe493ce44e8_33 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fe493ce44e8_33 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市监察委员会主任" "提请" "决定撤销市监察委员会副主任、委员的职务" = true := by
  simp [check_9fe493ce44e8_33, and_assoc]
example : check_9fe493ce44e8_33 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fe493ce44e8_33 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fe493ce44e8_33 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fe493ce44e8_33 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fe493ce44e8_33 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十五条（节选）　根据市人民检察院检察长的提请，决定撤销市人民检察院副检察长、检察委员会委员、检察员的职务。
提请或提名与具体人事事项
-/
def check_9fe493ce44e8_35 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市人民检察院检察长" "提请" "决定撤销市人民检察院副检察长、检察委员会委员、检察员的职务"
theorem rule_9fe493ce44e8_35 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9fe493ce44e8_35 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市人民检察院检察长" "提请" "决定撤销市人民检察院副检察长、检察委员会委员、检察员的职务" = true := by
  simp [check_9fe493ce44e8_35, and_assoc]
example : check_9fe493ce44e8_35 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9fe493ce44e8_35 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9fe493ce44e8_35 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9fe493ce44e8_35 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9fe493ce44e8_35 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六十八条（节选）　预备会议、主席团会议、全体会议进行表决，采用无记名按电子表决器方式、举手方式或者其他方式。
投票表决方式与适用事项
-/
def check_c1021ec9d121_68 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "预备会议、主席团会议、全体会议进行表决" && !exceptionFound && verified "预备会议、主席团会议、全体会议进行表决" "采用" "无记名按电子表决器方式、举手方式或者其他方式"
theorem rule_c1021ec9d121_68 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_c1021ec9d121_68 s r linked exempt = true ↔ linked = true ∧ s "预备会议、主席团会议、全体会议进行表决" = true ∧ exempt = false ∧
    r "预备会议、主席团会议、全体会议进行表决" "采用" "无记名按电子表决器方式、举手方式或者其他方式" = true := by
  simp [check_c1021ec9d121_68, and_assoc]
example : check_c1021ec9d121_68 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_c1021ec9d121_68 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_c1021ec9d121_68 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_c1021ec9d121_68 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_c1021ec9d121_68 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
