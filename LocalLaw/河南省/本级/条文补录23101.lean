import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第六条（节选）　根据主任会议的提名，任免省人大常委会副秘书长，办事机构和工作机构主任、副主任。
提请或提名与具体人事事项
-/
def check_a3d9d05d8c08_6 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提名" "任免省人大常委会副秘书长"
theorem rule_a3d9d05d8c08_6 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a3d9d05d8c08_6 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提名" "任免省人大常委会副秘书长" = true := by
  simp [check_a3d9d05d8c08_6, and_assoc]
example : check_a3d9d05d8c08_6 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a3d9d05d8c08_6 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a3d9d05d8c08_6 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a3d9d05d8c08_6 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a3d9d05d8c08_6 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十四条（节选）　根据省长的提名，决定任免省人民政府秘书长、厅（局）长、委员会主任等政府组成人员，并由省人民政府报国务院备案。
提请或提名与具体人事事项
-/
def check_a3d9d05d8c08_14 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省长" "提名" "决定任免省人民政府秘书长、厅（局）长、委员会主任等政府组成人员"
theorem rule_a3d9d05d8c08_14 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a3d9d05d8c08_14 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省长" "提名" "决定任免省人民政府秘书长、厅（局）长、委员会主任等政府组成人员" = true := by
  simp [check_a3d9d05d8c08_14, and_assoc]
example : check_a3d9d05d8c08_14 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a3d9d05d8c08_14 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a3d9d05d8c08_14 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a3d9d05d8c08_14 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a3d9d05d8c08_14 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十八条（节选）　根据省监察委员会主任的提名，任免省监察委员会副主任、委员。
提请或提名与具体人事事项
-/
def check_a3d9d05d8c08_18 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省监察委员会主任" "提名" "任免省监察委员会副主任、委员"
theorem rule_a3d9d05d8c08_18 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a3d9d05d8c08_18 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省监察委员会主任" "提名" "任免省监察委员会副主任、委员" = true := by
  simp [check_a3d9d05d8c08_18, and_assoc]
example : check_a3d9d05d8c08_18 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a3d9d05d8c08_18 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a3d9d05d8c08_18 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a3d9d05d8c08_18 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a3d9d05d8c08_18 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十七条（节选）　根据省人民检察院检察长的提名，任免省人民检察院副检察长、检察委员会委员和检察员。
提请或提名与具体人事事项
-/
def check_a3d9d05d8c08_27 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省人民检察院检察长" "提名" "任免省人民检察院副检察长、检察委员会委员和检察员"
theorem rule_a3d9d05d8c08_27 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a3d9d05d8c08_27 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省人民检察院检察长" "提名" "任免省人民检察院副检察长、检察委员会委员和检察员" = true := by
  simp [check_a3d9d05d8c08_27, and_assoc]
example : check_a3d9d05d8c08_27 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a3d9d05d8c08_27 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a3d9d05d8c08_27 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a3d9d05d8c08_27 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a3d9d05d8c08_27 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第三十一条（节选）　根据省人民检察院检察长或者主任会议的提请，决定撤销郑州、洛阳铁路运输检察院检察长、副检察长、检察委员会委员和检察员的职务。
提请或提名与具体人事事项
-/
def check_a3d9d05d8c08_31 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省人民检察院检察长或者主任会议" "提请" "决定撤销郑州、洛阳铁路运输检察院检察长、副检察长、检察委员会委员和检察员的职务"
theorem rule_a3d9d05d8c08_31 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_a3d9d05d8c08_31 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省人民检察院检察长或者主任会议" "提请" "决定撤销郑州、洛阳铁路运输检察院检察长、副检察长、检察委员会委员和检察员的职务" = true := by
  simp [check_a3d9d05d8c08_31, and_assoc]
example : check_a3d9d05d8c08_31 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_a3d9d05d8c08_31 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_a3d9d05d8c08_31 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_a3d9d05d8c08_31 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_a3d9d05d8c08_31 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第七十二条（节选）　会议表决议案采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_f58f26040028_72 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "会议表决议案" && !exceptionFound && verified "会议表决议案" "采用" "无记名按表决器方式"
theorem rule_f58f26040028_72 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_f58f26040028_72 s r linked exempt = true ↔ linked = true ∧ s "会议表决议案" = true ∧ exempt = false ∧
    r "会议表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_f58f26040028_72, and_assoc]
example : check_f58f26040028_72 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_f58f26040028_72 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_f58f26040028_72 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_f58f26040028_72 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_f58f26040028_72 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
