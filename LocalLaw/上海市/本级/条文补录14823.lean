import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第二十五条（节选）　乘客应当遵守本条例和交通管理的规定，
正向行为及其限定核对
-/
def check_b73823c17155_25 : Rule :=
  ⟨"乘客", .duty, none, "遵守", "本条例和交通管理的规定"⟩
theorem rule_b73823c17155_25 (e : Evidence) :
    review check_b73823c17155_25 e = .fulfilled ∨ review check_b73823c17155_25 e = .exercised ∨
      review check_b73823c17155_25 e = .prohibited ↔ occurred check_b73823c17155_25 e :=
  event_iff check_b73823c17155_25 e
example : tests check_b73823c17155_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十八条（节选）　历史文化名镇保护范围内设置户外设施，应当符合相关规划的要求，
正向行为及其限定核对
-/
def check_7bb476508a3b_18 : Rule :=
  ⟨"历史文化名镇保护范围内设置户外设施，", .duty, none, "符合", "相关规划的要求"⟩
theorem rule_7bb476508a3b_18 (e : Evidence) :
    review check_7bb476508a3b_18 e = .fulfilled ∨ review check_7bb476508a3b_18 e = .exercised ∨
      review check_7bb476508a3b_18 e = .prohibited ↔ occurred check_7bb476508a3b_18 e :=
  event_iff check_7bb476508a3b_18 e
example : tests check_7bb476508a3b_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第八条（节选）　经营者不得擅自使用知名商品特有的名称、包装、装潢，
禁止行为明示修饰语核对
-/
def check_e8af45c92c0a_8 : Rule :=
  ⟨"经营者", .ban, (some "擅自"), "使用", "知名商品特有的名称、包装、装潢"⟩
theorem rule_e8af45c92c0a_8 (e : Evidence) :
    review check_e8af45c92c0a_8 e = .fulfilled ∨ review check_e8af45c92c0a_8 e = .exercised ∨
      review check_e8af45c92c0a_8 e = .prohibited ↔ occurred check_e8af45c92c0a_8 e :=
  event_iff check_e8af45c92c0a_8 e
example : tests check_e8af45c92c0a_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十七条（节选）　工会主席、副主席、委员或者工会筹建负责人对用人单位擅自变更劳动合同的，可以依法申请劳动仲裁，
可选行为及其限定核对
-/
def check_104aa92e6ec7_47 : Rule :=
  ⟨"工会主席、副主席、委员或者工会筹建负责人对用人单位擅自变更劳动合同的，", .option, (some "依法"), "申请", "劳动仲裁"⟩
theorem rule_104aa92e6ec7_47 (e : Evidence) :
    review check_104aa92e6ec7_47 e = .fulfilled ∨ review check_104aa92e6ec7_47 e = .exercised ∨
      review check_104aa92e6ec7_47 e = .prohibited ↔ occurred check_104aa92e6ec7_47 e :=
  event_iff check_104aa92e6ec7_47 e
example : tests check_104aa92e6ec7_47 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三十五条（节选）　禁止采用技术手段对胎儿进行性别鉴定。
禁止行为与对象同案核对
-/
def check_014077948906_35 : Rule :=
  ⟨"", .ban, none, "采用", "技术手段对胎儿进行性别鉴定"⟩
theorem rule_014077948906_35 (e : Evidence) :
    review check_014077948906_35 e = .fulfilled ∨ review check_014077948906_35 e = .exercised ∨
      review check_014077948906_35 e = .prohibited ↔ occurred check_014077948906_35 e :=
  event_iff check_014077948906_35 e
example : tests check_014077948906_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
