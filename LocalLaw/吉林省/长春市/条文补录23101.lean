import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第六条（节选）　根据市长的提名，决定副市长的个别任免。
提请或提名与具体人事事项
-/
def check_ca8334b4bb06_6 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市长" "提名" "决定副市长的个别任免"
theorem rule_ca8334b4bb06_6 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ca8334b4bb06_6 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市长" "提名" "决定副市长的个别任免" = true := by
  simp [check_ca8334b4bb06_6, and_assoc]
example : check_ca8334b4bb06_6 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ca8334b4bb06_6 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ca8334b4bb06_6 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ca8334b4bb06_6 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ca8334b4bb06_6 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第九条（节选）　根据市长的提名，决定任免市人民政府秘书长、局长、委员会主任等政府组成人员。
提请或提名与具体人事事项
-/
def check_ca8334b4bb06_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市长" "提名" "决定任免市人民政府秘书长、局长、委员会主任等政府组成人员"
theorem rule_ca8334b4bb06_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ca8334b4bb06_9 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市长" "提名" "决定任免市人民政府秘书长、局长、委员会主任等政府组成人员" = true := by
  simp [check_ca8334b4bb06_9, and_assoc]
example : check_ca8334b4bb06_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ca8334b4bb06_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ca8334b4bb06_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ca8334b4bb06_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ca8334b4bb06_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十条（节选）　根据市监察委员会主任的提名，任免市监察委员会副主任、委员。
提请或提名与具体人事事项
-/
def check_ca8334b4bb06_10 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市监察委员会主任" "提名" "任免市监察委员会副主任、委员"
theorem rule_ca8334b4bb06_10 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ca8334b4bb06_10 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市监察委员会主任" "提名" "任免市监察委员会副主任、委员" = true := by
  simp [check_ca8334b4bb06_10, and_assoc]
example : check_ca8334b4bb06_10 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ca8334b4bb06_10 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ca8334b4bb06_10 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ca8334b4bb06_10 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ca8334b4bb06_10 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十一条（节选）　根据市中级人民法院院长的提请，任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员及市中级人民法院派出的人民法院院长、副院长、庭长、副庭长、审判委员会委员、审判员。
提请或提名与具体人事事项
-/
def check_ca8334b4bb06_11 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市中级人民法院院长" "提请" "任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员及市中级人民法院派出的人民法院院长、副院长、庭长、副庭长、审判委员会委员、审判员"
theorem rule_ca8334b4bb06_11 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ca8334b4bb06_11 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市中级人民法院院长" "提请" "任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员及市中级人民法院派出的人民法院院长、副院长、庭长、副庭长、审判委员会委员、审判员" = true := by
  simp [check_ca8334b4bb06_11, and_assoc]
example : check_ca8334b4bb06_11 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ca8334b4bb06_11 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ca8334b4bb06_11 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ca8334b4bb06_11 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ca8334b4bb06_11 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十二条（节选）　根据市人民检察院检察长的提请，任免市人民检察院副检察长、检察委员会委员、检察员及市人民检察院派出的人民检察院检察长、副检察长、检察委员会委员、检察员。
提请或提名与具体人事事项
-/
def check_ca8334b4bb06_12 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市人民检察院检察长" "提请" "任免市人民检察院副检察长、检察委员会委员、检察员及市人民检察院派出的人民检察院检察长、副检察长、检察委员会委员、检察员"
theorem rule_ca8334b4bb06_12 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ca8334b4bb06_12 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市人民检察院检察长" "提请" "任免市人民检察院副检察长、检察委员会委员、检察员及市人民检察院派出的人民检察院检察长、副检察长、检察委员会委员、检察员" = true := by
  simp [check_ca8334b4bb06_12, and_assoc]
example : check_ca8334b4bb06_12 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ca8334b4bb06_12 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ca8334b4bb06_12 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ca8334b4bb06_12 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ca8334b4bb06_12 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十五条（节选）　根据市人民检察院检察长的提请，批准任免、批准罢免县（市）区人民检察院检察长职务。
提请或提名与具体人事事项
-/
def check_ca8334b4bb06_15 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "市人民检察院检察长" "提请" "批准任免、批准罢免县（市）区人民检察院检察长职务"
theorem rule_ca8334b4bb06_15 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ca8334b4bb06_15 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "市人民检察院检察长" "提请" "批准任免、批准罢免县（市）区人民检察院检察长职务" = true := by
  simp [check_ca8334b4bb06_15, and_assoc]
example : check_ca8334b4bb06_15 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ca8334b4bb06_15 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ca8334b4bb06_15 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ca8334b4bb06_15 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ca8334b4bb06_15 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第三十四条（节选）　市人大常委会会议对人事任免案、撤职案、批准罢免案和接受辞职决定的表决，采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_ca8334b4bb06_34 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "市人大常委会会议对人事任免案、撤职案、批准罢免案和接受辞职决定的表决" && !exceptionFound && verified "市人大常委会会议对人事任免案、撤职案、批准罢免案和接受辞职决定的表决" "采用" "无记名按表决器方式"
theorem rule_ca8334b4bb06_34 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ca8334b4bb06_34 s r linked exempt = true ↔ linked = true ∧ s "市人大常委会会议对人事任免案、撤职案、批准罢免案和接受辞职决定的表决" = true ∧ exempt = false ∧
    r "市人大常委会会议对人事任免案、撤职案、批准罢免案和接受辞职决定的表决" "采用" "无记名按表决器方式" = true := by
  simp [check_ca8334b4bb06_34, and_assoc]
example : check_ca8334b4bb06_34 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ca8334b4bb06_34 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ca8334b4bb06_34 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ca8334b4bb06_34 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ca8334b4bb06_34 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十四条（节选）　市人民代表大会主席团在代表中产生，由市人民代表大会常务委员会组成人员、各代表团团长和有关方面的代表组成。
组织构成及任职来源
-/
def check_ba56b5dabdff_14 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "市人民代表大会主席团在代表中产生" && !exceptionFound && verified "市人民代表大会常务委员会组成人员、各代表团团长和有关方面的代表" "组成" "市人民代表大会主席团在代表中产生"
theorem rule_ba56b5dabdff_14 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ba56b5dabdff_14 s r linked exempt = true ↔ linked = true ∧ s "市人民代表大会主席团在代表中产生" = true ∧ exempt = false ∧
    r "市人民代表大会常务委员会组成人员、各代表团团长和有关方面的代表" "组成" "市人民代表大会主席团在代表中产生" = true := by
  simp [check_ba56b5dabdff_14, and_assoc]
example : check_ba56b5dabdff_14 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ba56b5dabdff_14 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ba56b5dabdff_14 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ba56b5dabdff_14 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ba56b5dabdff_14 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
