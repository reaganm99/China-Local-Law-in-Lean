import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第四条（节选）　地方立法应当严格遵循宪法和《中华人民共和国立法法》的各项基本原则，
正向行为及其限定核对
-/
def check_650a97aa7304_4 : Rule :=
  ⟨"地方立法", .duty, (some "严格"), "遵循", "宪法和《中华人民共和国立法法》的各项基本原则"⟩
theorem rule_650a97aa7304_4 (e : Evidence) :
    review check_650a97aa7304_4 e = .fulfilled ∨ review check_650a97aa7304_4 e = .exercised ∨
      review check_650a97aa7304_4 e = .prohibited ↔ occurred check_650a97aa7304_4 e :=
  event_iff check_650a97aa7304_4 e
example : tests check_650a97aa7304_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十五条（节选）　法规草案应当符合立法技术规范要求，
正向行为及其限定核对
-/
def check_650a97aa7304_15 : Rule :=
  ⟨"法规草案", .duty, none, "符合", "立法技术规范要求"⟩
theorem rule_650a97aa7304_15 (e : Evidence) :
    review check_650a97aa7304_15 e = .fulfilled ∨ review check_650a97aa7304_15 e = .exercised ∨
      review check_650a97aa7304_15 e = .prohibited ↔ occurred check_650a97aa7304_15 e :=
  event_iff check_650a97aa7304_15 e
example : tests check_650a97aa7304_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十六条（节选）　立法项目经费应当列入市本级年度财政预算。
正向行为及其限定核对
-/
def check_650a97aa7304_16 : Rule :=
  ⟨"立法项目经费", .duty, none, "列入", "市本级年度财政预算"⟩
theorem rule_650a97aa7304_16 (e : Evidence) :
    review check_650a97aa7304_16 e = .fulfilled ∨ review check_650a97aa7304_16 e = .exercised ∨
      review check_650a97aa7304_16 e = .prohibited ↔ occurred check_650a97aa7304_16 e :=
  event_iff check_650a97aa7304_16 e
example : tests check_650a97aa7304_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第五十三条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_650a97aa7304_53 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_650a97aa7304_53 (e : Evidence) :
    review check_650a97aa7304_53 e = .fulfilled ∨ review check_650a97aa7304_53 e = .exercised ∨
      review check_650a97aa7304_53 e = .prohibited ↔ occurred check_650a97aa7304_53 e :=
  event_iff check_650a97aa7304_53 e
example : tests check_650a97aa7304_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第六条（节选）　城市防洪排涝工作经费应当列入市、县（市、区）财政年度预算，
正向行为及其限定核对
-/
def check_1d6a08926a99_6 : Rule :=
  ⟨"城市防洪排涝工作经费", .duty, none, "列入", "市、县（市、区）财政年度预算"⟩
theorem rule_1d6a08926a99_6 (e : Evidence) :
    review check_1d6a08926a99_6 e = .fulfilled ∨ review check_1d6a08926a99_6 e = .exercised ∨
      review check_1d6a08926a99_6 e = .prohibited ↔ occurred check_1d6a08926a99_6 e :=
  event_iff check_1d6a08926a99_6 e
example : tests check_1d6a08926a99_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第十六条（节选）　架空管线的设置应当符合城市容貌标准和有关规范要求，
正向行为及其限定核对
-/
def check_0d5594b6f57e_16 : Rule :=
  ⟨"架空管线的设置", .duty, none, "符合", "城市容貌标准和有关规范要求"⟩
theorem rule_0d5594b6f57e_16 (e : Evidence) :
    review check_0d5594b6f57e_16 e = .fulfilled ∨ review check_0d5594b6f57e_16 e = .exercised ∨
      review check_0d5594b6f57e_16 e = .prohibited ↔ occurred check_0d5594b6f57e_16 e :=
  event_iff check_0d5594b6f57e_16 e
example : tests check_0d5594b6f57e_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
