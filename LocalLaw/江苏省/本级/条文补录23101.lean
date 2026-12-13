import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六十六条（节选）　大会全体会议表决议案、决议、决定、办法，采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_294b2a91c307_66 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "大会全体会议表决议案、决议、决定、办法" && !exceptionFound && verified "大会全体会议表决议案、决议、决定、办法" "采用" "无记名按表决器方式"
theorem rule_294b2a91c307_66 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_294b2a91c307_66 s r linked exempt = true ↔ linked = true ∧ s "大会全体会议表决议案、决议、决定、办法" = true ∧ exempt = false ∧
    r "大会全体会议表决议案、决议、决定、办法" "采用" "无记名按表决器方式" = true := by
  simp [check_294b2a91c307_66, and_assoc]
example : check_294b2a91c307_66 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_294b2a91c307_66 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_294b2a91c307_66 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_294b2a91c307_66 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_294b2a91c307_66 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第七条（节选）　根据监察委员会主任的提名，任免本级监察委员会副主任、委员。
提请或提名与具体人事事项
-/
def check_b945cfbd49e3_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "监察委员会主任" "提名" "任免本级监察委员会副主任、委员"
theorem rule_b945cfbd49e3_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_b945cfbd49e3_7 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "监察委员会主任" "提名" "任免本级监察委员会副主任、委员" = true := by
  simp [check_b945cfbd49e3_7, and_assoc]
example : check_b945cfbd49e3_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_b945cfbd49e3_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_b945cfbd49e3_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_b945cfbd49e3_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_b945cfbd49e3_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第八条（节选）　根据人民法院院长的提名，任免本级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，以及应当由本级人大常委会任免的有关人民法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。
提请或提名与具体人事事项
-/
def check_b945cfbd49e3_8 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "人民法院院长" "提名" "任免本级人民法院副院长、审判委员会委员、庭长、副庭长、审判员"
theorem rule_b945cfbd49e3_8 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_b945cfbd49e3_8 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "人民法院院长" "提名" "任免本级人民法院副院长、审判委员会委员、庭长、副庭长、审判员" = true := by
  simp [check_b945cfbd49e3_8, and_assoc]
example : check_b945cfbd49e3_8 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_b945cfbd49e3_8 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_b945cfbd49e3_8 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_b945cfbd49e3_8 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_b945cfbd49e3_8 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第九条（节选）　根据人民检察院检察长的提名，任免本级人民检察院副检察长、检察委员会委员、检察员，以及应当由本级人大常委会任免的有关人民检察院检察长、副检察长、检察委员会委员、检察员。
提请或提名与具体人事事项
-/
def check_b945cfbd49e3_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "人民检察院检察长" "提名" "任免本级人民检察院副检察长、检察委员会委员、检察员"
theorem rule_b945cfbd49e3_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_b945cfbd49e3_9 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "人民检察院检察长" "提名" "任免本级人民检察院副检察长、检察委员会委员、检察员" = true := by
  simp [check_b945cfbd49e3_9, and_assoc]
example : check_b945cfbd49e3_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_b945cfbd49e3_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_b945cfbd49e3_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_b945cfbd49e3_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_b945cfbd49e3_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第十二条（节选）　常务理事会由理事会民主选举产生的常务理事组成，对理事会负责并接受其监督。
组织构成及任职来源
-/
def check_b65dfe32da79_12 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "常务理事会" && !exceptionFound && verified "理事会民主选举产生的常务理事" "组成" "常务理事会"
theorem rule_b65dfe32da79_12 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_b65dfe32da79_12 s r linked exempt = true ↔ linked = true ∧ s "常务理事会" = true ∧ exempt = false ∧
    r "理事会民主选举产生的常务理事" "组成" "常务理事会" = true := by
  simp [check_b65dfe32da79_12, and_assoc]
example : check_b65dfe32da79_12 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_b65dfe32da79_12 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_b65dfe32da79_12 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_b65dfe32da79_12 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_b65dfe32da79_12 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
