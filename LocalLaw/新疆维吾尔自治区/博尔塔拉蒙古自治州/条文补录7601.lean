import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十一条（节选）　自治州人民代表大会及其常务委员会立法所需经费，应当列入本级财政预算予以保障。
正向行为及其限定核对
-/
def check_1d541eeecafa_11 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会立法所需经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_1d541eeecafa_11 (e : Evidence) :
    review check_1d541eeecafa_11 e = .fulfilled ∨ review check_1d541eeecafa_11 e = .exercised ∨
      review check_1d541eeecafa_11 e = .prohibited ↔ occurred check_1d541eeecafa_11 e :=
  event_iff check_1d541eeecafa_11 e
example : tests check_1d541eeecafa_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十五条（节选）　起草法规草案应当进行调查研究，
正向行为及其限定核对
-/
def check_1d541eeecafa_15 : Rule :=
  ⟨"起草法规草案", .duty, none, "进行", "调查研究"⟩
theorem rule_1d541eeecafa_15 (e : Evidence) :
    review check_1d541eeecafa_15 e = .fulfilled ∨ review check_1d541eeecafa_15 e = .exercised ∨
      review check_1d541eeecafa_15 e = .prohibited ↔ occurred check_1d541eeecafa_15 e :=
  event_iff check_1d541eeecafa_15 e
example : tests check_1d541eeecafa_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十七条（节选）　人民法院、人民检察院应当使用自治州通用语言文字办理案件，
正向行为及其限定核对
-/
def check_31e098dac39d_17 : Rule :=
  ⟨"人民法院、人民检察院", .duty, none, "使用", "自治州通用语言文字办理案件"⟩
theorem rule_31e098dac39d_17 (e : Evidence) :
    review check_31e098dac39d_17 e = .fulfilled ∨ review check_31e098dac39d_17 e = .exercised ∨
      review check_31e098dac39d_17 e = .prohibited ↔ occurred check_31e098dac39d_17 e :=
  event_iff check_31e098dac39d_17 e
example : tests check_31e098dac39d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十九条（节选）　同时使用自治州通用文字时，应当使用规范、大小相称、翻译和书写准确，
正向行为及其限定核对
-/
def check_31e098dac39d_19 : Rule :=
  ⟨"同时使用自治州通用文字时，", .duty, none, "使用", "规范、大小相称、翻译和书写准确"⟩
theorem rule_31e098dac39d_19 (e : Evidence) :
    review check_31e098dac39d_19 e = .fulfilled ∨ review check_31e098dac39d_19 e = .exercised ∨
      review check_31e098dac39d_19 e = .prohibited ↔ occurred check_31e098dac39d_19 e :=
  event_iff check_31e098dac39d_19 e
example : tests check_31e098dac39d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
