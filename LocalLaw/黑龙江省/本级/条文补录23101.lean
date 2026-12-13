import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第七条（节选）　根据省监察委员会主任提名，任免省监察委员会副主任、委员，大兴安岭地区监察委员会主任、副主任、委员。
提请或提名与具体人事事项
-/
def check_95416d903dba_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省监察委员会主任" "提名" "任免省监察委员会副主任、委员"
theorem rule_95416d903dba_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_95416d903dba_7 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省监察委员会主任" "提名" "任免省监察委员会副主任、委员" = true := by
  simp [check_95416d903dba_7, and_assoc]
example : check_95416d903dba_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_95416d903dba_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_95416d903dba_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_95416d903dba_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_95416d903dba_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第八条（节选）　根据省高级人民法院院长提名，任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，大兴安岭地区中级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，农垦、林区、铁路运输中级人民法院和基层人民法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。
提请或提名与具体人事事项
-/
def check_95416d903dba_8 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省高级人民法院院长" "提名" "任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员"
theorem rule_95416d903dba_8 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_95416d903dba_8 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省高级人民法院院长" "提名" "任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员" = true := by
  simp [check_95416d903dba_8, and_assoc]
example : check_95416d903dba_8 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_95416d903dba_8 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_95416d903dba_8 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_95416d903dba_8 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_95416d903dba_8 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第九条（节选）　根据省人民检察院检察长提名，任免省人民检察院副检察长、检察委员会委员、检察员，省人民检察院大兴安岭分院副检察长、检察委员会委员、检察员，农垦、林区、铁路运输分院和基层人民检察院检察长、副检察长、检察委员会委员、检察员；
提请或提名与具体人事事项
-/
def check_95416d903dba_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省人民检察院检察长" "提名" "任免省人民检察院副检察长、检察委员会委员、检察员"
theorem rule_95416d903dba_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_95416d903dba_9 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省人民检察院检察长" "提名" "任免省人民检察院副检察长、检察委员会委员、检察员" = true := by
  simp [check_95416d903dba_9, and_assoc]
example : check_95416d903dba_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_95416d903dba_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_95416d903dba_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_95416d903dba_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_95416d903dba_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十六条（节选）　全体会议和预备会议表决采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_812790524f39_66 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "全体会议和预备会议表决" && !exceptionFound && verified "全体会议和预备会议表决" "采用" "无记名按表决器方式"
theorem rule_812790524f39_66 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_812790524f39_66 s r linked exempt = true ↔ linked = true ∧ s "全体会议和预备会议表决" = true ∧ exempt = false ∧
    r "全体会议和预备会议表决" "采用" "无记名按表决器方式" = true := by
  simp [check_812790524f39_66, and_assoc]
example : check_812790524f39_66 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_812790524f39_66 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_812790524f39_66 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_812790524f39_66 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_812790524f39_66 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第十三条（节选）　民族自治地方的选举委员会主任，由实行民族自治的少数民族干部担任；
组织构成及任职来源
-/
def check_187968d4aeae_13 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "民族自治地方的选举委员会主任" && !exceptionFound && verified "实行民族自治的少数民族干部" "担任" "民族自治地方的选举委员会主任"
theorem rule_187968d4aeae_13 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_187968d4aeae_13 s r linked exempt = true ↔ linked = true ∧ s "民族自治地方的选举委员会主任" = true ∧ exempt = false ∧
    r "实行民族自治的少数民族干部" "担任" "民族自治地方的选举委员会主任" = true := by
  simp [check_187968d4aeae_13, and_assoc]
example : check_187968d4aeae_13 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_187968d4aeae_13 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_187968d4aeae_13 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_187968d4aeae_13 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_187968d4aeae_13 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
