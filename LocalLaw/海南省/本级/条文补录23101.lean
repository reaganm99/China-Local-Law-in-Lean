import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第六条（节选）　根据省监察委员会主任的提名，任免省监察委员会副主任、委员。
提请或提名与具体人事事项
-/
def check_172da9795a45_6 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省监察委员会主任" "提名" "任免省监察委员会副主任、委员"
theorem rule_172da9795a45_6 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_172da9795a45_6 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省监察委员会主任" "提名" "任免省监察委员会副主任、委员" = true := by
  simp [check_172da9795a45_6, and_assoc]
example : check_172da9795a45_6 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_172da9795a45_6 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_172da9795a45_6 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_172da9795a45_6 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_172da9795a45_6 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三条（节选）　不设区的市、市辖区、县、自治县、乡、镇人民代表大会的代表，按选区由选民直接选出。
组织构成及任职来源
-/
def check_0c99e12c1a6d_3 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "不设区的市、市辖区、县、自治县、乡、镇人民代表大会的代表，按选区" && !exceptionFound && verified "选民" "直接选出" "不设区的市、市辖区、县、自治县、乡、镇人民代表大会的代表，按选区"
theorem rule_0c99e12c1a6d_3 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0c99e12c1a6d_3 s r linked exempt = true ↔ linked = true ∧ s "不设区的市、市辖区、县、自治县、乡、镇人民代表大会的代表，按选区" = true ∧ exempt = false ∧
    r "选民" "直接选出" "不设区的市、市辖区、县、自治县、乡、镇人民代表大会的代表，按选区" = true := by
  simp [check_0c99e12c1a6d_3, and_assoc]
example : check_0c99e12c1a6d_3 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0c99e12c1a6d_3 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0c99e12c1a6d_3 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0c99e12c1a6d_3 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0c99e12c1a6d_3 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
