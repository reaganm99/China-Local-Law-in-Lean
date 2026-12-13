import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四条（节选）　自治州立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_f8464127ec6a_4 : Rule :=
  ⟨"自治州立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_f8464127ec6a_4 (e : Evidence) :
    review check_f8464127ec6a_4 e = .fulfilled ∨ review check_f8464127ec6a_4 e = .exercised ∨
      review check_f8464127ec6a_4 e = .prohibited ↔ occurred check_f8464127ec6a_4 e :=
  event_iff check_f8464127ec6a_4 e
example : tests check_f8464127ec6a_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第五条（节选）　自治州立法应当适应改革需要，
正向行为及其限定核对
-/
def check_f8464127ec6a_5 : Rule :=
  ⟨"自治州立法", .duty, none, "适应", "改革需要"⟩
theorem rule_f8464127ec6a_5 (e : Evidence) :
    review check_f8464127ec6a_5 e = .fulfilled ∨ review check_f8464127ec6a_5 e = .exercised ∨
      review check_f8464127ec6a_5 e = .prohibited ↔ occurred check_f8464127ec6a_5 e :=
  event_iff check_f8464127ec6a_5 e
example : tests check_f8464127ec6a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第八条（节选）　自治州立法活动所需经费应当列入本级财政预算。
正向行为及其限定核对
-/
def check_f8464127ec6a_8 : Rule :=
  ⟨"自治州立法活动所需经费", .duty, none, "列入", "本级财政预算"⟩
theorem rule_f8464127ec6a_8 (e : Evidence) :
    review check_f8464127ec6a_8 e = .fulfilled ∨ review check_f8464127ec6a_8 e = .exercised ∨
      review check_f8464127ec6a_8 e = .prohibited ↔ occurred check_f8464127ec6a_8 e :=
  event_iff check_f8464127ec6a_8 e
example : tests check_f8464127ec6a_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十四条（节选）　法规草案有关内容与自治州人民代表大会及其常务委员会制定的其他地方性法规、自治条例和单行条例规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_f8464127ec6a_44 : Rule :=
  ⟨"法规草案有关内容与自治州人民代表大会及其常务委员会制定的其他地方性法规、自治条例和单行条例规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_f8464127ec6a_44 (e : Evidence) :
    review check_f8464127ec6a_44 e = .fulfilled ∨ review check_f8464127ec6a_44 e = .exercised ∨
      review check_f8464127ec6a_44 e = .prohibited ↔ occurred check_f8464127ec6a_44 e :=
  event_iff check_f8464127ec6a_44 e
example : tests check_f8464127ec6a_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
