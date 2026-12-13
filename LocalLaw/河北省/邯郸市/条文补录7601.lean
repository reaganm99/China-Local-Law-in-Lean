import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第四十六条（节选）　市司法行政机关审查、修改规章送审稿，应当进行调查研究，
正向行为及其限定核对
-/
def check_578ea3df8164_46 : Rule :=
  ⟨"市司法行政机关审查、修改规章送审稿，", .duty, none, "进行", "调查研究"⟩
theorem rule_578ea3df8164_46 (e : Evidence) :
    review check_578ea3df8164_46 e = .fulfilled ∨ review check_578ea3df8164_46 e = .exercised ∨
      review check_578ea3df8164_46 e = .prohibited ↔ occurred check_578ea3df8164_46 e :=
  event_iff check_578ea3df8164_46 e
example : tests check_578ea3df8164_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第二十八条（节选）　常设防汛办事机构的正常防汛经费应当纳入本级财政预算。
正向行为及其限定核对
-/
def check_2870ed6439a8_28 : Rule :=
  ⟨"常设防汛办事机构的正常防汛经费", .duty, none, "纳入", "本级财政预算"⟩
theorem rule_2870ed6439a8_28 (e : Evidence) :
    review check_2870ed6439a8_28 e = .fulfilled ∨ review check_2870ed6439a8_28 e = .exercised ∨
      review check_2870ed6439a8_28 e = .prohibited ↔ occurred check_2870ed6439a8_28 e :=
  event_iff check_2870ed6439a8_28 e
example : tests check_2870ed6439a8_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
