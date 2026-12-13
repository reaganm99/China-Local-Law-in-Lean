import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_0e62c40738f6_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_0e62c40738f6_4 (e : Evidence) :
    review check_0e62c40738f6_4 e = .fulfilled ∨ review check_0e62c40738f6_4 e = .exercised ∨
      review check_0e62c40738f6_4 e = .prohibited ↔ occurred check_0e62c40738f6_4 e :=
  event_iff check_0e62c40738f6_4 e
example : tests check_0e62c40738f6_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十七条（节选）　在梁子湖、花马湖、洋澜湖保护范围内，禁止设置排污口，
禁止行为与对象同案核对
-/
def check_2def3514f422_37 : Rule :=
  ⟨"在梁子湖、花马湖、洋澜湖保护范围内，", .ban, none, "设置", "排污口"⟩
theorem rule_2def3514f422_37 (e : Evidence) :
    review check_2def3514f422_37 e = .fulfilled ∨ review check_2def3514f422_37 e = .exercised ∨
      review check_2def3514f422_37 e = .prohibited ↔ occurred check_2def3514f422_37 e :=
  event_iff check_2def3514f422_37 e
example : tests check_2def3514f422_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
