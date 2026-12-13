import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十四条（节选）　预备会议、主席团会议、全体会议进行表决采用无记名按电子表决器方式，表决器系统无法使用的，采用举手方式。
投票表决方式与适用事项
-/
def check_0e2a86c0d302_64 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "预备会议、主席团会议、全体会议进行表决" && !exceptionFound && verified "预备会议、主席团会议、全体会议进行表决" "采用" "无记名按电子表决器方式"
theorem rule_0e2a86c0d302_64 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0e2a86c0d302_64 s r linked exempt = true ↔ linked = true ∧ s "预备会议、主席团会议、全体会议进行表决" = true ∧ exempt = false ∧
    r "预备会议、主席团会议、全体会议进行表决" "采用" "无记名按电子表决器方式" = true := by
  simp [check_0e2a86c0d302_64, and_assoc]
example : check_0e2a86c0d302_64 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0e2a86c0d302_64 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0e2a86c0d302_64 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0e2a86c0d302_64 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0e2a86c0d302_64 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十六条（节选）　罢免代表采用无记名的表决方式。
投票表决方式与适用事项
-/
def check_4d4f4eb0ccae_56 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免代表" && !exceptionFound && verified "罢免代表" "采用" "无记名的表决方式"
theorem rule_4d4f4eb0ccae_56 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_4d4f4eb0ccae_56 s r linked exempt = true ↔ linked = true ∧ s "罢免代表" = true ∧ exempt = false ∧
    r "罢免代表" "采用" "无记名的表决方式" = true := by
  simp [check_4d4f4eb0ccae_56, and_assoc]
example : check_4d4f4eb0ccae_56 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_4d4f4eb0ccae_56 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_4d4f4eb0ccae_56 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_4d4f4eb0ccae_56 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_4d4f4eb0ccae_56 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三十三条（节选）　代表联络站站长由乡、镇的人民代表大会主席、县（市、区）人民代表大会常务委员会街道工作委员会主任担任，负责代表联络站的全面工作。
组织构成及任职来源
-/
def check_7c3410b654ad_33 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "代表联络站站长" && !exceptionFound && verified "乡、镇的人民代表大会主席、县（市、区）人民代表大会常务委员会街道工作委员会主任" "担任" "代表联络站站长"
theorem rule_7c3410b654ad_33 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_7c3410b654ad_33 s r linked exempt = true ↔ linked = true ∧ s "代表联络站站长" = true ∧ exempt = false ∧
    r "乡、镇的人民代表大会主席、县（市、区）人民代表大会常务委员会街道工作委员会主任" "担任" "代表联络站站长" = true := by
  simp [check_7c3410b654ad_33, and_assoc]
example : check_7c3410b654ad_33 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_7c3410b654ad_33 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_7c3410b654ad_33 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_7c3410b654ad_33 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_7c3410b654ad_33 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
