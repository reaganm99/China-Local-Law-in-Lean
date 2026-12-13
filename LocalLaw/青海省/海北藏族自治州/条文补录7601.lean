import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第八条（节选）　立法所需经费，应当列入本级财政预算予以保障。
正向行为及其限定核对
-/
def check_8a2adb595eb6_8 : Rule :=
  ⟨"立法所需经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_8a2adb595eb6_8 (e : Evidence) :
    review check_8a2adb595eb6_8 e = .fulfilled ∨ review check_8a2adb595eb6_8 e = .exercised ∨
      review check_8a2adb595eb6_8 e = .prohibited ↔ occurred check_8a2adb595eb6_8 e :=
  event_iff check_8a2adb595eb6_8 e
example : tests check_8a2adb595eb6_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十一条（节选）　州、县人民政府应当优化产业结构布局，
正向行为及其限定核对
-/
def check_5f7d6001e15f_21 : Rule :=
  ⟨"州、县人民政府", .duty, none, "优化", "产业结构布局"⟩
theorem rule_5f7d6001e15f_21 (e : Evidence) :
    review check_5f7d6001e15f_21 e = .fulfilled ∨ review check_5f7d6001e15f_21 e = .exercised ∨
      review check_5f7d6001e15f_21 e = .prohibited ↔ occurred check_5f7d6001e15f_21 e :=
  event_iff check_5f7d6001e15f_21 e
example : tests check_5f7d6001e15f_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
