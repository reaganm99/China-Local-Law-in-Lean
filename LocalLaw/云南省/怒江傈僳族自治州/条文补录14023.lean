import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十七条（节选）　单位和个人都应当维护乡村环境卫生，
正向行为及其限定核对
-/
def check_6b0da92686d8_27 : Rule :=
  ⟨"单位和个人都", .duty, none, "维护", "乡村环境卫生"⟩
theorem rule_6b0da92686d8_27 (e : Evidence) :
    review check_6b0da92686d8_27 e = .fulfilled ∨ review check_6b0da92686d8_27 e = .exercised ∨
      review check_6b0da92686d8_27 e = .prohibited ↔ occurred check_6b0da92686d8_27 e :=
  event_iff check_6b0da92686d8_27 e
example : tests check_6b0da92686d8_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
