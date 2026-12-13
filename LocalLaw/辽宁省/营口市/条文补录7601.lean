import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_0bcc604ae9f4_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_0bcc604ae9f4_6 (e : Evidence) :
    review check_0bcc604ae9f4_6 e = .fulfilled ∨ review check_0bcc604ae9f4_6 e = .exercised ∨
      review check_0bcc604ae9f4_6 e = .prohibited ↔ occurred check_0bcc604ae9f4_6 e :=
  event_iff check_0bcc604ae9f4_6 e
example : tests check_0bcc604ae9f4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十三条（节选）　市人民代表大会及其常务委员会立法工作经费应当列入财政预算。
正向行为及其限定核对
-/
def check_0bcc604ae9f4_13 : Rule :=
  ⟨"市人民代表大会及其常务委员会立法工作经费", .duty, none, "列入", "财政预算"⟩
theorem rule_0bcc604ae9f4_13 (e : Evidence) :
    review check_0bcc604ae9f4_13 e = .fulfilled ∨ review check_0bcc604ae9f4_13 e = .exercised ∨
      review check_0bcc604ae9f4_13 e = .prohibited ↔ occurred check_0bcc604ae9f4_13 e :=
  event_iff check_0bcc604ae9f4_13 e
example : tests check_0bcc604ae9f4_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十六条（节选）　地方性法规草案与市人民代表大会及常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_0bcc604ae9f4_26 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_0bcc604ae9f4_26 (e : Evidence) :
    review check_0bcc604ae9f4_26 e = .fulfilled ∨ review check_0bcc604ae9f4_26 e = .exercised ∨
      review check_0bcc604ae9f4_26 e = .prohibited ↔ occurred check_0bcc604ae9f4_26 e :=
  event_iff check_0bcc604ae9f4_26 e
example : tests check_0bcc604ae9f4_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第九条（节选）　开发利用地热水资源应当采用合理工艺，
正向行为及其限定核对
-/
def check_0b88e91d8f22_9 : Rule :=
  ⟨"开发利用地热水资源", .duty, none, "采用", "合理工艺"⟩
theorem rule_0b88e91d8f22_9 (e : Evidence) :
    review check_0b88e91d8f22_9 e = .fulfilled ∨ review check_0b88e91d8f22_9 e = .exercised ∨
      review check_0b88e91d8f22_9 e = .prohibited ↔ occurred check_0b88e91d8f22_9 e :=
  event_iff check_0b88e91d8f22_9 e
example : tests check_0b88e91d8f22_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第十六条（节选）　辽河老街历史文化街区核心保护范围内的不可移动文物和其他具有保护价值的建筑，应当保持原有的高度、体量、形式、造型和色彩。
正向行为及其限定核对
-/
def check_02d0249ae2b0_16 : Rule :=
  ⟨"辽河老街历史文化街区核心保护范围内的不可移动文物和其他具有保护价值的建筑，", .duty, none, "保持", "原有的高度、体量、形式、造型和色彩"⟩
theorem rule_02d0249ae2b0_16 (e : Evidence) :
    review check_02d0249ae2b0_16 e = .fulfilled ∨ review check_02d0249ae2b0_16 e = .exercised ∨
      review check_02d0249ae2b0_16 e = .prohibited ↔ occurred check_02d0249ae2b0_16 e :=
  event_iff check_02d0249ae2b0_16 e
example : tests check_02d0249ae2b0_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
