import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三条（节选）　主任会议由常务委员会主任、副主任和秘书长组成。
组织构成及任职来源
-/
def check_896b435b3e96_3 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "主任会议" && !exceptionFound && verified "常务委员会主任、副主任和秘书长" "组成" "主任会议"
theorem rule_896b435b3e96_3 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_896b435b3e96_3 s r linked exempt = true ↔ linked = true ∧ s "主任会议" = true ∧ exempt = false ∧
    r "常务委员会主任、副主任和秘书长" "组成" "主任会议" = true := by
  simp [check_896b435b3e96_3, and_assoc]
example : check_896b435b3e96_3 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_896b435b3e96_3 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_896b435b3e96_3 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_896b435b3e96_3 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_896b435b3e96_3 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十七条（节选）　决定副省长的个别任免和决定省人民政府秘书长、厅长、委员会主任等政府组成人员的任免，由省长提名。
组织构成及任职来源
-/
def check_9dd387639822_17 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "决定副省长的个别任免和决定省人民政府秘书长、厅长、委员会主任等政府组成人员的任免" && !exceptionFound && verified "省长" "提名" "决定副省长的个别任免和决定省人民政府秘书长、厅长、委员会主任等政府组成人员的任免"
theorem rule_9dd387639822_17 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9dd387639822_17 s r linked exempt = true ↔ linked = true ∧ s "决定副省长的个别任免和决定省人民政府秘书长、厅长、委员会主任等政府组成人员的任免" = true ∧ exempt = false ∧
    r "省长" "提名" "决定副省长的个别任免和决定省人民政府秘书长、厅长、委员会主任等政府组成人员的任免" = true := by
  simp [check_9dd387639822_17, and_assoc]
example : check_9dd387639822_17 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9dd387639822_17 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9dd387639822_17 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9dd387639822_17 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9dd387639822_17 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第四十一条（节选）　省人大常委会会议表决人事任免名单和接受辞职决定时，采用无记名按表决器方式，如表决器系统在使用中发生故障，改用举手方式表决。
投票表决方式与适用事项
-/
def check_9dd387639822_41 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "省人大常委会会议表决人事任免名单和接受辞职决定时" && !exceptionFound && verified "省人大常委会会议表决人事任免名单和接受辞职决定时" "采用" "无记名按表决器方式"
theorem rule_9dd387639822_41 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_9dd387639822_41 s r linked exempt = true ↔ linked = true ∧ s "省人大常委会会议表决人事任免名单和接受辞职决定时" = true ∧ exempt = false ∧
    r "省人大常委会会议表决人事任免名单和接受辞职决定时" "采用" "无记名按表决器方式" = true := by
  simp [check_9dd387639822_41, and_assoc]
example : check_9dd387639822_41 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_9dd387639822_41 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_9dd387639822_41 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_9dd387639822_41 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_9dd387639822_41 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第六十九条（节选）　大会全体会议表决议案，采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_d63fdf5fb53d_69 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "大会全体会议表决议案" && !exceptionFound && verified "大会全体会议表决议案" "采用" "无记名按表决器方式"
theorem rule_d63fdf5fb53d_69 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_d63fdf5fb53d_69 s r linked exempt = true ↔ linked = true ∧ s "大会全体会议表决议案" = true ∧ exempt = false ∧
    r "大会全体会议表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_d63fdf5fb53d_69, and_assoc]
example : check_d63fdf5fb53d_69 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_d63fdf5fb53d_69 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_d63fdf5fb53d_69 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_d63fdf5fb53d_69 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_d63fdf5fb53d_69 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第七条（节选）　其中，用少数民族语言文字授课的学校，主要行政领导由少数民族人员担任。
组织构成及任职来源
-/
def check_6fad89b6f5e2_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "其中，用少数民族语言文字授课的学校，主要行政领导" && !exceptionFound && verified "少数民族人员" "担任" "其中，用少数民族语言文字授课的学校，主要行政领导"
theorem rule_6fad89b6f5e2_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_6fad89b6f5e2_7 s r linked exempt = true ↔ linked = true ∧ s "其中，用少数民族语言文字授课的学校，主要行政领导" = true ∧ exempt = false ∧
    r "少数民族人员" "担任" "其中，用少数民族语言文字授课的学校，主要行政领导" = true := by
  simp [check_6fad89b6f5e2_7, and_assoc]
example : check_6fad89b6f5e2_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_6fad89b6f5e2_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_6fad89b6f5e2_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_6fad89b6f5e2_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_6fad89b6f5e2_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第八条（节选）　县级科协由所属科学技术团体和基层科协组织组成。
组织构成及任职来源
-/
def check_574836463789_8 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "县级科协" && !exceptionFound && verified "所属科学技术团体和基层科协组织" "组成" "县级科协"
theorem rule_574836463789_8 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_574836463789_8 s r linked exempt = true ↔ linked = true ∧ s "县级科协" = true ∧ exempt = false ∧
    r "所属科学技术团体和基层科协组织" "组成" "县级科协" = true := by
  simp [check_574836463789_8, and_assoc]
example : check_574836463789_8 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_574836463789_8 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_574836463789_8 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_574836463789_8 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_574836463789_8 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
