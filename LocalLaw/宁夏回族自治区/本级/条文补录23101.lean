import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第十八条（节选）　根据自治区主席的提请，决定撤销个别副主席和自治区人民政府其他组成人员的职务。
提请或提名与具体人事事项
-/
def check_68a99bfa92ab_18 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "自治区主席" "提请" "决定撤销个别副主席和自治区人民政府其他组成人员的职务"
theorem rule_68a99bfa92ab_18 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_68a99bfa92ab_18 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "自治区主席" "提请" "决定撤销个别副主席和自治区人民政府其他组成人员的职务" = true := by
  simp [check_68a99bfa92ab_18, and_assoc]
example : check_68a99bfa92ab_18 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_68a99bfa92ab_18 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_68a99bfa92ab_18 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_68a99bfa92ab_18 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_68a99bfa92ab_18 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第四十四条（节选）　常务委员会表决议案，采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_aff1184042ef_44 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "常务委员会表决议案" && !exceptionFound && verified "常务委员会表决议案" "采用" "无记名按表决器方式"
theorem rule_aff1184042ef_44 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_aff1184042ef_44 s r linked exempt = true ↔ linked = true ∧ s "常务委员会表决议案" = true ∧ exempt = false ∧
    r "常务委员会表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_aff1184042ef_44, and_assoc]
example : check_aff1184042ef_44 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_aff1184042ef_44 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_aff1184042ef_44 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_aff1184042ef_44 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_aff1184042ef_44 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十四条（节选）　罢免代表采用无记名投票的表决方式。
投票表决方式与适用事项
-/
def check_da67b11b6fa3_54 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免代表" && !exceptionFound && verified "罢免代表" "采用" "无记名投票的表决方式"
theorem rule_da67b11b6fa3_54 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_da67b11b6fa3_54 s r linked exempt = true ↔ linked = true ∧ s "罢免代表" = true ∧ exempt = false ∧
    r "罢免代表" "采用" "无记名投票的表决方式" = true := by
  simp [check_da67b11b6fa3_54, and_assoc]
example : check_da67b11b6fa3_54 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_da67b11b6fa3_54 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_da67b11b6fa3_54 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_da67b11b6fa3_54 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_da67b11b6fa3_54 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
