import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第八条（节选）　自治州人民代表大会及其常务委员会立法活动所需经费，应当列入本级财政预算予以保障。
正向行为及其限定核对
-/
def check_de809fdb6188_8 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会立法活动所需经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_de809fdb6188_8 (e : Evidence) :
    review check_de809fdb6188_8 e = .fulfilled ∨ review check_de809fdb6188_8 e = .exercised ∨
      review check_de809fdb6188_8 e = .prohibited ↔ occurred check_de809fdb6188_8 e :=
  event_iff check_de809fdb6188_8 e
example : tests check_de809fdb6188_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
