import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二条（节选）　乡、民族乡、镇人民代表大会由选民直接选举代表组成，对人民负责，受人民监督。
组织构成及任职来源
-/
def check_9b97a36c3f65_2 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "乡、民族乡、镇人民代表大会" && !exceptionFound && verified "选民直接选举代表" "组成" "乡、民族乡、镇人民代表大会"
theorem rule_9b97a36c3f65_2 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9b97a36c3f65_2 s r linked exempt = true ↔ linked = true ∧ s "乡、民族乡、镇人民代表大会" = true ∧ exempt = false ∧
    r "选民直接选举代表" "组成" "乡、民族乡、镇人民代表大会" = true := by
  simp [check_9b97a36c3f65_2, and_assoc]
example : check_9b97a36c3f65_2 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9b97a36c3f65_2 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9b97a36c3f65_2 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9b97a36c3f65_2 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9b97a36c3f65_2 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十三条（节选）　决定代理职务，决定任命个别副省长、省人民政府秘书长、厅长、委员会主任等省政府组成人员，任命省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长，使用表决器或者采用无记名投票方式逐个表决。
投票表决方式与适用事项
-/
def check_68dd06430c95_33 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "决定代理职务，决定任命个别副省长、省人民政府秘书长、厅长、委员会主任等省政府组成人员，任命省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长，使用表决器或者" && !exceptionFound && verified "决定代理职务，决定任命个别副省长、省人民政府秘书长、厅长、委员会主任等省政府组成人员，任命省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长，使用表决器或者" "采用" "无记名投票方式逐个表决"
theorem rule_68dd06430c95_33 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_68dd06430c95_33 s r linked exempt = true ↔ linked = true ∧ s "决定代理职务，决定任命个别副省长、省人民政府秘书长、厅长、委员会主任等省政府组成人员，任命省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长，使用表决器或者" = true ∧ exempt = false ∧
    r "决定代理职务，决定任命个别副省长、省人民政府秘书长、厅长、委员会主任等省政府组成人员，任命省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长，使用表决器或者" "采用" "无记名投票方式逐个表决" = true := by
  simp [check_68dd06430c95_33, and_assoc]
example : check_68dd06430c95_33 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_68dd06430c95_33 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_68dd06430c95_33 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_68dd06430c95_33 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_68dd06430c95_33 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第六十四条（节选）　会议表决议案，采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_b84ce2eb02a2_64 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "会议表决议案" && !exceptionFound && verified "会议表决议案" "采用" "无记名按表决器方式"
theorem rule_b84ce2eb02a2_64 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_b84ce2eb02a2_64 s r linked exempt = true ↔ linked = true ∧ s "会议表决议案" = true ∧ exempt = false ∧
    r "会议表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_b84ce2eb02a2_64, and_assoc]
example : check_b84ce2eb02a2_64 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_b84ce2eb02a2_64 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_b84ce2eb02a2_64 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_b84ce2eb02a2_64 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_b84ce2eb02a2_64 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第六十条（节选）　罢免代表采用无记名的表决方式。
投票表决方式与适用事项
-/
def check_3f133be2ef77_60 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "罢免代表" && !exceptionFound && verified "罢免代表" "采用" "无记名的表决方式"
theorem rule_3f133be2ef77_60 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_3f133be2ef77_60 s r linked exempt = true ↔ linked = true ∧ s "罢免代表" = true ∧ exempt = false ∧
    r "罢免代表" "采用" "无记名的表决方式" = true := by
  simp [check_3f133be2ef77_60, and_assoc]
example : check_3f133be2ef77_60 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_3f133be2ef77_60 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_3f133be2ef77_60 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_3f133be2ef77_60 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_3f133be2ef77_60 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第二十八条（节选）　医学技术鉴定委员会组成人员由卫生健康行政部门提名，经同级人民政府聘任并报上一级人民政府卫生健康行政部门备案。
组织构成及任职来源
-/
def check_6fb228e6e27c_28 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "医学技术鉴定委员会组成人员" && !exceptionFound && verified "卫生健康行政部门" "提名" "医学技术鉴定委员会组成人员"
theorem rule_6fb228e6e27c_28 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_6fb228e6e27c_28 s r linked exempt = true ↔ linked = true ∧ s "医学技术鉴定委员会组成人员" = true ∧ exempt = false ∧
    r "卫生健康行政部门" "提名" "医学技术鉴定委员会组成人员" = true := by
  simp [check_6fb228e6e27c_28, and_assoc]
example : check_6fb228e6e27c_28 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_6fb228e6e27c_28 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_6fb228e6e27c_28 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_6fb228e6e27c_28 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_6fb228e6e27c_28 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
