import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第七条（节选）　根据自治区监察委员会主任的提请，任免自治区监察委员会副主任、委员；
提请或提名与具体人事事项
-/
def check_0a61a79d654c_7 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "自治区监察委员会主任" "提请" "任免自治区监察委员会副主任、委员"
theorem rule_0a61a79d654c_7 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_7 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "自治区监察委员会主任" "提请" "任免自治区监察委员会副主任、委员" = true := by
  simp [check_0a61a79d654c_7, and_assoc]
example : check_0a61a79d654c_7 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_7 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_7 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_7 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_7 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第八条（节选）　根据主任会议提名，决定任免地区中级人民法院院长。
提请或提名与具体人事事项
-/
def check_0a61a79d654c_8 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提名" "决定任免地区中级人民法院院长"
theorem rule_0a61a79d654c_8 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_8 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提名" "决定任免地区中级人民法院院长" = true := by
  simp [check_0a61a79d654c_8, and_assoc]
example : check_0a61a79d654c_8 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_8 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_8 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_8 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_8 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第九条（节选）　根据自治区人民检察院检察长的提名，决定任免自治区人民检察院分院检察长。
提请或提名与具体人事事项
-/
def check_0a61a79d654c_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "自治区人民检察院检察长" "提名" "决定任免自治区人民检察院分院检察长"
theorem rule_0a61a79d654c_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_9 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "自治区人民检察院检察长" "提名" "决定任免自治区人民检察院分院检察长" = true := by
  simp [check_0a61a79d654c_9, and_assoc]
example : check_0a61a79d654c_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十一条（节选）　根据主任会议提名，任免自治区人民代表大会各专门委员会的个别副主任委员和部分委员。
提请或提名与具体人事事项
-/
def check_0a61a79d654c_11 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提名" "任免自治区人民代表大会各专门委员会的个别副主任委员和部分委员"
theorem rule_0a61a79d654c_11 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_11 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提名" "任免自治区人民代表大会各专门委员会的个别副主任委员和部分委员" = true := by
  simp [check_0a61a79d654c_11, and_assoc]
example : check_0a61a79d654c_11 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_11 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_11 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_11 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_11 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十三条（节选）　根据主任会议提名，任免自治区人大常委会副秘书长，办事机构和工作机构主任、副主任，自治区人大常委会地区工作委员会和兵团工作委员会主任、副主任、秘书长、委员。
提请或提名与具体人事事项
-/
def check_0a61a79d654c_13 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提名" "任免自治区人大常委会副秘书长"
theorem rule_0a61a79d654c_13 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_13 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提名" "任免自治区人大常委会副秘书长" = true := by
  simp [check_0a61a79d654c_13, and_assoc]
example : check_0a61a79d654c_13 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_13 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_13 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_13 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_13 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十条（节选）　对其他地方国家机关工作人员的任免，可分类进行合并表决。
投票表决方式与适用事项
-/
def check_0a61a79d654c_20 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "对其他地方国家机关工作人员的任免，可分类" && !exceptionFound && verified "对其他地方国家机关工作人员的任免，可分类" "进行" "合并表决"
theorem rule_0a61a79d654c_20 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_20 s r linked exempt = true ↔ linked = true ∧ s "对其他地方国家机关工作人员的任免，可分类" = true ∧ exempt = false ∧
    r "对其他地方国家机关工作人员的任免，可分类" "进行" "合并表决" = true := by
  simp [check_0a61a79d654c_20, and_assoc]
example : check_0a61a79d654c_20 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_20 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_20 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_20 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_20 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十一条（节选）　根据主任会议的提请，决定撤销自治区人民代表大会专门委员会个别副主任委员、委员职务。
提请或提名与具体人事事项
-/
def check_0a61a79d654c_31 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提请" "决定撤销自治区人民代表大会专门委员会个别副主任委员、委员职务"
theorem rule_0a61a79d654c_31 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_31 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提请" "决定撤销自治区人民代表大会专门委员会个别副主任委员、委员职务" = true := by
  simp [check_0a61a79d654c_31, and_assoc]
example : check_0a61a79d654c_31 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_31 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_31 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_31 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_31 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十三条（节选）　根据自治区监察委员会主任的提请，决定撤销自治区监察委员会副主任、委员；
提请或提名与具体人事事项
-/
def check_0a61a79d654c_33 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "自治区监察委员会主任" "提请" "决定撤销自治区监察委员会副主任、委员"
theorem rule_0a61a79d654c_33 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_33 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "自治区监察委员会主任" "提请" "决定撤销自治区监察委员会副主任、委员" = true := by
  simp [check_0a61a79d654c_33, and_assoc]
example : check_0a61a79d654c_33 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_33 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_33 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_33 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_33 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十四条（节选）　根据主任会议的提请，决定撤销地区中级人民法院院长的职务。
提请或提名与具体人事事项
-/
def check_0a61a79d654c_34 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提请" "决定撤销地区中级人民法院院长的职务"
theorem rule_0a61a79d654c_34 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_34 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提请" "决定撤销地区中级人民法院院长的职务" = true := by
  simp [check_0a61a79d654c_34, and_assoc]
example : check_0a61a79d654c_34 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_34 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_34 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_34 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_34 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十五条（节选）　根据自治区人民检察院检察长的提请，决定撤销自治区人民检察院副检察长、检察委员会委员、检察员职务；
提请或提名与具体人事事项
-/
def check_0a61a79d654c_35 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "自治区人民检察院检察长" "提请" "决定撤销自治区人民检察院副检察长、检察委员会委员、检察员职务"
theorem rule_0a61a79d654c_35 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_35 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "自治区人民检察院检察长" "提请" "决定撤销自治区人民检察院副检察长、检察委员会委员、检察员职务" = true := by
  simp [check_0a61a79d654c_35, and_assoc]
example : check_0a61a79d654c_35 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_35 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_35 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_35 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_35 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十六条（节选）　根据主任会议的提请，决定撤销自治区人大常委会副秘书长，办事机构和工作机构主任、副主任的职务。
提请或提名与具体人事事项
-/
def check_0a61a79d654c_36 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "本条共同前提及权限" && !exceptionFound && verified "主任会议" "提请" "决定撤销自治区人大常委会副秘书长"
theorem rule_0a61a79d654c_36 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_0a61a79d654c_36 s r linked exempt = true ↔ linked = true ∧ s "本条共同前提及权限" = true ∧ exempt = false ∧
    r "主任会议" "提请" "决定撤销自治区人大常委会副秘书长" = true := by
  simp [check_0a61a79d654c_36, and_assoc]
example : check_0a61a79d654c_36 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_0a61a79d654c_36 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_0a61a79d654c_36 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_0a61a79d654c_36 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_0a61a79d654c_36 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五十八条（节选）　自治区人民代表大会会议表决议案采用无记名按表决器方式。
投票表决方式与适用事项
-/
def check_f8fbae7d799a_58 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "自治区人民代表大会会议表决议案" && !exceptionFound && verified "自治区人民代表大会会议表决议案" "采用" "无记名按表决器方式"
theorem rule_f8fbae7d799a_58 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_f8fbae7d799a_58 s r linked exempt = true ↔ linked = true ∧ s "自治区人民代表大会会议表决议案" = true ∧ exempt = false ∧
    r "自治区人民代表大会会议表决议案" "采用" "无记名按表决器方式" = true := by
  simp [check_f8fbae7d799a_58, and_assoc]
example : check_f8fbae7d799a_58 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_f8fbae7d799a_58 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_f8fbae7d799a_58 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_f8fbae7d799a_58 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_f8fbae7d799a_58 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二条（节选）　县、自治县、不设区的市、市辖区、乡、民族乡、镇的人民代表大会的代表，由选民直接选出。
组织构成及任职来源
-/
def check_2661f2031802_2 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "县、自治县、不设区的市、市辖区、乡、民族乡、镇的人民代表大会的代表" && !exceptionFound && verified "选民" "直接选出" "县、自治县、不设区的市、市辖区、乡、民族乡、镇的人民代表大会的代表"
theorem rule_2661f2031802_2 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_2661f2031802_2 s r linked exempt = true ↔ linked = true ∧ s "县、自治县、不设区的市、市辖区、乡、民族乡、镇的人民代表大会的代表" = true ∧ exempt = false ∧
    r "选民" "直接选出" "县、自治县、不设区的市、市辖区、乡、民族乡、镇的人民代表大会的代表" = true := by
  simp [check_2661f2031802_2, and_assoc]
example : check_2661f2031802_2 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_2661f2031802_2 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_2661f2031802_2 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_2661f2031802_2 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_2661f2031802_2 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第九条（节选）　自治区、州（市、地）科协由同级学会、协会、研究会和下一级科协、科协基层组织组成。
组织构成及任职来源
-/
def check_ea2f880d44ee_9 (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "自治区、州（市、地）科协" && !exceptionFound && verified "同级学会、协会、研究会和下一级科协、科协基层组织" "组成" "自治区、州（市、地）科协"
theorem rule_ea2f880d44ee_9 (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_ea2f880d44ee_9 s r linked exempt = true ↔ linked = true ∧ s "自治区、州（市、地）科协" = true ∧ exempt = false ∧
    r "同级学会、协会、研究会和下一级科协、科协基层组织" "组成" "自治区、州（市、地）科协" = true := by
  simp [check_ea2f880d44ee_9, and_assoc]
example : check_ea2f880d44ee_9 (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_ea2f880d44ee_9 (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_ea2f880d44ee_9 (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_ea2f880d44ee_9 (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_ea2f880d44ee_9 (fun _ => true) (fun _ _ _ => true) true true = false := rfl

end LocalLaw.Supplement
