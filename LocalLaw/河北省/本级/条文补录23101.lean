import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第八条（节选）　根据省监察委员会主任的提名，任免省监察委员会副主任、委员。
提请或提名与具体人事事项
-/
def check_ed6cacded8fd_8 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省监察委员会主任" "提名" "任免省监察委员会副主任、委员"
theorem rule_ed6cacded8fd_8 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ed6cacded8fd_8 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省监察委员会主任" "提名" "任免省监察委员会副主任、委员" = true := by
  simp [check_ed6cacded8fd_8, and_assoc]
example : check_ed6cacded8fd_8 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ed6cacded8fd_8 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ed6cacded8fd_8 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ed6cacded8fd_8 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ed6cacded8fd_8 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第九条（节选）　根据省高级人民法院院长的提名，任免省高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，任免石家庄铁路运输法院院长、副院长、庭长、副庭长、审判委员会委员、审判员。
提请或提名与具体人事事项
-/
def check_ed6cacded8fd_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省高级人民法院院长" "提名" "任免省高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员"
theorem rule_ed6cacded8fd_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ed6cacded8fd_9 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省高级人民法院院长" "提名" "任免省高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员" = true := by
  simp [check_ed6cacded8fd_9, and_assoc]
example : check_ed6cacded8fd_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ed6cacded8fd_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ed6cacded8fd_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ed6cacded8fd_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ed6cacded8fd_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第十条（节选）　根据省人民检察院检察长的提名，任免省人民检察院副检察长、检察委员会委员、检察员，任免石家庄铁路运输检察院检察长、副检察长、检察委员会委员、检察员；
提请或提名与具体人事事项
-/
def check_ed6cacded8fd_10 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "省人民检察院检察长" "提名" "任免省人民检察院副检察长、检察委员会委员、检察员"
theorem rule_ed6cacded8fd_10 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ed6cacded8fd_10 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "省人民检察院检察长" "提名" "任免省人民检察院副检察长、检察委员会委员、检察员" = true := by
  simp [check_ed6cacded8fd_10, and_assoc]
example : check_ed6cacded8fd_10 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ed6cacded8fd_10 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ed6cacded8fd_10 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ed6cacded8fd_10 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ed6cacded8fd_10 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十五条（节选）　省人民代表大会会议表决议案、决议、决定，采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_e331197abdc3_65 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "省人民代表大会会议表决议案、决议、决定" && !exceptionFound && verified "省人民代表大会会议表决议案、决议、决定" "采用" "无记名按表决器方式"
theorem rule_e331197abdc3_65 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_e331197abdc3_65 s r linked exempt = true ↔ linked = true ∧ s "省人民代表大会会议表决议案、决议、决定" = true ∧ exempt = false ∧
    r "省人民代表大会会议表决议案、决议、决定" "采用" "无记名按表决器方式" = true := by
  simp [check_e331197abdc3_65, and_assoc]
example : check_e331197abdc3_65 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_e331197abdc3_65 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_e331197abdc3_65 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_e331197abdc3_65 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_e331197abdc3_65 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第七条（节选）　自治县的选举委员会主任，由实行区域自治的少数民族干部担任；
组织构成及任职来源
-/
def check_8cc259167bfe_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "自治县的选举委员会主任" && !exceptionFound && verified "实行区域自治的少数民族干部" "担任" "自治县的选举委员会主任"
theorem rule_8cc259167bfe_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_8cc259167bfe_7 s r linked exempt = true ↔ linked = true ∧ s "自治县的选举委员会主任" = true ∧ exempt = false ∧
    r "实行区域自治的少数民族干部" "担任" "自治县的选举委员会主任" = true := by
  simp [check_8cc259167bfe_7, and_assoc]
example : check_8cc259167bfe_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_8cc259167bfe_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_8cc259167bfe_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_8cc259167bfe_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_8cc259167bfe_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
