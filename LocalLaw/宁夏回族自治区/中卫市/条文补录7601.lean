import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_14fac2b78656_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_14fac2b78656_4 (e : Evidence) :
    review check_14fac2b78656_4 e = .fulfilled ∨ review check_14fac2b78656_4 e = .exercised ∨
      review check_14fac2b78656_4 e = .prohibited ↔ occurred check_14fac2b78656_4 e :=
  event_iff check_14fac2b78656_4 e
example : tests check_14fac2b78656_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第四十八条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_14fac2b78656_48 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_14fac2b78656_48 (e : Evidence) :
    review check_14fac2b78656_48 e = .fulfilled ∨ review check_14fac2b78656_48 e = .exercised ∨
      review check_14fac2b78656_48 e = .prohibited ↔ occurred check_14fac2b78656_48 e :=
  event_iff check_14fac2b78656_48 e
example : tests check_14fac2b78656_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
